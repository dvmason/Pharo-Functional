Extension { #name : 'BlockClosure' }

{ #category : '*ExtendBlocks' }
BlockClosure >> whileFalseWithEscape: aBlock [
	"Evaluate the argument, aBlock, as long as the value of the receiver is true.
	The block will be called with a 'control' parameter which can be told to `break` or `continue` to alter the loop flow"

	| escapeBlock |
	escapeBlock := EscapeBlock body: aBlock break: [ ^ nil ].
	self whileFalse: escapeBlock.
	^ nil
]

{ #category : '*ExtendBlocks' }
BlockClosure >> whileTrueWithEscape: aBlock [
	"Evaluate the argument, aBlock, as long as the value of the receiver is true.
	The block will be called with a 'control' parameter which can be told to `break` or `continue` to alter the loop flow"

	| escapeBlock |
	escapeBlock := EscapeBlock body: aBlock break: [ ^ nil ].
	self whileTrue: escapeBlock.
	^ nil
]
