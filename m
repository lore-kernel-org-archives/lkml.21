Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747901;
	b=XvN5+GkoQ3YPKmC1l5vGnLQy68Q7lSnT8SghKHuJgVdYfGiGA0vTpnhtAnneUH6qjhNU
	 /yz95Xi/ozRbsSUFaoWSxVoCpJrOKKHUoZhylzTgL+Y3mzmH5FTkMbspLUktlne1xmPjh
	 5AZmrL67peS3XrStA+OtMV4xw4x7B591NbYzCN94CiILMv1/PbuTWNt5oW0az8tNBMoA3
	 FPNk6YnIgQLpvnQ9qCdhehBo8iUcMU3JZ+p+pfGY45/AdQhkLYXikw0yEQ/0VQozMk0rr
	 30wXcFXNd66W8UYNlb2UVluaQkgbX++NshNvnKUyuV18u9Ll/wamOHdNgSoKEySqwEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=;
	b=dq3Iq3n6W2cz3qav2GFovCUnlnyNXTh5WHKPhsLgZePOmAYijtrD/klc3Kbl/iEuXB9R
	 yZySPGrQef5r/rhPe3TSEX8bLuNbqrMeA/U/+l+0lodo+5q/PQsTuaYwvmJCjbvKDLoBB
	 ViVb4rShjncBN4i+UXxs8wvZ4PO4ajm22ZVBn7dDhUEGQKuxhbMYBpLbDsvTryRGrx215
	 4RjOYH4ygxzHSz2dJHP6s6wmoWZ/CwhJJZTNmokWR5KykQfPtL8zEKRbs/SbTfRuwCBt6
	 UD10o7L5hwB6dQbbFp5cVUGMbSY2F3TBWTY7IH9CjhK9Y5v2MjK7u6N4yIG4ypSfXXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GfvFDgBj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBCA606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBCA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GfvFDgBj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso42881415e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747899; x=1797352699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=;
        b=GfvFDgBjAKi1N2o0OgrOKIQefRPAGyygGzQFCahVBkN4bXjopQ1cDcA1/0Q5INejX0
         RTojHvId0Yek/Gpg69yzVvUxSzh4TcGH9Xlsoln5dTMfJp7q3AlXPxxvsJPHmXhl2Mkf
         uTLk3CzeoAdlvMQZKGiQohk1OyKuXNfEh90zclFi2RTVHGshs92eb2ewOM/AJbdAW0O4
         Lombb/r4ysBqwTnilctWsnpvoxc4TBYN36ayYOftNDlYfnZ9k3YbDRazAc4QsxOhx88r
         aA5xHNEXAC5oUjghwsW/BQwwnJ2ix6tf/2cKS09uY3onRyrnjRn0OXmzWqJjv7Hljw3c
         MYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747899; x=1797352699;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=;
        b=LM1gmrw/Vqhk/6Ei/J3o6ErSGnzF+0EW+PGBk7zfcjM+ru/8XNpF3u6cRqKR+ETBNe
         31oQ1EBpeIOPpLmtx+UArTInARPcAGbRfxwYECcgI+A+CLdGM1xC1N7ISQ69KvbKC4JV
         orojngwumstUox61E0ymklQ5zeMdQZiGYG3RXCdjERPLljbtTNW8bJZtJc02zi5KKCvB
         PBuD3K5/NnBVa+D4TASTPvJHZRW5DkLiZTC/lgKy01INMPqO+suGK/T47W6NStt4gP24
         efQQWuosyvA8dAhB3XYzgeDTAAYjkqFRZkS4+6RNlBrgRWyhCcjsqCvbBsNCR4BKLtpH
         SoyA==
X-Forwarded-Encrypted: i=1; AL+hErEGx/1bK0WZw0T0Pi4rJGUIi7tSVC9bOEZQMARYC/Rqu4JyqmxH/HdmV7p919cZ4q/SzNZFu4Ft3aeXm0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pevh+ZQZZ5bdE4RZL0XafmpNYWVMEzb5Fsmrimfp+OFfZTOVY
	LH6iD4Gr2CYXOjAwqhfk1dNHVWcUNE/UOVr1d18T9HWPVyKMNFYWfBSIJeTBV7DhAI0=
X-Gm-Gg: AZFdTZerqXB8bJc27ZfHSlSNcAAoWxdfaF/i/fINzpbwHZKSG0AaRepoMr31wnTHvsq
	oWOQ39zkqujqppdumYsVKMFAiT77+N9CnLtY9b21j45wQ7f23lFukg6hMOLB0KCfJluA9ZI0Rub
	UerXiJxgBoKHoU7w3vtrKpcIoNGlQ2SutsOUAwKeZd9ircUFx6mVxXxS1yGrD4yulIqOmkUYZug
	eaVgekqOSCJMRXJzH4LgzvKoT3cRnjbx7fpFn56vAssMaKfmr/XVsgA6ssTJQdAkzIcZ8Y4vyov
	nJi5lgFzJbHZZ5rktIWSF0qzWIVcbEYX6aSUx2eRWr1wwbdqxIDmxQJUx/CLGYWReLX0xnUz3rp
	FjxpGHeZK9L80jsLL2cEeBZYRlzjSqd4tODqF7kjpyySR+7BGZeNj5VtVhzUBxfXkLroz0mLHpX
	0Vysabi+qHcacVyuAfQfrAfGDKnqxdWmI0fq6Wme26I7oywDayb2R+4fGhxtAuqF3cUNigQuMZt
	6Tz7GtWgaHpaWDJ1KscKOnhiUbO/PjSHIYlk0305rq6QQY4mGvLhSrUTHfwlRQTkF3oAUKgp5tR
	VDCRRRpDEDUsJ4vrh5PjTrIcxDRMXIo5as9MaDpsKkrJRLti3Nw=
X-Received: by 2002:a05:600c:3e17:b0:4bb:a5f1:fc5f with SMTP id 5b1f17b1804b1-4bbeb8bc173mr280302565e9.26.1796747899053;
        Tue, 08 Dec 2026 08:38:19 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm82805995e9.8.2026.12.08.08.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:38:18 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
Subject: Re: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
Message-Id: <179674789832.2690485.16925213949889021712.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:38:18 +0100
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

Hi,

On Mon, 07 Dec 2026 17:10:44 +0100, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
> plane at (1000,600) was checked against a border drawn by the primary
> plane.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[01/11] drm/meson: honor framebuffer offsets for the primary plane
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/73a6f441e946b586dbe9862896f5575ddcf601f5
[02/11] drm/meson: isolate primary plane scaler setup
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/929ee42f26ced226416456e10e649759e687d577
[03/11] drm/meson: keep RGB scanout state per OSD
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f73d19c83a67eda148846c75814fcaa28256a80e
[04/11] drm/meson: parameterize the G12A OSD color matrix setup
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/bbca4ffeaa05994d1091c7970125dd0d2a2c07b9
[05/11] drm/meson: handle primary plane zpos allocation failure
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e3e6d94ed89f061eb589d862bf417019c5611082
[06/11] drm/meson: select RGB plane registers by OSD index
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/81033b5f59b47d7f57a1c6a7b62d76f3edeaf3c0
[07/11] drm/meson: serialize OSD state updates with the IRQ
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/28eb538a479aa18706aa7e773a143615c934dce8
[08/11] drm/meson: publish pending plane updates with the flip event
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/031cb26cef4940867b5fa0b6a7c08504084bb0d0
[09/11] drm/meson: release canvas slots after stopping scanout
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8ec4b29ea6f1031df1a5c19c5859f9dc852e4fc2
[10/11] drm/rect: avoid overflow when clipping distant rectangles
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/423ff7801bfe7287caed7bee3e1df559497a58a3
[11/11] drm/meson: add a linear RGB overlay on G12A OSD2
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/1fc19b0580073a577dd996939b57365958ce7354

-- 
Neil

