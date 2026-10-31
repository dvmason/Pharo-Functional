Extension { #name : 'BlockClosure' }

{ #category : '*ExtendBlocks' }
BlockClosure >> whileTrueWithEscape: aBlock [
	"Evaluate the argument, aBlock, as long as the value of the receiver is true.
	The block will be called with a 'control' parameter which can be told to `break` or `continue` to alter the loop flow"

	| escapeBlock |
	escapeBlock := EscapeBlock block: aBlock break: [ ^ nil ].
	self whileTrue: escapeBlock.
	^ nil
]
