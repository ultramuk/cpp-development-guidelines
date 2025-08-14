# 일관된 의존성 순서를 유지하라

## 정의

import, require 등의 의존성 선언을 일관된 순서와 그룹으로 정리.

## 이유

- 의존성 파악 용이
- 중복 import 방지
- 코드 리뷰 효율성
- 병합 충돌 감소
- 가독성 향상

## 적용

### ✅ 좋은 예

```text
// Consistent import order
// 1. External libraries
import express from 'express'
import lodash from 'lodash'
import moment from 'moment'

// 2. Internal modules (absolute paths)
import { Database } from '@/core/database'
import { Logger } from '@/utils/logger'
import { Config } from '@/config'

// 3. Relative imports
import { UserController } from './controllers/user'
import { AuthMiddleware } from './middleware/auth'
import { validateInput } from './utils'

// 4. Types/Interfaces (if applicable)
import type { Request, Response } from './types'

// Each group alphabetically sorted
```

### ❌ 나쁜 예

```text
// Random import order - hard to scan
import { helper } from '../utils'
import React from 'react'
import './local.css'
import type { User } from '@types'
import axios from 'axios'
import { Button } from './Button'
import '../global.css'
import { api } from '@/api'

// Duplicates and mixed concerns
import React from 'react'
import { useState } from 'react'  // Could be combined
import './styles.css'
import React from 'react'  // Duplicate!
import lodash from 'lodash'
import { Component } from 'react'  // Another react import
```

## 관련 원칙

- [규칙을 정의하라](../clarity/define-rules.md)
- [일관된 용어를 사용하라](../clarity/use-consistent-terms.md)
- [포매팅을 자동화하라](../../machine/automate-formatting.md)
