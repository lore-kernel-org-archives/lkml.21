Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837007;
	b=HnXW+5t2nSOhQuBB2yYR/qL6SJ32+ysxlFL8mStZWBZLvH+G9Mcug4JTueMB9IGS2zkH
	 lAvX9xHBC6Td9PFgHrvqTGxZlE+0/+OuYN2w9QuCi9ezTwOwQxBXKliwoHIn0pbz5XbsJ
	 9U2t6wocM6Rf1B4TAbo97y+bBGhnzrjKYhYZaBZ0OtvRaMH/DIJdbN/6veMSTv/UODuDZ
	 I6ADvFY2V9STDh/0lTPAlD7A/jQnauVM4s9I0UhtB6laTcRYlvPCY8XZJcDj7i/nq0PQM
	 YUDsmz7qy9FhfuwmqQXnBVf83/xpSK4xdtxlMQ2s8RYaf7uj+OLfE/X5MAu8Hed4dyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=TLiC0tOD2HA0A+FkpYB5UE81vNsZ3ljzvB8cY+NLRww=;
	b=Fz5WDN1TrZQP7r2+SY02YYEFyc+r1bDH3kXRpwO6aPI75H2Im2KPxdQY9bDt+5cpYBSw
	 TTSPH/iPRfJ6OTCz809/Mgm+nQfu2Z+vBYJDyYkT2/Fyw/vK0DJ6WbqX7AOpEoiyqtRXM
	 i6HhNW5eql6+57mBVCBtc2nCfD/lSYXohF+8brrU58vf20AokHwDyKqbpGFbNHdF0++x2
	 yuJy3ZCuqUep3FOEnFMnSqv2x47w5G9t3Fhy230ci5mCk+I0YUuCZNDnX5icgBv7Fhwmx
	 2o/Y1Rsoz0UXfxaoTCJyP1balNcF6wkwn/LHq8bd59E7NLnWYZqQsRiauHfcc9DL7qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyAcSljt;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881FA606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881FA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EyAcSljt
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2273129f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837006; x=1798441806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLiC0tOD2HA0A+FkpYB5UE81vNsZ3ljzvB8cY+NLRww=;
        b=EyAcSljtEhtV+gEP/MAdtLOdftLa/is9ZACzBv492Fy9IbNxtP8riMUGf7oAlt7wq/
         4wwRi5kH2noMT38NqTluinNwsV/mFrOlwXVvmT+mljuGYcFXXalCEjaYM/Q2IhrhO2MD
         d3xDEa2/IAz87JcDjdXgWiDwRw7SBiTurcw2F/VqmP15ShMqW8kb4ZjrwTRjDWoOtWn0
         RrtKYrbWFcW1Vim2MOt0oEZGbdqG8uUfC5UTvuj087Ak2A01CYMROvHUp4dlObGph30f
         DXwR9NvX8SbMaRoIkjgV+SA8bRbgT7LlJxiNNpNWFqdyEoTP4wto5iO6vrVR/82PPkBE
         d+vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837006; x=1798441806;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLiC0tOD2HA0A+FkpYB5UE81vNsZ3ljzvB8cY+NLRww=;
        b=lK30oNcTAj6RvW1rx1vfBIBo2KrYuJltNra5BIERX9u/7/bDarZxPO2pfUl3Sak88Z
         2r7OnHmqOkizzhXOhEZyLM+JNMty0Z0M0q/RJ/joOxxMcBjdGKVEalsVQObUNKJnonCi
         vGxQc9aYroXWR8S1zZNSOr30EPV93tzUTPP6G6fwPruP/Th5XLFOFz8CvhajLilFg2Zk
         i4oxfUaMflbh8IXP+p5bH14m7/1ldLbqoMhGQDqL8Xl06ryMH94ZnKFKE1k5nXkDB1fZ
         KzF258ILFmfcz17fVVpjk35bZCSzF6EBXI5bW2PUAYrEgjlsE3yNXFRQR5NL/jR62XDQ
         wwyA==
X-Forwarded-Encrypted: i=1; AL+hErGLwc6++r+86Zi9zHMHLI8qXZJ/PErLmbbOpptGtR03K87uRmfEWFQrF22H+2bofptSLQt9agS94X3uYts=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSJDFMNChYOtxOiP7JCcDuMXhQTPZlEfUflR3fVZK62aArkxpp
	pNC8aMQyDyAmW6SPr2Q+AuQLgOVkOA+2u9hGb2Tak4d3pnFDQ6qkbf/C
X-Gm-Gg: AZFdTZdGDtPYW3AJC9dxT7pt7owoy7M3m0BigPQ7AnN/hDI/5LKXsePhnhpAmo1nCXd
	ayZ2p1NVKAo5KphRjyldLfKeGMK9zV7WXkPQvdMV1oFwoxZRkJs3Of+E9LAc2NdjXGDd+Thz+J8
	YoSaEjywgp9ejdQw7Cfzd1sDiau+/NCD0kNfGqkSzdvP4awnMxovKZxtS041Cgi644ybwnvQaCc
	gGmkRMYKM7oH+JuTLtusgf0NCifzEaxlOfRW+i+GoBDVfgQDERLblgc/RW1qRFqdVVm9J2238rE
	deGVLbJaWoWY6Ok2R+r4NS+yyzrU9E3zs8qZ4nBqifUtjl9g1c1/YVIhoQ7M3xCGNjcrbK9yNBN
	kI2xA5Th+nWrt7fIOYLhNKj3/7XcmnmWo8dj1mjV52aZnjntqtBzOg9DaWpJv8zbljzomQcp+LN
	nk/yBvJWMj9tqwPOK8zi4XEPm8cuqTA9CVFoIdU4bScDSIq2a0dVYYVK/QBPZw7frsgrdZDwQTs
	8fL5pRgBXZ73C0Y7/witX40vEicurTTecPfflYkXyrHocgNGYBNkljhFjVOq+R2qTr1nd3tBATF
	lmgYy7T5DBxmyQb51o0iafJYCtdhxpriKkJh5wDxQX+XX7gkr0lB3mj7WvXeDtR2u4q1YmuJ8sT
	14Sna
X-Received: by 2002:a05:6000:2204:b0:4ed:b752:f36e with SMTP id ffacd0b85a97d-4eee238c5b3mr8926525f8f.40.1797837005187;
        Sun, 20 Dec 2026 23:10:05 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm15186552f8f.33.2026.12.20.23.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:10:04 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Linlin Yang <yanglinlin@kylinos.cn>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Leandro Ribeiro <leandro.ribeiro@collabora.com>, 
 Daniel Stone <daniels@collabora.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217120448.790271-1-yanglinlin@kylinos.cn>
References: <20261217120448.790271-1-yanglinlin@kylinos.cn>
Subject: Re: [PATCH v3] drm: validate plane formats at device registration
Message-Id: <179783700181.57117.5947058623903173454.b4-ty@b4>
Date: Mon, 21 Dec 2026 08:10:01 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Thu, 17 Dec 2026 20:04:48 +0800, Linlin Yang wrote:
> drm_format_info() returns NULL for formats without an entry in the
> format table, such as DRM_FORMAT_R16 or DRM_FORMAT_GR88. A driver
> that exposes such a format on a plane without a blend mode property
> crashes at device registration when drm_mode_config_validate()
> dereferences the format info.
> 
> Core already rejects unknown formats at framebuffer creation, but
> never validates the formats that drivers register with a plane. Warn
> about unknown formats in drm_mode_config_validate(), and only report
> the blend-mode warning for formats with format info.
> 
> [...]

Applied, thanks!

[1/1] drm: validate plane formats at device registration
      commit: c4b75eeff93cf05527ce68286612324f7ba2e084

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

