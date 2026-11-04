"
I am a support class to enable loops that can be controlled with `break` and `continue`.

The loop method ( `to:doWithEscape:`, `whileTrueWithEscape:`, etc.) creates an instance of me, and initializes it with the body to execute and an escape block. Then that instance is treated as the body, and the original body is called with an additional `loop` parameter which is the instance. If the body sends a `break` or `continue` message then the loop is controlled like in more common languages.

Note that this supports nested loops, by simply sending `break` or `continue` to the appropriate loop variable.

Example usage:
```
1 to: 10 doWithEscape: [ : i : loop |
	i even ifTrue: [ loop continue ].
	i \\ 7 = 0 ifTrue: [ loop break ].
	 Transcript showCr: i]
```
or:
```[| i |
	i := 1.
	[i <= 10] whileTrueWithEscape: [ : loop |
		i even ifTrue: [ i:= i+1. loop continue ].
		i \\ 7 = 0 ifTrue: [ loop break ].
		Transcript showCr: i .
		i:= i+1]
	] value
```
"
Class {
	#name : 'EscapeBlock',
	#superclass : 'Object',
	#instVars : [
		'bodyBlock',
		'breakBlock',
		'continueBlock'
	],
	#category : 'ExtendBlocks-Core',
	#package : 'ExtendBlocks',
	#tag : 'Core'
}

{ #category : 'instance creation' }
EscapeBlock class >> body: bodyBlock break: breakBlock [ 

	^ self basicNew body: bodyBlock break: breakBlock 
]

{ #category : 'initialization' }
EscapeBlock >> body: aBodyBlock break: aBreakBlock [

	bodyBlock := aBodyBlock.
	breakBlock := aBreakBlock
]

{ #category : 'actions' }
EscapeBlock >> break [

	^ breakBlock value
]

{ #category : 'actions' }
EscapeBlock >> continue [

	^ continueBlock value
]

{ #category : 'accessing' }
EscapeBlock >> value [

	continueBlock := [ ^ nil ].
	^ bodyBlock value: self
]

{ #category : 'accessing' }
EscapeBlock >> value: anObject [ 

	continueBlock := [ ^ nil ].
	^ bodyBlock value: anObject value: self
]
