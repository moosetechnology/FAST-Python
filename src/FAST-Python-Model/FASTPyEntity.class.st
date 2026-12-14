"
## Relations
======================

### Parents
| Relation | Origin | Opposite | Type | Comment |
|---|
| `genericParent` | `FASTPyEntity` | `genericChildren` | `FASTPyEntity` | |

### Children
| Relation | Origin | Opposite | Type | Comment |
|---|
| `comments` | `FASTTWithComments` | `container` | `FASTTComment` | list of comments defined in the entity|
| `genericChildren` | `FASTPyEntity` | `genericParent` | `FASTPyEntity` | |


## Properties
======================

| Name | Type | Default value | Comment |
|---|
| `endPos` | `Number` | nil | |
| `startPos` | `Number` | nil | |

"
Class {
	#name : 'FASTPyEntity',
	#superclass : 'MooseEntity',
	#traits : 'FASTTEntity + FASTTWithComments',
	#classTraits : 'FASTTEntity classTrait + FASTTWithComments classTrait',
	#instVars : [
		'#genericChildren => FMMany type: #FASTPyEntity opposite: #genericParent',
		'#genericParent => FMOne type: #FASTPyEntity opposite: #genericChildren'
	],
	#category : 'FAST-Python-Model-Entities',
	#package : 'FAST-Python-Model',
	#tag : 'Entities'
}

{ #category : 'meta' }
FASTPyEntity class >> annotation [

	<ignoreForCoverage>
	<FMClass: #Entity super: #MooseEntity>
	<package: #'FAST-Python-Model'>
	<generated>
	<abstract>
]

{ #category : 'testing' }
FASTPyEntity class >> isAbstract [

	<ignoreForCoverage>
	<generated>
	^ self == FASTPyEntity
]

{ #category : 'meta' }
FASTPyEntity class >> metamodel [

	<ignoreForCoverage>
	<generated>
	^ FASTPyModel metamodel
]

{ #category : 'adding' }
FASTPyEntity >> addGenericChild: anObject [

	<ignoreForCoverage>
	<generated>
	^ self genericChildren add: anObject
]

{ #category : 'accessing' }
FASTPyEntity >> allCallOnMe [
	"Return, if it exists, a call done on me.
	
	I am used for #allCallsOnVariable. 
	
	I'll return the call in those cases (I am x)
	
	x.y()
	x()
	x[0]()
	
	I know this is not 'really' the receiver in all 3 cases, but this is what is wanted for the project using #callsOnVariable. Maybe I should be renamed to show that I am private?"

	^ nil
]

{ #category : 'accessing' }
FASTPyEntity >> assignedExpressions [

	^ Array empty
]

{ #category : 'accessing' }
FASTPyEntity >> callOnMe [
	"Return, if it exists, a call done on me.
	
	I am used for #callsOnVariable. 
	
	I'll return the call in those cases (I am x)
	
	x.y()
	
	But not in those cases: 
	
	x()
	x[0]()"

	^ nil
]

{ #category : 'testing' }
FASTPyEntity >> canBeVariable [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'accessing' }
FASTPyEntity >> genericChildren [
	"Relation named: #genericChildren type: #FASTPyEntity opposite: #genericParent"

	<ignoreForCoverage>
	<generated>
	^ genericChildren
]

{ #category : 'accessing' }
FASTPyEntity >> genericChildren: anObject [

	<ignoreForCoverage>
	<generated>
	genericChildren value: anObject
]

{ #category : 'accessing' }
FASTPyEntity >> genericParent [
	"Relation named: #genericParent type: #FASTPyEntity opposite: #genericChildren"

	<ignoreForCoverage>
	<generated>
	<container>
	^ genericParent
]

{ #category : 'accessing' }
FASTPyEntity >> genericParent: anObject [

	<ignoreForCoverage>
	<generated>
	genericParent := anObject
]

{ #category : 'testing' }
FASTPyEntity >> hasImmediateSource [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'accessing' }
FASTPyEntity >> internalAccess [
	"If I am a variable, return a potential internal access done on me.
	It can be of two kinds:
		- subscript `x[3]`
		- attribute `x.y`
		
	I am mostly used after a local resolution to find all internal accesses to a variable. Check #internalAccesses"

	^ nil
]

{ #category : 'testing' }
FASTPyEntity >> isBinaryExpression [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isBooleanLiteral [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isBreakStatement [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isClassDefinition [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isContinueStatement [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isExpression [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isIdentifier [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isInstanceVariableAccess [

	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isInvocation [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isList [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isLiteral [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isNumericalLiteral [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isReturnStatement [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isStatement [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isStatementBlock [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isStringLiteral [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isSubscript [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isTuple [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'testing' }
FASTPyEntity >> isVariableEntity [

	<ignoreForCoverage>
	<generated>
	^ false
]

{ #category : 'accessing' }
FASTPyEntity >> shadowedBy [

	<FMProperty: #shadowedBy type: #FASTPyEntity opposite: #shadowing>
	<FMComment:
	'Return the entity shadowing me, if it exists. Else, return nil. An entity is shadowed went a named entity of a different kind is defined after me with the same name. Be careful, this works only if the local resolution was done and it works only on the local declaration.'>
	^ self attributeAt: #shadowedBy ifAbsent: [ nil ]
]

{ #category : 'accessing' }
FASTPyEntity >> shadowedBy: aFASTEntity [

	| otherSide |
	otherSide := self shadowedBy.

	otherSide == aFASTEntity ifTrue: [ ^ aFASTEntity ].

	aFASTEntity
		ifNil: [
				self attributeAt: #shadowedBy put: aFASTEntity.
				otherSide shadowing: nil ]
		ifNotNil: [
				self attributeAt: #shadowedBy put: aFASTEntity.
				aFASTEntity shadowing: self ]
]

{ #category : 'accessing' }
FASTPyEntity >> shadowing [

	<FMProperty: #shadowing type: #FASTPyEntity opposite: #shadowedBy>
	<FMComment:
	'Return the entity I possibly shadow. Else, return nil. An entity is shadowed went a named entity of a different kind is defined after me with the same name. Be careful, this works only if the local resolution was done and it works only on the local declaration.'>
	^ self attributeAt: #shadowing ifAbsent: [ nil ]
]

{ #category : 'accessing' }
FASTPyEntity >> shadowing: aFASTEntity [

	| otherSide |
	otherSide := self shadowing.

	otherSide == aFASTEntity ifTrue: [ ^ aFASTEntity ].

	aFASTEntity
		ifNil: [
				self attributeAt: #shadowing put: aFASTEntity.
				otherSide shadowedBy: nil ]
		ifNotNil: [
				self attributeAt: #shadowing put: aFASTEntity.
				aFASTEntity shadowedBy: self ]
]

{ #category : 'accessing' }
FASTPyEntity >> variableDeclaration [
	"In case I am a write access to a variable, I return the node categorized as my declaration. Else I return nil.
	Nodes representing potential variable write access should override me.
	
	I am used by the LocalResolver and potentially SSA"

	^ nil
]
