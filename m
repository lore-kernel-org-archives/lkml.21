Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521206;
	b=ybaunkWecSjhZS3PEJYMyCBBUroQFrDQ70Y3e82Y1968pWD1nudnIqZA2kGNotEt9zn9
	 kaXtPxrBxI1t3GMm+hbv6nC5hjLrHXoyT4hAU4vJ/GxBfqbYvAFTLHq1F1O3uBwMV3bq3
	 gQvt31yzQINmsSV4NJGk5UcxXVnjVAmFDVgoGeYw6jejddPzKjYmwVGQldxgg0edzajUg
	 GzfmgR082wmwWL/q2ILhtasWjCZ3Jv2dPIl05VUAryiWuI4JyILU1phYbS0X4ssxD66u/
	 qGiZ9JlSynmzrl6mwMpFxo1KrEbxzxFGoND3iakM43hVcvDPyo4/F9sdmoWplqp3UTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7RWAbaDmq8Tl3EZbIu9DAtcjv1goHwjFvfPysdQrjlg=;
	b=Ov4ufuEgCsS/dUczGaM6zRsZxyWtFMxbWT51cFNFrA4ivy/Wg8dwRKsH81Ljm3sAL4G/
	 dTRAqelUdqSuiznLOMlXfXDa5kNDV48dq7Jx1zSkYUgRuSHhioAlE/d52cFojkNc8WWY8
	 hnIky8abwizoxrtskKguqy1e/lHl/Qzj8/Z5uwfzZtt5RJZvuZ7eAIJUGZ4GwApA4aNt8
	 2AYE2iuWiL5G43IKqhDiMBi4CW2ccUNyegfXV4nMgSS3rZcdxT84JBBESQW/SilXhb+CQ
	 IX7ETw0q9SbmItmBvkXMYpp0DdEv68mwt/WvdyHiPZk0BZSwDL1PZWtLGWO0P8iMmmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2RwFZ8k;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13320606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13320606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2RwFZ8k
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9452505e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521204; x=1798126004; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7RWAbaDmq8Tl3EZbIu9DAtcjv1goHwjFvfPysdQrjlg=;
        b=l2RwFZ8kpsElVJ66fcCwGKFLbAMKZJcN8lQRncp2M1tueciiBPUc+w8ine0QnyJQbB
         +Cafg74t1zk+v4PxCiC4eFwxlmxwGxYXvoKJQlDmIIguWWTMrtVkORBnjgXLlMDoOqtT
         KdFtQQAl8UOcOoU4ysxjAlzE9NZDCiA674JTo/GvVefvHYpN573uunfPWlngPM6yhK/N
         Wuu8rHFc8dDIzyvKS3PFh7ycoXNDIQ0AR7Ud/DJoulmKqO3db0oocVL/g5nOMAmuuhM2
         A8ArnJNECO3TOHpYEpKFsuMDKlgz+PIV3k1PZpO4wfYmmOZcemq1yoi594qzkVkUPjyY
         6emQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521204; x=1798126004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RWAbaDmq8Tl3EZbIu9DAtcjv1goHwjFvfPysdQrjlg=;
        b=gLL1nK4BWLNfif8YJFnKsAOkIgf4jrWKld5Be0LdufwLDbHWJX06Y52OUbPir93jdX
         ZAa9h2ljjB9RNhMVFxJvPvdzu5HbEQHF7Q2EzIUQRo1a3T23hZtvb0/Arby5EGE5OV11
         OgTCzv79/dDSis+0vaA8kmQaDjR5Eq+CDok0Zqe8DkNKGFey2Xgs8RHBMH/E2PrVBW7a
         sDB+56ERuh1LRd7bNhNGUtOKpqQRRftfeg6ODV8ojM6qWz+g4GmMQ4OlwwNdNoXogWHG
         pwfxdyWOz4/HMQUZp8p72bYGQbptyJQ1roAIc4fVSXK9BXw572+CcgXF4IeKRx268SCQ
         hOBA==
X-Forwarded-Encrypted: i=1; AL+hErGDIPudj2AHV9r1DPFGIxSctEEXPnc7rcRAWjMMgfqfksI35I9WJYkL2wX/rA+BFz2exhcT8bB8WVESBkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtZMepBEO+58V4srXiXr3zf3yd3q2jOkSp+RwwA3R9IGiGOrtp
	iWFUqJLslK2N/NnOOjQlKLOvFKEdadgbt8/EfPN73wTxhSCMG9Q2NyUF
X-Gm-Gg: AZFdTZcGtx43Z20HBeeLwUW7t0pRJ8ddlifAP2sX1psb7aouLFriKrG1O9uUlY8q9MH
	vVQ1wqReeUjNOl4ocgu6go7Gsyjr5pv2jrXSQt1X5jpzN8UDKd0lREn6NjSqw9+Wn7zd6s3c05o
	Zd75HdKSebSRUsZQ07477DHEGEvmdNTAyJI6iB8/LN1achdrhOXm4819pNIOltLUKWHN93RpXWC
	/j0RTiSzq1MNdHmk1WfswHN7LxwCIzCHSpWD2yg7uCMBNgnG5L1PTzo/CULtd9UZlP1XhThZWlC
	whrjW1X0OxRVqUM4cGN0K5f74q46gGHTG6KUmnR2O9yFBFtaSIyDp9idj6qUiKhZrg+gewrMaNy
	hFXL8iX/9X14epPgydq6sECpmq/HobjkfqikswcmHvruAStR/4/sy06DkY52619vPISDQv/iE35
	dFhQYZx5SFN11MnXA5CT3puT0ww9nqwi2tQKVSDeUMZDbMabAQ47K+9hchpDNf10W1qoboNroIR
	UHVnUw63ezWjCHxq9YJyFxR++VY/awRAJNK1JzAHz42PB5oVAgPGXGc/8RbuPfgI5A4Kljqqs7F
	GPBGbFLsCkQSPXOxEmV2zKhdAlRvX1Es/KeR9Mgd4VCHz024zijDjFCF6/Bst8oHbct09lg7zvj
	d3mHOotTpD37Nn4NsRhCl1qIVIoVIfiePuWMXEF0lgYcYeraY4QqJC962
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr41798615e9.9.1797521203749;
        Thu, 17 Dec 2026 07:26:43 -0800 (PST)
Received: from f (cst-prg-93-56.cust.vodafone.cz. [46.135.93.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm207271215e9.5.2026.12.17.07.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:26:42 -0800 (PST)
Date: Thu, 17 Dec 2026 16:26:37 +0100
From: Mateusz Guzik <mjguzik@gmail.com>
To: jvozar@redhat.com
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, kernel test robot <oliver.sang@intel.com>, 
	oe-lkp@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ipc: reduce false sharing between msgctl() and
 msgsnd()/msgrcv()
Message-ID: <odzwmmyn5wiu6uvdcxzpswgvo4g3ww73dhd2ig6lzdy5kuboes@rcslyfclbk4d>
References: <20261217-ipc-false-sharing-v1-1-d08d73541dbb@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-ipc-false-sharing-v1-1-d08d73541dbb@redhat.com>

On Thu, Dec 17, 2026 at 01:02:04AM +0100, Jiri Vozar via B4 Relay wrote:
> From: Jiri Vozar <jvozar@redhat.com>
> 
> Two kernel test robot reports show large drops in stress-ng's msg
> stressor (-17.7%, -29.1%), bisected to commits that do not touch
> ipc [1][2]:
>  - commit 21c38a3bd4ee ("cgroup/rstat: add cgroup_rstat_cpu_lock helpers and tracepoints")
>  - commit 4fe985292709 ("rhashtable: Bounce deferred worker kick through irq_work")
> 
> The second one reproduces here (about -3%, see below), and the cause is
> the layout of struct ipc_namespace. The first one was put down to code
> alignment at the time and has not been re-tested here.
> 
[snip]
> 
> Results on a 2-socket AMD EPYC 7702 (256 CPUs), RHEL 9 config +
> olddefconfig, stress-ng V0.21.03:
>   stress-ng --msg 128 --oomable --metrics-brief --no-rand-seed -t 23
> "rhashtable" is the commit above, "parent" is its parent. bogo-ops/s is
> the median of 5 runs, averaged over 2 boots per kernel, booted in ABBA
> order; ctxsw/s (the system-wide context switch rate) is averaged the
> same way:
> 
>   tree                   without patch       with patch
>                          ops/s     ctxsw/s   ops/s     ctxsw/s  change
>   parent                 13.370M   614k      13.425M   544k     +0.4%
>   rhashtable             12.975M   659k      13.480M   559k     +3.9%
>   v7.4-rc6               12.915M   707k      13.535M   593k     +4.8%
> 
> Without the patch, the rhashtable commit costs 3.0% on this machine (the
> robot measured 29.1% on an Emerald Rapids machine with 256 CPUs). With
> the patch, the three trees are within 1% of each other. The parent's
> throughput moves by only +0.4%, but its context switch rate drops by
> 11%. For the msg fields the parent row isolates the counter alignment,
> because its rwsem and idr root pointer were already on separate lines.
> 

The kernel (or rather rwsem implementation) is not in shape where this
can be sensibly done.

I remember looking into this due to an unrelated commit regressing ipc
in stress-ng.

I refer you to the following:
https://lore.kernel.org/linux-mm/ek7v5vxht56g77kbojo35eqdcqdmxjvguf3tp5wnfydopbthb2@xie6b7r53ote/

Short version is that behavior of rwsems when faced with contention on
read vs write locking is highly sensitive to timing, where getting
unlucky enough will utterly shaft throughput by forcing waiters to stop
spinning.

The unlucky timing will differ between uarchs and thread counts and most
importantly can change over time as the ipc code itself gets modified.

As a result what you can clocked as a win in the bench may turn into a
regression later.

Someone(tm) needs to sanitize rwsem behavior and/or get rid of read
locking in the ipc path to dodge the problem. Only then one can be
confident in messing with alignment/ordering in ipc data structs.

So I don't believe the patch is justifiable at this time.
