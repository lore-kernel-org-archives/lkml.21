Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798135873;
	b=u03tyR3Ly2s4ZtdgwPsbQ3DN/kPZkBFpjgCUMrSDydWRVCFYMw3IrIxGUx14ZoZG7FMC
	 FUXqot5hAF+8dyVJjGkWTKfBBp/WRZREYVoBWMSoXOlf/HsXzz8cg/Gmg+0CDeDoQ+8TR
	 RAlnoPfIfP/Y4bbpalJX3y/sOGLdeL1Vslh4ypRFVW7g5yUPqi+Zfs/qgC8yYJB7RSV+M
	 3LObw1hHSa8+k22N42HDdk0rkMmlGpAntq92eYwLuDqTfPx8J6/vBxnFVLF10du5m/ymO
	 gqTwx1fTWUa86ylOe1pF9wrAJpn9SMDFbnMwmWmdlKqxba6n7cX+X6ugavzUPIbyM5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
	b=OXHX9sNSLmFUQ7bbsDGneCa6Ok/r1CHjriw/KFb3/v4AXv/gZNVBYKyUVA2pxKpm3ggX
	 yDGGatrhGZxZ/TVX8DW5wIRGZJBItx2yEgMbWBsAChOnJyqnVVKCzJhgeL+Ui6XNTqMF2
	 igjT61ERQU6On23vhyJo2suoMxoQsQAWph83ksuxsQjwlXzNcAUC9VhQrWWrAzDhTflc6
	 Lo9ciRP8GKs08y79HH5ADuFaiZtu4dnzKMZK8syAEWOrGmRFaZoFaAccOwHQDAIJdX8TB
	 XX41WAl8bq9F+4BrrTDzxLkijjgyMSMm/UHLSnpNeGqw0YChnWwn1Trq/DPMyJOrUMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6F5606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL7nv848
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b7a47e4595so29917137b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:11:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798135872; cv=none;
        d=google.com; s=arc-20260327;
        b=afUUisZxTGWzPrpv51X2cn3XGA3tGTKWxCwIdYpKB3yBkK951ZcHxSS1nC3HBBROip
         IkfB3Prm01FhR1E8Eq+P7JNAxQAPEIW4HSsElWBVm1x+eVxawMbxEC7JDhsInjFQzkGP
         M86znEe+MnYw94i7cMGSMR6cwtN6mWNAtmaK4mUGRJzfncdbusVE8ZVo4U22HO5fxsr9
         DLE10Vl33yY8XO95S6qhcSN8vBqsB556VIS/QLrLdv+rsbDAZODaxpFnqEQ7/6RTlcpP
         rqOoak6ileX2ruAQ2Dp4JBEdFeoT/mGXjSFakcgu7DYsvrrr3DeEBwFHouV6F9dbGbFu
         GueA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        fh=DJejCRqkFD6ztBOaV8MgHNr+wUERCdnMxZ5S/BIpIUY=;
        b=kQMLql5SLtRDLsdrecETxih1a5ZQ3lyfyTyYqok4oXztP/aPVoUasKHaliLgdZLryl
         jzClcn5M4F4jyaavr2lzHsADlYFzT/07gAcBTOEwMY6gqxA0Pqq4tujIX3B3vTKcf7on
         awxqRwMn3bkoAumXf3ONzJ6k2LzmhR9XyaaNmqerv8lL9YaIa6+yb94wiHugaAIxnvS0
         Q7ucv8rNeY75ijFN875sQGAlJtWUdLek8bJmMuuvWk2plyx4nIeYsFdh/J8gAYvwK07f
         FN2DH3Yy6SrLCLreGppphXa+MOfMs/weDQnPsJvp3QxRefgw6Da1FdsEtjMWA5rVZO44
         khpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798135872; x=1798740672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=iL7nv848tueVXtia8tjMAJmSYGP4hgAN/HwTVUa95Q663L4Ber/ph6fecsneuxiM3Z
         OtXWEEUOMTFcOwMkpU7sN350in98CuQQb0nv66TgKbKfTTneTPac1bCIzIc1Tz5uIOAh
         m3Qys/vaBXBIc6UQUVbNBMStbQ0eV+FexANd2/bl6B/bjecin8nkH5gYLyPxvFtNe8bA
         rY4gosiqxXDaUIMqu/aYu2QzEAZuVYd6mkI3lrGIP1qK3AHZqHhWmJJ7DEk6gTpr3whK
         PQYwo2HYjL5grb/9zd71/qNRw7f9YvSl9vzGM+okuN+wOC+zhWNO9evzIFS1aTEWSohU
         nA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798135872; x=1798740672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e59a9hQKdEfV8+sn+PQPxfzkfNVYc65ZAsiWHRmuMgk=;
        b=dVmKsDZcTzDZFaFRYoaaMC8ZpmQORIG+m0McVlgs87IevMLyx033537MydEjF8jhKA
         fYSRySeHyCy3SoLMZaYbOK8vMhS752wVlJANF+OM1dmWFFwRCWa13sQcG7bTPIF8wCCJ
         LBbGOxpJrdcbxmTmfR/xuE9o65AeuqUfFb95jGMGUx83Y/gAZt1IrvESedhAyJXSp1zN
         jGjWgGSFg+dXF+vstDiCILPXcKXipo/Z6BoWm91XnRvLt9VC/Pgzz9qHxzgLgSW41chx
         +cw7FMU3RgZLyT1SEkE+q19PvQtGIYA2fr/gwC+V2LpXBHZxymE+WZB1qX73cTzVof9S
         FMkg==
X-Forwarded-Encrypted: i=1; AL+hErH2Hypxgk9B5TXp8SY0TNc/giOARBAwVftycNEIpOS70CQtUDxJMAwHYw00gW/mGdrzLfm6fSRdTUyFD2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEEzL2rAx0/52K/5c9tgR8FxnjQ3iPWol4aFOUBDh+lqzQjzWl
	1hQ5g8DvfjkngXRXkcKRLh+3B0aVHV9W2EVgtWGcb4QpPYITii61eVkDUBBJEzkxFbAtdJA4zMH
	9SZTsgmE5GR9NZETy4+8Ss3z8efxXQhA=
X-Gm-Gg: AZFdTZfaa/peX/swxpOb7Acv9Htr4PsB94i35tNRHrIb39T8fAsDjsiNEF+GxIaAU8G
	1EA2UgUpaK/Q8qCahuPTkOAdMlKPszg3MmZqQkc2WiO/ng/3uWy0bdkjD2Zu22yxvyG0MyJzsR+
	0HUxS3JAy8tJcTxe+ls4xbrDLLxLZOIZ4SbCeCzVcIyCRqc2ETbEn94WU2lTl3eJ/AoH/5NH7kG
	xKgP4SvVGqrNMgzB2OPADANZP9BXb/Ftd19vzfi0lJjl1zjXjjDWWIT0pT26YtwBdvlnEG9Mp2n
	TdEQ7Er88OKbTr6oVqcljmUjXLPLmZwyQt4dAGBXVm/GtnCp47jTnioIhHFdp3tSwSPonsDfdlG
	Eqg/tVjyFxz5Xwiir7ATkAQOSn8BuZD8ft8Nf15oJv/vLp3HaXr/7JQ0yxhY/dy5knwaTXLnMnD
	x6KjqzL5O5tzGnfwg=
X-Received: by 2002:a05:690c:3349:b0:8b9:cc9:eb1f with SMTP id
 00721157ae682-8b911a7829dmr37110537b3.28.1798135871788; Thu, 24 Dec 2026
 10:11:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223190050.2063989-2-bestswngs@gmail.com> <20261224053439.95347-1-mjambigi@linux.ibm.com>
In-Reply-To: <20261224053439.95347-1-mjambigi@linux.ibm.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 10:10:35 -0800
X-Gm-Features: Aa3M54p22imoVNrOfbQUwTkMzv2Zev3m3ym1PmusVRAE_-onK00YXBYJ2lbnR9w
Message-ID: <CANgPUi3y2Y2wGyhdNnYu0rSTF7z1KL6t3T-jvLmgeVBotgV0YQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: reject CDC messages after connection teardown
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, 
	Sidraya Jayagond <sidraya@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>, 
	Wen Gu <guwen@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-s390@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:34=E2=80=AFPM Mahanta Jambigi <mjambigi@linux.ibm=
.com> wrote:
>
> On Wed, Dec 23, 2026 at 11:00:51 -0800, Weiming Shi wrote:
> > diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> > index 32d6d03df321..499a2473b79b 100644
> > --- a/net/smc/smc_cdc.c
> > +++ b/net/smc/smc_cdc.c
> > @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, =
struct smc_cdc_msg *cdc)
> >       sock_hold(&smc->sk);
> >       bh_lock_sock(&smc->sk);
> > -     smc_cdc_msg_recv_action(smc, cdc);
> > +     if (!smc->conn.freed)
> > +             smc_cdc_msg_recv_action(smc, cdc);
> >       bh_unlock_sock(&smc->sk);
> >       sock_put(&smc->sk); /* no free sk in softirq-context */
> >  }
>
> This closes the reported rmb_desc UAF, but the failover_validation path
> still bypasses the new guard. smc_cdc_rx_handler() calls
> smc_cdc_msg_validate() directly for those messages, and that function can
> queue abort_work without checking conn->freed.
>
> In the close path, smc_conn_free() holds lock_sock() and calls
> cancel_work_sync(&conn->abort_work). If smc_cdc_msg_validate() queues the
> work before the cancel, the work can be cancelled without running, leakin=
g
> the sock_hold() taken in smc_cdc_msg_validate(). If it is already running=
,
> smc_conn_abort_work() blocks on lock_sock() and cancel_work_sync() waits
> for it, which deadlocks.
>
> Can you cover this path too, or clarify that it is out of scope?

It's out of scope here, since checking conn->freed there still wouldn't
avoid the abort_work deadlock. I'll clarify the scope in v3.

>
> > Reported-by: Xiang Mei <xmei5@asu.edu>
>
> Please add a Closes: or Link: tag with the report URL here.

Sorry, there is no public URL.

Thanks,
Weiming Shi
