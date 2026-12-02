Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796212793;
	b=TbRVPDEVxpnRLB4LN37ngeHoszrxTEDQHWJwyEB6hDdK473jsnj8JAmIQCUrGPV1A2Se
	 32tZPvjawDn2YE+8Dpv1ujdrx+Yv5ulp02ts0Xtc3CQ3npHzJW91PiFfGSeX/+FUE46c0
	 8C3JIdCrVQtYUQowzEf3bEyroBqe1+z2HzuxzdcpcZWKHJrKF1ipUn5fS8GL5cqaAGDq3
	 auaq81kAB3KMkKX97Cyo0GYy6yF0iVSOglirLwuH/Vh2tewUkYuV2ifVfUKeAeLZ06rWq
	 QfcSVIMSAqR12rZUw/91I+FWIHmAvFUY8KpzsbG3FhytkXgeB5yMMkMjDV4w+wEr8nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212793;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=iTxsSMqh/U/cT9k5Rbl/juHjvSlp7xEziLUeh617afU=;
	b=Sa7cuSiaybKzuQtuytoLuwq/HhimTu/HeDiFBMQBEmuwlQ7abGO3fyC+dbyaU8rO4J8H
	 dMaQdvPHpcnSf5FirLt8bFPj6GACqMUW8sdH03RK0vcmyPxsBSljK+oQQn6OAK+3lD3iN
	 KS7j7C94R0R/fwL+UFf/r3mJ7ZQX+gvB6SjX6wSNjQ6mM85YZJsk1SY7xk52b1O8OKqSv
	 hOkXR6XtOqiUKOxsbvpoBOpMEOm7ZAwLjKRRDq4wxpaBzLGz7FW8xdiSg3Bpni/1MXXXP
	 2sBw+P/IV7gnf01Q8w4iRGj3xcn1lczPISy/h1FGUTdcQ9hJsbFopJ4+7C6HelX75AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GCQFpndL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UuC5ts1n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916A3606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 916A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GCQFpndL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UuC5ts1n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796212791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iTxsSMqh/U/cT9k5Rbl/juHjvSlp7xEziLUeh617afU=;
	b=GCQFpndLpQI8A0SOyfZbxyNQFvPYEyNoDCJD8MpAYKOp/R7c5H7lW/ojoBDAis0AnQE+3Z
	miUghopA1Uikwqk8x+ciTfTePLVFw7Vh5t0z2wFxHV1MizTsrjbkXbUDlD9AoHwfevtLQq
	3cHIuZ8nXHEW526T634P8S+jLLVXNVU=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-516-NU2dgf_mMzaorcZGHb-DkQ-1; Wed, 2 Dec 2026 11:59:49 +0000
X-MC-Unique: NU2dgf_mMzaorcZGHb-DkQ-1
X-Mimecast-MFC-AGG-ID: NU2dgf_mMzaorcZGHb-DkQ_1796212789
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b2fb1f981fso173208667b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:59:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796212789; cv=none;
        d=google.com; s=arc-20260327;
        b=Z9HJnksmqrSAsUBd3kupqIg/QvLPaytpYo1HvTQmT7zwWSj3Se4Y3ZoTCd2wLniwxS
         JJrmKy+Y5YXKseD4e2lzYnFTZJ1hE1GajwUTPnpngdM1namQWpb/JXlPLXMCULjMWZw8
         29mZh7DSq5R+a7RCi6OvBU19Xlyo8V11q1giPlgtUCEyFFybFfNEgmwu0uKK5/Ab1tIt
         /Ospb7dSNxQZ23wHFvDZY0592KnBe87IomxX2Zqdft8P8dfwVv0EmrMa1REiLRE8L3nB
         Ez+pRkf3jvl2mxkUNOqsfToimZSCIArxx4k6Mqt+i6+KCmAbb6DuvrtVotT2sqQjL/FK
         qW6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iTxsSMqh/U/cT9k5Rbl/juHjvSlp7xEziLUeh617afU=;
        fh=edgPhIPNwLuMtSkZ8jOjvHEuKRP8LYe8cz/I4RdnnBA=;
        b=NCaDNb1lVpj23KbG3kZNBFqAI0jTBWPrRsJG6Nxmj1uQyZqTAdcF+2pI8qmX0U3/Jd
         6FDkEYCal+3MWTchIkB0BHLwgkMFf4qrdGMdmE1sUW/9AtsdrVf/UNJ+giRlGf68e0zp
         8KGorxTbreEcjtcxyHAmqRuaHx+I02SC20nb0WTTZwRdycuqJ+ioeAceMBakEr7gjNOB
         ndxmrzCAduDmeByRk/NYo8qxyFR7BCcBtpRuDCo2Xs4rbS99gbVFaUDTsIAm02bK1qfa
         DdPdIvIJcG3ogix70QvRw/0A45m9hyvQ9HC2PhSNX+kfbWtTrHMtP23N2nEChoPPNTnH
         UzEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796212789; x=1796817589; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTxsSMqh/U/cT9k5Rbl/juHjvSlp7xEziLUeh617afU=;
        b=UuC5ts1nlNSIZpYnPzKCa6Y+LgirTkYeDAnr8tgt63EHslooS7iI6ZRQECByJinyj1
         mM2655dE3xOT+8nOwL3xMtf8d3m88j2L8LU5uXICMTszsXJV94BQp6AORJVzMpG2J7yP
         3XaP2yHpYRNNoYqDzDznRd1R773kfmF/hUAvFJ9RJTkWNktiGDyvDCfAgkETJsGRMrBU
         nA3kXbEBrfr7y3vmuum2Z3lsA7dayHcV0TTI9zb8VYUrvXepwZrMrwtJaoagYTjDY4A6
         MhvjGwfFalxECDYeNtv+VpcXwOUO3JE3rObwRYh8dTLj3bTAMYsWX/lUQp2MTUwRelsA
         /MSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212789; x=1796817589;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iTxsSMqh/U/cT9k5Rbl/juHjvSlp7xEziLUeh617afU=;
        b=R0WYk/x+CTVAAn8Jjirq2YA2VPxkrD63xP0MG3YJ+sm7bgYqrnMPxPIfEKsCeBOnNT
         FNXUUwc5v8AanRASv4YbSP/+e3f/xybLns+/MTfGite11YtiXFvwrOd0UfSaGA0vmADN
         HN//59MnPxxaCFP6UO1SJRBILh0jnZirEUywXZl9P0CiX2aoreRgfJWQo2AO9YeLmohp
         MlMt6GWjJXUvHSM+OEZ2LpB4plTHo8f5U0SohHagAxk2S9vKy9pMgwmwbE3vZXIoZ5Qt
         41S9L7AeKRQk/uxmsKDa8wIRfSW+4dwYJUUc3H7DpIV82335hVlzO/e8EHwdY/APl+3q
         q9jQ==
X-Forwarded-Encrypted: i=1; AL+hErHr87ZoCrEFI2tO8VtR7iNTM17mD2TNH9BRJNWvB86sNtNiLLUv/cN4QNrQy1WO0Xb0Ndkh5kpHy8gj0QY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qoMhb30R390qeUoYdyA4+aQzdsAttw90whV3rh86sYMYVOk6J
	CuGCB7YxXeHdqY99vJ82xeBMNNu5nZvrMoZEjZ0ft8tmhxF7akPyiB+1WhdVrLpo9JcsuXpTG4b
	P6nWsKH2IfddYdHD3HltcIWP2IzNd2xjQSqnmKPnDRBM72xwTpmR9E9ehcjIK5T4jTow7/EDF/T
	cbGDN42Ec0GDHfFO4CNUPa51InUhdcaqQSZs921n+y
X-Gm-Gg: AZFdTZdSn4slI8zbI6Tsp3QsxT4WVY6FgAP9oHQK2+8ZD4hwq4mi8k2+fakaa09RaOC
	kO46OVjos4JWnDlooes9H921M21oMVbi8N74Ro1V/BBMXw1zGulCUOneu87rsVDwwOkk+oqYpqn
	j4WhuzTzyV96Qe1ZMhg2ayYQqKRSM/Wo+bCWPq88iqjHJbM8F6gpC37cNy71yByeXtyDiy9ahQB
	NV4NRrFTfMWLOIE5vQ6zcNSVAHWhWDwq8u9rwiu0YNXJQ==
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr192666837b3.13.1796212789045;
        Wed, 02 Dec 2026 03:59:49 -0800 (PST)
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id
 00721157ae682-8b52044088dmr192666747b3.13.1796212788661; Wed, 02 Dec 2026
 03:59:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202003917.75965-1-evanfengff@gmail.com>
In-Reply-To: <20261202003917.75965-1-evanfengff@gmail.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Wed, 2 Dec 2026 12:59:37 +0100
X-Gm-Features: Aa3M54pYCPyC35xYGfkmUTvWVE9xM9VEwiIT8DolDjjN-Ei30MM6KHdDvZMCJ50
Message-ID: <CAHc6FU5_t4RuBkZkBgtSyVhk1iE+QNP0bxYZNM3hbZdy4T1e3A@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Fix the inverted barrier mount option
To: Yifan Feng <evanfengff@gmail.com>
Cc: Andrew Price <anprice@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

On Wed, 2 Dec 2026 at 01:39, Yifan Feng <evanfengff@gmail.com> wrote:
> For an option that can be negated, result.boolean is true when the
> option is given without "no".  So since the conversion to fs_context
> "barrier" sets ar_nobarrier and "nobarrier" clears it.  A mount with
> -o barrier sends no cache flushes to the disk, and -o nobarrier has no
> effect:
>
>   # mount -o barrier /dev/vda /mnt
>   # grep /mnt /proc/mounts
>   /dev/vda /mnt gfs2 rw,relatime,localflocks,nobarrier,rgrplvb 0 0

thanks for the bug report; I agree with your assessment.

> Use result.negated.
>
> Fixes: 1f52aa08d12f ("gfs2: Convert gfs2 to fs_context")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> Tested in QEMU: with -o barrier the disk gets 0 flush requests for 20 fsync() calls before the patch and 80 with it; -o nobarrier and the two remounts are the reverse.
> Found and written with the help of an AI coding assistant.
>
>  fs/gfs2/ops_fstype.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
> index 6ec47376aecf..95ac305e99ab 100644
> --- a/fs/gfs2/ops_fstype.c
> +++ b/fs/gfs2/ops_fstype.c
> @@ -1526,7 +1526,7 @@ static int gfs2_parse_param(struct fs_context *fc, struct fs_parameter *param)
>                 args->ar_errors = result.uint_32;
>                 break;
>         case Opt_barrier:
> -               args->ar_nobarrier = result.boolean;
> +               args->ar_nobarrier = result.negated;

I would rather get rid of result.negated in gfs2_parse_param()
altogether and use !result.boolean here.

>                 break;
>         case Opt_rgrplvb:
>                 args->ar_rgrplvb = result.boolean;
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.39.3 (Apple Git-146)
>

Thanks,
Andreas
