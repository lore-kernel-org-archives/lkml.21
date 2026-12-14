Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242850;
	b=AxR5lGD69D6WP98RI/NelXTs6cGYew+gPcuPipG7l6B5ns7QCS7taQHLRiXKdcgYz3tb
	 g2M1tbJbRh58tjgKpdNJ5faHFJZew/r6zrzEz47BJplVcyWX8Eanvs2bq2QBAbIp6PWQa
	 5rk5bz8WXS2g+3zf9Jl5/Tl07bJotjjfaqHT5H1k0s2vmir2kgKGxCCX74m5XFG3YaE3q
	 NiCeEXnA9vHGWv/yR6nuOQU289kD03bIr9B38CkYEZnufU5+2nnbsaGY0CsPDPhnGUw7t
	 ul4mCr+Naa93gShoZQZt7cjl/nSRvLrozSqFBLz9+5/RfcMTmXOe8gtVbT6NlvuJG0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242850;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
	b=5ZornHuPt9qBRgivVsoU7hkM/Z7ct0PR4i3dZedK73MSPAMzjywxnfcMAOpschVbGO9z
	 4yrIqzRT79adCHD6AEHD+ta1396aBOwsa6rLad1CeiBuc+TXz37Jgdh16f5M0tyh0bYyE
	 XGXr0HxwgBPgpn10KlpR3SkXJyZsKnELvEu5Yk1SRPbLP1Lj836NrgBkVbt6eGbnr94Xh
	 P0UaPk+2epPpBH70APumOvzJSqgrCfEDHlHdfa56CETCSdv7ULPFnKk4Ma2UDIZgsRziN
	 nlcRkq5JWsBukdqdNSXcEqnxBG1QK9oEiYFIx1aMEImw2PwwxMjGQa4PAPF4Cw8gApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UWPCzqF2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GY6LtMmy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAF9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UWPCzqF2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GY6LtMmy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797242848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
	b=UWPCzqF2UShJiAC199RA+EdU9hAiNgiH8ZfPAU34dIjUKaMBPRmuPrDKG8YL/vlZBm6urR
	ex/Aw8GQHD9Pw/xyIB2s0A4E9qgCHnMvwL1x/W7upm2U57k1jM3ktDCRxsqp3DSax4tIMj
	tj9bigLqJSMhyfnQ/bUZIu7de+dc/7U=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-341-6sWy86cPPNG_rRDLHWtPvg-1; Mon, 14 Dec 2026 10:07:26 +0000
X-MC-Unique: 6sWy86cPPNG_rRDLHWtPvg-1
X-Mimecast-MFC-AGG-ID: 6sWy86cPPNG_rRDLHWtPvg_1797242845
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so2239790f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797242845; x=1797847645; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
        b=GY6LtMmyrW/z20Oxm+7500PeUn5ph7L97OELWtr1obnJBId9pCMV7gQEhA8xv05esh
         b0YxgMHw8mgHW7G12A7tCncbBqfx0q60iN8qAT4O+TsevwykUzh/EGWVfBDyral90pQ6
         9HwZZ0fOezKKMxuPAiFJOYjFgwCQv7Sw8y0Dc+nfgKRJVsuOiEm+7KUu0TunAQkDjI6f
         HVl1gBWy7ayObndXrfyBFnM3oXtKsfHEnqsDiwh1TrVNJIrDh3Dt36iTIyctLpQ123I9
         ehTzkDSmadG2xnLvkXHCnnx7x8ZqoLuXrTt+nqDc6VNwvu6cNEphzUBfYzc3lioavh0Z
         Q2cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242845; x=1797847645;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qfkuBKZiH8I1ZieAyFjBxY3+nkkMIxao++bAs/JtIfg=;
        b=CpUmgIKOtE1B/15wU1X7kIseJXT0Qc7t8OOfMLskYUYrp3slj1ciX2FCkoQDB42ORu
         zirB5+9gngtOTLYst6fRZGT7IbK//oIbyrasv8JailfNxpDaNexuizQaXiETchozcdXX
         byshMW39MPGc2wctdobq8H4o2wIe2VXu1Dp7MKv7GzDffT35exjvjP9OklAt1vqx51pO
         xwEQVluM8YcaFkqIoEaibHFYzrzyuDEzrkJb4J8InOmhF+IaSgtEONhzyYMDBQu6uq2b
         kESVpe61LxDAfQzDGvlnMSHkGRiZQfFOoy03BFW51KNbY8vOeqZCxdv1nSYljBGPeclA
         KmTw==
X-Forwarded-Encrypted: i=1; AL+hErHDWyEnO0A4MdC34n9AYQ8vM7KcUjqBKNW8SY+5AbZkqzNYMTlOAXE9Q5GiXHYoNF8RrzHswTTEI0PWQNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9a2n+3ZAQg96QnqOGr5Lh2xpAWzoa7EAP1t+W61YGNuH8rk0bZ
	9NU5nigy+EKUjyqR3G5RP/wPc60MaCpMZQMA33hY2FX4KrPXbF9yB7UxOlZyVhIJbHieQHeAyDo
	egP8FWhFrQCTwJo8qYODaxsQfzpNh7LzMQHj/H4LhQMA6Xig7dXQySRlAPMy0oixxEA==
X-Gm-Gg: AZFdTZdBRDQGVB83w0ZKeeXKo3prHuPFaPUxqtcR5er68mxRM9f7gqmZ1ul8qwePY+N
	e1j1w8JK1awY5CNCGSqOXKyQEEff6FnmI+/o0xxtfLA92l8T7cFn9r84ljrmZ5h8agIH897AH+f
	iFiPUx+kx1Q1sa83vOGoczl9C8OcE5FJYDvL30aIVqhhGhqxNyZQ1i0/W38J6EoyGld8nSOnj+Y
	UuQ4R6WH2/NsaHjem04CGA0l4YeLlX3c+OwM19yEsFj8tFX3VkwLECIEEi5Vb+oF+CvUy+hkX6x
	yHoowkYkY+kUHXvD54hfd4b3jLZ+kBFhHsVSWJJ8DliJ0IC02kD0FYMw9oYXZ2h/nlibzxMliyf
	21vazd3Cr6ktDOvG+iLLtG4APnOjH8rBZ/oARyeZ1HyEAnttxrHsltpd2cFNqOADFELKCJ037g2
	YRoYeS2J7R9ja3ahKHPiwB5GGRj91yIgmAiYJ/wQg=
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr53722375e9.14.1797242845001;
        Mon, 14 Dec 2026 02:07:25 -0800 (PST)
X-Received: by 2002:a05:600d:118:b0:4bc:3a74:5ccc with SMTP id 5b1f17b1804b1-4bc3a745e5bmr53721665e9.14.1797242844300;
        Mon, 14 Dec 2026 02:07:24 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8681acd0sm33289535e9.14.2026.12.14.02.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:07:23 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: "Thakkar, Devarsh" <devarsht@ti.com>, Maxime Ripard <mripard@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Menon,
 Nishanth" <nm@ti.com>, "Raghavendra, Vignesh" <vigneshr@ti.com>, Tero
 Kristo <kristo@kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, LiangCheng Wang
 <zaq14760@gmail.com>, "SAHU, JEEVAN KUMAR" <j-sahu@ti.com>, "Hegde,
 Yogesh" <y-hegde@ti.com>, "Sadik, Shaik Mahammed" <s-sadik@ti.com>,
 "Bajjuri, Praneeth" <praneeth@ti.com>
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper
 display controllers
In-Reply-To: <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
References: <20261019213726.4145532-1-devarsht@ti.com>
 <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
Date: Mon, 14 Dec 2026 11:07:22 +0100
Message-ID: <xlv15wwwp44l.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Thakkar, Devarsh" <devarsht@ti.com> writes:

Hello Devarsh,

> Hi Maxime, Javier,
>
> On 11/10/2026 6:35 PM, Maxime Ripard wrote:
>> On Tue, Nov 10, 2026 at 01:39:19PM +0100, Javier Martinez Canillas wrote:
>>> Devarsh Thakkar <devarsht@ti.com> writes:
>>>
>>> Hello Devarsh,
>
> [...]
>
>>>
>>> [...]
>>>
>>>>   drm/solomon: ssd16xx: Expose refresh mode as plane property
>>>>   drm/solomon: ssd16xx: Expose color mode as plane property
>>>>   drm/solomon: ssd16xx: Expose session management as plane properties
>>>
>>> There is a fundmental issue with these 3 patches. They are adding custom
>>> device-specific plane properties, but the KMS/DRM subsystem requires all
>>> KMS properties to be generic and standardized:
>>>
>>> https://docs.kernel.org/gpu/drm-kms.html#requirements
>> 
>> And with an established open-source project using it.
>> 
>
> Thanks for the review, and agreed on the requirements. I will drop
> the three property patches from v4 and use fixed per-panel defaults,
> so v4 adds no new uAPI.
>

Thanks, I think that would be better to get things moving and allow
the rest of the patches to land.

> I would also like your guidance on how to make these properties generic,
> in particular on the open-source user-space requirement.
>
> To my knowledge, no display server or compositor targets e-paper today.
> Users write standalone applications that drive the panel through KMS,
> and ours are being built on LVGL [1], an MIT-licensed embedded GUI
> library. I see that its upstream DRM backend already uses atomic commits
> and sets plane and CRTC properties, so supporting a generic e-paper
> property there should be feasible.
>
>   1. Would support in the upstream LVGL DRM backend be an acceptable
>      open-source user?
>
>   2. Would a generic e-paper refresh mode property, created by a
>      core helper and decoded by the core, be acceptable in principle?
>      I would start with the refresh mode alone.
>
>   3. Would a CRTC property be the right object? A refresh drives
>      the whole panel with one waveform after the planes are composed,
>      so with more than one plane a per-plane mode could conflict
>      within one commit? Though in general i have seen single plane
> epaper panels only.
>
> Some background: I should have mentioned in the commit messages that
> we brought up this topic at this year's Display Next Hackfest too, where
> I presented on e-paper refresh modes and how parts of them could be
> generalized in a common helper.
>
> Similar to drm_crtc_create_scaling_filter_property(), we can create
> a helper the driver passes a default and the modes its panel supports,
>
>         drm_crtc_create_epaper_refresh_property(crtc,
>                         DRM_EPAPER_REFRESH_PARTIAL,  /* default */
>                         BIT(DRM_EPAPER_REFRESH_PARTIAL) |
>                         BIT(DRM_EPAPER_REFRESH_FULL) |
>                         BIT(DRM_EPAPER_REFRESH_FAST));
>
> and the core creates an "epaper_refresh" enum property limited to
> those modes, and decodes it into the CRTC state, as it does for
> the scaling filter property today.
>
> I have since written up an update of those slides in [2]. It goes
> through each v3 property and its use cases, and covers which ones we
> think can be generic and which should stay driver internal at least for
> now. To summarize, for now the generic candidates are as below:
>
>   - refresh mode per update (partial / full / fast); the driver
>     declares the subset its panel supports
>   - refresh mode for the first frame of a new DRM master
>   - clearing the panel when a new master opens, when it closes
>     (including a crash), and on CRTC disable. A bistable panel
>     otherwise keeps the last image.
>
> These depend on the application rather than the panel. For example,
> a boarding-pass kiosk must erase the passenger's details on exit,
> while a conference badge should keep the name shown.
>
> I see similar choices exist outside SSD16xx, so in future if new epaper
> drivers are added they may benefit with these generic properties too.
>
> For e.g., The Waveshare reference drivers have separate full / fast /
> partial update calls [3], and NXP's downstream EPDC driver takes a
> waveform and a partial / full mode with each update [4]. The out-of-tree
> rockchip_ebc driver uses partial updates for each frame and a global
> refresh otherwise, and the PineNote tree adds a private ioctl to request
> one global refresh [5].
>
> Could you please share your opinion on this ?
>
> Once the direction is clear, I will work on the generic properties as
> a separate RFC, so that they do not block the driver.
>

I think that Maxime or the other DRM maintainers can have a more
authoritative answer than me on how to allow the KMS properties
to be accepted.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
