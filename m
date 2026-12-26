Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262673;
	b=HGJtp3m5/tSTpVeuRoLrsz01tkPRMZnRQNWs+IU00A0+nuuxHUedjQf3aEmasVS3kmsv
	 JonU8uhd6ebFa53b/7mL8hCFZfnUIE7ei6jxp5hxi2DQSh9bYcD+s+RITrZ5BZOEt6HI9
	 widAbpV1UPeRr4TkDFnYx3AiuJhjmAIXdXb8MxvZZ+RyfoJVx0kApcePKVF13KShmJ1Nm
	 mLzDQQCAZ1ERpb7bepA1LrrCnyKhFRJT5N5vspl/FCAukpU6sicc8xSZ9YRbLSOqeGCrL
	 5vuMJCQ6tSlp2icwC/9/pfXfWNmqrLBL1N1GdziiwydE4NiJ628K55yxjsAE8nsNj9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
	b=VYiH5g4PFmw2+LrL+gGnd9glN1uEIRGNET+jK06eJZTW0k/FY4UTVBZjy1cdkyF2eQMQ
	 7C9yZNZOXfXx+GBUXpOnfQJkTyvyHJRZ5xmFXfDwdPadL7N85j6iOdzNIbNU5GwGI8tZa
	 LVGQsatwv14IgkeR9oNig576pLLVQ3fQqh2FiNDd50zArG89rG3qoOd/0F+akFYb/aT/5
	 ZlsS2He+NieP7gbOe0ioQSlY7ROW7p/9FrBGDKarcL97Pc9v1LU0YrpPoJTB3bNEycItv
	 WKbRiqVBESPpnQaxcDqXag6yZyRKahPe/SbTQMASHSaPesZNe0iefwu9Ljsd9UJkk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGzkTo+9;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65786606A333
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65786606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGzkTo+9
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f76bb5e893so30265475ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262673; x=1798867473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
        b=qGzkTo+9I6+JH126kMMicXt2xll2u60Hn3E6wRHlzdERz47CHnF+UGluH+NXwnA2pt
         jkFRSJkEsKYPVLlPMk9nihHwytkkPiP5PUSdARouahqx1kaMFp2W7WF79p0yS0/lwULM
         x82Ir9UX1gaqGQ58RU4E382NdMQGAWiY1Dq8Ps9w5KVhYaSumRlmLzpIJOi+5J+fMQAx
         aVCuN3PWFHlq9L885a3jVNqg9OBRxUZHKW+nkrNh+MR77rZLcBwHByCKM/1p87tlMYa8
         nZa4MHCqa8vyysnc4WNO/wfqNJRRR1K5M7rrfQsQJrGl4Uu+vVHPMfEuvWiRb6MKrToT
         HsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262673; x=1798867473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
        b=JMoFckURQV05EARHscsi9br+JLGbUo5dCtEMia+BR+MV7J0niDcD4hXsBaQKdpNO7Y
         R79QG7XA9WIcsgzHxuNpMFJBxSBGktJLFAcbl/lR2PHXJ1G1KIDtBFbLualO/4rA4e7Q
         3JE8JqV4e7IM3qwiHtxwrQQXiOJXOgWbxAkhSL6a3GPUuFpyL91XLhK0KuNvqnaDL2hI
         ugviScY1KU79XXlAveFxuL/G1rUwEbANiW7dhErF8Qf8+MQb4lPRbkorw92nmFLb/wOp
         RY4a/HR+3xGJR26E6YxPbElKCgPvjboIQOTV2zWVju3W4BPvcK+H1uScdln+0PLNlOmc
         jcNQ==
X-Forwarded-Encrypted: i=1; AL+hErECOMhlC52445UxSVcuUEdGEv9PZVXZ0cZxQpVmK49LuzGi06RBuAKCCAhMNbOe4Ak1J11EZUH0B+ZRcgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH2DDxeTu9EWeObBDVqt9S/fMYGWOu5Czd4dRnxW92DSYgYlDt
	3oWrfIsIzW+JumqCMgDmUI5Av96Rkur0i4omBqphhUAXKSUp8afL80ch
X-Gm-Gg: AZFdTZc+kGRRf6q9Sh+TQ02jUrIzwA9T2K94zdv/KzjpkXoL7T3Sa8Awrej18NK+hCN
	WrPLssOZLSivMaGeNBtcBmdgj5iIWHKEwv6BzCe5y5IS0DcIC9OcC9X39Q8B4xaLyq+5rEBS6YX
	RoLr7Q9X7jZkmZ0VojQOvAPcN/8bef0jDYJplcGtZLLePRe8OGSqMpQZCegq3g99K21JDTkxiFU
	bdFVkIS3K/mqCKdkUqlTP+OMdjQ2Yk3FD2Hut3Kdo/+mWC8rG3ud637q/8QuEJiKOy9LARhA7a1
	zmcSTL0s469a54ekpNNCYRxTfkmZKDfzbBuIr11TUElpKLQmx0UyTPWeFBrhPgGDD+aduQxjqvi
	vySGRvyqX1UPbN8TtxjaYx2ZX93jo4viJIfHBMkdtkrcd2kg834sfgb1V2t2N7joYhCzgMkXSOf
	GZ+Hlo2r5JgufnbN0gYWu48uRWbH7DJTS6lWCq09p5khv9oaq1xbo3WlQOvLqJIel0XPQBFNCUA
	7xFQfQSKap6e8bcHlr9xDZZ8jT/YKGWh9Pzu5xGKAyACUQyNzU3v7Nk47maI2NOpSuiIVnmSFDG
	Vs2ae/wMykJ1r/BJS2LP1QFAGQ79IhWyWeojcYFySKkLk/KBgudRTzpX/sR23PfPWkyQPA7FtdS
	UZq+yDuBylZ7dYhF0bYlcq1C4Jqx75rU9DQ==
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr10641593a91.37.1798262672779;
        Fri, 25 Dec 2026 21:24:32 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm30627990a91.1.2026.12.25.21.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:32 -0800 (PST)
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
Subject: [PATCH 4/6] locking/semaphore: Use a clist for the waiters
Date: Sat, 26 Dec 2026 13:24:14 +0800
Message-Id: <20261226052416.87131-5-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261226052416.87131-1-jiangshanlai@gmail.com>
References: <20261226052416.87131-1-jiangshanlai@gmail.com>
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

struct semaphore points to its first waiter, and the waiters are linked
into a circular list without a head. down() and up() open code the
handling of that list.

This is the layout of a compact list (clist). Replace the first_waiter
pointer with a struct clist_head and use the clist functions instead of
the open coded list handling. The list head gets back the name wait_list
which it had before commit b9bdd4b68404 ("locking/semaphore: Remove the
list_head from struct semaphore"). The size of struct semaphore does not
change.

clist_del() poisons the list pointers of every waiter it removes, while
the open coded version left the last waiter linked to itself. Nothing
uses the list pointers of a waiter after it has been removed.

No functional change intended.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 drivers/acpi/osl.c         |  2 +-
 include/linux/semaphore.h  |  6 +++---
 kernel/locking/semaphore.c | 39 ++++++++++----------------------------
 3 files changed, 14 insertions(+), 33 deletions(-)

diff --git a/drivers/acpi/osl.c b/drivers/acpi/osl.c
index 5b7aefb48eeb0..0ee5f222fe862 100644
--- a/drivers/acpi/osl.c
+++ b/drivers/acpi/osl.c
@@ -1263,7 +1263,7 @@ acpi_status acpi_os_delete_semaphore(acpi_handle handle)
 
 	ACPI_DEBUG_PRINT((ACPI_DB_MUTEX, "Deleting semaphore[%p].\n", handle));
 
-	BUG_ON(sem->first_waiter);
+	BUG_ON(!clist_empty(&sem->wait_list));
 	kfree(sem);
 	sem = NULL;
 
diff --git a/include/linux/semaphore.h b/include/linux/semaphore.h
index a4c8651ef0217..012b1839a7512 100644
--- a/include/linux/semaphore.h
+++ b/include/linux/semaphore.h
@@ -8,14 +8,14 @@
 #ifndef __LINUX_SEMAPHORE_H
 #define __LINUX_SEMAPHORE_H
 
-#include <linux/list.h>
+#include <linux/clist.h>
 #include <linux/spinlock.h>
 
 /* Please don't access any members of this structure directly */
 struct semaphore {
 	raw_spinlock_t		lock;
 	unsigned int		count;
-	struct semaphore_waiter *first_waiter;
+	struct clist_head	wait_list;
 
 #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
 	unsigned long		last_holder;
@@ -33,7 +33,7 @@ struct semaphore {
 {									\
 	.lock		= __RAW_SPIN_LOCK_UNLOCKED((name).lock),	\
 	.count		= n,						\
-	.first_waiter	= NULL						\
+	.wait_list	= CLIST_HEAD_INIT				\
 	__LAST_HOLDER_SEMAPHORE_INITIALIZER				\
 }
 
diff --git a/kernel/locking/semaphore.c b/kernel/locking/semaphore.c
index 233730c259330..43bf319122f69 100644
--- a/kernel/locking/semaphore.c
+++ b/kernel/locking/semaphore.c
@@ -226,7 +226,7 @@ void __sched up(struct semaphore *sem)
 
 	hung_task_sem_clear_if_holder(sem);
 
-	if (likely(!sem->first_waiter))
+	if (likely(clist_empty(&sem->wait_list)))
 		sem->count++;
 	else
 		__up(sem, &wake_q);
@@ -248,21 +248,6 @@ struct semaphore_waiter {
 	bool up;
 };
 
-static inline
-void sem_del_waiter(struct semaphore *sem, struct semaphore_waiter *waiter)
-{
-	if (list_empty(&waiter->list)) {
-		sem->first_waiter = NULL;
-		return;
-	}
-
-	if (sem->first_waiter == waiter) {
-		sem->first_waiter = list_first_entry(&waiter->list,
-						     struct semaphore_waiter, list);
-	}
-	list_del(&waiter->list);
-}
-
 /*
  * Because this function is inlined, the 'state' parameter will be
  * constant, and thus optimised away by the compiler.  Likewise the
@@ -271,15 +256,9 @@ void sem_del_waiter(struct semaphore *sem, struct semaphore_waiter *waiter)
 static inline int __sched ___down_common(struct semaphore *sem, long state,
 								long timeout)
 {
-	struct semaphore_waiter waiter, *first;
-
-	first = sem->first_waiter;
-	if (first) {
-		list_add_tail(&waiter.list, &first->list);
-	} else {
-		INIT_LIST_HEAD(&waiter.list);
-		sem->first_waiter = &waiter;
-	}
+	struct semaphore_waiter waiter;
+
+	clist_add_tail(&waiter.list, &sem->wait_list);
 	waiter.task = current;
 	waiter.up = false;
 
@@ -299,11 +278,11 @@ static inline int __sched ___down_common(struct semaphore *sem, long state,
 	}
 
  timed_out:
-	sem_del_waiter(sem, &waiter);
+	clist_del(&waiter.list, &sem->wait_list);
 	return -ETIME;
 
  interrupted:
-	sem_del_waiter(sem, &waiter);
+	clist_del(&waiter.list, &sem->wait_list);
 	return -EINTR;
 }
 
@@ -346,9 +325,11 @@ static noinline int __sched __down_timeout(struct semaphore *sem, long timeout)
 static noinline void __sched __up(struct semaphore *sem,
 				  struct wake_q_head *wake_q)
 {
-	struct semaphore_waiter *waiter = sem->first_waiter;
+	struct semaphore_waiter *waiter;
 
-	sem_del_waiter(sem, waiter);
+	waiter = clist_first_entry(&sem->wait_list, struct semaphore_waiter,
+				   list);
+	clist_del(&waiter->list, &sem->wait_list);
 	waiter->up = true;
 	wake_q_add(wake_q, waiter->task);
 }
-- 
2.39.5 (Apple Git-154)

