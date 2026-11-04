Extension { #name : 'Integer' }

{ #category : '*ExtendBlocks' }
Integer >> timesRepeatWithEscape: aBlock [
	"Evaluate the argument, aBlock, the number of times represented by the
	receiver."

	| count escapeBlock |
	escapeBlock := EscapeBlock body: aBlock break: [ ^ nil ].
	count := 1.
	[count <= self]
		whileTrue:
			[escapeBlock value.
			count := count + 1]
]
