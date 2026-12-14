Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261733;
	b=TeHJhzFD626AtHShCPlAQpGImbDAZHjAgcQVdZ8MtevZI5wlpx+egxIHLvMWvGwJmQK0
	 O/vlTT19UiNdLkwKePNBpvF/VTF5wjT5GZtkrLLHDM8I+5zNea1xH6QGmaFX+X5pzLV2K
	 GHEevdmnGmOqQxUtAOGWdVnT6grMwOvysZBiSgNFD9GVzKe9ZWoCKxBsmPcsSF2UIJV0c
	 fCA9J7VG9DbXJFQKwB6Ta3ryiZlhmkVcbd14ghNsv6RFQcxrroT2WBjNt2jfC2EDOu3t7
	 M6UQd4W6AxkVYl/qSTlkazxWQgpLNk1IgsvAgwpjQrLu24YQUnLu3BNpt4fAL5wGaaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261733;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=brwh4blZiEfKyD1w4X1D5rUkGOA5UoqWP+2wVJ+kUt8=;
	b=Zhh1wtaiaoaypdCxXALWE/8CQOUrUats3dEI6g2C5ML4ID9K0IBA0UVteppB05/TZJku
	 hwcxmHvY/u5uXBMI2kePI7tr4opFe0SjP0m4ffBQ/a0YS5T8w6PuFlNwZ4gPulXBLoMNN
	 x1aMG5w56iEIeyBulCuYMvMbFWhFsBOgLbWMcwI3V7SXZHn+SEBnuX11FV+4GUBPdcofj
	 sIG9VgykneZ2DPmwmzn1+9KHHvQR8t+lqf/i3ZgzGColj3PACBcn5cuJkyURorKlELFh3
	 YGnWhIYDghfvwYzfRzKC/fCJHehLhXcjFEAtbArT6NmJQPeCqEds1/VuAh0HjXXrTbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AnHgzcTd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qRDIQMZC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9001606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9001606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AnHgzcTd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qRDIQMZC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=brwh4blZiEfKyD1w4X1D5rUkGOA5UoqWP+2wVJ+kUt8=;
	b=AnHgzcTdoPFBS61T5B5wulr2QGhjyoNwKUjqzK/dNZkkKwLCQKDchSuwtWAp/lMRjUahdP
	iJZtD4qYPn8TzoSetEV/QU082SIl4+McFlLbEJckZctQ1nznXLNZi0+n7hJZ8VXllT/QK1
	cXeFdSI4GVTKoAmfEsLiZfuvQtnROG4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-8-pYjEcczIP06NxQTW1ZHbAA-1; Mon, 14 Dec 2026 15:22:09 +0000
X-MC-Unique: pYjEcczIP06NxQTW1ZHbAA-1
X-Mimecast-MFC-AGG-ID: pYjEcczIP06NxQTW1ZHbAA_1797261728
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc3706863dso12446365e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261728; x=1797866528; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brwh4blZiEfKyD1w4X1D5rUkGOA5UoqWP+2wVJ+kUt8=;
        b=qRDIQMZCIGPmeHitBz5GwHnvzlPojWtVe+gXr2312wc7ZGuAN2GzeXx6GW80D5ogz8
         qV2nFE1ouIwjWAOFxOW7Y2QuPfP/OQmJdD4c1rbLM1TCBCTzzCdkxh4Mp13bDDM2f3lI
         b9tIRi0lXM2/M0ykW+rmymWzF8afOFAyz4xoVQwgk7vuxPJYFn4Hs+zYnQYOCXcwItv+
         ZLTGqscfwGTt3nkhhwvjQwv+YIysD9Qboz58xWtanHphxvZ+kFog8oRCFdfxxc7W9LGQ
         0CUKfLrIkizCNjstz04TwHB81b/+EekD2nRxkhzUSJ3i39iO8xkhdg2oqsogXHKmkzYO
         X1QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261728; x=1797866528;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=brwh4blZiEfKyD1w4X1D5rUkGOA5UoqWP+2wVJ+kUt8=;
        b=pYBqAbX6CMV7LfFH9sBacwPvqiw+yNKqO8K5d1pyoyr6mm7BzRD7QeWr3CQg/grQdy
         JIs4x8lsmQeKtAJHlgA0D1TBxS/jMJSQyiCBDHMmEFpCT3j0uW4v3pfLOEmGg4RYpYEa
         Kqb4Mvnb5X0BxEXMQg27E7uJyMuMXIIKFX5vs4r0smYY5HR0IfrNmK+/wBgFicskAszq
         ydLtRcqMbdDWHepsPuicxgs3k43gZ/s6jrqAZrdMoswR/aIW/3UtbfaJn6TetzWbVcvx
         ke/CgWS+AHENuf8G6TnXaZcNhAunRMFBGX/F+H3u/nI5H7eUgkAyhuY4UHzOQ9lz4+V7
         oiWg==
X-Forwarded-Encrypted: i=1; AL+hErGH6hqN5ZZTCCtgFINBQI/BWd1PIDBHRuk+Vz5wZD2d/lB4Yr3gVjCqcEWqQZMxDmRr6s2oDqGLVt2mkjU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QaFXbmsEpsa+dydtBQDtxCmwPOScCP81+ep1Hw94pZtQ19GpS
	YbEe8sb3yeXDFw49HIAUmBZPyzxKj4eVk9iHlUact3K/cOGDkOe9nKShi6Knd5KhaVN5rVXFUln
	IMwROSOSbvpW8xIN0beVh4C4IhujQVw/tw8TBzao/Gc0ePMSE1w4UeY6pXoSCo8H7t1O0XwMBOD
	5tpwdYvvdKQTpdJN1z8Zmf04tV61+kUK5+IcQkh5YDI+f7OPiQGg==
X-Gm-Gg: AZFdTZcacmxfAAFUCzrYQVWFQ2j/8BOGYLFvU7W7rvn1re1aYk9iHjHWqZM2Yw3jmJD
	nyJts0MmtqT0Br5yJtSi6TWffvE8vjIhnoLHCxOiTvCVrEiq1Zb1ulZjKTdcStJCXhAiSrZUXXe
	nEajcYDZHCd20+MFDaH5/plH3UjvxLnVJ4alQo/p7U1+Q4E5EE9KWt0Uc+oouhv0AnxLK+QNd4O
	CHZeaFLgziCfgxLHWKl2vzZc2Bfz1IBOknwadk8x4+lN14Mh1HkpV+eYTdMvrwrnkCp1v7n/d5Y
	YihyRTUGadDEaq9rNEbzR+tU9MNqqqJs5s8br+DCPvBXp9vjArpfUDpqBr8qIER3+1F6U3ZCDLE
	A8mWFNIFUlw2cf1hhD2ZQvdThobAF26eyyNPyY61+ffPxybKim5EdgdCo+2mn4QZr19LA1kmN/O
	OgBMkDQ9nEs8xEMe/X+7Y64NSgokft8M+fRQ==
X-Received: by 2002:a05:600c:870c:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc34d87280mr135812355e9.35.1797261728351;
        Mon, 14 Dec 2026 07:22:08 -0800 (PST)
X-Received: by 2002:a05:600c:870c:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc34d87280mr135811865e9.35.1797261727898;
        Mon, 14 Dec 2026 07:22:07 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm5316725e9.8.2026.12.14.07.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:07 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Tim Chen <tim.c.chen@linux.intel.com>, Keisuke Nishimura
 <keisuke.nishimura@inria.fr>, Ingo Molnar <mingo@redhat.com>, Peter
 Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben
 Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, K Prateek Nayak
 <kprateek.nayak@amd.com>, Barry Song <baohua@kernel.org>, Yicong Yang
 <yangyicong@hisilicon.com>, "Gautham R. Shenoy" <gautham.shenoy@amd.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
In-Reply-To: <18ae59995c5c22b1751c639401ad3d19bdc5b682.camel@linux.intel.com>
References: <20261208172817.272007-1-keisuke.nishimura@inria.fr>
 <xhsmhik12nm2l.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <18ae59995c5c22b1751c639401ad3d19bdc5b682.camel@linux.intel.com>
Date: Mon, 14 Dec 2026 16:22:06 +0100
Message-ID: <xhsmha4m7opk1.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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

On 10/12/26 12:51, Tim Chen wrote:
> On Wed, 2026-12-09 at 23:09 +0100, Valentin Schneider wrote:
>> @@ -761,6 +747,24 @@ cpu_attach_domain(struct sched_domain *sd, struct root_domain *rd, int cpu)
>>  	struct rq *rq = cpu_rq(cpu);
>>  	struct sched_domain *tmp;
>>  
>> +	/*
>> +	 * SD_CLUSTER represents real underlying hardware properties, but may
>> +	 * be degenerated out due to hotplug or topology layouts, e.g. SMT and
>> +	 * CLUSTER spans are the same so CLUSTER gets degenerated.
>> +	 *
>> +	 * keeping CLUSTER domains alive in such cases doesn't make sense, but
>> +	 * they still carry relevant information for cpus_share_resources(), so
>> +	 * record that before degeneration.
>> +	 */
>> +	if (static_branch_unlikely(&sched_cluster_active)) {
>
> Valentin,
>
> Taking the id from CLUSTER span before degeneration is nice.
>
> However, from my reading of the code, sched_cluster_active is not yet
> set here.  build_sched_domains() increments it only after its
> cpu_attach_domain() loop, and detach_destroy_domains() drops it before
> a rebuild.  So with a single root domain sd_share_id is never written,
> stays 0 on all CPUs, and cpus_share_resources() is true for any two
> CPUs once the key is on.
>

Ah damn, I glanced over that part too quickly. I suppose that could be
changed but IMO not worth the hassle - sorry about the noise.

>> +		__for_each_domain(sd, tmp) {
>> +			if (tmp->flags & SD_CLUSTER) {
>> +				per_cpu(sd_share_id, cpu) = cpumask_first(sched_domain_span(tmp));
>
> The id is also left stale when there is no CLUSTER level.  That happens
> when the whole root domain is a single SMT core, as
> build_sched_domains() stops at the first level whose span equals
> cpu_map, and when sd is NULL in detach_destroy_domains().  So we may
> need a default: the first CPU of the sd span, or the CPU itself when
> sd is NULL.
>

And that's another vote for having this in update_top_cache_domain() then.

> Thanks.
>
> Tim
>
>
>> +				break;
>> +			}
>> +		}
>> +	}
>> +
>>  	/* Remove the sched domains which do not contribute to scheduling. */
>>  	for (tmp = sd; tmp; ) {
>>  		struct sched_domain *parent = tmp->parent;
>> 
