Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083628;
	b=1LuXrDpOLQYEh8FPZIvkpw8/XIypIUPqq+bT8KCswYyVzpLdKNvpy2l6LVqFvrGNuNC6
	 lRr0Y4/jHZdsJxrt32KllnSPnAM3vydl3JEv4qWWctWCGQShzemIApqnKtiHpAY7WUec4
	 EiTQH3VoEzxkc42u1RRM7qUbXT+OdvGJHICvuWZskgUIrgINPYQuNhei55S/vEfm0O0On
	 vmDOF0J68IXY17GqaGLtSaCTTN3iUsXjfIEUbFTeVZhQsN9T4itRNJYXliLmDoFP+VN0D
	 HTRfg0n8E5mBbDvz61uc7ywfWc+P9cqbQhJ0OFFczjR0XdEev9c0hvc7DN+uGyheQKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083628;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=1kkGiIe/BjuKanRyZm9QcGjCSr1tqrRQBl/nwuhOnUQ=;
	b=tdz47rY1/ICQBCwvT7x+BiRXnvnywJi/hThXM5818iQLiYYIN/flk5l1BAq2ob73LOcC
	 wXTgxkNWeqpCVUvXl9xHiE52CpHp/CrxtoLCB1BbYDthuCAFsTHhjcbJLnHAw6N6XVb3H
	 2phiMLApqdfcc3E2qg8kmNnpdpuq8dU2E7zOxEFvgBbtpuBb+AQ2uIVf45dIoOCUFujN9
	 qSdioAE8mJKNfK/0G+fzpocmREcCjIlQfmmBNdMVa1hbgD3zwFANsULqtabVjFmGn1sIk
	 5ja6liLwGlt6vGwfKODjBmzFg4hV4w882OAVDgnuhAJZjU80poi/qoJznouzmYit/ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=uukMF24N;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=RV8ZWxmr;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34697606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34697606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=uukMF24N;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=RV8ZWxmr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796083626;
 bh=1kkGiIe/BjuKanRyZm9QcGjCSr1tqrRQBl/nwuhOnUQ=;
 b=uukMF24NTTlNb4l9wtXGOQGwnp0+tv6tMIA2FxczCoH0s8ooX2lFVZrB4awA5krVQeodizHZJ
 +G4LE8YFsBJzhosTr3Dr1nMOv2l37LXj6IoZx4ft0Xp4hIg0BndIEI9yAP1B1PF4haMOEYYz2Db
 dIP08XyzM6dVpiOXA0k334U=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796083626;
 bh=1kkGiIe/BjuKanRyZm9QcGjCSr1tqrRQBl/nwuhOnUQ=;
 b=RV8ZWxmrkNBaotugtwSEXFqYfhVPhEpMRCopJCE+Y8e44BG6Gs2KBVUSpGbg9YCPaESh9gkN9
 epMyQBqpyqHLVjbEjBf04AQ+1qzcfKK+UwhvxfkQcKtL4nIyzY8IEG8x0uL7UPqqKycprd8A0oV
 iYfGYugPoLId6LJW5c+iNVQ=
CFBL-Feedback-ID: 6b0e0f9f6969532758fc499e:7eada4d189622b9ee889428334236436
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0e0f9f6969532758fc499e
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.40
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <dddb8c0cd9922773e19446d32f15953305c72cdd.camel@maintainer.cc>
Subject: Re: [PATCH 2/2] drm/nouveau/kms: Initialize primary_crc for RG CRC
 capture on GB20x
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, Elkin Cruz
 <elkin@google.com>
Date: Mon, 30 Nov 2026 19:06:53 -0500
In-Reply-To: <8b8db80fa775d701fc94bf9e4aa4b0cc577febf3.1795106937.git.irogers@google.com>
References: <cover.1795106937.git.irogers@google.com>
	 <8b8db80fa775d701fc94bf9e4aa4b0cc577febf3.1795106937.git.irogers@google.com>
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

On Thu, 2026-11-19 at 09:03 -0800, Ian Rogers wrote:
> In crcca7d_set_src(), selecting the "rg" CRC source passes
> NV50_CRC_SOURCE_TYPE_RG, hitting the default case without
> initializing
> primary_crc before packing it into HEAD_SET_CRC_CONTROL's PRIMARY_CRC
> field.
>=20
> Initialize primary_crc to
> NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE
> in the default branch, matching crcc37d_set_src() where RG CRC
> capture
> leaves PRIMARY_CRC set to NONE.
>=20
> Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
> build. Verified by building
> drivers/gpu/drm/nouveau/dispnv50/crcca7d.o
> with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialized; not
> runtime-tested on NVIDIA Blackwell (GB20x) hardware.
>=20
> Fixes: 6cc6e08d4542 ("drm/nouveau/kms: add support for GB20x")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/crcca7d.c | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
> b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
> index 912f59aebe87..02db81e5c8a3 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/crcca7d.c
> @@ -65,6 +65,7 @@ crcca7d_set_src(struct nv50_head *head, int or,
> enum nv50_crc_source_type source
> =C2=A0		primary_crc =3D
> NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_SF;
> =C2=A0		break;
> =C2=A0	default:
> +		primary_crc =3D
> NVCA7D_HEAD_SET_CRC_CONTROL_PRIMARY_CRC_NONE;
> =C2=A0		break;
> =C2=A0	}
> =C2=A0
