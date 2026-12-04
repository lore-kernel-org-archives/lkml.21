Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349946;
	b=xjeyi1X0fB+6MkWO1zfq55YMoSeLIbPLvlYc+3MclSNSx8G47/sPZoHcEMZX1lncjka5
	 xx7PtMu63tNQgVBWQ8jSXTW73l3PtdxgSlBwPd0fPX59TJDkRiIj/ps8ajMVUtWa9plZP
	 vfpm6vG6btgBs5C7r1ISiU9At7pxoZULnAgcY5q8Lac97s83r1n5O0yXwNpRNCEhkn3QQ
	 ge1WkiLaIgcRLgzexZq4leQEdv+FjVtrphkuGqjGEZtJ4SvSktOF+sDRe3RHzWR87RW1m
	 DU7MTod++dUlqRWkGwhGiU8Qq4NRvzUdMVHl5TS2yBvAbt4Lb+Dqwidm51Od1K9Wr7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349946;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=d6pBKPc6mFfFiE7BC5LToazOAgIGe0hR1Pnwr6N530Y=;
	b=TWa9ID2dyfD8IdOtlhGzoALOQPM2QLDSbkxsV8gB4d6mN3kNGgsvH26+56ga7zQ5/jPS
	 9kAq+Q2eF1R5jnDbYwQ5mwxCFBvrAfBmpsPFJfHj/w0n4iynF7b8MSYExDMHGr0qmIBAq
	 yUtU1vvCGMi5Bn6wzGZ++9ZWCvuaGr7tTCSyWSoF9d3U1B+tnbHaPSyKs7vx60JChs7G3
	 e5J3XjdJY2QO2jn5qHA1/bmzOWykFkDU2uIPnc9ELIExi5aPUBzsKug07FO6GxBsBezrz
	 nPryaGRbMGnL1DjyV5TJCIJeOijXEHqlkJdG6d45jAIQHitYEqN1J3Y3K6b/RLRCTbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=D40vZ1oR;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=YcYFHJgJ;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15A3606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=D40vZ1oR;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=YcYFHJgJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796349944;
 bh=d6pBKPc6mFfFiE7BC5LToazOAgIGe0hR1Pnwr6N530Y=;
 b=D40vZ1oRdfybBJ0BEj2rYhSt7uCLZUd5Z63V3Qj1bhQ/CSW50nMCxzljd54sl2mGohTGzOHLP
 +fl9HT0RE4r95SkoqXWTg7r3woh9Gm8mM/01WZed/qv2aVAxvqfljC7ZAJ9bHK6m2e9YDOZnlom
 CeZ9RrjkbEFC792USiq+euA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796349944;
 bh=d6pBKPc6mFfFiE7BC5LToazOAgIGe0hR1Pnwr6N530Y=;
 b=YcYFHJgJiuVNFhOXj54HE5Hk5KRuKvUf0Lf/3vYVgKxgjuZuSkhzf1IiB1l7hKrExXjL2uKoE
 t8+7zu7lgss2LP9Hhak0KnWLIDeYw8OYOwpUT7bqR0nspiJf83rMeiGs1zGBP+hKNeYTYpjF6Sh
 3cuTomWsUD2WzYq3UfpHY/c=
CFBL-Feedback-ID: 6b121ff7bb8941327af6faa1:199cfdcd783190077e5d48b94990acc6
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b121ff7bb8941327af6faa1
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <b59b4034927ee1a67529b4f952e0e9fb3b66a9e6.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/intr: do not unmask hardware interrupts
 while unarmed
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Pufan Jin <cyan2254650260@gmail.com>, Danilo Krummrich
 <dakr@kernel.org>,  David Airlie <airlied@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann	 <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	nouveau@lists.freedesktop.org
Date: Thu, 03 Dec 2026 21:05:42 -0500
In-Reply-To: <20261129053008.70733-1-cyan2254650260@gmail.com>
References: <20261129053008.70733-1-cyan2254650260@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-fixes in a bit

On Sun, 2026-11-29 at 13:30 +0800, Pufan Jin wrote:
> During device initialization in nvkm_device_init(), nvkm_intr_rearm()
> iterates through all legacy subdevices and calls
> nvkm_intr_subdev_add(),
> which in turn calls nvkm_inth_allow() -> nvkm_intr_allow_locked().
>=20
> nvkm_intr_allow_locked() directly writes to the hardware interrupt
> enable registers (e.g. PMC register 0x160 on GP100/GP10B) to unmask
> the
> subdevice's interrupt, and nvkm_inth_allow() then restores local CPU
> interrupts via spin_unlock_irqrestore().
>=20
> However, at this point, device->intr.armed is still false because
> arming
> is performed only at the end of nvkm_intr_rearm(). On platforms where
> the GPU interrupt is level-triggered and directly wired to an
> interrupt
> controller (such as Tegra GP10B using GIC SPI 70), any pending
> interrupt
> assertion immediately triggers the top-level interrupt handler
> nvkm_intr().
>=20
> In nvkm_intr(), because device->intr.armed is false, the handler
> bails
> out early and returns IRQ_NONE without reading, acknowledging, or
> masking the interrupt source:
>=20
> =C2=A0 spin_lock(&device->intr.lock);
> =C2=A0 if (!device->intr.armed)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto done_unlock;
>=20
> Because the interrupt line remains continuously asserted, this causes
> an
> immediate, tight interrupt storm (100,000 unhandled interrupts),
> leading
> the kernel to disable the IRQ line with "nobody cared":
>=20
> =C2=A0 irq 142: nobody cared (try booting with the "irqpoll" option)
> =C2=A0 CPU: 0 UID: 0 PID: 361 Comm: (udev-worker)
> =C2=A0 Hardware name: NVIDIA Jetson TX2 Developer Kit (DT)
> =C2=A0 Call trace:
> =C2=A0=C2=A0 ...
> =C2=A0=C2=A0 handle_fasteoi_irq+0xe0/0x180
> =C2=A0=C2=A0 gic_handle_irq+0x3c/0xc0
> =C2=A0=C2=A0 _raw_spin_unlock_irqrestore+0x18/0x40 (P)
> =C2=A0=C2=A0 nvkm_intr_subdev_add_dev+0x6c/0x88 [nouveau]
> =C2=A0=C2=A0 nvkm_intr_rearm+0x138/0x1f8 [nouveau]
> =C2=A0=C2=A0 nvkm_device_init+0x118/0x290 [nouveau]
> =C2=A0 handlers:
> =C2=A0 [<...>] nvkm_intr [nouveau]
> =C2=A0 Disabling IRQ #142
>=20
> Fix this issue by:
> 1. Only writing to the hardware allow/block registers in
> =C2=A0=C2=A0 nvkm_intr_allow_locked() and nvkm_intr_block_locked() when
> =C2=A0=C2=A0 device->intr.armed is true. While unarmed, only the software
> interest
> =C2=A0=C2=A0 mask (intr->mask) is updated, and nvkm_intr_rearm() will pro=
gram
> the
> =C2=A0=C2=A0 accumulated mask under spin_lock_irq() when arming the devic=
e.
> =C2=A0=C2=A0=20
> 2. If an unexpected interrupt arrives while unarmed, explicitly
> calling
> =C2=A0=C2=A0 nvkm_intr_unarm_locked() in nvkm_intr() to silence top-level
> =C2=A0=C2=A0 interrupt generation immediately.
> 3. Marking ret =3D IRQ_HANDLED when unhandled interrupts are blocked by
> the
> =C2=A0=C2=A0 IRQ storm mitigation logic in nvkm_intr().
>=20
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/nvkm/core/intr.c | 9 ++++++---
> =C2=A01 file changed, 6 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
> b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
> index f31aca949..0397a630a 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/core/intr.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/core/intr.c
> @@ -91,7 +91,7 @@ static void
> =C2=A0nvkm_intr_allow_locked(struct nvkm_intr *intr, int leaf, u32 mask)
> =C2=A0{
> =C2=A0	intr->mask[leaf] |=3D mask;
> -	if (intr->func->allow) {
> +	if (intr->subdev->device->intr.armed && intr->func->allow) {
> =C2=A0		if (intr->func->reset)
> =C2=A0			intr->func->reset(intr, leaf, mask);
> =C2=A0		intr->func->allow(intr, leaf, mask);
> @@ -120,7 +120,7 @@ static void
> =C2=A0nvkm_intr_block_locked(struct nvkm_intr *intr, int leaf, u32 mask)
> =C2=A0{
> =C2=A0	intr->mask[leaf] &=3D ~mask;
> -	if (intr->func->block)
> +	if (intr->subdev->device->intr.armed && intr->func->block)
> =C2=A0		intr->func->block(intr, leaf, mask);
> =C2=A0}
> =C2=A0
> @@ -172,8 +172,10 @@ nvkm_intr(int irq, void *arg)
> =C2=A0
> =C2=A0	/* Disable all top-level interrupt sources, and re-arm MSI
> interrupts. */
> =C2=A0	spin_lock(&device->intr.lock);
> -	if (!device->intr.armed)
> +	if (!device->intr.armed) {
> +		nvkm_intr_unarm_locked(device);
> =C2=A0		goto done_unlock;
> +	}
> =C2=A0
> =C2=A0	nvkm_intr_unarm_locked(device);
> =C2=A0	nvkm_pci_msi_rearm(device);
> @@ -215,6 +217,7 @@ nvkm_intr(int irq, void *arg)
> =C2=A0					nvkm_debug(intr->subdev,
> "intr%d: %08x\n",
> =C2=A0						=C2=A0=C2=A0 leaf, intr-
> >stat[leaf]);
> =C2=A0					nvkm_intr_block_locked(intr,
> leaf, intr->stat[leaf]);
> +					ret =3D IRQ_HANDLED;
> =C2=A0				}
> =C2=A0			}
> =C2=A0		}
