Extension { #name : 'Number' }

{ #category : '*ExtendBlocks' }
Number >> to: stop doWithEscape: aBlock [
	"Normally compiled in-line, and therefore not overridable.
	Evaluate aBlock for each element of the interval (self to: stop by: 1)."
	| nextValue escapeBlock |
	escapeBlock := EscapeBlock block: aBlock break: [ ^ nil ].
	nextValue := self.
	[nextValue <= stop]
		whileTrue:
			[escapeBlock value: nextValue.
			nextValue := nextValue + 1]
]
