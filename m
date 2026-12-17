Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546699;
	b=FckOBb+u00xEFnKQvlOqZFL5Jgo/oT0TonbhIL2+8VSLFM+etbDuaDZrHuQ+BZxjfRO+
	 cInFeE4fvbXtHlBlV2oYB1SbKAwHr9CyIuxfOPCAFnhst5kIQ3DDBZkCqQfcxKYRpOJcP
	 52yjDrCz/D+uwFtTOI1oG1o//zP2DckXUtYPXNXD5NZtby48a39iH61hi3LSI1HLukJd/
	 A0dtXyrxFDcROtIunGoHcyBnO/bun1omFKc2LA+4S0osZJqCdZsvMd8+SX6bnNiLBW59e
	 8sUPghZteu523UQGOlwLt4+KDvY/VxjWOUrh+e51Oxv3zu5g5/2cniQ6WeLnQQiMEUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
	b=eAolBuQC66gBfpdZLBjTAQJqwQhOvwu4Cz/CDcegENgYA7tHlGmfr6aZvCH6uYHh/Ur8
	 ykFc6fJv4RsyXaqxciHP8rHL6mVJefN5anTA3/GAc1ja+ekWtj7hK4jzak09s3a/tlcS5
	 AMXvxW17o+JQ6hcWjyeAi4iBRO/gTBlufHPw5on+fUz7585M95iCFXpDFJou9Iao7stQy
	 HaTUWIfg4nFokOuK7jjVTFh/810A75LeNv1AogHRlKccdzT+D9pmX+KT5swbJFQoRlnEX
	 /1dRPt/h82SAfICp6a6OpNERNC7Mw1bUWzhS5VLxkgWW0FRhzC5A9AvFMsNuSgnTfyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=c6aMwONT;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19ECA606A6A9
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19ECA606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=c6aMwONT
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9243f3dfa76so9333336d6.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546698; x=1798151498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
        b=c6aMwONTiaTIK8b0YpdHnjKh1KTqYNYRm2fgYkjLbYSArMZkcPXFONhbdKEBvzLSG/
         3nlHZ89+iag4v0rsNw11fcUXnjD6oa0A/DJtN6Lwvd9zThds6qnCSY9bYuupdf1MzuCr
         2NstQEcKlky0MBYlARPCBaZ8eCpG3zVJmOns31iOa+Aa0nJOji6Xl4O3sNPod4qRPqvc
         gMrTre+LnM+zJS6m5HJO8u1l83kAxAyy5i9yNSnBgielkIEpYIglnSCwWSCx0tYD0V7j
         uNFuNk3NKFswuwN1kTa53KHfROIawm7AbHrVzja7siidtwCvJ1ddHgewrt6KuwdlQvbD
         DZlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546698; x=1798151498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
        b=HfTxZipOONX7i6C8yQB3h/W49Rwhq+b8xgiHAMo7jisFgs2qpsCw9jPdM7E5Z1giTf
         9UKohXpysAU12B27+z2AItgAza5HfdGplCD9iEturfIPKiv8T7A/U6xCWzFENjEg7/kw
         UV22AeqPiA5F/bHAfeHZdZUdlBmUh6fSu42h3/BJEh76ui/9+4vA4sLKdwGit485mI6O
         wvD1oODJMiIVqLauxdHhTvwXTeZmol9QDiiKj56uwHuORMsfEpzo3Qwxi1waQNsGyQ8t
         RPAod6wtrJ7yKUpEcztw+uCc5qeiv+3OciNIzYj41IBoxpYYTnxqBAuLG/LTbQQhgUId
         JbVQ==
X-Forwarded-Encrypted: i=1; AL+hErHSERDGMz2X0m3X0+RNl38HTI96gBx9zCrJthmK+vFweCBj7/AxZT6cYEo56F1dTO+GMYANb1a5/1rDp/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnTrdeaWdzvTztQuhPtqm4WLUUp3v5UrdBd7/3b2fxKO/2AV4j
	QI2yG+jfX05g9T1AvgPW5T1Q+omXyxTn/m76ketIM+zzWOfmP+hPhqMnqG1C6a6UVn4=
X-Gm-Gg: AZFdTZfxzKghs5+U/W68cBmWZHFYfGzFpXTTc/cesdLkbNRZWzk/yebuEM4xNEkF7yM
	/rnFVT9LVqODPwRdAQNG7yhLwhrh+hvMgXSGKjw82GT11r2Ey+nBq/kGGa6A6ZqtWRr2LYYeoyH
	uSAcH8oBTRQPgU1OuI3ijEYB9XMnVceCUd1qwl0mjfSg2D0aoKdpVA/Naa3HML5SrFGQrBa1EGw
	7WNwvp7Yk9G8dsRDQsvCGpxuq256MqHDada4eXH4ebhUb52FwMWc408tv/I7cHzwnnnSkrRhc4h
	5qZ706j/GXCwZ13on83ycrIU/eU5O4+QOwe5f0V/JTfTHg4yA3K2vySJbC9ItvoIYWfUGXsm764
	/CIMvd+lxv6IXh/1k1oYTZQM7S5ICJvCqitKra0uodVOOSPXNNXveExky6AlHB2oWmWAXLJhN1/
	AjC2ZK8KNjeTNvQTgjFEGuosILOVfnx2nRxXuD6mRexNAyORwa61ede74s1A1WsP3M1mbhcFZ+W
	TwUbMAVr7NjQEF7tauk2K+m1BL5L/ckqnB6DhqBfM6lD6sB9uuRbqXJPHr0YvGIz1WZioBnGAp/
	cYomIVVT2ESdDVWMiN5mnT2PKypgVDxdlDTNu5Pn2M63dg/0F5vl0oGOtY5Hl4WA+M+ANf88Oj9
	r2mtvDB1dzgYzxoTNo93vxTDPlKBKJEX0unQ9/kEUN38PU6GP
X-Received: by 2002:a05:6214:19c3:b0:924:2f0c:fc7c with SMTP id 6a1803df08f44-924533acedemr67950746d6.34.1797546698012;
        Thu, 17 Dec 2026 14:31:38 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:37 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:19 -0500
Subject: [PATCH v7 4/9] sched/numa: record VMA scan completion when the
 budget ends with the VMA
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
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-4-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev

task_numa_work() skips updating `prev_scan_seq` when the scan budget
is used up - but if that chunk of work was the last chunk of the VMA
then this skip is incorrect (we completed the scan of the VMA).

vma_is_accessed() forces a scan of a VMA without recent PID activity
once mm->numa_scan_seq exceeds prev_scan_seq + get_nr_threads().

With a stale prev_scan_seq that check keeps passing, so the PID filter
stops skipping the VMA.  This is a bunch of wasted work.

Leave the chunk loop with break, jump to out only when the budget ran
out before vm_end, and check the budget again after the completion
update. The next pass still resumes at vma->vm_end.

Tested a 64MB VMA w/ 64mb scan size that no task hint faults on.
We would expect this VMA to be skipped aggressively because no one
ever faults on it.

Before: scanned 66 times and only skipped as pid_inactive 4 times.
After: scanned 98 times and skipped 96 times.

Fixes: f22cde4371f3 ("sched/numa: Fix the vma scan starving issue")
Cc: stable@vger.kernel.org
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b031361527c1..cd16e2b07a98 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4513,11 +4513,15 @@ static void task_numa_work(struct callback_head *work)
 
 			start = end;
 			if (pages <= 0 || virtpages <= 0)
-				goto out;
+				break;
 
 			cond_resched();
 		} while (end != vma->vm_end);
 
+		/* The scan budget ran out part way through the VMA. */
+		if (end != vma->vm_end)
+			goto out;
+
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
 
@@ -4527,6 +4531,10 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		if (vma_pids_forced)
 			break;
+
+		/* The scan budget ran out on the last chunk of the VMA. */
+		if (pages <= 0 || virtpages <= 0)
+			goto out;
 	}
 
 	/*

-- 
2.56.1

