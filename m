Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421069;
	b=mmTGPiqkyUnwgs1PmE5tx7L08dHQZ0D9UHvzEknqW1l+AQjg71AGAZCRtvTVi1MX9InS
	 hYQp+pHnw5opG6TPHyAdJEpjHSooa0gRWIDVZ80aWhtBeYWpnDVHzWn8aaUlPjpPH+TxX
	 oL1Q2AgkVSngEnqTNvyqVGbGyxGRYvTBggRUy62JfaFHp7TaahBj15cooT3bT+pQruAbm
	 CeQhXlgUz8rdCsFLw2fgC7gGKej/Ouk7JyM0nesQU5UwxltZHqeFCRPXC3mbRyxytq1Jq
	 zkFxD8b7+lGVFg+3AVAfdU6scQPIFyDWDAAWwJb/pg69GI51kzA1wzOppewn6mvg9eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421069;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=5Uif40KZjNghxqsrA3Bl0KvFPN0YNUyolGcKf4wU4E8=;
	b=xcMw+eIqoNn6UzIMt6DfY65jzEbYQDa1THRgpeDy5aOmgB682WgG7Llw4Ncj24Ao9XOu
	 3iOdhkLirkRG6UJgw5czmYKHwI2qPRa/fj8b3OtpkUZ1eSUPDyIRocGwERgSNSa8fTBxn
	 KhoElYS3g4ibR7aSB2l2UK7qXaC7ezVEkrwYjeiybfU15R87JTZA6xqKu1m/14XeWVEvy
	 BwIzCkhkBcVlkGGvQMz2elesGZSbs+OMcbUsXbb4PxMdrkf67x+KZvKJ1Bt8YXYRvIZvR
	 SEQ+S8rIw7rTdmzNkhxbpR9HgeZ4mmVm6brguuh92bE+JEcnewIXYLfhwc/vWZfRBwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=MJklagKj;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=KmFPvLPu;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920E9606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920E9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=MJklagKj;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=KmFPvLPu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796421067;
 bh=5Uif40KZjNghxqsrA3Bl0KvFPN0YNUyolGcKf4wU4E8=;
 b=MJklagKjflYmPAYw4T7w0gbY8CtRfuHqjWoSSW/nV+jPIl8EbMPKz5vdy20g8W6B8RvsW+LJS
 ZxUw3CihijhjU+rfDwklqsoabu2d5I/MQX2Xjw4kNKZwcv9TmpZ0LH4vB/S544VRG3LDWmuKAPU
 wr1TRI6LFWned9+fvpCaT2g=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796421067;
 bh=5Uif40KZjNghxqsrA3Bl0KvFPN0YNUyolGcKf4wU4E8=;
 b=KmFPvLPuq1lmWNTQBJNlg55gByCibg1kAq/cFeGfz90myvH8lu7wmFf89RG2HTSezkiUzIKJ+
 R1HK7tlMRtqZzPxSN0eoScoJrYt83YtA1AWjnEy0VtjRhc3qja860cOGCr9B4vj05pwVwfMHiPd
 J1jC+51txl8Djzg8LAA6doQ=
CFBL-Feedback-ID: 6b1335c773a2af1dac97f6c1:0bc0fe2524a1ad6e145617189a78540f
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1335c773a2af1dac97f6c1
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau: handle nouveau_hw_get_clock() return value
From: Lyude Paul <lyude.paul@maintainer.cc>
To: =?UTF-8?Q?=D0=9C=D0=B0=D1=80=D0=BA_=D0=91=D1=83=D0=BB=D0=B0=D1=82?=
 =?UTF-8?Q?=D0=BE=D0=B2?=
	 <ms.bulatov7@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Ben Skeggs	 <bskeggs@redhat.com>, Dave
 Airlie <airlied@redhat.com>, 	dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, 	linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 16:51:01 -0500
In-Reply-To: <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
References: <20260514174008.4515-1-ms.bulatov7@gmail.com>
	 <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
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

Sorry about the delay btw! I spent pretty much all of November moving
into a new house so I'm only just catching up with the huge patch queue
for nouveau. Will review this in one moment

On Wed, 2026-11-25 at 15:46 +0300, =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=
=BB=D0=B0=D1=82=D0=BE=D0=B2 wrote:
> Hi,
> Gentle ping on this patch. Please let me know if any changes or
> further
> information are needed.
> Thanks,
> Mark.
>=20
>=20
> On Thu, 14 May 2026 at 20:41, Bulatov Mark <ms.bulatov7@gmail.com>
> wrote:
> >=20
> > From: Mark Bulatov <ms.bulatov7@gmail.com>
> >=20
> > In the nv04_update_arb() function, MClk and NVClk are passed to
> > nv04_calc_arb() or nv10_calc_arb(), where they are used as
> > divisors.
> > MClk and NVClk are calculated using nouveau_hw_get_clock(), which,
> > via
> > nouveau_hw_pllvals_to_clk(), can return 0, resulting in division by
> > 0.
> >=20
> > The result of nouveau_hw_get_pllvals() in the
> > nouveau_hw_get_clock()
> > function can also return -ENOENT, which is not checked anywhere.
> >=20
> > Fix all this by adding a check.
> >=20
> > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> >=20
> > Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
> > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > ---
> > =C2=A0drivers/gpu/drm/nouveau/dispnv04/arb.c | 3 +++
> > =C2=A01 file changed, 3 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > index 1d3542d6006b..2f59b8739fc1 100644
> > --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > @@ -202,6 +202,9 @@ nv04_update_arb(struct drm_device *dev, int
> > VClk, int bpp,
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t cfg1 =3D nvif_rd32(=
device, NV04_PFB_CFG1);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct pci_dev *pdev =3D to_=
pci_dev(dev->dev);
> >=20
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (MClk <=3D 0 || NVClk <=3D 0)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 return;
> > +
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.pclk_khz =3D VClk;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.mclk_khz =3D MClk;
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sim_data.nvclk_khz =3D NVClk=
;
> > --
> > 2.39.5
> >=20
