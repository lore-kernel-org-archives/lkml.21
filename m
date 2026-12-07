Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656896;
	b=5MzI3/21vp4KDJEc87ajDXbhT6Jn9XIWdL9Eiy7meReeeYbq5S3hPl0QXLrPMHARIUW2
	 adpe/4SrDWwtjv+be8J8dV8GXvdaqdqNe3hauP6QURddqOR7gmxBKGu4SaC2ZQYPMBO9T
	 lINi4GjzhUQBmzGbeHZzUMRsefsr/9rYASm9j9UCCCPTUICg5iJ8NKecy5CB6Ye1ylMjV
	 JjL+p7XjxRFum2VEOEPvh+DOBh8oeIRYUxGbKfzRPI/in8nye2lMexStV4VwRVzTvJF1w
	 VwZIkZ4MkGoKeq8oO/sIX/sF+yZFSUfpXGZVi/PCP7HyAMt7RWv1r4AJ5guoz+IZJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656896;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=nnhvOuuBl3wPUbuCx2IvqLrKS7OEtX3oy6vg8OH6vW4=;
	b=cWCmiBO2/NBKTBAEVN6IJuG76lhVaWZJg4cNYo/Vzk6+Si8RdoYYVWPs+ARLzv/S7Nfs
	 auwAWq1gZRX2TCbfycodlYCrqPWp0w5H5xu9aCTIsKFYj8MolbXkPOilxyb6S5ff1kEd5
	 tjq/v21ZZETEIDOX6BxUOjVIGeCRAIy+5B7OLrBwV7P6a8ZO73l/yPrObb8wHcx8YFrTT
	 hCzzWa7JEYctFP8m9vSO37aae8UmmjAn20IYbQTwZ0jo/VkIcc+n57XdfvM6iXct9LNbd
	 7femWFP6A3HGuXZPOJggbamCQ6/hvQnulkHt3RMS4ke5SOg1KFKD+DgXfOOExpkHkWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y3wzJtfN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="Ra9kx/jW";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FB3606A68E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FB3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y3wzJtfN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ra9kx/jW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796656889;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nnhvOuuBl3wPUbuCx2IvqLrKS7OEtX3oy6vg8OH6vW4=;
	b=Y3wzJtfNjwRv6nMF05i1a8y1I46SotBoPJfA52RbaaEWMhIRD/jnXGB5wjqLVE2YQNIYvQ
	HiRPPoaPcxeEXdO4ZQMS8JglygeOPUKIe+lMgsl8bIU2GjJadQDrJNfZac02J7RmhI8mqd
	yi11g70a1vJHeuF+l3EfHNBW64uaQEY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-489-3lRP3bGdMMqMwJaH4NOxAg-1; Mon, 7 Dec 2026 15:21:26 +0000
X-MC-Unique: 3lRP3bGdMMqMwJaH4NOxAg-1
X-Mimecast-MFC-AGG-ID: 3lRP3bGdMMqMwJaH4NOxAg_1796656885
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4923b9fdd43so2598948f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796656885; x=1797261685; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnhvOuuBl3wPUbuCx2IvqLrKS7OEtX3oy6vg8OH6vW4=;
        b=Ra9kx/jWqxpT4KYQDWUvzRzEnhjVJp6Tz+qUT51WFeaXFkVjV5n+i21L5scOXRVXAy
         RwxwOyY4i7trMl3TMTMAlaXzOE2xcJXSUM9hXwv8EkPP2RrdR6NspJVMovsmLpeExZ3V
         zQGFAjFhzMDT405es11UA+2JensfwemRr3zl2TojJeB+zDjH8OzxYW2BLcpIzkKJQwiZ
         6ut3m04r3Jnc4zziP/nk+QNEMYWTmcXBIySm4D/l07F6ZiTodGOK7tI/IQpliDXy01w3
         LLDK0VskK0AI5GOZvQbb8MVDfXMOkcHbqXYgYZt+oS5XLf1c6J/aYzGNtau/QRxOehKn
         i+Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656885; x=1797261685;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnhvOuuBl3wPUbuCx2IvqLrKS7OEtX3oy6vg8OH6vW4=;
        b=fOY/DC7llVJH0u/bCKmmeV+tRsyycME7lFQffYaTn6K1BFbNY650t7swR4cuFEiHeL
         Z8QYpijDT67P1Q0ZiRkkiwioTbxPSqb0b6UyuTn+o1d1qUpHtbEokpLDzhRF2jdeMF9K
         iO/uoaX+rjFEq4K2QIXv5ENvdBotvUMfDb8fV+UR70doAX7tHy9kkvvSZ0NPKvzcdE0K
         JwRmUOSs684PD4ix2GrovC6qn4AJNpcG3fHkYZPlGz9PIs64F01w36Z0GhNnsOquhHKt
         K1PsDdw+ZKwFpeoyHu7Ek3fjRWHxWbuaC92BNl7UsPeEGhpm0ni1OdtvV2/MnW2Gt3Ex
         NaUg==
X-Forwarded-Encrypted: i=1; AL+hErHb68mjkvzoXzuj0aXAmAASkvdMkJdXNky/I87HcdyilZlfIQRHpHQYhMH/ei14+aEUosId2ke63421nfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQPuJpnZXdSUhuMuVEgzogVJCNl8kqHHcV/V4aObRbbFkmDL2j
	d/6UzJ5jaOg5swjKM+f9tJ+/SoH2lwJTCKku6GuV1btg6/JHNGKeJAe8IYYKJHOSipPMAfiSPYK
	JyOE5GJdMaBlewGnVbEMGqQYOMfgTqyAHnAgGJutwJ3QErUTJPIxxvMR13djLM0NI7DWDIFJLrw
	==
X-Gm-Gg: AZFdTZfNYeuxfjbMY7zGKMhomZt/06wuiNUftQz2lQOtZJFA0AYrPEFs4nlQsmHKjsD
	3uvuT9RI+O2XhkIB/DO8TYUk9CD/6xWTKw8d07XRC0veA4st3j/u3R1i6lTllxyVwu5hZIm+1Qw
	d8UAV6mFEm6nSzSL1Rpk+8yrJ9r6ivfw1zRk/l4uV0+3uaS3i3KNRgZm3oJqmrenaDb/Z0gChz6
	4AWSJnn924ueJJg8TYW4wzIDtlBy5gLDnP7vC485EOgJ3xUumXTjIqafn+4qnqdux3+/5U2+DfE
	lpA/xZ8vT20mmGhW9/rkv6C1sJ5U/ByLggUoNXz9j1erv7oZHBeAn1jNPshm8lp012vIkkk0CFs
	FkiBxSL8akx3p0XMyBo6wEN4GwZdx3HHJaj2WYB8uXO+U6hK8dAcnv76ew7eaQRPPfZ1sl8yMgL
	kxNPQPo/wWP6oNiYQv4EDEekSo1rk5W2riDQ==
X-Received: by 2002:a05:6000:298d:20b0:4bc:9b4e:62ac with SMTP id ffacd0b85a97d-4d1ec355a7cmr15586307f8f.49.1796656885280;
        Mon, 07 Dec 2026 07:21:25 -0800 (PST)
X-Received: by 2002:a05:6000:298d:20b0:4bc:9b4e:62ac with SMTP id ffacd0b85a97d-4d1ec355a7cmr15586260f8f.49.1796656884769;
        Mon, 07 Dec 2026 07:21:24 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dc5e609a9csm3149703f8f.58.2026.12.07.07.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:21:24 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Ingo Molnar
 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>, Tim Chen
 <tim.c.chen@linux.intel.com>, Barry Song <baohua@kernel.org>, "Gautham R.
 Shenoy" <gautham.shenoy@amd.com>, linux-kernel@vger.kernel.org
Cc: Barry Song <song.bao.hua@hisilicon.com>, Yicong Yang
 <yangyicong@hisilicon.com>, Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: Re: [PATCH] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
In-Reply-To: <20261204145254.145557-1-keisuke.nishimura@inria.fr>
References: <20261204145254.145557-1-keisuke.nishimura@inria.fr>
Date: Mon, 07 Dec 2026 16:21:23 +0100
Message-ID: <xhsmh8q21rua4.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 04/12/26 15:52, Keisuke Nishimura wrote:
> When two CPUs have the same sd_share_id, the CPUs should share their
> resources. If a CPU has no cluster domain, the id falls back to the
> first CPU in the LLC. This id is only used by cpus_share_resources(),
> whose callers check sched_cluster_active first. The current
> implementation has two issues.
>
> First, if a CPU has no cluster domain but there are clusters in the
> same LLC, the id may be the same as that of one of those clusters.
> Consider the situation (CPU 7 is isolated/offline):
>
>   CPU                    0   1   2   3   4   5   6   7
>   L2 (hardware)         [------][------][------][------]
>   cluster domain        [------][------][------]
>   LLC domain            [--------------------------]
>   sd_share_id (current)  0   0   2   2   4   4   0
>   sd_share_id (patch)    0   0   2   2   4   4   6
>
> Second, if the L2 cache of a CPU is shared only by SMT siblings, the CPU
> uses the first CPU in the LLC as sd_share_id, because the cluster domain
> degenerates into the SMT domain. Then, cpus_share_resources() returns
> true for two CPUs that do not share an L2.
> Consider the situation (e.g., Alder Lake):
>
>   CPU                    0   1   2   3   4   5   6   7
>   L2 (hardware)         [------][------][--------------]
>   SMT domain            [------][------]
>   cluster domain                        [--------------]
>   LLC domain            [------------------------------]
>   sd_share_id (current)  0   0   0   0   4   4   4   4
>   sd_share_id (patch)    0   0   2   2   4   4   4   4
>

So I think *not* degeneration the CLUSTER domain wouldn't really be
useful/wanted, but what about computing sd_share_id before degeneration?

I can't recall for which issue that was but this isn't the first time I
ponder about pre-degeneration computation of topology stuff.

> Fix the two issues by using:
>  - the first CPU in the cluster, if available,
>  - the first CPU in the SMT, if available,
>  - its own CPU ID.
>
> The ids on non-cluster machines change too, but should not change the
> behavior. This is because cpus_share_resources() is not called there.
>
> This issue was found through random testing on QEMU. I used coding
> agents to help write this patch.
>

Do you have some sort of topology generator for QEMU? I've been meaning to
publish something about debugging topologies via QEMU for ages and have
been sitting on a small repo with useful topology descriptions, but kinda
missed the CLUSTER train and it'd be nice to steal some CLUSTER topologies
for that:

https://github.com/valschneider/numacyclopedia

(I started this for NUMA topologies but it's relevant for any topology
debugging really)

Anywho, besides pre-degeneration computation musing, this LGTM.

> @@ -720,13 +719,15 @@ static void update_top_cache_domain(int cpu)
>       rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
>
>       sd = lowest_flag_domain(cpu, SD_CLUSTER);
> +	if (!sd)
> +		sd = lowest_flag_domain(cpu, SD_SHARE_CPUCAPACITY);
> +

AIUI you want this to be the highest domain with SD_SHARE_CPUCAPACITY below
the CLUSTER topology level; which is pretty much always SMT and I don't see
this changing anytime soon, but again makes me wonder about the
pre-degeneration computation.

>       if (sd)
>               id = cpumask_first(sched_domain_span(sd));
>
>       /*
> -	 * This assignment should be placed after the sd_llc_id as
> -	 * we want this id equals to cluster id on cluster machines
> -	 * but equals to LLC id on non-Cluster machines.
> +	 * The first CPU of the cluster domain, or of the SMT domain
> +	 * without one, or the CPU itself.
>        */
>       per_cpu(sd_share_id, cpu) = id;
>
> --
> 2.34.1
