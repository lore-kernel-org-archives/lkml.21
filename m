Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679476;
	b=f8PuWgbYskxYlRldoFO/eBwJcObi2idx+F0UVERS7g3j5eJ0HrcorlZHT4tTvjPl2x7m
	 pSK3RKwexZPpyRgpQnKB5udGZ200erBBIoDUdYK9bz6vv9kJFEmwYSRmvnsLoruZPhDK+
	 EyX/6np2pPkyHjq8k+pDZNf+sjii1PtYsc0Xgac1pjtuOihsQ/mOnZcr8ADUbU8/mw72I
	 ylBl+TQbM53NmftTwXYCrhVzD10zg4XpfoXqq5bmgmkV60gAZTxFxEStIfA+nL/e5VdH+
	 0ca0m37C9Zllw/exCVAMmEuqKCQ0i/dmJYqg85BoGG7jTD9JVsTE2xzd0GOc+PFH/Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679476;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=vmlC7mn0bTTz2xxvx641TB4p9DVPKeCHHsuQLs7W48Y=;
	b=zBw39GpdgMeN0H7+4N1j1SQDxjTQtdPRFrq+HaMoG/Vb1eq6ZF7CtyEUfiik3/qEZltS
	 jTRd9dVfQSoPD3boxGkop9U8gLT3KsY3NgBMMdZmCk5OX5pQZX0hTuQeKshjKKdw8zqsi
	 sOw2Zxf09riyXDXn4e8s9nrGvy0kux9K0vyrUsgFgVkXJes5sMdg5Sga9A8BxnvdgKv/9
	 VJVJAiAn1Un3tywbd/x3ENElv0TPIgD7bac9aO/DYcotaYsJwNjhZNA4PN39SMFIvbmzW
	 5YX8m3T4E8z6712+jfGzGoIXUr2lu5VGx6U4ikqtoz33OFzA/OCCt7bsiDGiRtVXUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maintainer.cc;
	spf=pass smtp.mailfrom=fe-bounces.maintainer.cc;
	dkim=pass header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=o2e0kp3+;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=lXj5CmWg;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C799A606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C799A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=o2e0kp3+;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=lXj5CmWg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796679470;
 bh=vmlC7mn0bTTz2xxvx641TB4p9DVPKeCHHsuQLs7W48Y=;
 b=o2e0kp3+OslHAxXSyDAA1Ps23MLlNmhmRpgM+UFgsSUZIfPoSo/KrEA1aIGKW4pbM6DCRJjg1
 h1hAKDcZXv5G+lqoQ648V1Jo67Ma5mchg0QIO6mZzhgcYN6LO1Eld8i3m8Hmf299VZ5Nui/2wJt
 STr6112uB6mJcFWb24CdAlY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796679470;
 bh=vmlC7mn0bTTz2xxvx641TB4p9DVPKeCHHsuQLs7W48Y=;
 b=lXj5CmWgnCEHdcAeCNuGwj0NlC7zwkXUlgjRZdxXj34ex+BxYTVWUMZr4GBRV0Nz6rW+7DWpK
 y+Bg2Bjomo3Cxd1c11r61QiSgniCRoy4zMCu2IkvU1XV4REj4b4zCxlLamUZUnjLEaaBrU3ZqQa
 AXpj9t4R4Ok22yDjeDRemnI=
CFBL-Feedback-ID: 6b17272c5043de12b999935e:3336a008df49b835d44ea2a549e317a0
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b17272c5043de12b999935e
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.48
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <612b423898fa80b869266fc40531352bb4d0df47.camel@maintainer.cc>
Subject: Re: [PATCH v5 0/2] drm/nouveau: add initial KUnit test suite
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Munique Feitoza <muniquefeitoz4@gmail.com>, Danilo Krummrich
	 <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 16:37:47 -0500
In-Reply-To: <20261206180058.4148-1-muniquefeitoz4@gmail.com>
References: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
	 <20261206180058.4148-1-muniquefeitoz4@gmail.com>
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

How exactly were these patches written, was an LLM used? And how was
this tested?

On Sun, 2026-12-06 at 15:00 -0300, Munique Feitoza wrote:
> Changes in v5:
> - Move the nouveau_nv50_head_kunit module naming in tests/Makefile
> into patch 1/2.
>=20
> Munique Feitoza (2):
> =C2=A0 drm/nouveau: add KUnit tests for dispnv50 head helpers
> =C2=A0 drm/nouveau: add KUnit tests for gt215_pll_calc()
>=20
> =C2=A0drivers/gpu/drm/nouveau/Kbuild=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0drivers/gpu/drm/nouveau/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 11 +
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/head.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0=C2=A0 7 +-
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/head.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 10 +
> =C2=A0.../drm/nouveau/nvkm/subdev/clk/pllgt215.c=C2=A0=C2=A0=C2=A0 |=C2=
=A0=C2=A0 2 +
> =C2=A0drivers/gpu/drm/nouveau/tests/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 |=C2=A0 12 +
> =C2=A0.../gpu/drm/nouveau/tests/nv50_head_test.c=C2=A0=C2=A0=C2=A0 | 260
> ++++++++++++++++++
> =C2=A0drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
> =C2=A08 files changed, 425 insertions(+), 2 deletions(-)
> =C2=A0create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
> =C2=A0create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
> =C2=A0create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
