Class {
	#name : #MainWindow,
	#superclass : #RectangleMorph,
	#instVars : [
		'isResizing',
		'clickOffset'
	],
	#category : #TestingSpace
}

{
	#category : #'as yet unclassified',
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:01'
}
MainWindow class >> open [

	^ self new openInHand
]

{
	#category : #positioning,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:19'
}
MainWindow >> addMorphToRightCorner: aMorph [

	self addMorphToRightCorner: aMorph withGap: (10 @ 10).
]

{
	#category : #positioning,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:56'
}
MainWindow >> addMorphToRightCorner: aMorph withGap: aPoint [

	aMorph layoutFrame: (LayoutFrame 
		fractions: ((1 @ 1) corner: (1 @ 1)) 
		offsets: (((aMorph width + aPoint x) negated) @ ((aMorph height + aPoint y) negated) corner: (aPoint x negated) @ (aPoint y negated))).
		
	self addMorph: aMorph.
]

{
	#category : #items,
	#'squeak_changestamp' : 'Tim Beier 12/13/2025 00:09'
}
MainWindow >> buildCloseButton [

	| aCloseButton |
	aCloseButton := SimpleButtonMorph new
						label: 'CLOSE WINDOW';
						extent: (150 @ 50);
						layoutInset: (10 @ 10);
						target: self;
						actionSelector: #delete.
						
	self addMorphToRightCorner: aCloseButton.
]

{
	#category : #accessing,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:29'
}
MainWindow >> clickOffset [

	^ clickOffset ifNil: [ clickOffset := (0 @ 0) ].
]

{
	#category : #accessing,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:37'
}
MainWindow >> clickOffset: aPoint [

	(aPoint isKindOf: Point)
		ifTrue: [ clickOffset := aPoint ]
		ifFalse: [ ^ self error: 'MainWindow >> clickOffset: received an Input of class ', aPoint class name, ' but expected of type Point.' ].
]

{
	#category : #input,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:21'
}
MainWindow >> handlesMouseDown: anEvent [
	
	^ true.
]

{
	#category : #initialization,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:40'
}
MainWindow >> initialize [

	super initialize.
	
	self color: (Color gray: 0.9);
		extent: 1980 @ 1080;
		borderWidth: 1.
	
	self clipSubmorphs: true;
		layoutPolicy: ProportionalLayout new.
	
	self buildCloseButton.
]

{
	#category : #accessing,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:23'
}
MainWindow >> isResizing [

	^ isResizing ifNil: [ isResizing := false ].
]

{
	#category : #accessing,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:34'
}
MainWindow >> isResizing: aBoolean [

	(aBoolean isKindOf: Boolean) 
		ifTrue: [ isResizing := aBoolean ]
		ifFalse: [ ^ self error: 'MainWindow >> isResizing: received an Input of class ', aBoolean class name, ' but expected of type Boolean.' ].
	
]

{
	#category : #input,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:28'
}
MainWindow >> mouseDown: anEvent [

	| resizeCorner |
	resizeCorner := (self bounds bottomRight - (20 @ 20)) corner: (self bounds bottomRight).
	
	(resizeCorner containsPoint: anEvent position) 
		ifTrue: [ 	
			self isResizing: true ]
		ifFalse: [ 	
			self isResizing: false.
			self clickOffset: anEvent position - self position. ].
]

{
	#category : #input,
	#'squeak_changestamp' : 'Tim Beier 12/12/2025 23:35'
}
MainWindow >> mouseMove: anEvent [

	self isResizing 
		ifTrue: [
			self extent: ((anEvent position - self position) max: (198 @ 108 )) ]
		ifFalse: [
			self position: anEvent position - self clickOffset ].
]
