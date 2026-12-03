Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310049;
	b=lXvfjWw5Wd3d9FWm2HwDiAbqRISk+gF0u02Z5g0HQY6x7g9Dx2NAWrtXIyBCg83uMG/l
	 3TwyLYaOL4gQoIIeWvu2jNuftvQu6SeEPSA7TFtvP816XhH7HG+99tks4rmDeQx0cuGK3
	 rvdzHcgx7iohb8kT9wypz0btM/jmOTu36SnDz4ecZE6wkBIaR43xKCCB0yP9R5uORn09y
	 FlIKjZ8H5EX39Oi8G9xMIdIwZBA1RlrRDAIeg+st+f68T2oOTP5362BCDFmjBUSR/mo1t
	 bW7js2T+1Ntt53VxjfXeH+O94Lalz45QPxYHiZqgPMa0guZIkzv/9gAqIUZ1quAas2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rp3l70YIOgTDdL0iSM0jLFLwUH82h+ISGnznznCdfuI=;
	b=im60zBQXznfAWw2+zZxXqF4M8mtDuqXP5j3ln8Hyo9eAAdn0CdPmiMKtgkeq1eqqovLk
	 4PS9WwquaHyVIEw9C33VYOHUBA5RYU/+dr3Mi7K6uVBj9WBfVSo4V9k/n12ScJCyNbgYX
	 2+hv27eozM7708Oi332bLmIdwItqEXpY2E5MAI/paAIQak42HTtIujOMq17hk4gsFZ6UZ
	 cV3IIvv+rzwfc7fF7uXzLprYQXlV/rozKsPxjdBqRdY+/cUxM/NKH9ggHhbUDZWzwPznr
	 PCVeDSfsqVfmH/bowP5Ffu4za+sKHZNfnYkM1IY4ws9B0K1hN/EV1TOPW0XLnh8kKAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=S6+D0MPE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB9D606A6B6
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB9D606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=S6+D0MPE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f020d0169eso72717905ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:00:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310048; cv=none;
        d=google.com; s=arc-20260327;
        b=PYutdrhR/Wn/8TKSSoaSEJHpvwEer+y//93QqxdXNGuCzJP52FOdtFkMsK5qyIdf8W
         ahzjfm2hOKoNkWMfXY289wq3lBwbb/7k5ferkVMV//eKLTAPbe7zJc4SacmuVW0byTGG
         fDgTXxHLn171qG9YqfgZgkj6wMFlaQUW/PRbnTWm4Ba45S+s/mHpM9ehBDyMHNaqL7nm
         fZOvvP/2LsblCtTaYLtwERbtqXC1QBZQgYTN8OZ5MpYYuUgxI5Pr4W387Mgs8st/+5+n
         bw8bRVaDv4Mx53NkWwtYslIAZKTUZLBiMDFAcSZKXG64pWVr6y2ZYjDXJZezp55cZf99
         gUCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rp3l70YIOgTDdL0iSM0jLFLwUH82h+ISGnznznCdfuI=;
        fh=guodBxb3z0Bql69TFvVrfzeW83iF4i1lCoPCUY+Dw4Y=;
        b=eAEejxV+DoHCwyCuw7vqC1bo0a9qzhiwNudI63Etkmo/BPSeaeMAqa+sONlHv9ekJJ
         6FTJngtxPOTVbH+XTae0/fo+II0cErLGvcKvaQYgZmWCO6BLiQaLny8Qg2CKdfnsU3bs
         odbC/iC1zT/7a/FSeKrT/IVJHsRElxJQKOxuFmV2JzdHxkHtOGT0RPYH1zjBPXqHwLUs
         GGyr3E8nRkkeLttiWxt/7b8cdc/tp83G/vTuluXNLZNN6UqcHZz4f203EZ0JmGkd0lLe
         7tNR2QIiP48LlssaDDqll7QvVQWuXGlW6+p4/BJ/tuuSnlv0mzhtSVQB7eXzl/Oj1tDr
         c9wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796310048; x=1796914848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rp3l70YIOgTDdL0iSM0jLFLwUH82h+ISGnznznCdfuI=;
        b=S6+D0MPEGtse2c6fXLPQ1REZLSi1HGRR2C6d8Df2QGSTXlo+YhufeEbRnZ/DsBAPJE
         jniV0w2x74Udr3rD7wsnsl44Pnl3VcsNkwJGYaa7XkBy6dcXqU89qTlKj6G0Xrjfexyj
         V7X9oRRccRLweDq5S18UH0VpvtvskoJte1eQs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310048; x=1796914848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rp3l70YIOgTDdL0iSM0jLFLwUH82h+ISGnznznCdfuI=;
        b=Ik+Xiuq6LPgXfH9mPAqDyjBrkDyIVsgcNJYZmldYpiFjPpVoxsusBHjwr5RgWDnUSt
         ep8Ne+MQ9NbsDeEd/monXegl3ckkN+GKXkM8UII/dNAIrb9klb/QPZDrlcDrNzOKWsxn
         bF9cLYynf1RnBDKFwRvK29dk9kL39QDzD0uTzQr6GuHNJFp7aNdLKAEH4lRkrk2mJbD8
         F0B1iZ+XS6SSZJaWlePfGGkXWtiODLtxt4Lch1SRnN9CPMMeJSjIhxEnEQ9c+3i6xAte
         v/RP1xOp4J3X+gUDlXXCBTseKDfsvlSiSxRX9IswbC8B6q4HdeyFNdjdeuVZ92vb3Uq0
         6pkA==
X-Forwarded-Encrypted: i=1; AL+hErGaT8Lh6t0a4wk7GmRo7VvczI5vaTS1dBxDGFti4TJaMTn9gTAWg733Xx3x78z1sXkodkjxX91U7ZWbWPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+n+nqQ/uJtdJb08DMmRBTTxcN6SWuywYTePAsm7p3/6g9qiDRQ
	ugP13wGE2n6fd63b3BnQUO43NyFoCB0Lcj414twcyXGhHOBYKDQYYQOUtjF4FpaCR4fn1qJw2TI
	eFED9uK9UhVts7DG27GrUHvLIhRN5DEHBUfm6v5JF
X-Gm-Gg: AZFdTZen99BESoYEYRQZWzOytTYUNxsf8pwGXrPnSgYpH/bcyQ814+pQ8jN2izR6hFu
	NAfgM1s53xp9tmcHGDgFsS1RXgPR46dMUZcNNWYBqfRlAkHL0k8uUl6mpHh4qJsFwA/5RR3+RSB
	fcnFaObrAPAv1QZhdmtpqjQlCFMqdEBKeu0oATBXeMJ/f0zJHTLKSvKnV2PQ+G2YqRNqSFdghnA
	qJcnhHZPU8TdnN7tgm2oikGt29cUyOGOtDIUfQT1hFSFLuXrwG1wiQjYTcjbdbB2oZ3v3749PJb
	28pO88+9IH9jT99DfXFmJJpK+sEzaZG+mQX0BhVtSzSj2/F+5WUoFwtjbSRSd7f4UjC/TXQg8PP
	IF5qcBKma56dEYezpplevMif3nZjDi7D1ram4oP9DIS+cQBNPcPyQP5ZG5AkZIFV+K8Q=
X-Received: by 2002:a17:902:cf0b:b0:2ed:4c7a:31e4 with SMTP id
 d9443c01a7336-2f03ef59365mr444744895ad.1.1796310048221; Thu, 03 Dec 2026
 07:00:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202220649.4142702-1-jthies@google.com>
In-Reply-To: <20261202220649.4142702-1-jthies@google.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Thu, 3 Dec 2026 16:00:36 +0100
X-Gm-Features: Aa3M54pEQ8RSGXMOOz0BhK0tQsXnVzquLhRHUNlVP3Hk5beINiq6dDaXeTVQ8V4
Message-ID: <CAMMMRMd9wZofErR_E8B+TTLpnD6_YjmC2tmyJQnqwi03201Muw@mail.gmail.com>
Subject: Re: [PATCH v1] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Jameson Thies <jthies@google.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jameson,

On Wed, Dec 2, 2026 at 11:06=E2=80=AFPM Jameson Thies <jthies@google.com> w=
rote:
>
> During ucsi_init(), the UCSI driver registers each connector and queries
> its initial status before sending SET_NOTIFICATION_ENABLE to enable
> connector change notifications. If a port's connection state changes
> after its connector is registered but before notifications are enabled,
> the PPM does not latch the connector change in CCI and the event is
> lost, leaving the port in a stale state.
>
> Move SET_NOTIFICATION_ENABLE before registering connectors so the PPM
> latches any connector changes in CCI during port registration. Keep
> ucsi->ntfy unset until all connectors are registered so early interrupts
> are ignored without sending ACK_CONNECTOR_CHANGE, leaving the change
> in CCI for the read_cci() check at the end of ucsi_init() to handle once
> registration completes.
>
> Signed-off-by: Jameson Thies <jthies@google.com>
> ---
>  drivers/usb/typec/ucsi/ucsi.c | 21 ++++++++++-----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.=
c
> index 9e453d216c16..ced04c2b66bb 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2126,6 +2126,13 @@ static int ucsi_init(struct ucsi *ucsi)
>         for (i =3D 0; i < ucsi->cap.num_connectors; i++)
>                 lockdep_register_key(&connector[i].lock_key);
>
> +       /* Enable all supported notifications */
> +       ntfy =3D ucsi_get_supported_notifications(ucsi);
> +       command =3D UCSI_SET_NOTIFICATION_ENABLE | ntfy;
> +       ret =3D ucsi_send_command(ucsi, command, NULL, 0);
> +       if (ret < 0)
> +               goto err_unregister;
> +
>         /* Register all connectors */
>         for (i =3D 0; i < ucsi->cap.num_connectors; i++) {
>                 connector[i].num =3D i + 1;
> @@ -2135,20 +2142,12 @@ static int ucsi_init(struct ucsi *ucsi)
>         }
>
>         /*
> -        * Set ucsi->connector before enabling notifications. A connector
> -        * change event can be handled as soon as the notifications are
> -        * enabled below, and ucsi_connector_change() indexes into
> +        * Set ucsi->connector before setting ucsi->ntfy. A connector
> +        * change event can be handled as soon as ucsi->ntfy is updated
> +        * below, and ucsi_connector_change() indexes into
>          * ucsi->connector, so it must not be NULL at that point.
>          */
>         ucsi->connector =3D connector;
> -
> -       /* Enable all supported notifications */
> -       ntfy =3D ucsi_get_supported_notifications(ucsi);
> -       command =3D UCSI_SET_NOTIFICATION_ENABLE | ntfy;
> -       ret =3D ucsi_send_command(ucsi, command, NULL, 0);
> -       if (ret < 0)
> -               goto err_unregister;
> -
>         ucsi->ntfy =3D ntfy;

I wonder, could the compiler or processor reorder these two assignment
operations.
Perhaps it would be better to perform the ucsi->ntfy assignment
later =E2=80=94 after `mutex_unlock()`?

>
>         mutex_lock(&ucsi->ppm_lock);
>
> base-commit: 9357829ac604c28510b71b154cb6630af81226ff
> --
> 2.56.1.911.g883d8bcb20-goog
>

Thanks,
Andrei
