Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997384;
	b=zEMiHKOOXdILWugfeJNztdeESjEk9VcVx19ftoJk1bDbhAvQ+ieM5lUEEXsn6J9hjY8V
	 LpsIRFUWXP27BQ4owHztltfjZWK355AJSLto+V6D4x+43kcIfyexfyTO2G/ZFFQz7cXPv
	 4GEVVdSiKWFwGTHH2IAKXlpAysBVIp2T6Z6D7780EjVQf//f56w6TkUzi+q4RR+l1zxwY
	 8BZtSCG0cLz5M+z8tL9ccJRg1Cpe6lvvgObDTtwuN6yTEa+2HKWB5pNOxLa5P5bP4HF4j
	 1ToHHMOe47cnlC+d5P+Ol2qyzspmEZRfCVlWisKJOgOFQqDfuqBIC6qMP/GMKR0piYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
	b=JH65qA8gp1JHeVzsvuZhdUIlo1FinB2oACCGtE1Y96GzGu9FModopxcEIMm5ee+O6c99
	 2HwKvsdQkU4+YELtcZZCn4WgrcSM1BF3r1w6oetWLt5QkiDH5fjVBLnzJAyU+Mie2WmqN
	 RrgHSRdKfhAI+dYgyMuK3+akrYU8I04ouHbvQyjnbyKE5aoYMGajYnmEHkYs+0OgbOTCW
	 MPw+2NNvrm4oXIbIrJrTC1lW8UHbFMl2A7C7fP+dpx7fqSo2/aQWiuly2z7NYi+GoEunr
	 Z/dVVpT/SxPnuzt6XA7SfHgRzdvlspEXr6nueaHGhgA99JMFTH4Pz5Ia5Fht2bm9JTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bEQ1/g9Y";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71D2606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEQ1/g9Y
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso3640675ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997383; x=1797602183; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
        b=bEQ1/g9Y+6SMPsA4sDkxOLycmu9F4cGUiJMFyjMC50uRNfUm2ys3FjfL387SE7VUiI
         xDUuJRV0AHVyVmy8hIEzpXXrqRgC8Tcs7h4kaTaxk7v+D0dvW+2duCEUOLDlm+D39sh2
         bugAUp8u/3cKQ9mv/NKpavUxUS8EGKbe5mWqx83WgjxtILWUzhW3u4oyc67O1SHM5Ocb
         diKIAN+UpT1FlcDbJUnWVdZeG7ien2oNE5kfA0e04unIbTwNUqMjGHuCHWT3JnL/kAbc
         Q7YOEe6AxU9sKd7Z7b6lqI9reqQChZAE5UmE0N9fRLuG/jPntRr4EKgDgWXVjBf6ZrqH
         THJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997383; x=1797602183;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
        b=lj5sNjzTNaagBMnNaqLT5f9LW7cMZecDu68EUjOvZDtP1O+Gk2BuB/zNPuSOvnyAcl
         7sZQHX0T3SAboDgwtndhE7E1I8CoO+BHEF9Tl296uOaeVB4E+oDxnbZg1bgAYHwv0O4e
         I9ayYdL6EZ63/Y7mz9hI8XeLvQ4Z8N8Jjzw9G84sRYgzfWXoHoYk8faLJTult+Dwf8JA
         cpc9J8sGyAkRiXwoSMYiUAKOFV65L+v9O/EXb4/nl2mOkxYkWgBea9dT+v5WpN8UbRYA
         KX/P3oUGcUDXZf3seebcS0Po3MnNv9jnRaGMn7lFZ261pK1py8T3ZoKQWdIFFP6JkDHL
         gF+Q==
X-Forwarded-Encrypted: i=1; AL+hErE/HichPYXlx75g1VbWXs16O5d4W0AOjM5NjpttTvFhXl6bA1QqEOiyR1GNp0HMbEU2K25r4WVJ4SXpH54=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcCLD/Z7SVJHzWYhiakZ1K1mfY/8eLP791Tylp3R7D9Zo0klVF
	N31uOLMNvdh051jKUpNHA7lZkVO3ckA14xk8eC65yAgHpr3iDVjeJu8E
X-Gm-Gg: AZFdTZfZ/cCvoJHsNgirZ8yvMQEBAS/DLfp29NtH5wsRP3UjJ5Zk3TML6qkcdFeAGqr
	to5+AUh6mcIhp+/Wz7g67Sd1n6qmyAWeJUWtj+AcrN4RFe9wj3r2W2J2/pVocxk4vv2OZ/F/IqS
	EVL/nVPpbo/EIU01gNuvnTHnSa/0qvpkxm7fDI5yVrmyzkwrK4Qjc8eJG3ZeE3F+Cka8AOKdVBE
	Y85GiRo6+NW/vnbIag1I/xqck3tV/NMwKKWXlqKo5J6TUNpLLeAAtg0YAnkMlA6V9OKI5qjHeXR
	G5OcGx1F35awkWykGQyfJ/DUPqMqx3UxEK38dRoOkxz2m1uJg72TNFw3Zmm+QY7u9v0n/9ZcQIY
	GVs13HgwgXx6h/W4uMpBYmuNegBzXgyyZRlkndFUJrqHFKaHKyDzA+7hYQuL3kgAArxZK9PPhQs
	+ty/rbPoT61VslRiQUBVJfKRDrHasR0nFZ+FLZmnQXYVD5DbfMOxESA2X7y8L40cDmpfwTUcyJP
	swTtrAHsDVou+FheQil0iiTjbSokKjv0wMj2iQvFHySe13mvxeok8Z2fauJBfu4CNOWqO/RR1lJ
	x+pxYOYZ4cMJNA89iHV4lr0T5LBmPhHoNznyblRCY0uzeHX2710S8MwjLL18QrvVKNbjmiSPy9A
	XSxHS17mZqgiuZYR4Q6zcPVptkDUgnNLG7vd8jfoA1wZ7CK5eDQMzj22OJ/n3Og==
X-Received: by 2002:a17:90b:35c7:b0:3b0:b35e:b373 with SMTP id 98e67ed59e1d1-3b8ba1c56bcmr2258673a91.4.1796997382962;
        Fri, 11 Dec 2026 05:56:22 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm3929780a91.5.2026.12.11.05.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:22 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 12 Dec 2026 00:49:44 +1100
Subject: [PATCH v2] mm: multi-gen LRU: migrate every mm owner on memcg
 attach
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-mglru-memcg-attach-fix-20261112-v2-1-7e96cdd85f8a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NwQrCMBBEf6Xs2YUmFFv9FfGw2axNxERJ0iKU/
 ruJgsc3M7zZIEvykuHcbZBk9dk/YwV96IAdxVnQ28qge31USmkM8yMtGCTwjFQKscObf+O/Hy0
 PJzsNYz8xVMsrSe2/D5frj/Ni7sKladvCUBY0iSK7FgXKRRLs+wdn6QArnAAAAA==
X-Change-ID: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brian Geffon <bgeffon@google.com>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Xueyuan Chen <xueyuan.chen21@gmail.com>, 
 Ridong Chen <ridong.chen@linux.dev>, Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 llvm@lists.linux.dev, Ridong Chen <chenridong@xiaomi.com>, david@kernel.org, 
 rppt@kernel.org, vbabka@kernel.org
X-Mailer: b4 0.16.0

When a task moves to another memcg, MGLRU should move the mm it owns to
the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
first thread-group leader in the taskset, though.  A taskset can have
several processes, e.g., when +memory is enabled on a parent, or no
leader at all if the leader has exited.  An mm missed this way stays on
the old list, so the new memcg's aging doesn't walk it, and it keeps the
old memcg alive after its memory controller is disabled.

Walk the whole taskset and migrate each mm on finding its owner.  As
Xueyuan suggested, cache the thread group of the last owner found so
that later tasks in that group can skip task_lock().  Compile the walk
only when MGLRU supports page table walks, since lru_gen_migrate_mm()
is empty otherwise.

Remove cgroup_taskset_for_each_leader(), which now has no callers.

In an x86_64 QEMU/KVM microbenchmark, moving a 256-thread process via
cgroup.procs took 27.36 us, up from 25.41 us on the unpatched kernel
(7.7%).  For a single thread the increase was about 52 ns (2.8%).

Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Suggested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Tests passed on x86_64 QEMU/KVM.

Changes in v2:
- Cache the thread group after finding the mm owner, as suggested by
  Xueyuan Chen. This reduced the 256-thread cgroup.procs write latency
  from 32.44 us in v1 to 27.36 us in the same run (15.7%).
- Drop the unused cgroup_taskset_for_each_leader() macro and its
  .clang-format entry, as suggested by Ridong Chen.

v1:
https://lore.kernel.org/linux-mm/20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com/
---
 .clang-format          |  1 -
 include/linux/cgroup.h | 17 -----------------
 mm/memcontrol.c        | 25 +++++++++++++------------
 3 files changed, 13 insertions(+), 30 deletions(-)

diff --git a/.clang-format b/.clang-format
index 395292ab2ac6..f468d47affe5 100644
--- a/.clang-format
+++ b/.clang-format
@@ -123,7 +123,6 @@ ForEachMacros:
   - 'btree_for_each_safel'
   - 'card_for_each_dev'
   - 'cgroup_taskset_for_each'
-  - 'cgroup_taskset_for_each_leader'
   - 'cpu_aggr_map__for_each_idx'
   - 'cpufreq_for_each_efficient_entry_idx'
   - 'cpufreq_for_each_entry'
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 2afb4cb2bb4f..a847ccf49422 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -364,23 +364,6 @@ void css_task_iter_end(struct css_task_iter *it);
 	     (task);							\
 	     (task) = cgroup_taskset_next((tset), &(dst_css)))
 
-/**
- * cgroup_taskset_for_each_leader - iterate group leaders in a cgroup_taskset
- * @leader: the loop cursor
- * @dst_css: the destination css
- * @tset: taskset to iterate
- *
- * Iterate threadgroup leaders of @tset.  For single-task migrations, @tset
- * may not contain any.
- */
-#define cgroup_taskset_for_each_leader(leader, dst_css, tset)		\
-	for ((leader) = cgroup_taskset_first((tset), &(dst_css));	\
-	     (leader);							\
-	     (leader) = cgroup_taskset_next((tset), &(dst_css)))	\
-		if ((leader) != (leader)->group_leader)			\
-			;						\
-		else
-
 /*
  * Inline functions.
  */
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 84f4a8fd4d16..6879dffa783a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4762,27 +4762,28 @@ static void mem_cgroup_exit(struct task_struct *task)
 	task->objcg = NULL;
 }
 
-#ifdef CONFIG_LRU_GEN
+#ifdef CONFIG_LRU_GEN_WALKS_MMU
 static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
 {
 	struct task_struct *task;
 	struct cgroup_subsys_state *css;
+	struct signal_struct *last_signal = NULL;
 
-	/* find the first leader if there is any */
-	cgroup_taskset_for_each_leader(task, css, tset)
-		break;
-
-	if (!task)
-		return;
+	cgroup_taskset_for_each(task, css, tset) {
+		if (task->signal == last_signal)
+			continue;
 
-	task_lock(task);
-	if (task->mm && READ_ONCE(task->mm->owner) == task)
-		lru_gen_migrate_mm(task->mm);
-	task_unlock(task);
+		task_lock(task);
+		if (task->mm && READ_ONCE(task->mm->owner) == task) {
+			lru_gen_migrate_mm(task->mm);
+			last_signal = task->signal;
+		}
+		task_unlock(task);
+	}
 }
 #else
 static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
-#endif /* CONFIG_LRU_GEN */
+#endif /* CONFIG_LRU_GEN_WALKS_MMU */
 
 static void mem_cgroup_kmem_attach(struct cgroup_taskset *tset)
 {

---
base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
change-id: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c

Best regards,
--  
Aveline Noir <jm5905938@gmail.com>

