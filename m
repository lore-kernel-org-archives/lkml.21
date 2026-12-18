Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611513;
	b=ACH9vo+vQ0gdeBRPPXADs+PQtApA8L9G5z5oC9NKvc9H7uz9Qjlkc+hYuyFJUSKzLnAJ
	 T8Bjv2boQ5hY2u9mCsykvTaf6lvArdw6GG5i1yIPxIWuluprwojY0xfim7KOTbSzO2aQS
	 Hh40qA59z3dpG3qDuOKuzN22CeyCqM5z3dbnkPBMQt1fi1Jn8rAE34NTIn1Vjer/3C+jB
	 v25SMCK4qTBW0DKn9ldwiYfmLyw+Bdqhf45HZEC/ef+XRU/fEhxqoRc8wycQm9UEqnL+1
	 mN26q9jozLEhLi5+ZGfG56UQeYfexatpETiIdP8M41wHPh+MwD3ZGCafwMgFMqoZRUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=RBWXVgnwY5QZLb5Ub2J8QAdCRA6+QBcYdEV0c/ZqklU=;
	b=KZvtQHYBR/whBufmA0gHwOW5cnjZiquw2a/I5tHg3ZMTBKW6qrCj6UO07q82fZOGsHTa
	 NXTLRbMYm9mdlsOzn9Q6oeGHjU3QwCg+su+RKUSmKaaYiNR2PWcnP2B84MUui4kH4L9oy
	 3XJFymlUYbzSiftPg8QMB9jQH+ITyEdFCPCpQR7hHqEGsZjo93E47kUK2xmwtYIIp4+FT
	 2F1Y9erax2v/wUA9bMe+FxlLiMwaxawu/3PAN1ukqc+jvkn0ZJ0wq2jb8BctOcau8ie++
	 wGN6e8jfeNPfZhoHqYl05eYt0zsKFM9J3sbUbKNGtbgMTNPXhV/xvzx2GVH5J3B/QJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jjhX3jfl;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2A1606A32D;
	Fri, 18 Dec 2026 16:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jjhX3jfl
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFrpwi3957535;
	Fri, 18 Dec 2026 08:31:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=RBWXVgnwY5QZLb5Ub2J8QAdCRA6+QBcYdEV0c
	/ZqklU=; b=jjhX3jflnpfuWeKphKfFvzDKFyEo8/3d/eJyZB5yByAtCaWqAg7fq
	thwgMXNAMo0/cB/Su8W7wSdXyKGFzm4uTSiHBjgeWvx1SdbufODEphPKNW9cXGjQ
	cE68AYkegYXXr+V+bPXLOHTPLxZk8PVQM7d01IE4yhtT0sGcH0HaZIf0dF356ufU
	RNNYSxEKODIWJ0Oa3T46BYe5ADV25HWmVOE7IUsz8J2kmk8HETY2TJ1vkZW1bpqE
	7/xJb6bLPllHLwAzl7+jNiI5gOEQTHqETNv1CxR7JD4pPSk1+KHIMKoYBD8LA0bs
	DKgZxP+pcXCY2v85IJ2XNxPyrYmjkokzw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jn69vgucq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 18 Dec 2026 08:31:30 -0800 (PST)
Received: from meta.com (2620:10d:c08b:7f::c847) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 18 Dec
 2026 16:31:30 +0000
From: Rick Keilty <rkeilty@meta.com>
To: Peter Zijlstra <peterz@infradead.org>
CC: Krister Johansen <kjlx@templeofstupid.com>,
        Vincent Guittot
	<vincent.guittot@linaro.org>,
        Cruz Zhao <CruzZhao@linux.alibaba.com>,
        Peng
 Wang <peng_wang@linux.alibaba.com>, <mingo@kernel.org>,
        <tip-bot2@linutronix.de>, <x86@kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-tip-commits@vger.kernel.org>
Subject: Re: [tip:sched/urgent] sched/fair: Clear ->h_load_next when unregistering a cgroup
Date: Fri, 18 Dec 2026 08:31:26 -0800
Message-ID: <20261218163126.2504064-1-rkeilty@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261218160448.GA2013804@noisy.programming.kicks-ass.net>
References: <20261218160448.GA2013804@noisy.programming.kicks-ass.net>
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
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=RYoFmFtv c=1 sm=1 tr=0 ts=6b255fe2 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=PAz_-FQ8hEVmOPYdF0yf:22 a=VwQbUJbxAAAA:8 a=JfrnYn6hAAAA:8
 a=bzAZszRYCDWRiObNJ5kA:9 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: 7PVFBpsyZEUEaFlwbDHdh-1ESowgl0WZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NSBTYWx0ZWRfXwSPuGLlzXNf6
 tOh1fqqzlNg44/3YJj4qq/UifD29InQFnkVpx6/OfW09HOBdkOcDBTYFC6rjcCpQu4g4iqMGYHG
 SU6+KIXjV6leAgaFo9eJ+iqNXwTgI9Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NSBTYWx0ZWRfX02lwXlhD4eOn
 99XKqBrnCZkmZ9wV/BTpgLqjCD9NjyiQ3104dOmGtyUHQG3hJHiG31WJgSAu4PfLYG4yrmDyggb
 4tzQrEalnBmX+0r/rZSOfivEzoaVa2f+IjYnXd0U4xlO/De9ekq6ucOaxVGRYmhVCbg4pqNakWZ
 6P+1Vnj0Q9xUlVVU1I/g1PhDEDVwdcEJKEi6FlW5gc3M1fuohKE2AO2nXmQ/CavBs6j3jwLjJFE
 9edpeYtcBwo0XTdtYsKcKY7aiNShW9nXTwuWZ+W+Cy5EIeIAs0EMmFvKJeL783q6800aG2mvoet
 /ioqqDlqAgHtVS9UpveA2YbIAcHM+fyjWyYEQ1/3NqVYQazIZNN0DqhdcjumdcP0rUIrE1aqfuQ
 9HBsvFzdTjhldJJe0ea0RB0CHvcqW4h1+BkahVuyh0sM4tL5CmSQDhEjlh3GrUoFoFK9D44kstT
 +VLJOvQ0AYjsXpEafzQ==
X-Proofpoint-GUID: 7PVFBpsyZEUEaFlwbDHdh-1ESowgl0WZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01

On Fri, Dec 18, 2026 at 05:04:48PM +0100, Peter Zijlstra wrote:
> On Fri, Dec 18, 2026 at 07:53:07AM -0800, Rick Keilty wrote:
> > f85fd15b0da7 never reached Linus, and it no longer applies after
> > 85570f10a4c6 ("sched/eevdf: Move to a single runqueue"), which removed
> > the sched_delayed block around it. Was it dropped because of the
> > questions below?
>
> 9e3fa63360bc ("sched/fair: Rework/fix task_h_load()")
>
> Should have cured this upstream, no?

Yes, it should. Sorry, I missed your series when I was hunting around
for this. I'd only checked Linus's tree, and it's still in sched/core.
For anyone who finds this thread later with the same crash, the series
is here:

  https://lore.kernel.org/all/20260929085320.337703476@infradead.org/

Thanks,
Rick
