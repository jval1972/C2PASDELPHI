unit c2pas_data;

interface

//- Mark comments with reserved word eg ___COMMENT___1, ___COMMENT___2  ( actual replace with /*___COMMENT___1*/ and call splitcomment

//- Check C source for pascal only reserved words and rename them globally (using replace whole word

const
  C_RESERVED =
    'asm'#13#10 +
    'auto'#13#10 +
    'break'#13#10 +
    'case'#13#10 +
    'char'#13#10 +
    'const'#13#10 +
    'continue'#13#10 +
    'default'#13#10 +
    'do'#13#10 +
    'double'#13#10 +
    'else'#13#10 +
    'enum'#13#10 +
    'extern'#13#10 +
    'float'#13#10 +
    'for'#13#10 +
    'goto'#13#10 +
    'if'#13#10 +
    'inline'#13#10 +
    'int'#13#10 +
    'long'#13#10 +
    'register'#13#10 +
    'restrict'#13#10 +
    'return'#13#10 +
    'short'#13#10 +
    'signed'#13#10 +
    'sizeof'#13#10 +
    'static'#13#10 +
    'struct'#13#10 +
    'switch'#13#10 +
    'typedef'#13#10 +
    'union'#13#10 +
    'unsigned'#13#10 +
    'void'#13#10 +
    'volatile'#13#10 +
    'while'#13#10;

  PASCAL_RESERVED =
    'absolute'#13#10 +
    'and'#13#10 +
    'array'#13#10 +
    'as'#13#10 +
    'asm'#13#10 +
    'begin'#13#10 +
    'case'#13#10 +
    'class'#13#10 +
    'const'#13#10 +
    'constructor'#13#10 +
    'destructor'#13#10 +
    'dispinterface'#13#10 +
    'div'#13#10 +
    'do'#13#10 +
    'downto'#13#10 +
    'else'#13#10 +
    'end'#13#10 +
    'except'#13#10 +
    'exports'#13#10 +
    'file'#13#10 +
    'finalization'#13#10 +
    'finally'#13#10 +
    'for'#13#10 +
    'function'#13#10 +
    'goto'#13#10 +
    'if'#13#10 +
    'implementation'#13#10 +
    'in'#13#10 +
    'inherited'#13#10 +
    'initialization'#13#10 +
    'inline'#13#10 +
    'interface'#13#10 +
    'is'#13#10 +
    'label'#13#10 +
    'length'#13#10 +
    'library'#13#10 +
    'mod'#13#10 +
    'nil'#13#10 +
    'not'#13#10 +
    'object'#13#10 +
    'of'#13#10 +
    'on'#13#10 +
    'operator'#13#10 +
    'or'#13#10 +
    'out'#13#10 +
    'override'#13#10 +
    'overload'#13#10 +
    'packed'#13#10 +
    'procedure'#13#10 +
    'program'#13#10 +
    'property'#13#10 +
    'raise'#13#10 +
    'record'#13#10 +
    'reintroduce'#13#10 +
    'repeat'#13#10 +
    'resourcestring'#13#10 +
    'self'#13#10 +
    'set'#13#10 +
    'shl'#13#10 +
    'shr'#13#10 +
    'string'#13#10 +
    'then'#13#10 +
    'threadvar'#13#10 +
    'to'#13#10 +
    'try'#13#10 +
    'type'#13#10 +
    'unit'#13#10 +
    'until'#13#10 +
    'uses'#13#10 +
    'var'#13#10 +
    'variant'#13#10 +
    'while'#13#10 +
    'with'#13#10 +
    'xor'#13#10;

implementation

end.
