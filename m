Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831221;
	b=mh5SuN3r0bpH1LzP37JJpxGZ9ap2tWo3BYwz5PRoR3O6nl9Bi4Rf7cbWFuiPKRpX9kEv
	 MjpN038QlWqc67ZVcD0jNoxiIiBXb6V/rSxjtifiPg082Q0ZBLBUDGNdWjFnSF13mQigp
	 +h8jIl7FX2LpbsoZWL/1+bBzBTqwb02LjyVlNIkpfRUdopzICSbDWI4Ru3rZ2qTvsCav2
	 hjL5f3q2wMP/bcY/lPiuaQ27XasuPkTmPHftvNVdqnjLFog9apo4JY7ouOfEAMcZR7VjD
	 jX300RWAdJ81dODv59dwKOsKXiWucOOBfC93b6doWaJHvvEr+iu5OEC/KOUGizO/7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831221;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rrsVbYWZaM0M0X6/Vik7sCJ5wYO7c6whULDAIVcD1Q4=;
	b=ZWBkAHnYlSxmTNS8ZYNGiIK+sfFeFzSj7Tnxuwg5JGMy6drY6vaOwoOEs/WJonbg5mvM
	 jrdGqFbMbpH7NNruwg3jes4hd2kIxxwcvN9/bpYLjrGlJeTR2H1kKMaFR/C34nm0kYB84
	 h3Iyn3UGXijA0bUbHNidcEy1eKrT++O8+YyrxE7Ko6gn44VYKZddN22SURAu9ZG9T+39/
	 cy2CkQzdtaULR52SvJmCyd4LRs/SkZTV4dpuTuk/UcSG5WSHkx53SX8LkblW89DEwNUu4
	 E4kVbEbuLxb7rZFnhWiTA+JeiaPZiKeMUQpAgJBe+giw98XIJIBDsduwUp8LNL/oLBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=g7746g21;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DE0606A686
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DE0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=g7746g21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=rrsVbYWZaM0M0X6/Vik7sCJ5wYO7c6whULDAIVcD1Q4=; t=1796831220; x=2112191220; 
	b=g7746g21UMs6QnXxDVOXkvf0O8Bszq2T9fpBoLqLJztnIHIIitWjeliGELlY83+OY9E/8r15lxf
	OGlSK89J8NF95mlHufYHJn7OLySPAirNfEut6ec9DSyBC1rt0ttNR2wytZV3x0tWXq7UlmfShZjrY
	VHmdlmGiyAdHiGEJnIi5Dq4OGzcxXYdiFu+LID8kzXNkhHFZSe2zqQngdxK1YhjB8V154pUeuzpnz
	0zayPzMxYNNSTV8SkwB+bAJxZ3JDZyJ8+3G3MdFLxrZKMPAOA+vpWuuevepEKWPgc0mokI6iZqayO
	7Z5hGx/tYtfqhs11nrrbuX6crH0VjVOS6+lA==;
Received: from [58.29.145.179] (helo=[192.168.8.152])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xbJsf-00000003zSl-0qzO;
	Wed, 09 Dec 2026 16:46:57 +0100
Message-ID: <636cc51c-c234-4f44-99d3-9caa17371a00@igalia.com>
Date: Thu, 10 Dec 2026 00:46:51 +0900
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
To: Andrea Righi <arighi@nvidia.com>
Cc: tj@kernel.org, void@manifault.com, david.dai@linux.dev,
 Gavin Guo <gavinguo@igalia.com>, kernel-dev@igalia.com,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261206053728.2026272-1-changwoo@igalia.com>
 <20261206053728.2026272-2-changwoo@igalia.com> <axU-yNX826E2RNzX@gpd4>
From: Changwoo Min <changwoo@igalia.com>
Content-Language: en-US, ko-KR, en-US-large, ko
In-Reply-To: <axU-yNX826E2RNzX@gpd4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/6/26 7:54 PM, Andrea Righi wrote:
> About the sashiko report on this one, I think it's mostly irrelevant in
> practice. The doc already says the result is only stable with @p's rq
> lock or pi_lock held, and lockless users are supposed to tag their
> values with scx_bpf_sched_id() anyway.
> 
> That said, the !CONFIG_EXT_SUB_SCHED case is easy to close: if we move
> bpf_rcu_read_lock() up to cover the state check as well, the
> synchronize_rcu() in the root disable path guarantees that a reader that
> saw an active state can't see the next root.
> 
> Something like this:
> 
> 	bpf_rcu_read_lock();
> 	state = READ_ONCE(scx->flags) & ...;
> 	if (state == NONE || state == INIT_BEGIN || state == DEAD) {
> 		id = 0;
> 	} else if (!bpf_core_field_exists(struct scx_sched___task_id, cgrp)) {
> 		id = scx_bpf_sched_id();
> 	} else {
> 		sch = scx->sched;
> 		id = sch ? sch->id : 0;
> 	}
> 	bpf_rcu_read_unlock();
> 
> 	return id;

Thanks. v4 goes with Tejun's suggestion instead: the kernel now
maintains p->scx.sched without CONFIG_EXT_SUB_SCHED too, so the helper
is a single load of p->scx.sched under RCU, and there is no separate
state read left to race with a root swap.

> 
> The scx_punt_task() case can't be fixed this way (no grace period
> there), but it's harmless, only the punt target can be misled and it's
> already bypassed and dying.
Right, that one remains: a punted task reports the punt target.

Thanks,
Changwoo
