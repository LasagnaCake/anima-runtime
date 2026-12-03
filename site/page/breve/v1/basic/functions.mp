import [
	"bits/docs/breve/main"
	"bits/text/b"
	"bits/text/i"
	"bits/text/eq"
	"bits/p"
	"bits/docs/note"
	"bits/docs/warn"
	"bits/docs/caution"
	"bits/docs/title"
	"bits/docs/section"
	"bits/docs/topic"
	"bits/code/block"
	"bits/code/inline"
	"bits/code/attr"
	"bits/code/fn"
	"bits/code/kw"
	"bits/code/name"
	"bits/code/num"
	"bits/code/op"
	"bits/code/token"
	"bits/code/tab"
	"bits/code/str"
	"bits/code/sqstr"
	"bits/code/dqstr"
	"bits/code/expr"
	"bits/code/memo"
	"bits/code/call"
	"bits/docs/quiz"
	"bits/docs/breve/remap-table"
	"bits/docs/breve/remap-item"
]

html `
<<main title="Functions">>
<<section>>
	<<title>>Functions<</title>>
	<<p>>
        Functions are one way of creating reusable code in Breve. They
        are declared as follows:
	<</p>>
	<<code-block>>
		<<expr text="name"/>>
		<<op text=":: ("/>><<expr text="arg"/>><<memo text="["/>><<op text=","/>>
		<<memo text=" ...]"/>><<op text=")"/>>
		<<op text="->"/>>
		<<expr text="type"/>>
	<</code-block>>
	<<p>>
		And can be followed by
		<<code-inline>><<op text="=>"/>><</code-inline>>
		and an expression,
		<<code-inline>><<op text="{"/>>
			<<memo text="..."/>>
		<<op text="}"/>><</code-inline>>
		for a code block, or nothing, for forward declarations.
		For each part:
	<</p>>
	<<p>>
		<<code-inline>><<expr text="name"/>><</code-inline>> is the
		function's name, and follows the same rule as the variable's name.
		<<b>>Required.<</b>>
	<</p>>
	<<p>>
		<<code-inline>><<expr text="arg"/>><</code-inline>> is a
		function argument. These are declared like variables. If more
		than one, each argument must be separated by a comma. If
		an argument has a default value, that argument <<b>>must<</b>>
		be placed after all non-defaulted arguments.
		<<b>>Optional.<</b>>
	<</p>>
	<<p>>
		<<code-inline>><<expr text="type"/>><</code-inline>> is the
		function's return type.
		<<b>>Optional for non-forward declarations, defaults to
		auto-deducing the type.<</b>>
	<</p>>
	<<p>>
        Thusly, a function can be declared like the following:
	<</p>>
	<<code-block>>
		<<memo text="// Declaring the function here, code comes later"/>><br>
		<<fn text="doNothing"/>>
		<<op text=":: () ->"/>>
		<<kw text="void"/>>
		<br><br>
		<<memo text="// Declaring a single-line function"/>><br>
		<<fn text="square"/>>
		<<op text=":: ("/>>
		num <<op text=":"/>> <<kw text="float32"/>>
		<<op text=") =>"/>>
		<<op text="("/>><<kw text="copy"/>> num<<op text=")"/>>
		<<op text="*"/>> num
		<br><br>
		<<memo text="// Declaring a full-body function"/>><br>
		<<fn text="factorial"/>>
		<<op text=":: ("/>>
		num <<op text=":"/>> <<kw text="uint64"/>>
		<<op text=") ->"/>> <<kw text="uint64"/>>
		<<op text="{"/>><br>
		<<tab/>> out <<op text=":="/>> <<num text="0"/>><br>
		<<tab/>> <<kw text="repeat"/>>
		i <<op text=":"/>> <<kw text="uint64"/>> <<op text="->"/>> num <br>
		<<tab/>> <<tab/>> out <<op text="+="/>>
		<<op text="("/>><<kw text="copy"/>> i<<op text=")"/>>
		<<op text="+"/>> 1 <br>
		<<tab/>> <<kw text="return"/>> out <br>
		<<op text="}"/>>
	<</code-block>>
	<<p>>
		And many other possible ways.
	<</p>>
<</section>>
<<section>>
	<<title>>Variadic functions<</title>>
	<<p>>
		Variadic functions are functions
		that can take a variable number of arguments.
		These types of functions, however,
		<<b>>cannot have any optional argument<</b>>.
	<</p>>
	<<p>>
		Declared via the
		<<code-inline>><<attr>>Variadic<</attr>><</code-inline>>
		attribute. <<b>>The last argument in the function must be an array.<</b>>
	<</p>>
	<<p>>
		All the subsequent values passed to the function (past the previous ones)
		will be stored in this array.
	<</p>>
<</section>>
<<section>>
	<<title>>External Functions<</title>>
	<<p>>
		External functions are your way of calling cross-language code.
        They come in two types: <<b>>Native Functions<</b>> and
        <<b>>Shared Functions<</b>>.
	<</p>>
	<<p>>
		<<b>>Native Functions<</b>> are one way of calling cross-language
		code. Native functions execute code that is <<b>>defined
		by the ART implementation.<</b>>
	<</p>>
	<<p>>
		Declared via the
		<<code-inline>><<attr>>Native<</attr>><</code-inline>>
		attribute,
		followed by how one would forward declare a function.
	<</p>>
	<<code-block>>
		<<attr>>Native<</attr>><<op text="("/>>
		name <<op text="="/>>
		<<dqstr>><<expr text="native-name"/>><</dqstr>>
		<<memo text="["/>><<op text=","/>>
		optional <<op text="="/>>
		<<num text="false"/>><<memo text="|"/>><<num text="true"/>><<memo text="]"/>><<op text=")"/>>
	<</code-block>>
	<<p>>
		<<b>>Shared Functions<</b>>, much like native functions, are
		also for calling cross-language code. Unlike their siblings,
		however, shared functions <<b>>execute code defined in an
		Anima-compatible shared library<</b>>.
	<</p>>
	<<p>>
		Declared via the
		<<code-inline>><<attr>>Shared<</attr>><</code-inline>>
		attribute,
		followed by how one would forward declare a function.
	<</p>>
	<<code-block>>
		<<attr>>Shared<</attr>><<op text="("/>>
		lib <<op text="="/>>
		<<expr text="dynlib-path"/>><<op text=","/>>
		name <<op text="="/>>
		<<dqstr>><<expr text="fn-name"/>><</dqstr>>
		<<memo text="["/>><<op text=","/>>
		optional <<op text="="/>>
		<<num text="false"/>><<memo text="|"/>><<num text="true"/>><<memo text="]"/>><<op text=")"/>>
	<</code-block>>
<</section>>
<<section>>
	<<title>>Foreign Function Interface<</title>>
	<<caution>>
		<<p>>
			This feature is still in active development, and is highly experimental!
		<</p>>
		<<p>>
			Expect crashes.
		<</p>>
		<<p>>
			Do not try to use it if you do not know what you're doing.
		<</p>>
	<</caution>>
	<<caution>>
		<<p>>
			Foreign Functions are resolved at call-time!
		<</p>>
	<</caution>>
	<<p>>
		<<b>>Foreign Functions<</b>> are used to call functions directly from C shared libraries.
	<</p>>
	<<p>>
		Declared via the
		<<code-inline>><<attr>>Foreign<</attr>><</code-inline>>
		attribute,
		followed by how one would forward declare a function.
	<</p>>
	<<code-block>>
		<<attr>>Foreign<</attr>><<op text="("/>>
		lib <<op text="="/>>
		<<dqstr>><<expr text="dynlib-path"/>><</dqstr>><<op text=","/>>
		name <<op text="="/>>
		<<dqstr>><<expr text="fn-name"/>><</dqstr>>
		<<memo text="["/>><<op text=","/>>
		optional <<op text="="/>>
		<<num text="false"/>><<memo text="|"/>><<num text="true"/>><<memo text="]"/>><<op text=")"/>>
	<</code-block>>
	<<p>>Each type has some automatic mapping behaviour:<</p>>
	<ul>
		<li>
			For basic types (excluding
				<<code-inline>><<kw>>string<</kw>><</code-inline>>,
				<<code-inline>><<kw>>byte<</kw>><</code-inline>>,
				<<code-inline>><<kw>>char<</kw>><</code-inline>>
			), the value is mapped to the associated native type.
		<li>
			For <<code-inline>><<kw>>string<</kw>><</code-inline>>,
			the value is converted to a byte string, and mapped to <<code-inline>><<kw text="pointer"/>><</code-inline>>.
		</li>
		<li>
			For <<code-inline>><<kw>>char<</kw>><</code-inline>>,
			the value is mapped to <<code-inline>><<kw text="u32"/>><</code-inline>>.
		</li>
		<li>
			For <<code-inline>><<kw>>bytes<</kw>><</code-inline>>,
			the value is mapped to <<code-inline>><<kw text="pointer"/>><</code-inline>>.
		</li>
		<li>
			For all value types,
			the value is mapped to <<code-inline>><<kw text="pointer"/>><</code-inline>>.
		</li>
	</ul>
	<<p>>
		To change how a specific argument is passed to a function,
		you can use the <<code-inline>><<attr>>Remap<</attr>><</code-inline>> attribute
		to specify how it should be passed to the function.
	<</p>>
	<<code-block>>
		<<attr>>Remap<</attr>><<op text="("/>>
		to <<op text="="/>>
		<<dqstr>><<expr text="c-type"/>><</dqstr>>
		<<memo text="["/>><<op text=","/>>
		charType <<op text="="/>>
		<<dqstr>>byte<</dqstr>><<memo text="|"/>><<dqstr>>u8<</dqstr>><<memo text="|"/>><<dqstr>>u32<</dqstr>><<memo text="]"/>>
		<<memo text="["/>><<op text=","/>>
		byRef <<op text="="/>>
		<<num text="false"/>><<memo text="|"/>><<num text="true"/>><<memo text="]"/>><<op text=")"/>>
	<</code-block>>
	<<p>>
		The possible types to remap are:
	<</p>>
	<<remap-table>>
		<<remap-item name="void">>Void type.<</remap-item>>
		<<remap-item name="bool">>Boolean.<</remap-item>>
		<<remap-item name="u8">>Unsigned 8-bit integer.<</remap-item>>
		<<remap-item name="u16">>Unsigned 16-bit integer.<</remap-item>>
		<<remap-item name="u32">>Unsigned 32-bit integer.<</remap-item>>
		<<remap-item name="u64">>Unsigned 64-bit integer.<</remap-item>>
		<<remap-item name="i8">>Signed 8-bit integer.<</remap-item>>
		<<remap-item name="i16">>Signed 16-bit integer.<</remap-item>>
		<<remap-item name="i32">>Signed 32-bit integer.<</remap-item>>
		<<remap-item name="i64">>Signed 64-bit integer.<</remap-item>>
		<<remap-item name="f32">>32-bit (single-precision) float.<</remap-item>>
		<<remap-item name="f64">>64-bit (double-precision) float.<</remap-item>>
		<<remap-item name="f128">>128-bit (extended-precision) float.<</remap-item>>
		<<remap-item name="pointer">>Generic pointer.<</remap-item>>
	<</remap-table>>
	<<warn>>
		<<p>>
			Some types are disallowed to be passed:
		<</p>>
		<ul>
			<li>Non-value types</li>
			<li><<code-inline>><<kw>>any<</kw>><</code-inline>></li>
		</ul>
	<</warn>>
<</section>>
<</main>>
`
