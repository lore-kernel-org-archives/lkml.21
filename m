Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249794;
	b=DPrGNeXUN9S88RKj3AGDvT15CW5XKg6aqerdzrquhcbq7sbpp93RIT+ZZDDQSm1a7lg6
	 whsHGQEA+zLhu64IWs96sSbP74m/MY6al8/r9kHGFfb12zvC5CCPK4ujAmEkdzWtnXvNB
	 lvwAVsTKGi5PMBMU36cVNzp1zljU9lKMV/LH5yvHKH2MI3SQdQjTTxSiKq0HOqNvmDKXb
	 i3NVWVJ/67prCZiLyymF1Y4y4yKtAnrZOgM8gTOnHHjYfMcms2N7kTailiXlJgP70tWNx
	 vPnwMYymB6khqCNo6Mg0DH29ozfrtfpR64IQTCKPg2qsl2czW8MGReWZ6n7y1IGJw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249794;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=hNRlCMIWJl1Ttx99TySQvD5sLDFwLYnjGfT1PuQ59hA=;
	b=DGm+zUs7+z0G7an1IfwO946UyG8cSk9lqHs5t6Fcd1eMPN118YgZ9nFcZtX0GyWW+q79
	 EqQMnUrMk7Q9BlJbZhu23RG1PfrFghsSCvZZqEccYkyB8kHrCaIl15hUMD1GjfMfmZny7
	 0x+o2r+XvW9mptQntTg6Lz5waT/+kb4v2NCEn4S8UhdKMAYPk5P3RpQs0EtWzFP3Ym+rl
	 olAkykZjod0v2baq5q1Egk0B4+8nDjZPhWIopU+C3Zx6vyzWFpTRMfoNOgdX4Gjqwjscn
	 cPkWgSyKM8TyKSXpRdvkUNkLJ+94rG8+hdVCnjQ2wM8ZqG9bwBE/Sk8+++kaPVkdkkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YjXEB+KR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=syzAWOvy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E804606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E804606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YjXEB+KR;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=syzAWOvy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797249793;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hNRlCMIWJl1Ttx99TySQvD5sLDFwLYnjGfT1PuQ59hA=;
	b=YjXEB+KRLBcSmUik4EwTDfjF3ZWYLMga6xedNCFLPV1gaBSh37ttONNu1G2buzajGG/rCD
	vS5C9pKmnajwyWqNiYOX/HWymYy+gkX4Ul54Uy1rN5aq24QHJp/jjTXOhKEM30dukReRGh
	KyfZI9NtWcjCrjKZ40Z+RZ1+k8TRy94=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-635-Wa7K3AP8NJy0GzLfjGMaTw-1; Mon, 14 Dec 2026 12:03:11 +0000
X-MC-Unique: Wa7K3AP8NJy0GzLfjGMaTw-1
X-Mimecast-MFC-AGG-ID: Wa7K3AP8NJy0GzLfjGMaTw_1797249790
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso2058990f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797249790; x=1797854590; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNRlCMIWJl1Ttx99TySQvD5sLDFwLYnjGfT1PuQ59hA=;
        b=syzAWOvyHLUVMx7NqhOZYV2TJ/DvevrTCbUYlY0qaXRBeyBijN5r16TSxFTuUkAO55
         yjTLi3xF+Yery1HoJlZ4geTGKPm4Mh4CTHVOe3KktHYhrVKgE1IsEvSkFGfdiAdE/npb
         tGHX0PntIMAJ7GsG8h5NeLh2KtWSrjgo1kSBCdCKWnDA0HYmYnp2bDitCP7mKdfZAypO
         jlBYokGbsEpAXR/C6fInml3kuCNulv8L+0JiK7nMxOf5DstBhbrVYVgbXOX+yDM+2STQ
         lvS9LwCPiH8YYFe6AgUWk4P+wCGvfR+gGwQjBwoi5vbVhK3/DEV7BgQ61Ae5BJgu7Hfy
         VrSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249790; x=1797854590;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hNRlCMIWJl1Ttx99TySQvD5sLDFwLYnjGfT1PuQ59hA=;
        b=oFozo9Uj2wFp95/pgORmOHg8mEj51vecXDwK9oAJLQpWEwsG8IykMzmF1nO6rkD9wH
         5vu5RpYFoRg6w+gAU+RpoV4GzpShDIeUb6oQyOCvfho0a3qjJphUq0vHxodNk3cAwJWO
         q4TU21qQpT1n1vBCpwEmAzbuzSUUcV85QnsBgavXeSJRzsJw0WokKpkHkSo5O7/ezcLY
         WLBFer0xp6Y+sHudEe9I2X0NMQXgq/uvEhbKEpuqyqmz0YQv5jFK0TagexaHeyDp9K1z
         VHo2zaDlK0j+Na7WajkY0IWKDnoQETQEv3g7QkrQc9ZvjriA6bEcj/DGoUHJ73T6s9hL
         WnHQ==
X-Forwarded-Encrypted: i=1; AL+hErErvmtP1jNkXdG1VTjLQxQ2WBjRr4C4xqWPUB35StbIU4XlrTudeqyWWkpZpYeBsa02E0NYiTplP6Lw100=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyhYDD3B27UPNhUg/n7o8QXPdISRbcxQygQuKOWvtvggXgIeUN
	1mqYd680rrd0R3fTPglnj1+sdvKoSkDBbXC6XodD/vNg0iQbaTWt+kNOlU6rsSHjNculXEPTLjm
	/LPBuLwIpD4X/YKiH27bsdD7L5H+7KiFmff+nbpehsfohf8ZcajxXjpHHVfncyHmF8g==
X-Gm-Gg: AZFdTZcmCiV/ng+GIFPOPJZqQsR4a3tJzq8apOwm+pwZNc1keCZMG+tjFEyIoKuZivY
	5DSVkmjZRG1iRCInC0UCom/FrLhUQGIwPjj5h4s9zUZe5RERpS5MTRBjlpmt1+DdkFjPGtLQQA1
	HGGOeQUwtaEt37VxdW/Ue7yjnGpDJ9J1lugLR8L7ComY7SvS0fdXvvZPmfGCJjwgWvd+vuVY1ly
	6E7GIal2+e/JoQGyA12xtgk5EJ+Vjc2K8TegAL3GYKMFsjTQnBL8V0hKsdrSTmOb5+vVjLqgIRk
	D/rfVhiO8U/L2IMaLKcgpe3rK/oAzUG/P6wvXhxkL62HvRbLE0vzsql2nkYe0xSQvsMnNWiVYgX
	jU0tZbH4f1+KhKmkoG7JnY5cJKL+x2toJxvbXqHFlAiTXR6dsWbvepbFYHJWf6Viwt2jaGvmKjt
	OM60Se/KUZA2oOomfEVxxRkih0UkfAOHl10iJtIXY=
X-Received: by 2002:a5d:5c8a:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4e4e78f338dmr10486370f8f.35.1797249789870;
        Mon, 14 Dec 2026 04:03:09 -0800 (PST)
X-Received: by 2002:a5d:5c8a:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4e4e78f338dmr10486304f8f.35.1797249789218;
        Mon, 14 Dec 2026 04:03:09 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm10020035f8f.9.2026.12.14.04.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:03:08 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Maxime Ripard <mripard@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Louis Chauvet <louis.chauvet@bootlin.com>, Haneen
 Mohammed <hamohammed.sa@gmail.com>, Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>, Harry Wentland
 <harry.wentland@amd.com>, Jocelyn Falempe <jfalempe@redhat.com>, Jonas
 =?utf-8?Q?=C3=85dahl?= <jadahl@redhat.com>, Michel =?utf-8?Q?D=C3=A4nzer?=
 <mdaenzer@redhat.com>, Pekka
 Paalanen <pekka.paalanen@collabora.com>, Sebastian Wick
 <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>, Victoria
 Brekenfeld <victoria@system76.com>, Xaver Hugl <xaver.hugl@kde.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Maxime
 Ripard <mripard@kernel.org>, Daniel Stone <daniel@fooishbar.org>
Subject: Re: [PATCH v13 4/9] drm/tests: atomic: Add tests for
 drm_atomic_commit_fill_with_defaults()
In-Reply-To: <20261203-drm-reset-state-flag-v13-4-b09f19f64e64@kernel.org>
References: <20261203-drm-reset-state-flag-v13-0-b09f19f64e64@kernel.org>
 <20261203-drm-reset-state-flag-v13-4-b09f19f64e64@kernel.org>
Date: Mon, 14 Dec 2026 13:03:07 +0100
Message-ID: <xlv1o6aonk78.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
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

Maxime Ripard <mripard@kernel.org> writes:

> drm_atomic_commit_fill_with_defaults() is used by the
> DRM_MODE_ATOMIC_RESET flag to bring all objects back to their
> pristine state. However, it has no dedicated test coverage.
>
> The first two tests check the reset cycle: that a reset returns an
> enabled output to a fully disabled state, and that committing the
> default-filled state succeeds.
>
> The four others check the derived state the reset has to take care
> of, since the atomic helpers only recompute it when something
> changed: the color management changes reported through
> color_mgmt_changed on the CRTC and on the plane, the zpos
> normalization being asked for, and re-applying the same
> configuration on top of the reset not requiring a modeset.
>
> Suggested-by: Daniel Stone <daniel@fooishbar.org>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
