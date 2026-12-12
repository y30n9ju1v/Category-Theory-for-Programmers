# frozen_string_literal: true

# Asciidoctor PDF extension to render inline `latexmath:[...]` and block `[latexmath]`
# equations using STIXTwoText, AppleChancery, and AppleSymbols fonts (zero raw LaTeX).
# Usage: asciidoctor-pdf -r ./scripts/pdf-math-extension.rb ...

module CtfpPdfMath
  COMMANDS = {
    # Greek lowercase
    'alpha' => 'α', 'beta' => 'β', 'gamma' => 'γ', 'delta' => 'δ',
    'epsilon' => 'ϵ', 'varepsilon' => 'ε', 'zeta' => 'ζ', 'eta' => 'η',
    'theta' => 'θ', 'vartheta' => 'ϑ', 'iota' => 'ι', 'kappa' => 'κ',
    'lambda' => 'λ', 'mu' => 'μ', 'nu' => 'ν', 'xi' => 'ξ',
    'pi' => 'π', 'varpi' => 'ϖ', 'rho' => 'ρ', 'varrho' => 'ϱ',
    'sigma' => 'σ', 'varsigma' => 'ς', 'tau' => 'τ', 'upsilon' => 'υ',
    'phi' => 'ϕ', 'varphi' => 'φ', 'chi' => 'χ', 'psi' => 'ψ', 'omega' => 'ω',
    # Greek uppercase
    'Gamma' => 'Γ', 'Delta' => 'Δ', 'Theta' => 'Θ', 'Lambda' => 'Λ',
    'Xi' => 'Ξ', 'Pi' => 'Π', 'Sigma' => 'Σ', 'Upsilon' => 'Υ',
    'Phi' => 'Φ', 'Psi' => 'Ψ', 'Omega' => 'Ω',
    # Arrows
    'to' => '→', 'rightarrow' => '→', 'leftarrow' => '←', 'leftrightarrow' => '↔',
    'mapsto' => '↦', 'Rightarrow' => '⇒', 'Leftarrow' => '⇐', 'Leftrightarrow' => '⇔',
    'implies' => '⇒', 'iff' => '⇔', 'nrightarrow' => '↛', 'hookrightarrow' => '↪',
    'twoheadrightarrow' => '↠', 'longrightarrow' => '⟶', 'longmapsto' => '⟼',
    # Relations & category theory
    'dashv' => '⊣', 'vdash' => '⊢', 'cong' => '≅', 'simeq' => '≃', 'sim' => '∼',
    'equiv' => '≡', 'approx' => '≈', 'neq' => '≠', 'ne' => '≠',
    'le' => '≤', 'leq' => '≤', 'ge' => '≥', 'geq' => '≥',
    'in' => '∈', 'notin' => '∉', 'ni' => '∋', 'subset' => '⊂', 'subseteq' => '⊆',
    'supset' => '⊃', 'supseteq' => '⊇', 'prec' => '≺', 'succ' => '≻',
    'perp' => '⊥', 'top' => '⊤', 'bot' => '⊥', 'models' => '⊨',
    # Operators & logic
    'circ' => '∘', 'cdot' => '·', 'times' => '×', 'otimes' => '⊗', 'oplus' => '⊕',
    'pm' => '±', 'mp' => '∓', 'div' => '÷', 'ast' => '∗', 'star' => '⋆',
    'land' => '∧', 'wedge' => '∧', 'lor' => '∨', 'vee' => '∨', 'neg' => '¬', 'lnot' => '¬',
    'cap' => '∩', 'cup' => '∪', 'setminus' => '∖', 'sqcup' => '⊔', 'sqcap' => '⊓',
    'forall' => '∀', 'exists' => '∃', 'emptyset' => '∅', 'varnothing' => '∅',
    'infty' => '∞', 'partial' => '∂', 'nabla' => '∇', 'ell' => 'ℓ',
    'int' => '∫', 'sum' => '∑', 'prod' => '∏', 'coprod' => '∐',
    'cdots' => '⋯', 'dots' => '…', 'ldots' => '…', 'vdots' => '⋮', 'ddots' => '⋱',
    'colon' => ':', 'mid' => '∣',
    # Delimiters
    'langle' => '⟨', 'rangle' => '⟩', 'lbrack' => '[', 'rbrack' => ']',
    'lceil' => '⌈', 'rceil' => '⌉', 'lfloor' => '⌊', 'rfloor' => '⌋',
    # Spacing
    'quad' => "\u2001", 'qquad' => "\u2001\u2001", 'enspace' => "\u2002", 'thinspace' => "\u2009"
  }.freeze

  UPRIGHT_FUNCS = %w[
    sin cos tan cot sec csc arcsin arccos arctan sinh cosh tanh
    log ln exp lim limsup liminf min max sup inf arg deg det dim gcd hom ker lg Pr
  ].freeze

  class LatexToPrawn
    def self.convert(latex, display: false)
      new(latex.to_s, display: display).render
    end

    def initialize(src, display: false)
      # Asciidoctor pre-escapes XML entities (&amp;, &lt;, &gt;) in stem/latexmath content
      unescaped = src.to_s
                     .gsub('&lt;', '<')
                     .gsub('&gt;', '>')
                     .gsub('&quot;', '"')
                     .gsub('&amp;', '&')
      @src = unescaped.strip
      @display = display
      @pos = 0
      @len = @src.length
    end

    def render
      # Handle \begin{aligned} ... \end{aligned}
      if @src =~ /\A\\begin\{(?:aligned|align\*?|eqnarray\*?|gather\*?)\}(.*)\\end\{(?:aligned|align\*?|eqnarray\*?|gather\*?)\}\z/m
        body = Regexp.last_match(1).strip
        lines = body.split(/\\\\/).map(&:strip).reject(&:empty?)
        rendered_lines = lines.map do |line|
          cleaned = line.gsub(/(?<!\\)&/, ' ')
          LatexToPrawn.new(cleaned, display: @display).parse_sequence(nil, style: :math)
        end
        inner = rendered_lines.join("\n")
        return %(<font name="STIXTwoText">#{inner}</font>)
      end

      inner = parse_sequence(nil, style: :math)
      %(<font name="STIXTwoText">#{inner}</font>)
    end

    def parse_sequence(stop_char, style: :math, in_script: false)
      out = +''
      while @pos < @len
        ch = @src[@pos]
        if stop_char && ch == stop_char
          @pos += 1
          break
        end

        case ch
        when '\\'
          out << parse_command(style: style, in_script: in_script)
        when '{'
          @pos += 1
          out << parse_sequence('}', style: style, in_script: in_script)
        when '_'
          @pos += 1
          arg = parse_script_arg(style: style)
          out << (in_script ? arg : "<sub>#{arg}</sub>")
        when '^'
          @pos += 1
          arg = parse_script_arg(style: style)
          out << (in_script ? arg : "<sup>#{arg}</sup>")
        when '~'
          @pos += 1
          out << "\u00A0"
        when '&'
          @pos += 1
          out << ' '
        when "\n", "\r"
          @pos += 1
          out << ' '
        when ' '
          @pos += 1
          # Collapse runs of spaces
          @pos += 1 while @pos < @len && @src[@pos] == ' '
          out << ' ' unless out.end_with?(' ') || out.empty?
        else
          out << render_char(ch, style: style)
          @pos += 1
        end
      end
      out
    end

    private

    def parse_script_arg(style:)
      skip_spaces
      return '' if @pos >= @len

      if @src[@pos] == '{'
        @pos += 1
        parse_sequence('}', style: style, in_script: true)
      elsif @src[@pos] == '\\'
        parse_command(style: style, in_script: true)
      else
        ch = @src[@pos]
        @pos += 1
        render_char(ch, style: style)
      end
    end

    def parse_brace_group(style:, in_script: false)
      skip_spaces
      return '' if @pos >= @len

      if @src[@pos] == '{'
        @pos += 1
        parse_sequence('}', style: style, in_script: in_script)
      elsif @src[@pos] == '\\'
        parse_command(style: style, in_script: in_script)
      else
        ch = @src[@pos]
        @pos += 1
        render_char(ch, style: style)
      end
    end

    def parse_command(style:, in_script: false)
      @pos += 1 # skip '\'
      return '' if @pos >= @len

      ch = @src[@pos]
      # Single non-letter escaped symbol
      unless ch =~ /[A-Za-z]/
        @pos += 1
        return case ch
               when '{' then '{'
               when '}' then '}'
               when '_' then '_'
               when '%' then '%'
               when '&' then '&amp;'
               when '#' then '#'
               when '$' then '$'
               when '|' then '‖'
               when ',' then "\u2009"
               when ';', ':' then "\u2005"
               when '!' then ''
               when ' ' then ' '
               when '\\' then "\n"
               else escape_xml(ch)
               end
      end

      start = @pos
      @pos += 1 while @pos < @len && @src[@pos] =~ /[A-Za-z]/
      cmd = @src[start...@pos]

      case cmd
      when 'left', 'right', 'big', 'Big', 'bigg', 'Bigg', 'bigl', 'bigr', 'Bigl', 'Bigr'
        skip_spaces
        if @pos < @len && @src[@pos] == '.'
          @pos += 1
          return ''
        end
        return ''
      when 'mathrm', 'operatorname'
        return parse_brace_group(style: :upright, in_script: in_script)
      when 'text', 'textrm', 'mbox'
        content = parse_brace_group(style: :text, in_script: in_script)
        return %(<font name="NanumGothic">#{content}</font>)
      when 'mathbf', 'textbf', 'boldsymbol', 'bm'
        content = parse_brace_group(style: :upright, in_script: in_script)
        return "<strong>#{content}</strong>"
      when 'mathit', 'textit'
        content = parse_brace_group(style: :math, in_script: in_script)
        return "<em>#{content}</em>"
      when 'mathcal', 'mathscr'
        content = parse_brace_group(style: :upright, in_script: in_script)
        return %(<font name="AppleChancery">#{content}</font>)
      when 'mathbb'
        content = parse_brace_group(style: :upright, in_script: in_script)
        return "<strong>#{content}</strong>"
      when 'texttt', 'mathtt'
        content = parse_brace_group(style: :upright, in_script: in_script)
        return %(<font name="D2Coding">#{content}</font>)
      when 'frac', 'dfrac', 'tfrac'
        num = parse_brace_group(style: :math, in_script: in_script)
        den = parse_brace_group(style: :math, in_script: in_script)
        return "(#{num}) / (#{den})" if num.include?(' ') || den.include?(' ')

        return "#{num} / #{den}"
      when 'sqrt'
        # Optional root index [n]
        skip_spaces
        root_idx = nil
        if @pos < @len && @src[@pos] == '['
          @pos += 1
          root_idx = parse_sequence(']', style: :math, in_script: true)
        end
        arg = parse_brace_group(style: :math, in_script: in_script)
        prefix = root_idx ? "<sup>#{root_idx}</sup>√" : '√'
        return "#{prefix}(#{arg})"
      when 'overline', 'bar', 'hat', 'tilde', 'vec'
        return parse_brace_group(style: style, in_script: in_script)
      when 'displaystyle', 'textstyle', 'scriptstyle', 'limits', 'nolimits'
        return ''
      end

      if UPRIGHT_FUNCS.include?(cmd)
        return cmd
      end

      if COMMANDS.key?(cmd)
        return escape_xml(COMMANDS[cmd])
      end

      # Unknown command fallback: strip backslash rather than leaking raw \cmd
      escape_xml(cmd)
    end

    def render_char(ch, style:)
      if style == :math && ch =~ /\A[A-Za-z]\z/
        "<em>#{ch}</em>"
      elsif ch == '-' && style == :math
        '−'
      elsif ch == "'" && style == :math
        '′'
      else
        escape_xml(ch)
      end
    end

    def skip_spaces
      @pos += 1 while @pos < @len && @src[@pos] =~ /\s/
    end

    def escape_xml(str)
      str.gsub('&', '&amp;').gsub('<', '&lt;').gsub('>', '&gt;')
    end
  end

  module ConverterPatch
    def convert_inline_quoted(node)
      if node.type == :latexmath || node.type == :asciimath
        return LatexToPrawn.convert(node.text, display: false)
      end

      super
    end

    def convert_stem(node)
      rendered = LatexToPrawn.convert(node.content, display: true)
      pad_box([6, 12, 6, 12], node) do
        theme_font(:base) do
          ink_prose(
            rendered,
            align: :center,
            size: (theme.base_font_size || 10) * 1.05,
            line_height: 1.45,
            margin_top: 2,
            margin_bottom: 2,
            normalize: false
          )
        end
      end
      nil
    end
  end
end

if defined?(Asciidoctor::PDF::Converter)
  Asciidoctor::PDF::Converter.prepend(CtfpPdfMath::ConverterPatch)
end
