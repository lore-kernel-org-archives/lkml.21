Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831171;
	b=5NKcrCi3nmfiLmzHCI0mdWG6mwiwQQAb5p9VXO8e7CUVUxTF2iMM8ivJDIqm8C6IN1Zt
	 z2WYluv1lmvBxGZpqtTb47ZmNCERaxO+xMYSz+04PhmaRAHVAYYmgIqtPSOmqlr00CN4a
	 Zz02zDLSHWu2N93kE3PH+bQwDBfe3UabvaBh1UGffRsBu4POZ+lIKRsJJ6Zn/Jk8gCJts
	 eFRCAUtUXE8GvxVGQSjx4UwXD8RGR6VaxnAgfmibEYGKLYADTwYHCIfVj4bP1BXFIb5+m
	 dGSCF5CyIFGNedf7ukCwJSyhuVR7GIvIqzTmTA0LwuElKXoj6/gFXjbYGkfk/id/kPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831171;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vZoWAY3QOzZTbiwOByhG5MYkeK8AJGIfDfRxiMxHbBI=;
	b=w6xfbhJGUi7KY6/AwCPVXXP9Cq4zvEw7gmBgVbU9mowOVNus3SBoQ2Aq9T8FW9BO4/tD
	 9aasXt64Vg/WSI2gyjTf55sqiixFOCvifypjA2DfCZicJGTJZ1TTFQ/LRhOF/QuPZPuGH
	 dXu56pDfn3KnhX+8R6vDO4+0wKI5ZTJagW2auC4J4RphekZ1Rsb40rq0yiwRiR/GVMrYs
	 szQjtgsmdHVwJrf7ukuE+PhfBJonvVtUvlGEBrtwcRR3xQnZN6npGeJ57QzDLM+hr7jLE
	 bFw7LUjiWad0Rz9fNwm7FXYGiVMHkCqnvghz3fVwi9Wuzp7iWQzQwLMsqE0V+myqz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=naJRbaJL;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20404606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20404606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=naJRbaJL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=vZoWAY3QOzZTbiwOByhG5MYkeK8AJGIfDfRxiMxHbBI=; t=1796831171; x=2112191171; 
	b=naJRbaJL4AY+52vuBMrljlWxnL1LC9gxKq6VjvD4gUV8TbK9KdpM0t5buzqwESgO3oedXYJjMYA
	N1qUhC9xLt9EJ+f5YEU6p9f1RfGbyhpeWoxMmFKdGEbsAnsmJjizWXfQmn7/Z/w7I75I92tN3GQ3L
	i77JGvXS0gZpYRwuuUXb2y/Yi3g5P9jBQPf1hOfY/hZ7qw+mWNMvPzgGN3GbcR+N9fMb0Ns2U75IJ
	RPjmzrySzZCHk9peOe3i0wImNYneeifC3YD7vRsEQT7p3pVrXkurpEb97pWe+B2djHUwgRj2SOFkx
	125fs0zgHkqsOEYXZV14shu4hCw1FrsNq3Yg==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJrr-00000003zQx-0z86;
	Wed, 09 Dec 2026 16:46:07 +0100
Message-ID: <2135ad0b-959d-487f-a72f-0abcd29cab75@igalia.com>
Date: Thu, 10 Dec 2026 00:46:02 +0900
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
Subject: Re: [PATCH v3 1/6] sched_ext: Add scx_bpf_sched_id() and
 scx_task_sched_id()
To: Tejun Heo <tj@kernel.org>
Cc: void@manifault.com, arighi@nvidia.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-2-changwoo@igalia.com>
 <84775a9809aa951d7a3f17063b3695a2@kernel.org>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <84775a9809aa951d7a3f17063b3695a2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Tejun,

On 12/8/26 9:57 AM, Tejun Heo wrote:
> Does this need to test the task state? AFAICS, with sub-scheds,
> p->scx.sched is already NULL whenever @p is not on a scheduler. The
> exception is a task punted by scx_fail_parent(), but both the sub-sched and
> its parent are going away at that point and it doesn't matter what gets
> reported for it. Reading the state and the pointer separately is also what
> opens up the races that sashiko pointed out.
> 
> How about maintaining p->scx.sched regardless of CONFIG_EXT_SUB_SCHED so
> that this can always be a single load of p->scx.sched? Then, the
> scx_set_task_state() change wouldn't be necessary either.

Done in v4. p->scx.sched is now maintained in every configuration (it
was under CONFIG_CGROUPS), and scx_task_sched_id() is a single load of
it under RCU. The state test and the scx_set_task_state() change are
gone.

Thanks,
Changwoo
