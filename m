Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679787;
	b=siN4NZTByYngCRTPalbODHMvzedRF9PoSJylIRAFxKnjRJjfhfh89z9tSaQM2tSaguvW
	 42V+2nsB24WFsfjt2uvK0fY1z+uthLrRT87yDz7vJG844jw7RGEavN6HtRQsQBfcPYfr0
	 qXYYf+hBLOocWWKxhfjDPhokH6Pisa/o5aad1HW9PU2hWSJ/ZBmy+7wh3WiCCY55TYsnI
	 JoQhcjuIy4oH1AMKKyl4eWVCERSreUE4/DeMKQWO9Vsba+bOt/j817EwpQo3JChCbb29/
	 otoJOzLf/+CtPdiZNvzJv+PXfm3+2sWIQO/cJlQH2BnENbjskWClhsEgHfcc+1q9HKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679787;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=MV3O8/IEeiVI3M5MsZ5K+QhLgK0wtWl/aBUoA0FEq+0=;
	b=WOD1X2NNw1oLgYIgHOC81IO0Y/y+kokOIgNAO6ngWEYF1JHETNNAiFjJ3SdLI5emnaNh
	 xp5zKHdOaHjLT0klETff+r+Zt6S1wPvTVsvbMdrhox/EqtRhfjGfptB65AW2oygKSJQa2
	 yt/NtKPrdLKGYg0HdIoZ2MAfS0DYS+F9siShL2iDcgAofMqmAShy0j26x8hNH0jshRncO
	 Jg7OIMcsRNFgP12+t+KuGs+q1n3woTbnDHBBauimwsnXbPcuyS58r3CTZhISKFnyWPy+8
	 MfPPOaOL1+qLpF7AoW//k8iv1Q0o62gy4hVej3xWvLHv/6Wih2u83YQNuaAIunale1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=btXzQlli;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=III4ibx3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95E2606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95E2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=btXzQlli;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=III4ibx3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796679785;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MV3O8/IEeiVI3M5MsZ5K+QhLgK0wtWl/aBUoA0FEq+0=;
	b=btXzQlliGTow0tPbO1VoTAi7idO0pd4SGB+PpNoS44FoUIJ8JM+yeOXSXcF0pI6D+us7Vl
	ad+f96HP+g5w19NyNSpqyvZwHKDVJz62x4Mn/K2b0NgYA9K14N3PVn0my+DBed2F56MN9T
	/bHisJwchUfhiI9KbYdrP0vLN9ou+NY=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-206-RaKUlOznOamVmCyQmAziJQ-1; Mon, 7 Dec 2026 21:43:03 +0000
X-MC-Unique: RaKUlOznOamVmCyQmAziJQ-1
X-Mimecast-MFC-AGG-ID: RaKUlOznOamVmCyQmAziJQ_1796679782
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc070a980bso1248475e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796679782; x=1797284582; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MV3O8/IEeiVI3M5MsZ5K+QhLgK0wtWl/aBUoA0FEq+0=;
        b=III4ibx3L++opYmrxkSn2GeGM1c7bNnaVkIdlv8lgW604HTMGpO7NLvyaaOA6GmAZT
         biQRuZ6PPKEDR9sOXTdOyiUCxKHSebVMrzsgGHhjCXRSvlnDUE3SXncq6viqdoWr+oWW
         tNfcgBKV/sB2gf4WwDFJPhL7+1ixctcd5tIAufER0LuwMO50zbAObp8G1mIvjx8vrcZa
         RNHvjHHYPNDihN4jTBUC3F8g9u13lAygFUmh6MK8JM+DQjlPr3GqbGFd/8JGPk9zixUq
         XSNW7M5GMB85XLKX+wGv0Ti6rNYi84n/BzuFDPgZJ8/XnM1IRcoTQuoUFJlO0lw8Bumo
         Nwug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679782; x=1797284582;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MV3O8/IEeiVI3M5MsZ5K+QhLgK0wtWl/aBUoA0FEq+0=;
        b=e67F2CIgVNp4rPgwi1ii7N7kCmAs3GUIvSWuq3I1naMutxmRmji08FSAHnJuHi1XVN
         KS8kkI7Gs2K4NYOD4sZ2iufTfrJhuXPsDQe2CjqT94i2JpOIqzScmq8BfQweOr4Ex415
         yotW2KIbun3WKRTF5uOD1Mh4o96Glj3SefahsqnsAOMNO9lF3tYDvg1FdJwiAcSyFvgI
         6bXcdTk34CmCZj1Utj6FacpbU3Sqi1bctMlgpFPnN2oJbCMIrLXQor5711odaLieGpRR
         fWbnY17crJYo0U3cCptBrUQkOhjKq+MfiPA3vbMapMj44JmYmIMWJFPBhef1TdAKq1RG
         U39g==
X-Forwarded-Encrypted: i=1; AL+hErGP7Im1JK/qay+l82fuXhGm2C8815O3uUz9y/v3RdzDCnudxU98I/lJodnUP5LFtrJVkWwlwD9Fnzg/5Ec=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cwIEObP7MC7SuVuXrD0lecfUhpEaCrvg1ayPvztuuPU3Bd/rx
	r/YWMmXTFpALkaSvONJVPWEv3WveRiFDeDBg3sJHx9SuTq1/8N6DlXdWUITPCq5e+Iia9VaYDrL
	bZ4inxHHYVKhnLpGSQxgsnRxC8YZrPikCC9jbEj0e6no8/Ykvt/KISRy7GaqFeayOsKC775qtbK
	XOCYQdG0zERT+VSg3HrF5r68FCpZzIb2/LMXkzQPy3qte4XdHCNQ==
X-Gm-Gg: AZFdTZc6D7JBXblHcYGtxfW1chtxMixjuLuenfegFeFCHyblm9u3noq5FBf201I9+hf
	4JCfQZlnTDmMbJnODAzUzwB/x/27y27DNw3g5bXog6+k/6P7NQkyPnj1yjwT8XoJEdf7plMJJG2
	bcp6kT2WzgDhISC4nqdNJRAgS9MqCEtqGd956ddihIkvfNzL8zEL6PFjFyUbvsfNyMAH2DLGJF8
	T7f1rnZGNUNPjszJrtK4esDrFHmr/4GTaj9Z9DUGvjgm/DwpXbgkjbgK0AJL0qYqTih7LqiApkt
	8l8QOQWQv09E5Kan2pyOO0Y0mXV7JojUTVGM9Bpqu9CuOp+pCzqLNHc+t7n2OGb2g5vJubBd2T4
	oZWmN45EaQao4RoBtxUQTccDydk9BFEBg2uR8S0uIE2D9Hz9oRxOO4T1LDcJKJCEV5tT7ZvQWbE
	yRcHF0ZD6pDs3mcNt2w2jMpLJqAm9ebPCLGA==
X-Received: by 2002:a05:600c:1153:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bbeb8df244mr156603345e9.24.1796679782227;
        Mon, 07 Dec 2026 13:43:02 -0800 (PST)
X-Received: by 2002:a05:600c:1153:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bbeb8df244mr156603045e9.24.1796679781778;
        Mon, 07 Dec 2026 13:43:01 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f60385sm8548765e9.4.2026.12.07.13.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:43:01 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Vincent Guittot <vincent.guittot@linaro.org>, Juri Lelli
 <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel
 Gorman <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>, Barry
 Song <baohua@kernel.org>, "Gautham R. Shenoy" <gautham.shenoy@amd.com>,
 Tim Chen <tim.c.chen@linux.intel.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
In-Reply-To: <a1feae41-984c-4db0-8b51-d4df87367e66@inria.fr>
References: <20261204145254.145557-1-keisuke.nishimura@inria.fr>
 <xhsmh8q21rua4.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <a1feae41-984c-4db0-8b51-d4df87367e66@inria.fr>
Date: Mon, 07 Dec 2026 22:43:00 +0100
Message-ID: <xhsmh5wx4sr6j.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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

On 07/12/26 19:31, Keisuke Nishimura wrote:
> Thank you for your feedback.
>
>>>
>>> Second, if the L2 cache of a CPU is shared only by SMT siblings, the CPU
>>> uses the first CPU in the LLC as sd_share_id, because the cluster domain
>>> degenerates into the SMT domain. Then, cpus_share_resources() returns
>>> true for two CPUs that do not share an L2.
>>> Consider the situation (e.g., Alder Lake):
>>>
>>>    CPU                    0   1   2   3   4   5   6   7
>>>    L2 (hardware)         [------][------][--------------]
>>>    SMT domain            [------][------]
>>>    cluster domain                        [--------------]
>>>    LLC domain            [------------------------------]
>>>    sd_share_id (current)  0   0   0   0   4   4   4   4
>>>    sd_share_id (patch)    0   0   2   2   4   4   4   4
>>>
>>
>> So I think *not* degeneration the CLUSTER domain wouldn't really be
>> useful/wanted, but what about computing sd_share_id before degeneration?
>>
>> I can't recall for which issue that was but this isn't the first time I
>> ponder about pre-degeneration computation of topology stuff.
>
> That makes sense. I will send a v2 that computes sd_share_id before domain
> degeneration.
>

Hmm thinking a bit more about this, given your v1 is neat and tidy it's
probably not worth the hassle to lift some of update_top_cache_domain()'s
code out just for this; but we should make a note of this and bite the
bullet if a similar degeneration-related issue comes up.

>>
>> Do you have some sort of topology generator for QEMU? I've been meaning to
>> publish something about debugging topologies via QEMU for ages and have
>> been sitting on a small repo with useful topology descriptions, but kinda
>> missed the CLUSTER train and it'd be nice to steal some CLUSTER topologies
>> for that:
>>
>> https://github.com/valschneider/numacyclopedia
>>
>> (I started this for NUMA topologies but it's relevant for any topology
>> debugging really)
>
> Thank you for sharing this:) Yes, I randomly tested some topologies on Qemu. I
> am planning to make the script publicly available soon and will share it with
> you. For testing CLUSTER topologies on x86, we can use
>
> -machine pc,smp-cache.0.cache=l2,smp-cache.0.topology=module
> -smp 12,sockets=1,modules=3,cores=2,threads=2
>
> with CPU hotplug.
>
> For more flexible topologies, I have also been using custom Device Trees
> on arm64, e.g.,
>
>    qemu-system-aarch64 -M virt,gic-version=3 -cpu cortex-a57 -accel
> tcg,thread=multi \
>        -smp 8 -m 512M -dtb rk8.dtb \
>        -kernel arch/arm64/boot/Image -initrd <initrd> \
>        -append "console=ttyAMA0" -nographic
>
> where rk8.dtb is a modified version of the QEMU-generated DTB describing
> the desired CPU and cache topology.
>

Nice! Thanks for sharing.

> Best,
> Keisuke
