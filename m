Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668323;
	b=yiGHa6oMKBCQTvYgmMJbHrp0Z7xQzW2UQ3mhj82Do9PaolIYEQdbeCUc01VjwT3YyhXu
	 i3kD4z7M8d2WAF7E3PcOI6FIyzMKLbbCJFfxPXcn5FKyYUE/fX9fBfqCC7N+UBiA4w6V8
	 yGIW+HZREQ50hjoJEREU+XwY3Bmf7YEMHnR8aDWVtUjaXEg/2nEYx8Vw6SrhLbyxi12YW
	 3AdonKE9gwfQKuKw3Gzae50I6QWmH/QiCkLT0U9abaL0szZHPyF+bdvkOPKgOl5MXtpWf
	 L5zdci1T4db18zB0lAhK8e4LD1Yoi17I+daq0uwGG5qVXoMhoRZqGPbRpZnqP64RKrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668323;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=D02HVXm+asEl4RA+f/W2p+H3Q3NNEVgUH9VVZ8W1hoQ=;
	b=KiguAuxekMdVdOp6nLApUYkAT4JvLlGkgsw8cEL4JZXblIG+KQJxuHP0V1Z29VQa4ofh
	 NYWca97fw8rDmMMdaq4LEEBT3YEr2O0cjNRq/C14HqhrK8Y+QZf26wzI3Bn2aZ9+AQUbL
	 X04cWKlt+FDq6OoI7T4l6c1q7gbVsr8FJ5RMw2Vt/8MpqoWz16CJxmvtc/bn43kQ2cYxt
	 N6bcw4EebkN/3auCXzAQfq6yzt9MOKDAnzPpS5TXbuiOybdYEKULIyDD6PkoWhlZdfaLz
	 TKyiz2lSkCmxnQLf3pGf1sUYxI20bEWHASX6UGstUNkBmL2crsJGtCBFMuB4SKmkWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=GcFTopi2;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C24606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C24606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=GcFTopi2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:references:from:
   cc:in-reply-to:content-transfer-encoding;
  bh=D02HVXm+asEl4RA+f/W2p+H3Q3NNEVgUH9VVZ8W1hoQ=;
  b=GcFTopi2tLOPsBpjOzcuXp7DAWYYztMEOsmu9P2YmmyJEoCHKCPYf9co
   PfNbg79iZWsPKt8QIO+U8iIhSv0mCmGCfw3PsMkU6ZKdyIcY+a6yCimzX
   sl+BaiCUn1E2EL/SLcfaPda506vDFXN6vG9hurLQiINRpV+bZWxE3skTf
   0=;
X-CSE-ConnectionGUID: shLUulG1QWKBT0ZUDfNI7g==
X-CSE-MsgGUID: jibtu6YCSOW1YGCoAb8UuA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,84,1794870000"; 
   d="scan'208";a="309347156"
Received: from dt-aponte.paris.inria.fr (HELO [128.93.67.66]) ([128.93.67.66])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:31:59 +0100
Message-ID: <a1feae41-984c-4db0-8b51-d4df87367e66@inria.fr>
Date: Mon, 7 Dec 2026 19:31:59 +0100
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
Subject: Re: [PATCH] sched/topology: Fix sd_share_id of CPUs without a cluster
 domain
To: Valentin Schneider <vschneid@redhat.com>
References: <20261204145254.145557-1-keisuke.nishimura@inria.fr>
 <xhsmh8q21rua4.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>,
 Barry Song <baohua@kernel.org>, "Gautham R. Shenoy"
 <gautham.shenoy@amd.com>, Tim Chen <tim.c.chen@linux.intel.com>,
 linux-kernel@vger.kernel.org
In-Reply-To: <xhsmh8q21rua4.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thank you for your feedback.

>>
>> Second, if the L2 cache of a CPU is shared only by SMT siblings, the CPU
>> uses the first CPU in the LLC as sd_share_id, because the cluster domain
>> degenerates into the SMT domain. Then, cpus_share_resources() returns
>> true for two CPUs that do not share an L2.
>> Consider the situation (e.g., Alder Lake):
>>
>>    CPU                    0   1   2   3   4   5   6   7
>>    L2 (hardware)         [------][------][--------------]
>>    SMT domain            [------][------]
>>    cluster domain                        [--------------]
>>    LLC domain            [------------------------------]
>>    sd_share_id (current)  0   0   0   0   4   4   4   4
>>    sd_share_id (patch)    0   0   2   2   4   4   4   4
>>
> 
> So I think *not* degeneration the CLUSTER domain wouldn't really be
> useful/wanted, but what about computing sd_share_id before degeneration?
> 
> I can't recall for which issue that was but this isn't the first time I
> ponder about pre-degeneration computation of topology stuff.

That makes sense. I will send a v2 that computes sd_share_id before domain 
degeneration.

> 
> Do you have some sort of topology generator for QEMU? I've been meaning to
> publish something about debugging topologies via QEMU for ages and have
> been sitting on a small repo with useful topology descriptions, but kinda
> missed the CLUSTER train and it'd be nice to steal some CLUSTER topologies
> for that:
> 
> https://github.com/valschneider/numacyclopedia
> 
> (I started this for NUMA topologies but it's relevant for any topology
> debugging really)

Thank you for sharing this:) Yes, I randomly tested some topologies on Qemu. I 
am planning to make the script publicly available soon and will share it with 
you. For testing CLUSTER topologies on x86, we can use

-machine pc,smp-cache.0.cache=l2,smp-cache.0.topology=module
-smp 12,sockets=1,modules=3,cores=2,threads=2

with CPU hotplug.

For more flexible topologies, I have also been using custom Device Trees
on arm64, e.g.,

   qemu-system-aarch64 -M virt,gic-version=3 -cpu cortex-a57 -accel 
tcg,thread=multi \
       -smp 8 -m 512M -dtb rk8.dtb \
       -kernel arch/arm64/boot/Image -initrd <initrd> \
       -append "console=ttyAMA0" -nographic

where rk8.dtb is a modified version of the QEMU-generated DTB describing
the desired CPU and cache topology.

Best,
Keisuke
