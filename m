Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513217;
	b=WsTHCgD4v1TI92V/hmUpGfzX4oPpw12KzoCo0vfTGp2uPtNYdRx17ybL6sPoP8xuEX6A
	 0A8ygDGOCu6HNNhdvP39Jy96yCIjSmPOoL7KwoIf59CIyYu3KcEEslcsZOM+HQCsl1yjw
	 6MOZBn8/yFP7L1oB+6vwO9riX/Y0BMRUpL6nS8bs+HO0tOYtkLJxoQBnS4457Wtt0+WlI
	 pWW/yusMtp17OWSK8DPqbmfXSbCnoIvqIKWKRyFrfT8scW6HDaux+tqsR+pSv6Gt1RlGd
	 bYKHkY35H+WMwIjlyaSX3XLDCF1vQon1A05KjeTVqKHY6PskbG6f203uBgTlETt9D7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
	b=pDt9D2tAK78/UvRNMI1Nqrvhqzjo29WIWfIhM23pXk3/oiirVlEX0mWnwmowoZc8iTDa
	 5JxW5vG9hST8dyS1rA/sF2cd8GUbMIniXglDfdYRIppMsG73HLA1eOq3m0nX2FVTd67kM
	 UGORjqO0ITqOlgo6Q7E0TugoRcT68n8hBBht4hp3zhOVusmSh3hl6ucBrLYj6mitBcUDY
	 UW09FqW0JBstRRPT4JMukiY9psDzGKBkYwP4pRBg9S36wLe0D2VV75akaUcHXh5c3TYLy
	 wLa6ljvG7MPB7CAsUuIoyK0Hn/9K8NSGoatFJJHKvXvEBakYeKBjmXpFgH9oYwwQvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="cEs0/PXq";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258FE606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 258FE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=cEs0/PXq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7247205e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797513215; x=1798118015; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
        b=cEs0/PXqsWemqZjmJvoJwD8Kx/+XUftXgEm/0vTnMOm57v8ZZXTNPz7CRh/vCPLRmz
         msG7ougUk2W7IY6Y87jrN7hpj5xpRoUNWM8kmB/ct6NhlMAdzhd9SX1YZu3UD+h9Zb6Z
         Ms1OMCUdm0RdSvVr45YP6/PAJeMgWwPAdFOmR1h5hVetAlKNKT4uPbYz9+w2C6Jd74EF
         x8IlR3OdPOkRmrxuxjkv1SlcVNUIw50dpB7m2+i/LLlFJLnNgsLdFmkNJ3CApnCWAJ94
         12SCVNrepWJrjZWqcPs8Pn13MzLcGnPO2Lpj8ZvICMp2zB9hPqP0eaHYiUhsrA2Oh7GR
         Hy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513215; x=1798118015;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSDFhUPExUaG9IpbzcYaCak8jMDesWT42N+DeH8kVk8=;
        b=BgS5dSPfxNAQ/KhjMGVYCg2Z9qdQbhdYidcGzBNTwfs2I5EDwzsKB7+V+1h1/VdRaf
         Tz+plzrhzx55DNAeA1fMN0YK2H9/N1gjmdxLYKFlr6uEnoSWwJhmymgIP6T3Z7Yojiea
         sjQ+lsxSa/222ecb0/oKyPbaNy8NVLiqBpqmV998+WF5uceinY9CKoYTBXoLVWrvBGZ5
         KqSqakursaZPd0IGO8v5ZAdRl9fsj5rknNLd+cOwExf14XY6r92G7ksLvs71GQQJ4X5o
         aJCOIuH72ja78jX6veKoUHYSalrdvo+/tOVFRs7mWGKisUTui9y685o+ZY4g9XomFNQ9
         nQDA==
X-Forwarded-Encrypted: i=1; AL+hErG+zp9qwjciuGWYwlUKLLogTnONfCBAAGGLajbwC8+Dnr9voKpoRuvbhWltl8jcqGzWhsJN5BHh6tFvvkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG3OFGhefcLR1g+cSd/6VGc4B8lbgogco0wSz4lf2bcEiVLjpX
	LreJqGHCRZTd4PiIM6M1lDGXDJLcvYJx7Bt1iv8t08b6oPyr9hYDO5V0Z7NJqYmD49k=
X-Gm-Gg: AZFdTZfEWHva26uz/fxKZkXkvxOqxsOObYpg1WFBOYH+MDNlnebT+Sxw9wMuTMVnKZP
	7SsOg9Mdv28epm8UGhaaZJVBqynK+PxbZWtUJaB2qK50t6sRKfnJAm2eNCN2Zvw3DI0y8lLrSVv
	L5JKZYbwPxFq+oQuugIX6ypZx2EyUUIauTTwa4aruW/F6VKD7UHx8iShh9eWscY6sW7TEom4SGf
	UNxQ9nSP8X/AJHzT2L2vR1eHAulMJZcVMcZg86ZgM23XqDccYb7497Wbd6+cvRGV+/xzWLvfVez
	9LkiZmROyxuRvtzlDv0dX59Vi9tJccgD9IgbP7FDAnJvv55KUvBEZxYcXzV7eFOfDXeRl6xH18I
	qALCDyvBf9iOvYWkdlovmIks92qga8l4ofq1zIuVoxhnXP2ig2WQo6mhCtKcEJr3QhnQVsqeUQZ
	gg5mOJj9cerIbkbrPa6JCIu3HUcIov3b6IpRPOx3EQUyTXlViHR86jCKfO4I1mO89PYQvl0h5t3
	E6yGrqmDGlUzctJaiPR4MYfR8RO2+PgtbUEPcm/dqIci3hPbZUwQ7AkBmrm8qwwTnZXvF+SIXQ6
	1UTaSudsQdqbg65utuCi+5FBIJiq197F5Z2UTm9gfCNdq8lwuwy2CO4Hdtm5EPTGWqwV4+YqPvT
	tnD7s4Nd9b5QA+WsKJg==
X-Received: by 2002:a05:600c:474a:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd9e0ce4a2mr33690755e9.21.1797513214951;
        Thu, 17 Dec 2026 05:13:34 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm174037515e9.7.2026.12.17.05.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:13:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 14:13:33 +0100
Message-Id: <DNN196H354X1.QDHRCUUFCCFA@linbit.com>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: shut down remaining device timers on teardown
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: <luob87709@gmail.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
X-Mailer: aerc 0.22.0
References: <20261207073845.508-1-luob87709@gmail.com>
In-Reply-To: <20261207073845.508-1-luob87709@gmail.com>

On Mon Dec 7, 2026 at 8:38 AM CET, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>

[...]

> Fixes: b411b3637fa7 ("The DRBD driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/block/drbd/drbd_main.c |  2 ++
>  drivers/block/drbd/drbd_nl.c   | 10 ++++++++++
>  2 files changed, 12 insertions(+)
>
> diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_mai=
n.c
> index 111111111111..222222222222 100644

What's going on with this patch? Obviously, it doesn't apply.
Please resend a proper patch, thanks.

> --- a/drivers/block/drbd/drbd_main.c
> +++ b/drivers/block/drbd/drbd_main.c
> @@ -2163,6 +2163,8 @@ void drbd_destroy_device(struct kref *kref)
> =20
>  	timer_shutdown_sync(&device->request_timer);
>  	timer_shutdown_sync(&device->start_resync_timer);
> +	timer_shutdown_sync(&device->resync_timer);
> +	timer_shutdown_sync(&device->md_sync_timer);
> =20
>  	/* paranoia asserts */
>  	D_ASSERT(device, device->open_cnt =3D=3D 0);
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index 333333333333..444444444444 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -4486,6 +4486,16 @@ static enum drbd_ret_code adm_del_minor(struct drb=
d_device *device)
>  		_drbd_request_state(device, NS(conn, C_WF_REPORT_PARAMS),
>  				    CS_VERBOSE + CS_WAIT_COMPLETE);
> =20
> +		/*
> +		 * Stop all device timers before flushing sender_work so a
> +		 * firing timer (notably resync_timer) cannot queue device
> +		 * work onto connection->sender_work after the flush.
> +		 */
> +		timer_shutdown_sync(&device->request_timer);
> +		timer_shutdown_sync(&device->start_resync_timer);
> +		timer_shutdown_sync(&device->resync_timer);
> +		timer_shutdown_sync(&device->md_sync_timer);
> +
>  		/* If the state engine hasn't stopped the sender thread yet, we
>  		 * need to flush the sender work queue before generating the
>  		 * DESTROY events here. */

