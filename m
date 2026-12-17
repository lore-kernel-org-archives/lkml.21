Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483916;
	b=fyz3/MuksbCESLUei6e5mUhmON/i05hovZhfptT9SYZHxQbWLOfo0WxyVDaBodWZXdRR
	 V4IZVGPyhtE0y6a9woT5EYj6OpzOuoc3P/xR32zLoajdEnLqAX8/vrwLArvrQN4Ys+5k6
	 JPuYtajqTX/CQfVnqr2fVuBuiaWlzjrZbOKng3YO4l9ts4FsgqE5HNT5mTya7r/Q50HFS
	 vR/s3017OMbIndyqgwYA8uiKgNQ/nRlW2xygL4llp+4W0KbWbMKR9/tMGXMgEeHQ148ep
	 Zq1qh7vQDKmGgRQWHiwsXniP4D8fHc0qYFuhhA6RGHcQjG2MXr0df/ITDN4iE+VsuDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483916;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YpC+G6G3Mv7v2apy1iGZfeBkYqi6LJHVZB3rHrLld44=;
	b=ELaLoIsvsrTCM8awCGV4CsLIXHFDRFM/73KwTzhDgPo0fO3JLEt0IawcsDVKSA9vAcs0
	 5qvBIE7QKHX2R4CINgtgyxynazHRjR0LURBOkwaoXN7wp0mVeNnjEYPdtWn/+/uiq2Yd+
	 USgL8xo2jPq96yDXGBTZ8ZeHtUBWoqr3AWwFLeNS3zW7dpJVD1a+daiV+3mpuzEhrGWKg
	 kh/MraD1recKFAdlCW7FYpLjAwHz9Y/VGMIYdf1rekeWHfi3tgl1yHM7ETgpsbIj+QBud
	 jm2Redk/y2apliV9vpJ+Z0xnae+MilqktWxwvFVgDhkACqvsT7qqDckDjFRgODbIm8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jnaOEVr2;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3255A606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3255A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jnaOEVr2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797483914; x=1797743114;
	bh=YpC+G6G3Mv7v2apy1iGZfeBkYqi6LJHVZB3rHrLld44=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jnaOEVr2ODRmW22gNlO3/0v5ORcly1jN66cMrxyIEGX+2V2v+OgiVcadX0yonKVXq
	 iZ+jPPgo3uFOm/Xg5mceeEJSLg1BxwoOB0Hj/Goijna3i5SnHJdQnJetbQiy7ASmw9
	 dUwyXPB3saIfombZbCyEEa0AUU1yeDcX1tTsP+UdY8A14WV5Tj1trWuuMsax0OzuG/
	 8FlFnKmOttMXG+Y8ixuGBZv3XtAQA9Ldf9Hsrs+MoTM1kGLSLgVuj2inD5uodIHwfn
	 gGPV9brLsMscqkEBrqrVOfUeTHQ48K4EaPqwxN8Z0qbKwcFl6OK8xczQ+kSSDstGla
	 IL5D+7C4VDUtA==
Date: Thu, 17 Dec 2026 05:05:09 +0000
To: erenozen@protonmail.com
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Huang Rui <ray.huang@amd.com>, Luben Tuikov <ltuikov89@gmail.com>, Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame and IB sizes
Message-ID: <9LNAK-iwkjuZsdDqk3oTMs6KPG2G3Bx_-skoOrK4bUCk54m115VThZEqy25WHpyk9Y8c-4g4KiOLHpj1A_c1qJl4qsryJfbz2bBr-EYmjyw=@protonmail.com>
In-Reply-To: <20261203-gfx-frame-cntl-v2-1-5543883833dd@protonmail.com>
References: <20261203-gfx-frame-cntl-v2-1-5543883833dd@protonmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 8a30a0d4c0a9fb83000fb5e990d5edc100070ce6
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
Content-Transfer-Encoding: quoted-printable

Hi Alex, Christian,

Gentle ping on this one. It still applies cleanly to
amd-staging-drm-next (e7b61e848adb).

Alex, v2 leaves gfx13 to your "drm/amdgpu/gfx13: remove frame cntl",
which hasn't landed yet, so gfx13 still writes FRAME_CONTROL without
counting it.

Thanks,
Eren

