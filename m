Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902128;
	b=Xgxa90gp/TTI/97y3fn67kBkjO8s/OM0bC85ll/6ZHWw/JyWawJUSCy8HyN3ZC/ZIHQt
	 YGOj0DPszBGdLJpkePrLUDQOSZnuqW1iRw2Bbopwmscqgr2KiF7owFUD8pzFM1ruHin1p
	 1qiyY+gt7FKGM4XNnjGEWbDauIZr2Sn3ogi0pX3ZLr+lqG5nwW1YP7Kkjf3zqsHDQcqtl
	 givWLgaQTSK3pCrSI5qZ8pPoLAE2VbYIE57pWROcZ/A+4Awku9Vk4/sxfLJdWFVMtLi5b
	 MILuGfWIn6OI0R8SV/BFt0304fjtMrRprOgmC+6eqX4HbPJIDa6+lcxCJqnFfJ99x6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902128;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GnBUjLclwlsIWcn/e+oBOJFj4JqYcFIUX3UIkkTmp8M=;
	b=rKdmBipJdgk172Hg9/qJaILqHqxDzRai6pG/nxAy9H2rDr3Qp562F7sZU9PPZ3yI4BWZ
	 y1DfOJGHGKhngaEp/sTMHq1gYJM4JyrLVT8noLHgnzpnytE5MomdEJuOCXPTeE0QN8aPj
	 z+TAtpSENQkQOWuw4grETn60HEARAsjFpSjHhBAbBvAb/4J3bbfvDg8Gx4RdR7sjmbL3I
	 Yhb1LtCDs8i/oKVcFp44dIXjDmZ+4WGXn2/H1wtntaKXAYXSkAT3EiWYpU/MnDp/AZPEX
	 9qX/5MYhkR1skFxsnZVu1fCRVUjANdk1eqmZYo8HPnzeAmtsB7lpvX2SXO7FO4GhbgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r6Fo7k23;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A16A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A16A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r6Fo7k23
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AA6CB175D;
	Thu, 10 Dec 2026 03:28:44 -0800 (PST)
Received: from [10.0.130.226] (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DA67F3F7B4;
	Thu, 10 Dec 2026 03:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796902127; bh=wD49nG9j8o+jsCDkisiZTNcbDxRd7ErM8f8AU67WmHU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=r6Fo7k23y11yEJivD9rlPZSh/pQB8oTKZMeFJeOyuUDmbLAuP50cfc5VXjAb0+Brr
	 VOuCSCqV0ZFn8rK+tc9bmKyMZKLUrmD5/cjaEr9sh+ROZ77XWGvRaKnKPJzXd9px8i
	 Gw0n3Kk2NmhuK/Sg7DDoZj1LUBFcPxJyhLzVgpVk=
Message-ID: <ee83c27d-5ce9-4afc-9592-92412131a913@arm.com>
Date: Thu, 10 Dec 2026 11:28:42 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] sched: Make schedutil available on UP kernels
To: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com,
 linux-kernel@vger.kernel.org
References: <20261210112251.143643-1-christian.loehle@arm.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261210112251.143643-1-christian.loehle@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 11:22, Christian Loehle wrote:
> PELT runs on UP kernels, but blocked averages are not periodically updated
> when a CPU has no scheduling domain. Update them through SCHED_SOFTIRQ and
> allow schedutil to be selected on UP.
> 
> On ticking CPUs without a scheduling domain, this adds a SCHED_SOFTIRQ
> about every 32 ms (rounded to ticks), even when schedutil is not in use
> or blocked load has decayed. HZ_PERIODIC does not maintain
> rq->has_blocked_load to gate these updates.
> 
> Christian Loehle (2):
>   sched/fair: Update blocked PELT on CPUs without balance domains
>   cpufreq: schedutil: Allow use on UP kernels
> 
>  drivers/cpufreq/Kconfig |  4 +---
>  kernel/sched/fair.c     | 16 ++++++++++------
>  2 files changed, 11 insertions(+), 9 deletions(-)
> 

PS: Technically there is also HAVE_SCHED_AVG_IRQ for UP. I've left it out
as I guess it's a bit academic, but there isn't any blocker either.
