Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031947;
	b=vBGfDdTIi2ycj08SV9aslX2eqiubOZ4TDVtSkZiAwYHs/6C2i60UuhVOD02BPDF3knXX
	 UTozQ5yd/o7vZRISXXxYESpZZEnxpp6TUpeXbCSLaZOIV7XJKpD/cV5A/VRzFtbK393Et
	 KZIRt3nmRIWzp01caosvI7DstFFJgJnBYpYTQCODZwo9gMwLFKNDK/bQlZ+gssKII3yIQ
	 pOkZTFjBfrBBkK936oanCB747M8Zq4hI7ufI4MxgKZuTqfZGwxUJpGpyw+0hUPNGA/xd3
	 gw6V5KIztn6D8W6HY44HMKZoWTsniiA+r3kg5ONpCjwuOvONuo/8ZQwg6ScCvVkKEoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031947;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tqlbCcgY4OU0kaWQ+Uzm6DEfjI73eCq45c6PA2OSKbw=;
	b=sWiLeN/VGqje7eeA+2Z8opGT8yU9uUCikaiWKwhFBCHuCvvPutWEb4jBTpQ8Y9V56rsH
	 teZxD5z/xxUQdLrACtdCjvlI32C2YH3xYEKRbGxNDc/FqrALEdxdDGHIYGg7fTwSRl9pJ
	 wnZP7VI3Klsg9zFu3lhZSnT68N9iwppNYM/0UAGjK1honuvxJ1EFiXwQtJ+zOZ4ShIwqM
	 TgHDuJS9SCFA2rh08x3dALoReJcmChlMBSMmv2Qy7rP7g4ESTjOPGTJY/gMOMtRSktPnI
	 Nu8phzGoizWbOKaHPtNZHkS5SgppZCOgixOupfX7VwGX263wDvDYKK/C0U2AHr99bEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=YR6lsCtU;
	arc=none smtp.remote-ip=192.134.164.81
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1A8606A684
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1A8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=YR6lsCtU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=tqlbCcgY4OU0kaWQ+Uzm6DEfjI73eCq45c6PA2OSKbw=;
  b=YR6lsCtU9JzNvOclv5thoedeBiFIKCw4Zzg5uIv9KWjHVgfYRz/rjppb
   22zlDCTkXb4SsARS4NdHOYY2vVeHb0qzgnq8Isrn3cj8kvwCG1+Fd/hos
   JmmX4IjvXOc8vDsGXAlvagfySCrpPGdSYiM4mrwk5Dldixg6Z8JAXi8ci
   8=;
X-CSE-ConnectionGUID: 3YrPHmivS2qNEjxgIIXALg==
X-CSE-MsgGUID: jfnzCVp4QRuskmCNliZBXw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311753714"
Received: from nr-lil-536.grid5000.fr (HELO gros-76.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:19:05 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Frederic Weisbecker <frederic@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2 2/4] sched/cputime: Flush pending vtime when TASK_DEAD
Date: Wed, 23 Dec 2026 14:18:30 +0100
Message-Id: <20261223131830.478701-2-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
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

With generic vtime, CPU time below TICK_NSEC stays pending in
task_struct->vtime when a task is switched out. If the task exits, the
time is lost.

Flush pending user, system, and guest vtime when the task is dead.

This bug was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
Suggested-by: Frederic Weisbecker <frederic@kernel.org>
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- Split the fork and exit fixes into separate patches (Frederic)
- Flush pending vtime only when prev is TASK_DEAD (Frederic)
---
 kernel/sched/cputime.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..822c55a5e4a0 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1001,6 +1001,23 @@ void vtime_task_switch_generic(struct task_struct *prev)
 		__vtime_account_idle(vtime);
 	else
 		__vtime_account_kernel(prev, vtime);
+
+	if (unlikely(READ_ONCE(prev->__state) == TASK_DEAD)) {
+		if (vtime->utime) {
+			account_user_time(prev, vtime->utime);
+			vtime->utime = 0;
+		}
+		if (vtime->stime) {
+			account_system_index_time(prev, vtime->stime,
+						  CPUTIME_SYSTEM);
+			vtime->stime = 0;
+		}
+		if (vtime->gtime) {
+			account_guest_time(prev, vtime->gtime);
+			vtime->gtime = 0;
+		}
+	}
+
 	vtime->state = VTIME_INACTIVE;
 	vtime->cpu = -1;
 	write_seqcount_end(&vtime->seqcount);
-- 
2.34.1

