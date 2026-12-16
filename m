Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429509;
	b=cGgGylkS0vJinJVbaoXWMzXicK4PO5mDBYxJ3gPnlOPznhFaphS3jbrwBdeJI6VC2+hn
	 qCf95GF8+za9JMf2kkWDT/PnflM2jdLH7Q+mJrqyAtcOkYX37vZvgoy+PwXpkTMd+caKr
	 mNNGMChoGqv88a3QWTXJCuhLxPEEz5IVG1vqSTQ+ax+n9ffPscQ9+V/56zamQMMA6+hck
	 6In3iMtlT29wWycreMiil4zmwEJFw7UblTuAow+Ymc3I6PwkxN79tjpY8NTpZGoz+cJVQ
	 EQkVkvhfxjp7WKpvD5NjynrajTkJpBZVmUNkUL41txpt1YL+fIu8K9krxm55m6ca6uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429509;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sJOPbIYzih0U8mbxDbTJ+OSRuu6vBQE43MR4vqn77fE=;
	b=loyzWAn7IdgVo+2G86BPHNNq0FLHFkwaXJo8/aAs9D20Te2wfeYxVDnhdsJmvmLAMi8S
	 o7LpZ7Dya6Idu+hvNagqmxe1AwlibJ+S0tPSvZm11Mz1mJj7nQdHXMRB1T1INBlTfFbJB
	 8OQ3HAB/5gTB/ql+tD1omFLGnab5LojtjwSATP4l5JWd9bxZeX++/Csm0jB12i5nz6VXs
	 BU5g3Zw8TJT+W1rlqansmSXWZQLOx32ROV76bn2T7cAyP5O/GalJgbkJygb/i6Q0M4tZr
	 yX6WzHV+AKNO5hvXtwR3XZFLyUnf5Z90R0hks4NAQkg4WezhfmzBxvWKlHwDcelCeDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XQAz8xRR;
	arc=none smtp.remote-ip=95.215.58.46
Received: from mta1.migadu.com (out-46.mta1.migadu.com [95.215.58.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F890606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F890606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XQAz8xRR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XosGpuaDyu7pu6Uz8EXd3g+GMiUnJEK8V9RYlvXpzmA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797429506; v=1; x=1798034306;
 b=XQAz8xRRCNSWKtUHgHFYU4JKuNNTTaij1jWxHfgQl+Y9eQVEYeEcN83QSky85XLciv/7nhlq
 WZjrSp+xthAJCZymot4CczeqOHrWletPUsS67VzjERH3RygfFE9esQcUPUYi1mehgiI+avrvMOb
 070lbU8/FdLvUZ4pomGW37Xw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id ef1ecc92abab177e;
	Wed, 16 Dec 2026 13:58:26 +0000
X-Mizu-Trace-ID: ef1ecc92abab177e
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: James Buck <jbuck2005.linux@outlook.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	Chen Yu <yu.c.chen@intel.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	"aghav@meta.com" <aghav@meta.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Andrea Righi <arighi@nvidia.com>,
	Christian Loehle <christian.loehle@arm.com>,
	Tim Chen <tim.c.chen@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC system
Date: Wed, 16 Dec 2026 05:58:22 -0800
Message-ID: <20261216135823.1065050-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <CY5P221MB09263ACC71FC8514EDCD0243BD542@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
References: 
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

On Thu, 10 Dec 2026 11:09:14 +0000 James Buck <jbuck2005.linux@outlook.com> wrote:

> On Wed, Dec 09, 2026, Chen Yu wrote:
> > The patch looks OK to me, as the impact of this change is minor and
> > is restricted to !SMT && ASYM CPUs. One minor question is that, on an
> > SMT system, an idle core is a precious resource because adjacent SMT
> > siblings are all idle, and SIS tries its best to find it. While on a
> > !SMT system, an idle CPU might not look so attractive(on large
> > servers), so launching the full scan once an idle CPU is found might
> > cause the full scan to always happen on a 72-CPU system - the more
> > CPUs there are, the higher the chance that has_idle_cores is true.
> > The strategy to skip SIS_UTIL is OK for work-conservative workloads.
> >
> > Previously I thought maybe considering the number of idle CPUs to
> > give it a lower scan limit might be more flexible[1]. But if other
> > workloads work fine with your patch on Grace, I would endorse your
> > proposal
> 
> Hi Usama, Chen Yu,
> 
> Here is an "other workloads" data point from the small end. I tested
> Usama's RFC on my Orange Pi 6 (CIX P1: 12 CPUs in one LLC, no SMT,
> A720 + A520 with asymmetric capacity), so it takes the new path. The
> base is 7.3.8 with Chen Yu's small-LLC patch applied, and the RFC is
> the only difference between the two kernels. I ran them in A-B-A order
> on the same board, with the same firmware, cooling and config, and
> SIS_UTIL left on.
> 
> I found no regression, and also no measurable gain.
> Parallel kernel module relink (make -j6 on all 12 CPUs, schedutil):
>   
> base   20 runs  mean 341.1 s  sd 3.1
> +RFC   20 runs  mean 340.4 s  sd 3.9   (-0.2%, noise)
> base   5 runs   mean 338.2 s  sd 3.3   (repeat, no drift)
> 
> Mixed load (module relink + Vulkan + stress-ng vm + NPU, performance
> governor):
>   
> base   12 runs  mean 399.8 s  sd 1.0
> +RFC   12 runs  mean 399.0 s  sd 1.1   (-0.2%)
> 
> llama.cpp llama-bench on the CPU (Qwen2.5 1.5B Q4_K_M, 8 threads),
> the workload where I first saw the SIS_UTIL regression, range of
> 3 runs in t/s:
>                        
>                pp512         tg128
> base                           121.5-121.6   35.4-35.7
> base  NO_SIS_UTIL    121.0-121.5   35.5-35.6
> +RFC                          121.4-122.1   35.2-35.6
> +RFC  NO_SIS_UTIL    120.7-121.6   35.4-35.7
> 
> All runs passed on both kernels. The +RFC kernel showed no warnings,
> RCU stalls or lockups in 3.5 hours under load.
> 
> On Chen Yu's question about the full scan: the mixed load keeps all
> 12 CPUs busy, with CPUs going idle and waking all the time, which is
> where the hint would most often send a full scan past the SIS_UTIL
> limit. I saw no cost there. But a full scan of 12 CPUs is cheap, so
> this says nothing about how often the full scan would fire on a
> 72-CPU Grace, or what it would cost there. That still needs Usama's
> production numbers.
> 
> So this doesn't confirm the Grace result, but on a small !SMT asym
> system the patch does no harm.
> 
> Tested-by: James Buck jbuck2005.linux@outlook.com

Thanks for testing James!

I will add your tested-by tag in the patch.

> 
> Thanks,
> James
> 
