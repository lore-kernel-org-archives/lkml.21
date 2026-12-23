Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031946;
	b=a+sMaWyk2cBpmk5a2ao4DiC4+drODvxgSsnow4QEw6zS5ukBvpyBILCCzp5CUlvFAhW3
	 23oZE0zv638bS1tJ0J9cYnj0aHA2xaJT28TJ9z7X+Ifm5krLXCUPx600YFFJn6fS0ZSmz
	 +/CkZSyGu6hLeBbsSqeC0pgMe1NLAuJvCjvVRwA5SHjdu0VRJmx+8cKpMVaBGYi36kmyP
	 YwoeEWgYwQMxyzOx7VcQUcgIO3SLi5ziyRCwbSI/pu5zHcuMjDQ6PkCEytzBBgqrkiQoc
	 ogTF8HcQriY62Wbbcy6SMW/4oPnSv7OpLztqu41JvPBXrN4Vw0X8iKY10gRDZ6j9hcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031946;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hpvN+hh25kC1zVp6DPhwHzxw/x++vArNC5/u1MxABfU=;
	b=NG2riPekr3Tm8wy3mahZwu3sRgavJoVBFJ4VmwgkE3NhW0EVWjyyB2FMS+nSfwxCYaYf
	 SywPfZy+MV1xOknRUhYxMPQSFjh7pt2YpMeGZWawMmxgPS4AApaaBmH607aP/iGBAqrdS
	 XW2zIk0Mo3MSj/jj2L6/GIFRVX3jfFo5gBos197MpsxCuFQ/oRIveBbQy0vMZ7vrsUqCL
	 Z2h2kx6hWbBXiwunv3dMSHjLvBlBHLJntio1UPqIX4q+fAN3YRXcGPqeJptH5k6FiMAZx
	 srWB8UA3SB/NI/MPtHmVVmGx4IkMqYoK+dGi28RRC+cHXlPhKm+oyhKeXn9dp0j+9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="PaZGncb/";
	arc=none smtp.remote-ip=192.134.164.81
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A141F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A141F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=PaZGncb/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=hpvN+hh25kC1zVp6DPhwHzxw/x++vArNC5/u1MxABfU=;
  b=PaZGncb//Rmqs5RsUYbyej11w9bYPPXab6KtbKCosa1AvaYi6t38TWtL
   Vp1hb9/zUeoQgLb/SjCfuoYrRPst7aMorbaFFexMazGbkqhGSyUeG6myp
   nLAbiwMDkXeSf2HYXOUovyRYz72609VKVOBSwvwZUdlGr3Z0D4nO98aro
   U=;
X-CSE-ConnectionGUID: 4RHP0TMfTrGbCvK6xG5zCQ==
X-CSE-MsgGUID: rWnTlhB5SKq7gkZvCc9KiQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311753689"
Received: from nr-lil-536.grid5000.fr (HELO gros-76.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:18:52 +0100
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
Subject: [PATCH v2 1/4] sched/cputime: Clear pending vtime at fork
Date: Wed, 23 Dec 2026 14:18:28 +0100
Message-Id: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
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
task_struct->vtime. A forked child inherits the parent's pending vtime,
which can then be accounted twice.

Clear the pending vtime of the new task in copy_process().

This bug was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- Split the fork and exit fixes into separate patches (Frederic)
---
 kernel/fork.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 5efceb8d58a7..ebf5efa58423 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2229,6 +2229,7 @@ __latent_entropy struct task_struct *copy_process(
 	seqcount_init(&p->vtime.seqcount);
 	p->vtime.starttime = 0;
 	p->vtime.state = VTIME_INACTIVE;
+	p->vtime.utime = p->vtime.stime = p->vtime.gtime = 0;
 #endif
 
 #ifdef CONFIG_IO_URING
-- 
2.34.1

