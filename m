Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922230;
	b=eB949SN3lPvH3IGnhTK5Ix8p1qDuqwPkNSmNkCx7NuWqIy5PYQ/r6fPbsfZ6k4c7YGJ+
	 2JHz3HKnVIIeA+7MkFzw/Ach+YTcKTPk7firFJdSmcCJrmdkU6PSrruSSnlTrITlFxVEN
	 kpzAHBaR+JU6ksaDOh44rQU5slaJlYtG24ILjTk/G25xq6+F4ZcFYC87hkkRldnt/k6Qd
	 mXKKCauSVc4iqkcKryA1xCuKgybP9lz6GLbcUmK/skNOC41hy8a8gzGetpmGhdDZg3ain
	 FNZsPs5JywZUIfWT3vppVsmP/XM4OKzw4Gz29u6U6xEJZaoGuAaez3YAt2jHdIpowlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922230;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=OdQ1Xp+XK6rbr/lx04AUF8F6R6NenNswawd9YwosYvc=;
	b=bxSwmlCCPx1rk4pDnnvCiw7BiBGaV50+5hi3D0CqF08/FTwhzInondgMqm4RcaaZLBLI
	 TWvWXFIFFSCe1B9uxncRh3aBQSEhH5drDk8bee2no4yUh6+mcVcCzgcj90pa4OgMhQjMG
	 8+sxsQzACq1TmgfwRgYcrUNxZbNW9H5QjN0bC4TFf5pH1YIBayTQ5k/BBL/MoJgCu2yH8
	 M9nfhUt5aBis+YK7mGFise263DQkTr8n4t3Dn8RmJB41RDB5zUw/xe9thRd1T1iO5HmAD
	 fouxr6XMYZRHFlyOCE43FtgS7W1RvWqTEw4XebM7GFY+FlgXwAJusqtkqKoFHMUH4vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AJONm+DY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cS+FG4l5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC0F606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC0F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AJONm+DY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cS+FG4l5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796922228;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OdQ1Xp+XK6rbr/lx04AUF8F6R6NenNswawd9YwosYvc=;
	b=AJONm+DYn27LpqIdzWeRBX7LBMp5I20t8vyCN4hEkt/heMOXdRmFUdgeYBiwpbHh7DpM2r
	61G4FyoIVzbyE8D6p1nhghg/36dbpTgKu84rTokAov9GDf32vCPX7YxgYBkYNW7Roe6EcY
	DPUX9KORt1uqe1JICBSk0T4gboHzeBE=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-410-NYwqbj4WNgWQG3zF_soxVg-1; Thu, 10 Dec 2026 17:03:44 +0000
X-MC-Unique: NYwqbj4WNgWQG3zF_soxVg-1
X-Mimecast-MFC-AGG-ID: NYwqbj4WNgWQG3zF_soxVg_1796922223
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so810643f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796922223; x=1797527023; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OdQ1Xp+XK6rbr/lx04AUF8F6R6NenNswawd9YwosYvc=;
        b=cS+FG4l5ndsvS1aQTSLg+6Yp28Y9WfLnxEHDsr5uEVX2i1liuv6+zWfn4yeTt9rZBs
         N/9/4Gsv/loLJvL2CC6vr4k2p7gWJAinpuEAvaiR0A1OQphRK009OA+MmYvKKg+QzSN4
         nnOFfnQ1aFd+vG1CJHdSEjNoot5VeJ9Ex9C7nF5v6C5Vr0Uq1gpIT5NiSNyhUEhwOu7r
         npgjmmMhD9qUubg5K8m+SuYu63HwoYZGFsnm0bzUaQMsdc1w/p9mdipFtrTGqCZiDoT9
         zCP6k2fO8rcAqvUO1QwxMv7Qkwn6cq0QXRNW1A3XZC9l05uaItJI/CLAVRUDmkfAtg3h
         hT8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922223; x=1797527023;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OdQ1Xp+XK6rbr/lx04AUF8F6R6NenNswawd9YwosYvc=;
        b=lDEp9H5A4Wb1HLZPmkKRGTx7AQeqhwovVVWF6VQNNjiPwfOGIGQ9ehP5FKNoEdZORY
         WLGsVb/hRH3GCyLUU0PAGXv7eAtLra694yKbc1zYdCGtgPFxBmLPh+8tKvcZcuVi0Gh6
         qOKdwWq48sHlB7lRBjYj79R3j05LPYBjyID+80oiypCP3SuGIwQKxNbvsJLVg4niiRcz
         M6ViLalpS51uFS8/9/inPhFnubE2Rz86EvCvoeYUYjVM7xsWi5JoJR76GLrLmhnQRlid
         J63JsGGxnCVRV5KdIHUkupI3Rzrc0ZLpz5/WarjmqUzEzXeVpKNuBJqHWdRpDaYLAKWC
         9h8A==
X-Forwarded-Encrypted: i=1; AL+hErHcpOb4DnJI34AEEkrp/EvtMKIuepvTiHqI/yqTgiBSCENHBZBaSQwInUJf+1fAb2Y1Y1tglRMAadin89w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WV5jGpHwZtY7MFBNginWCB5dfag8gY4EUDSulE/zUw/5sBBHX
	HabVUmPuwgLLzRlbRRKe6XDVUAI3gnuOY4F8iz4Gf+IMNFx3XRiYw5SrHmgY8bM5jlAMWH4dRWT
	OkLU3aKL2mENNSP1QSNaIuxyzsFM82KX6DlT+oWpl3VZK3gBDEsTM9u/PxoXu0XGo2g==
X-Gm-Gg: AZFdTZfehyw4avX7J0nv420xLDcfFp/7sx3l5yM3yYCZsVjZFYRVGov4UcdQYVnNaTE
	Eps4pC6BZ+Hq9lGOjirKb3TXfUs6RirIxj1O/U6VNKtEpoeqOPm1NnuZjBpjHsYZMGfZGqiFe5O
	tY9e3EF0ryfnWmUw3qX1U+Varpqx+VY6mJttjnGFfYQUIjmY2hAHMGYbjYk9sr72jt/NiOY3YR9
	wuVW5EH5rtcxKtvGGjOTRqZuZqdDUpeC8dhkgUuW8XQjHMsYPnIsM6RZ5mBfnpRQ6xyyzshC+eH
	TFp8BSt9zd99jLFCdWgUSfrRVjTnnaUcnpJ5ICGJDDiXPsigDWtScld2ahl6KCR3XYsuOkJGipl
	iZD4PhjVHZAHCX7RK8JzMy0khkto8RRNVqwXaKoAfT6oghN4HVId1zX2dMCCfaZlZzqBBl9Zf9I
	vEapUEleUg/qVh+q5Gl8EnEcLLxN1MfPjhNA==
X-Received: by 2002:a05:600c:870c:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc19d9d881mr61474735e9.14.1796922223343;
        Thu, 10 Dec 2026 09:03:43 -0800 (PST)
X-Received: by 2002:a05:600c:870c:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc19d9d881mr61474215e9.14.1796922222997;
        Thu, 10 Dec 2026 09:03:42 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2728498dsm2184355e9.15.2026.12.10.09.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:03:42 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Ingo Molnar
 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, K Prateek Nayak <kprateek.nayak@amd.com>,
 linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: Re: [PATCH 1/2] sched/topology: Preserve shared claims for
 single-CPU domains
In-Reply-To: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
References: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
Date: Thu, 10 Dec 2026 18:03:41 +0100
Message-ID: <xhsmhfqw5nk42.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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

On 03/12/26 13:52, Keisuke Nishimura wrote:
> A single-CPU domain may temporarily use an already claimed
> sched_domain_shared object because the domain degenerates later. If it
> overwrites alloc_flags, subsequent CPUs in the span of the original
> domain can skip that object and claim a second one for the same span.
>
> Keep the existing claim when a single-CPU domain temporarily uses a
> sched_domain_shared object.
>

I thought this was just a renumbering scheme but AIIUC this fixes some
actual topologies (I think only through hotplug but maybe some cases exist
out there). Showcasing one such topology in the changelog would be helpful.

> Fixes: 9e005ed21152 ("sched/topology: Allow multiple domains to claim sched_domain_shared")
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> ---
>  kernel/sched/topology.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
> index 528897a58aff..c9f91da1462b 100644
> --- a/kernel/sched/topology.c
> +++ b/kernel/sched/topology.c
> @@ -2977,12 +2977,16 @@ init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
>  		sds = *per_cpu_ptr(d->sds, cpu);
>  
>  		if (!sds->alloc_flags ||
> -		    sd->span_weight == 1 ||
>  		    sds->alloc_flags == flags) {
>  			sds->alloc_flags = flags;
>  			sd->shared = sds;
>  			break;
>  		}
> +
> +		if (sd->span_weight == 1) {
> +			sd->shared = sds;
> +			break;
> +		}
>  	}
>  
>  	/*
> -- 
> 2.34.1
