Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643768;
	b=Qd7cTZOqHq6009K2vsKrZ2E7YjQguYQwP08Bwioa/4zSrHlCkbFYQx3vKoHztdsoosel
	 xFR1bOdJ3cdZbl32jBxyJ0xnJVpxIyTLZ3VWkatpqXlIYUh6hPKep4qJRHjHi/nIs3Wbg
	 0ES2VePvXl+BBm+TC241E4NxWqynPTvO5qIY9jnKdegmhy1cVdW8GuMA5MpzQOCB5ZaEQ
	 JDl+/n5vzuI0e0BZFHN1vC1r8cMr+m9nLQHvQTcaPrCHokzDDRoPMWBE3lpto/zcvoAnW
	 S/NxTsx+GS/muerByiZ3cg+/xlrvyyzo1Kj6Z6DmrQmrr4R3cAYbNQ9cInsUHED1cBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643768;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:In-Reply-To:References:Subject:From:Cc:To:
	 Date:Message-ID:User-Agent;
	bh=7qPiQsiqNhIQVSR62CSCJTYIbdL5ZiVt74NBlXuHQQw=;
	b=1ADz4E4oK93RoRX2fcVqHyVfsZ8o0pGi+2vI1z6a7lu39A8u+OtRF7/fCYRVMyqBg7oP
	 0R4Hi7qHNezQEQDAQL0rQSA+C74fv/LO/tSkQ4N7devf/SRpI5H8p0RjSbjLAhpjWlJYY
	 mctcYp6TvslSqGtRkJ/XA6HBbpDBYCtZrZpzCWqwyEYuIM8c9EYPnDQqlJqytJNzX5Lhz
	 fvs6Cg7vn7MPL3Kf9HD6R/L+B1N+GRfQ8vyY0PVSc1iCbYE2oB+OoG8RBk35PwYwBSiBT
	 o41j5Xuz94gVzyW50rX5Al6aj/uT2Wa2DYN1dC7EdhMPHVsXsc7GtfSOf4+Zq9fkRkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=JFdBjZti;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906CF606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906CF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=JFdBjZti
Received: from monstersaurus.ideasonboard.com (cpc89244-aztw30-2-0-cust6594.18-1.cable.virginm.net [86.31.185.195])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id B61FDC0F;
	Wed, 30 Dec 2026 16:12:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798643572;
	bh=CLbDQZsXofvGgJl/ehT0vJMxbV1xx3qdFCceGP3pq/E=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=JFdBjZtiXsWLb3VkFJL7CMfw+O5mNeYHcSZye9puHVoRo0p6RmiT3GVwrudsIBdWI
	 q/vnVYAeaOUH/19r6fuRNaXxiB9YVxi0HKTIOVDYRMzTWo0HxNGA/fjvEWiR66rGf4
	 kdfuKQfDdXjF8t6mLRBH/Wsqo3kQBzPI9MPCqo7Q=
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <azT9Uymkkv3X-TzW@stanley.mountain>
References: <azT9Uymkkv3X-TzW@stanley.mountain>
Subject: Re: [PATCH] platform/raspberrypi: vc-sm-cma: fix error checking for kthread_create()
From: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Florian Fainelli <florian.fainelli@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Juerg Haefliger <juerg.haefliger@canonical.com>, Dom Cobley <popcornmix@gmail.com>, linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
To: Dan Carpenter <dan@pereq.eu>, Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Wed, 30 Dec 2026 15:15:50 +0000
Message-ID: <179864375009.2788969.13258041125561278970@ping.linuxembedded.co.uk>
User-Agent: alot/0.9.1

Quoting Dan Carpenter (2026-12-30 12:47:15)
> The kthread_create() function returns error pointers on failure.  It
> never returns NULL.  Fix the check so that we don't pass an error
> pointer to set_user_nice() and wake_up_process().
>=20
> Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory s=
upport")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c b/dr=
ivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
> index 77a9b81de8e16..25564bdd4f1a2 100644
> --- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
> +++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
> @@ -349,7 +349,7 @@ struct sm_instance *vc_sm_cma_vchi_init(struct vchiq_=
instance *vchiq_instance,
>         /* Create the thread which takes care of all io to/from videocore=
. */
>         instance->io_thread =3D kthread_create(&vc_sm_cma_vchi_videocore_=
io,
>                                              (void *)instance, "vc-sm-cma=
-io");



#define kthread_create(threadfn, data, namefmt, arg...) \
	kthread_create_on_node(threadfn, data, NUMA_NO_NODE, namefmt, ##arg)
...
 * kthread_create_on_node - create a kthread.
...
 * Returns a task_struct or ERR_PTR(-ENOMEM) or ERR_PTR(-EINTR).


Looks correct to me.

Reviewed-by: Kieran Bingham <kieran.bingham@ideasonboard.com>


> -       if (!instance->io_thread) {
> +       if (IS_ERR(instance->io_thread)) {
>                 dev_err(vchiq_instance->state->dev,
>                         "%s: failed to create SMIO thread", __func__);
> =20
> --=20
> 2.55.0
>
