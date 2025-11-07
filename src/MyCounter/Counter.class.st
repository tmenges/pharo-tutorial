"
`Counter` is a simple concrete class which supports incrementing and
         decrementing.
     Its API is
     - `decrement` and `increment`
     - `count`
     Its creation message is `startAt:`
"
Class {
	#name : 'Counter',
	#superclass : 'Object',
	#instVars : [
		'count'
	],
	#category : 'MyCounter',
	#package : 'MyCounter'
}

{ #category : 'accessing' }
Counter class >> startingAt: anInteger [
	^ self new count: anInteger 
]

{ #category : 'accessing' }
Counter >> count [
	^ count
]

{ #category : 'accessing' }
Counter >> count: aNumber [
	count := aNumber 
]

{ #category : 'API' }
Counter >> decrement [ 
	"subtract one from the counter"

	count := count - 1
]

{ #category : 'API' }
Counter >> increment [ 
	"add 1 to the counter"

	count := count + 1
]

{ #category : 'initialization' }
Counter >> initialize [ 
	super initialize.
	count := 0
]

{ #category : 'printing' }
Counter >> printOn: aStream [
	super printOn: aStream.
	aStream nextPutAll: ' with value: '; print: count.
]
