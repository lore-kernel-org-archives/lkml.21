Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989639;
	b=b88BALJe0d+jEfYVvhDJt6+PeoJJmBgnYFBoeZStVgH0LFrm2+FFWnxdBD8tzVX6nkeJ
	 TRLnKjvcjqPEPt9np5jNDigmoNaASMZp8298OVJOZDUrsfWgzkW4NfFBM58a1IPZQS6xz
	 xfbZthUnsq8ySnpIycqfqlXwbIK9XRnI4Rt0tldKnr436dpUtO0n3P4OskmQxSXyvR3hT
	 J4N8w+nbdlyi2e66hG0Np4IyFqXUwRfC5J6IYq4MQ5d0/+BoSQA8t2FOjrDd3R+X1WSdN
	 byF3RCrT6p/UQyENyYUqqpWWXUXTnp+v87z/llZn/miuUmwUCs6kct/MES7zdOuXiwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=m+pXP+etNr6OY6UJIWwZXESHJE6sk1VYwnPwxeamr38=;
	b=5BTJRWvuue+7dPmcA6CbJLaoh7zH1kh7DWUftZRnS4DCrOdWLDsiCrNkcSlgg6/z4o5r
	 yr41cD+Emkd6qBJY+g+XfLdL/0wKASVwzbBly88IhG8odlCcJnncfUA0BWZe50c91TGC4
	 iLoBFK3tWKPkv7fdYGh1IgeS6F9F31gt0MU1pBETPXeHkIHaBz2g6XTbf+twPLqZPAnOT
	 T9yjS3FmnU5+nSeBxXTeQo4xlh18uJPwnXHKaNcG0vC+STxWkpfnR5A5O2sS+0XQkqF+L
	 P/RvAf2yWwvoTvDWLtP+mQILSfk71Pg+7Q+EDCO6+cDc7Db1zfriZ4/O2bUmGPR/yLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liARuWJ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86B6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liARuWJ5
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so1116496eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:47:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989638; cv=none;
        d=google.com; s=arc-20260327;
        b=qAgWRqTVu7k5OiJ+k7cCuQUUgsX5Le/tOVltU3V2Lh3z3AVMYDPFdeBUlryaeftclE
         FDOBfmIJm02rzbbv43gORbplp1l/mcyY/DDzh8l9aPcUanzHPUVmggYTXT5N95B+fstn
         PL4+/DiLEXnZNW85PaKbM1SJr2b83LnVzZ3cbhbs82f283V45ap5ZJlTRCoXwWIXW3f8
         tVtFAKnCPGKSv8s9TG58S6YQP6Ga8PjHwetB2uvY/+9eg0hzynltQDdHXO6I7BrGM9Oj
         q67wZvlCm1Ffu0pfprRAc1/5qNu48iMwMUpXVUlbNhBSI7uidXOFbh5vI3vJIep7M2K2
         SOdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=m+pXP+etNr6OY6UJIWwZXESHJE6sk1VYwnPwxeamr38=;
        fh=N8tBRN50gta3+Z+kXDKlH6CzAZj+tksY+mBhdc9fjUU=;
        b=BsHiAqwgOc+KkCAv0T4BbaHoQ1OFrKVYPZj+sqoLibtTzINUPOynuHuQPCCTF7cP5x
         Xl64yzRqzajDNBX/73s/BIxfUKMUNmUP7t+mrXBPcDOih6g3vkoEEvJMk8adRf/GUmID
         N3ycKYwAxviZXoy02IFBEtJ78tLjZj17eM/uz8pTutTGG1gEtles1wdtrDzmv8kpZIQf
         fPUT6UGIn/ztOz7T1ht4PC/BSIdXXAB1OA1o2uewRBUqiOGskXUbq76tK8GiBOr/DXVR
         dOagbR8Q+nZTq3EQLGUI02u9p1E2zB9v/Z5S3sQPYE9bkf+HAWbXzkzymNmfuHex5mxH
         5swQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989638; x=1797594438; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m+pXP+etNr6OY6UJIWwZXESHJE6sk1VYwnPwxeamr38=;
        b=liARuWJ5QcW7O8sy3c6+25pW6XdvBALpPCpeugreBBLEcT7nf6DUycRnc5sJH012Gw
         a7qScwa7i7nLQDTsdKIfxy/SMLLP8TtPBjxKJ3by8m3Rq6Db/dwqEAsw+spEiyt0eaBH
         LrPbKRK1iAIXrdiv/ac0n4KN0c8SbtmCekHI7OU+ObG7H0KdMK0H/Ub1avxSwrO0VOx6
         G6cmeHGutr3jevZCdfMeGdxnuiLNbr3B3UCcZlUJAD+/cjoysJmr+coqEr0vWoCYoaly
         WEeNo+PSXDNhMZz4nHzMyDL2a79hfVtshN6eAIU/y4JT6W5oFOk7Mpuwr3HvzPsXq+wy
         zQYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989638; x=1797594438;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m+pXP+etNr6OY6UJIWwZXESHJE6sk1VYwnPwxeamr38=;
        b=Tco3aTKb44Dn4ayl7onmDYo3XdsGG/wFyRArYCUrYWFKcIhz75vNLx0m2LbPJnTSmq
         gkTUrgjEP5gveqTTZYArlxDPv5ptCBKxIM367k+IAQzD4FmveQMq0u4liKl6TNbuv61F
         XeFzg6he6eoLRaU5I2XIwOWSbDd3t51dmrNFPi2Ja6uQS2+DX0BtnHBIn3rtnZyMHFiX
         CPJyghJtNg2hr/BxM1AvwmonPUDfsO2kea8Ah7Q72HpZFSuO+Wq+GlI/oSytHZuGkpw7
         KFnjw/vH3ik3J4nFngfxU3HcPJWcT9ENRyVg0FgOJAdiOxzjeo0+DhBBOif/yqc+uTZn
         Qxug==
X-Forwarded-Encrypted: i=1; AL+hErE1GOnZ8kExG6ysyp1boN1dgJHsEsqrv+h5uibXn4OEKtpHUGyyR6PVaY9BOJsumYJFYjcdF4EUpWEKgzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMq269cXY2dn/dRDlQ9NJ+9p0Tez51quhrVL2vZYrca0DIeKN6
	k29201wfRZOQo1JA2aO2a70XBL9irrI1jhW0tFA7q/6SqNsRx70i8FyMXyw0LXo2z5PZ+wwbK2/
	jcoJo5oGm+bsgsbh30uTX5VMugOc/vGs=
X-Gm-Gg: AZFdTZcAqJ6+UIEBTGydptU6/y0+/i0Evscfmv4mA2SffrC9UO3SK2OsDnBBAcW03Ij
	wZat8DdqK7m3TFRGqToA9xrcukbWLCxdHVvVPh6t6/vMUJz7cMjHQX/kTfU+ejN4lgxy1dcTJzc
	IEJhejDwOaSbcz1mmk0UdJT1grMkRrq/MsiEOLVfyNRecwIgM0PQBfdMUbgZe1/78k/TUokwKnq
	wIE7l664GHbohxaDFLWQoUmghpa523srnclcF1O2ubE5AW4I31L7sLG6BJa/6uwYqHUrEpOQIhC
	Fdv6V3yvaueDgXDe81G93GsxAtjvO/OQOC12CzcAcnbIlSgBKZgQFMd1m1wkqg77MWodCQSjFhT
	EwKTzlb+gt2S4tKyWSv+cJNwr7/V+HfMwGQLDaSF3yoNcW3jNy3FE392Z6c61rzbWD+doP+CCb/
	2kHi8NVaGW6fBM0xI=
X-Received: by 2002:a05:7300:b505:b0:367:185e:867a with SMTP id
 5a478bee46e88-389e36af60cmr2674092eec.38.1796989637608; Fri, 11 Dec 2026
 03:47:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-5-445fc6eacddf@igalia.com> <0efd463c05e57955f8e5790563c155dfdd247f74.camel@pengutronix.de>
In-Reply-To: <0efd463c05e57955f8e5790563c155dfdd247f74.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 12:47:05 +0100
X-Gm-Features: Aa3M54oYP6YUsHjw9mWJltEDZU1L5A_3ubDSd13mlisw6xg2wX9nqg_v4dauy24
Message-ID: <CAH9NwWdLDeP5PF3k=8M956=tJ0AWASmvuqhHR5fp5vmjTH8RTA@mail.gmail.com>
Subject: Re: [PATCH 5/7] drm/etnaviv: Change the GPU clock between jobs
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, kernel-dev@igalia.com, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>, 
	stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"

Am Fr., 11. Dez. 2026 um 10:51 Uhr schrieb Lucas Stach <l.stach@pengutronix.de>:
>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > Thermal throttling changes the core clock while a job is running. This
> > can hang the GPU. On a GC7000 rev 6009 I toggled the cooling state
> > every 200 ms during glmark2 runs and got 25 hang recoveries in 24 runs.
> > With this change I got none in 34 runs.
> >
> > Hold back new jobs in etnaviv_gpu_submit(..) and wait for the queued
> > ones before changing the clock. A hang recovery counts the dropped
> > jobs as completed, so it ends the wait too. If the GPU suspends while
> > we wait, the resume applies the new scale.
> >
> > The wait gives up after one job timeout. Then the clock changes while
> > a job is running, as it did before. The timeout is needed because a
> > hang recovery stops the scheduler, which waits for the run_job work,
> > and this work can be the job held back in etnaviv_gpu_submit(..).
> >
> > drm_sched_wqueue_stop(..) is no alternative. The hang recovery uses
> > the same pause_submit flag and resubmits jobs without looking at it.
> >
> > A cooling request now blocks until the GPU is drained, up to one job
> > timeout, and with it the thermal zone if a governor made the request.
> > The held back submit blocks the scheduler workqueue, which also cleans
> > up finished jobs. So the IRQ handler wakes the waiting clock change
> > itself.
> >
> Why can't this whole thing reuse the event/etnaviv_sync_point machinery
> used by the perfmon samplers, where we already have a clean way to stop
> the GPU between jobs, do some things and then restart processing?
>

Good point, I did not think of it. Will try that out for v2.

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
