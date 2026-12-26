Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262661;
	b=yhIXoBwz2TrI/pUvs6S54L2rN7OZL6HYzLvZeeq80lsCflMnWSRRjl53QL3/BksGtnFL
	 KWqoO5GU3mUCKdZTi6pkhNLv/lHEfjx2fpSsbPXIKfW2mx2HHRIYA0wlNZKDweR0IWG0E
	 hJ6D93aMEu1GduG0XrDoii91dveCUJDg0i+5fOJAFg8IvxMNOw0eLvaCJd7I+/NZr7HX7
	 m9adW9KnajeoeFkYUmWy9Y7jvWlEJsEqi0eUsQQNGgJxzTeKJMLxO8etVDQR3/SAAvgDF
	 cede4lbxxldEeu5DL2YalWiA3uIXxgetH5hd5GLs8ucBkWv2GHEbOj8V7gzJTaeH+vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
	b=LEuoF2HLNhcm1ZYGjCGBJp5JKkVks8Fmy2cpEJxTbg04K0sWizV1z6AYOMLDy/1wY5Od
	 X7RkbBryjjfJzxSS7rNC/1dIL/q7u7XAJRy87aV2gLtpdePO8vC6ktEXdumlBgocdST2g
	 vjL8qQln0dNDEN6sO8LWf8WroBKQAzLyg3hW2ER1hZREgWRtVjRq+FMrrADl49Qln+9Xg
	 a4X1+LaiYxgNAKdkuLsQh6fkIcz4lUCK/512lnHu5sm3jMi/Py2mgpcegi6YF4lbia0WI
	 iFYh3mMkEKl4YzI4QoU6lxjRF7y1xqQ6rPi0l8rCT3bBT0OokHOnGoDf08sEhLsDT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ff0mBAGe;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951A8606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ff0mBAGe
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4848939eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262661; x=1798867461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
        b=Ff0mBAGe1PF3WJUc6PozXYj3kDGflBcfQ4JraguSUQ2BKeGj9fVy6nmSsMIpiPhFEg
         uz20XJ3VL1mCKeRqo9AD5GiP1Wn3SYRyhyxOjTuFGsxzYyx3pmCng0NC8Jfkooq7qLyT
         cttmFYKEe7uFuWnRENQr9Nkz3dJa90D5LqtsD5a+z9+uW6kxY3letEEUQPYBj3o4nQG3
         BjbeH6xvs7k1FOEJOPu/qIw2hJIYya7TPwYt6KZsmiKiPspnZZ5u1fnyVGl8mtw1NYg6
         TMWhWlLnFIFOQo5ZVSNVo92G7uicwr6UwbPpX3V/0QDELNxxIbnWwp2lO1C16AU6nXE8
         JSwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262661; x=1798867461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oE9V7eoP2oe6HXwos/YViETjCRvWVmrT+xIqeEHeYng=;
        b=CtLqJU3JZxPCa940y42ulwPW3dO8qW7xDCsuk681grOdxZ3rlGBHms7SjBt8nvKbb1
         WyUhVdKaJ3/im8QlCCU/aODykQB4eiSfN8xiue51DcmC+L+Gd0C+TEa3JRYazDLOQb/2
         EFKIGJOZNCrf7YJBJZLHARqhODW5bbcUM+rUaWYhHWIaMVnY0C6iT+ROxpecz7a4v8LT
         Z8o65SSvFzdgR+PxIzl9f9cBqmWu9aFLC/dAxImVvJ+Vjvazh1sc/bnANX5OFM+AN+vG
         ywOmSkp9dbqXybzQrP/CzgmTkPPxUPui665xcLFCNEi5I9psOup+XrxnVaOscuqqCExw
         ustQ==
X-Forwarded-Encrypted: i=1; AL+hErGxVqPQaCtl2kNkY8tAREShWvc3bP2KUcz/VJq1xSmS1Mn8IaUKoFnRmzDBG5c+xeQN/iS3TlrbJg4la3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjY2IKx33JPr3Y8D3ifKa9AtdlmpKaR3v/7mWfqEOs3H2p2S6D
	aKsUiJlX7p+AqwaTMaWQe0E3tQbK23kKxYUjjK0p95vcKKt0uJHAqpBn
X-Gm-Gg: AZFdTZdEZSjv7DSyDlAjR1piNgJcy+jAPaHorNz+9eBGz2z9sxe5JH8cyfPtLOwn8tR
	fMrwOEk5bzuGE+BKrlaCoUnawwIIxa5wW7GTYa19/Y110rFXJXopHzYOI4EckT34FAlpIHTXhGo
	QFA20nLuJLLIg+8irwuHwJ81qP5Bv8bg2SeStodt8GgYKUsjNLhWv7uFcgei8ZDDvqsmW3mYpbL
	S0MoqMFoANOAB0KHMXSp/AR7+1bT/qEJPgS/vmzEqIQUrLqElWzIzgW4F+Kd62uLzLoEgmDn+sw
	S+XSPj2J/Zh93HKuzCPCRpQDHzyqFR2NYPsATqALeCY3ArUf6Lki7Gz8JzA9Vaokkg3m2ea+Vyh
	Hh9S+0ef/h9MdO/W3S/Bwpmidn0ILgSk58Iov7b/mJ1SHWTGm/MFcr7t89VZWvkWC+xger62LTl
	6Z6fwrMoYRJyxQNgC8kdkUTcrf6U6umoSGoR9pfr1sYTYejORIYoKcF7E3kIdMLu5Pku623E177
	sH2NovaQHyfssOypXWd8pZDkkSByEEWjXF4y08VNSPlqrN334xqKMrCfq7IfhAFodlnNiuTkZmk
	Slj2525gLD77QaRHx6UQkC8yX6XWih6YqK1jpBaOlFlD3JI/GxqRbObeS7Z+uMmwTV7ou91tF9E
	JhwGzRyTiy1BdISAFvsv9IUJeaM9zA+zwAA==
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr21829972eec.5.1798262660688;
        Fri, 25 Dec 2026 21:24:20 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm33305343eec.29.2026.12.25.21.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:20 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 0/6] locking: Use compact lists for lock waiters
Date: Sat, 26 Dec 2026 13:24:10 +0800
Message-Id: <20261226052416.87131-1-jiangshanlai@gmail.com>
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

Mutexes, rwsems and semaphores each keep a pointer to the first waiter.
The waiters form a circular doubly linked list, so the first waiter's
prev pointer gives direct access to the tail. This saves one pointer
per lock while keeping FIFO insertion cheap.

Each lock has its own code to handle an empty queue and advance the
first pointer on removal. Walking the queue in either direction also
requires detecting wraparound. Commit 0adc92b910b3 ("locking/mutex:
Fix ww_mutex wait_list operations") illustrates how easy it is to get
these details wrong.

Share that code in a compact list (clist). Its head contains a single
pointer and each entry still uses struct list_head. The sizes of the
three lock structures stay the same.

Patch 1 adds list_entry_safe() and a KUnit test. Like hlist_entry_safe()
and rb_entry_safe(), it returns NULL for a NULL node pointer. Patches
2 and 3 add clist and its tests. Patches 4 through 6 convert semaphore,
rwsem and mutex. In the mutex slow path, check whether the waiter is
first after reacquiring wait_lock, before deciding whether to request
handoff or spin.

Lai Jiangshan (6):
  list: Add list_entry_safe()
  list: Add compact lists (clist)
  list: test: Add KUnit tests for clists
  locking/semaphore: Use a clist for the waiters
  locking/rwsem: Use a clist for the waiters
  locking/mutex: Use a clist for the waiters

 Documentation/core-api/list.rst |   9 ++
 drivers/acpi/osl.c              |   2 +-
 include/linux/clist.h           | 223 ++++++++++++++++++++++++++
 include/linux/list.h            |  13 ++
 include/linux/mutex.h           |   4 +-
 include/linux/mutex_types.h     |   2 +-
 include/linux/rwsem.h           |   8 +-
 include/linux/semaphore.h       |   6 +-
 include/linux/types.h           |   4 +
 kernel/locking/mutex-debug.c    |   2 +-
 kernel/locking/mutex.c          |  51 +++---
 kernel/locking/rwsem.c          |  85 ++++------
 kernel/locking/semaphore.c      |  39 ++---
 kernel/locking/ww_mutex.h       |  27 +---
 lib/tests/list-test.c           | 266 +++++++++++++++++++++++++++++++-
 15 files changed, 586 insertions(+), 155 deletions(-)
 create mode 100644 include/linux/clist.h

-- 
2.39.5 (Apple Git-154)

