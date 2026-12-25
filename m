Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212145;
	b=Y9k5xym0iEsuCydjukUNiBGvi6mYExv/ixnRj3sgy0vMIJ1Tp/2Bu7m2+8+a00TkDEOQ
	 jSvAON4/uSkDtz2D0Ji4/hzGLypT6rzCDuJkLFBSz0dtzAKl2nuT+S7tsjL7HIcgvTzEM
	 DwnIhf12LVkqouvezo5GGTZ0cjbB0+l6x74zYOdBfEtMWLAIargYrAtM+msNCVhvYkqgJ
	 uoSMjJjqv5R5fD+lFuRkreOmqjHK/80DQrDxfjHxJEAj4c0duAouZKNiaL4Oegv9Hrgp3
	 T3bnHg3+OOnK4wJs83mwkhjD0+Sx5aDk8t9DXB7QoFvuXXSwgmIO+c13YA6oU8Pkv0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mrxbKNceRpjUKPxUHE5ah99LRwV9oltfs9PlUYUCvsQ=;
	b=5oTi1cehoCtqwpY8WBbzBss7nLSOACSar3nfBYeyN2H7ncI67zfpL4Mmc6bKhfblOtLp
	 ei4ZET02+YQTOie8HQ9i6LVmNoLSfbBW/9xxCYTYm+dPFgBEfs4XK3I/m8I/Kkyh16wWX
	 jk/LhmI34GF7pYZRvsQkLjTDALGbvRDxg/coB+YMHq1zh4i9fxRRFMtwG+AgpsyTd2EOg
	 eSY59ip1JsoTUfHX0ATlUAI7nyXIQkcg84vfR3EyRDJjkTD6mNfCUZ71cqa9jCYx9buwq
	 bG4NhXquInPH47xVQLbmYgLZyPJFXdag5qcbGpMFVlb/7Swq9VoZoL+1xBvMCTVfxtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dq0CRKWI;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80BD606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dq0CRKWI
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2761c69fbso6757497c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212144; x=1798816944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mrxbKNceRpjUKPxUHE5ah99LRwV9oltfs9PlUYUCvsQ=;
        b=dq0CRKWIib7tyLqrpw0XlbZhahbLxwLucHoEH0+eEq/4UjPdA14W7TrzH4qJPbhzLs
         KPzlCdDyrOdnj9WuPxPe2W7D57xTSRyLnt6NkKJg0Q+nGN3WUgcE/jwyyIXMwY6ALR/e
         n1poZOT5W19FMx689x/tFsxpmDrmmVU25XrVSxCIGscZ8s5AsU/Ysq5i9yc2uT7FzNY8
         W7SKJsix/LdlD5cEJgstMuRYDPxLw9xqc6q7Qbo6lowF9D9cJhAkdwEOjF5Z3rQ2i5Bz
         EpErUkQq6dUvTrcKVZ6PQyiXp/oIfMwFn7hDind69uZIHN8gaxVJofG9rJU27tE18ZlT
         +1zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212144; x=1798816944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mrxbKNceRpjUKPxUHE5ah99LRwV9oltfs9PlUYUCvsQ=;
        b=iPSqpVC5ddNJT2G+GijN95RmY5KDTVxpMb/diDQJlEXclnco9UxGSbCzCms5AUd36i
         +cKCTA2VzC2H/h19mOHiV2oEVMpoTC6lpzWRpEKQ0qZ7ZAwjOP1hh4G4HETMMMQVXejs
         PBFKpKyBGWXhJbXKjCCQfu0V3DBxRHssOWGF1+O14JnMzr1llBWiD2na8MjOj1ImnMBt
         BisITNg9seG0W3jcpz9/Wdvh52hNiyTAl8D0e59bglbxV6lsyHZBQolGo/UKymHryCIu
         I2kycTw0HLkSh7SfHQZ5yNZ8wc5hnKK1eTwKIxrgezcYui7Tu/525jBNlU2hEXMyQol2
         qANA==
X-Forwarded-Encrypted: i=1; AL+hErE7+WCWoyY3VmPmgUeBMYd55mj6YFC1poi46BF7f45Gsvq/1MKgypqvSrS8+sQVLFBRe8LDIv4IHzCtk+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG81GAPOZBlcRbcmm7ZrwQffBEErjpGhYsszQOO7E3a+aTuVnV2
	TSaz1oC7rdmKY24h3F1vTMKW5zCJJnyrc5XmDNrHbqfdPYE1wXruM9Qc
X-Gm-Gg: AZFdTZeEZSQGL0w6dereKYRpP3xxQ8XTI/WwTgL3kUxwGcdiFIsLbpfBjvICTbWcc0/
	iYHOeanfNcZakZqoAlcYLn2PEJrlR93Qcl7P6hLNGAChNqwtq4eE8ds+GG0bnsXCWllriQgu7s4
	aC+7a02G7sT62sI/oQQF3tEiDoGGtXqTiqzWoOI0gSjaNzyRRX5l4fsPCguhaBQf2Lq45XL5/MK
	T2ailZLUL0X/d/7phYtujvTYpGUux4p6MkbHano/rO/vMy1u7exv3fmL6PNp/pEmbjgPj4uO3Dj
	0e2YW2vrYz2ifGVwpdvb8NZZI18KqQ8yR1ep8jNa2mkbOrhRLeuT5fI0IsUWhmLJ6OkxTxQCkCJ
	AovBvlx71vLXGuwTWglzP5Yb9vpIHF9jNjnvynta8KrM8vlBdh4YeqD0D1uu8N6+4C/Bm1cB10C
	PafawsyxcO6dcCRmkY1lEP+lV5S2xYxFQYMoR6cnf2ouMR54UFp6lyHzyjBC9IIhfJKlfRitYLw
	LnalNudZHKqT8zbKi1FFF5KVgUn51jDccB9XWeCSTF/esinUlzZFzAqyUgbubUfXT8wxniFs3GO
	59ubL9pBO35gV9/3XTZQFDfCWAsmT77K6x98rrZ6ek8q5pQLfByNWDvYJVJBMMoKTr0nHADdCJt
	Mkn7ue7ZKXcffeDTIZAW54iNSA2h2fQaFyg==
X-Received: by 2002:a05:701a:69a1:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1c9b731b8dcmr11614467c88.16.1798212143590;
        Fri, 25 Dec 2026 07:22:23 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm59528761c88.6.2026.12.25.07.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:23 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH v2 0/3] locking/rwbase: Wake the writer without taking wait_lock
Date: Fri, 25 Dec 2026 23:22:15 +0800
Message-Id: <20261225152218.98595-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

When the last reader of an RT rwsem or rwlock leaves,
__rwbase_read_unlock() takes the rtmutex wait_lock only to look up the
writer which waits for the readers to leave.

Patch 1 marks the remaining plain stores to the rtmutex owner field, so
that a lockless reader can dereference the owner.
Patch 2 makes the lookup lockless and wakes the writer directly.
Patch 3 removes rt_mutex_wake_q_add_task(), which patch 2 leaves
without a user outside of rtmutex.c.

Changes since v1, addressing the review comments in the v1 thread:
 - New patch 1: use WRITE_ONCE() for the plain stores to lock->owner.
 - Patch 2: keep preemption disabled across the lookup and the wakeup
   instead of using rcu_read_lock(), so that a woken up writer does not
   preempt a rwsem reader inside of an RCU read side critical section.
   Drop the changelog paragraph about the plain stores.

v1: https://lore.kernel.org/all/20261224115859.64364-1-jiangshanlai@gmail.com/


Lai Jiangshan (3):
  locking/rtmutex: Use WRITE_ONCE() for the plain stores to lock->owner
  locking/rwbase: Wake the writer without taking wait_lock
  locking/rtmutex: Remove rt_mutex_wake_q_add_task()

 kernel/locking/rtmutex.c     | 31 ++++++++++--------------
 kernel/locking/rtmutex_api.c |  2 +-
 kernel/locking/rwbase_rt.c   | 46 +++++++++++++++++++++++++-----------
 3 files changed, 45 insertions(+), 34 deletions(-)


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.56.1

