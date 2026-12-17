Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499797;
	b=XFgoJ03QW3ztl3TvxGJPMy7uArnBnur3Yc4cuBKQO8Q2xubf8Li6YUYydZftpY9h8xQb
	 u9v++CFKls0MGfxU1SnZ3KFBdYZflW+bAwylfTzQfK8wOR2pTEaUiCosE3arzoJ8kOkuM
	 RbK5cpVBsaBQyBSHkUxczD+20b/4RIvZn8hyyXMgZhNwarWENd3Lm+Bnnben9oZ7BoeVt
	 dxHVcPKrGA4uEMSO7CTRfrmkLYZM68g02Wj/NJIJGo6+HCEatTRTsIXmBqa0da5tLFZt1
	 S05YOWcaru/yc+vyJkQA6XkK9dfKcLpIbHSgjDetX1wDiIKPIm0CqYcsJGw0T7od96g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=CFHzsjelzRGO7LV+H8RJ9DMA0P9GkSQ/6KTY9c2hpSw=;
	b=gCjRNsVM6yIRoybXWB0kXAMIqgShfOZQsxU2SmwGWvu2mzjlcy402Pj44FFiTRbQFEV7
	 jj55JS0ryK7e6d9J/pyP3YIN1tfFsjaMjqbgTZ8h4DvnOTut8jrGe1N5gxAE8AAQ//lOJ
	 PGAZHXlU7e8nF/MW/756wupB3lL/RCW3aEnHkRel7ZL6eGtod8QzPy9OSqHztv+7Rn0J8
	 z9oILymcV/KQ+q++XHHUWBMDUDm8LCA+qqtO+QAm6PYzenqPgacrkqaVdMtZTGKQAkmuL
	 zR9GCREkgxckmhoi1mugo9S66zD35NqkiUpyB9sl5hYL64ORzmoFNDtwsl1G+wdhO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJlJiYM9;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FDF606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJlJiYM9
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso4871245e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499796; x=1798104596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CFHzsjelzRGO7LV+H8RJ9DMA0P9GkSQ/6KTY9c2hpSw=;
        b=kJlJiYM9GuvuPVf0FmPUGecvM0+q1+9CCSbDU6QQxKPC7xCK2arY10flEApN06EWPT
         aUWKen1YbhGniaVup/LSDPqLAEOr9KvQD6kQv5eVBsdLtQpnl4OL0VLeCyPL8uhlQeMR
         4768HSqX1HfrWWS7u8ENcgHYPCqOnITMGNcQbJpBm5UiW2/TpwAjTuomLCYbbE/SvErd
         duHoNcn/F7vxA3RS0Q9O87SkO0vF2uUJhOBVqwnXMjzf+kw3BnyajaHWr3mQS9rJus8b
         tdZjzzxYOMhiM/WazBLjK8KWLO0ZnXNrBA06sxLrynBEc9zL0MLsF9nMQ0T7BvkkNoSm
         rdeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499796; x=1798104596;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CFHzsjelzRGO7LV+H8RJ9DMA0P9GkSQ/6KTY9c2hpSw=;
        b=Lz4XR9s37PzBT1OcYzmpsMi7bruAoTpHKl6f9uGxtDs8TlqdaeFrMzRsBXVyXO6sU7
         SF8+5iCB40Ykgtj0A/SLih1Kb/1TxWebzi+/kYVgmZeI9Tok5mDc6xbxDLl5xT0tljmF
         cADWjSsCi+NPEzuGNEl/7GhIl9gGo2+jGZGYKb6N4aALvyGGjlqSprp3mvykPRCPj7KW
         oUUG1ICwDIrKtbn3xMuRje33nVtUpZM2C/zamVYkEmHsFaknZwNlVA+NxOGOICEkBwi1
         iVwLQP/XtYyIwT1HdyrbWIGlb0NGuXM6n0QTVrgXpn7xawznzfJbB4R6+IhXfwrrCr6k
         Q7oQ==
X-Forwarded-Encrypted: i=1; AL+hErGTvhvaGlmMVUi6G9e/NxI92/t37zuFwV0jLne40WXgPyREG3UxaXMeKBVj0FzLmWIw9bBOeRqnbu8PjNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiN636PVtN3+6kymxk1sf1qbVvWY3V775q9hZsrR7+YxGyASzT
	xTQ18uFhsTFBR2hHRoMao60GHylFcCodUjf8MFo30DiUF1cuKVzR+Woe
X-Gm-Gg: AZFdTZc4Ex277VYoxxblXIZbBqdxhhMN8QDAQkJliTZhLilavFKEr5IElFAbdOor1yv
	WvNCvteTLlcjAJXiua5XI0qUZnbFlLCWv/DmzBXhq2jx8dS1/jMgyh+qDahS48Dv2JkbcHbIBSX
	VlijXRe2mLjfluRvN+C7jklW3uZs3+CkfkX5DHunA03OoNaAgaljEacAK4Wu01Oswoqp37xZ1Ah
	8HhI0zt9gZLCWMm+Gtd+rTfrPTbvkLiPBw70n3AytY/5kw13tk5apyL+O1al4J72eU/zn+oS21L
	QW1fS+YMDTn2On3koF5UU7u2NGqfA8Ef98skFKWPinFFRkNN7OPSvWRGKayGyE3iuzqFSRiYcdC
	x2uCwWK8FhWVPq6f6w/LGiJ8tFONi6RwZdrLya/MvDYEpejMxz6fGIxdlzuU7FOLH+jD6BRean6
	+dT3CJhc8pHzLiWxzMHl3gs4DosnMcJ+QYHDLm9WV3RtvzSYudwqq50NZjypWGoauQyFwz3Xp3d
	PTUG3il7EiuBs+5YBRTwaoltMQvE83MFjAdRSZr2EGL9WFazkwfk4UVU1MD/9TM/peq5o+d2tsC
	Tdf5yOg7FBWCJsZLkEzXX+YLehBbwz5UC27tdr1zT9oUG0S3ha6ItWwos3jv
X-Received: by 2002:a05:600c:628c:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bd9e0bab26mr23280505e9.14.1797499795531;
        Thu, 17 Dec 2026 01:29:55 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm173050605e9.4.2026.12.17.01.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:29:55 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261117-fixp-msbset-v1-1-60526519ae2d@gmail.com>
References: <20261117-fixp-msbset-v1-1-60526519ae2d@gmail.com>
Subject: Re: [PATCH] drm/fixed: use fls64() in drm_fixp_msbset()
Message-Id: <179749979137.46760.400026185222729681.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:29:51 +0100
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


On Tue, 17 Nov 2026 12:32:19 +0100, Oarora Etimis wrote:
> Replace the loop with fls64() on the value with the sign folded away.
> 
> Output is unchanged. The loop runs once per bit it has to skip, so a
> channel value takes it about 47 iterations and 347 executed
> instructions. The replacement is 6, and the work is one bit scan: bsr on
> x86-64, two bsrl on i386, clz on arm and riscv.
> 
> [...]

Applied, thanks!

[1/1] drm/fixed: use fls64() in drm_fixp_msbset()
      commit: 57df5570d4f04579ff125a095b1dfedc80d9f3c2

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

