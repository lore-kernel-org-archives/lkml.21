Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591134;
	b=CPyduNQGX76HZo0KFbLo6NVU1VqU4cUbAlArq+Dm7sAvgsawJfJJtMYX3d3ZoMSNeB4H
	 rB0ETzOw1ZlrMk9VFsSFUzwfxl/RSk/pJ9oSxWNrRVzjPtKdrlysi3S3BTiXBoWjipgkA
	 nOWUf6jia5tAVffmSEEGWEbIBNiNjdkWK3Lvk35XtHdgKS4/yep5EfgDKUs2xSEJ5cuHy
	 UB/zBSIxApuGeQzTHy208dacRacNMIQ7sULOr1BLnDod/r41jngQyND9kpYlXNK9frdwj
	 n3k5Z9uecp94YrYI4jy8pEGoZ1t4ddFyAw2uN9V42YfifZ96CiZcFFhGpvE9vj9fNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
	b=WsIF+tZMjNDpo7L2sGK8/7U5smCD0zekRZbBAGDqEZZOD9x5dwLj5HAnYrwQEOZsfPKF
	 wBdfmO89j44KxQUAxpIBrlP34RkHbqHg4mEmoyjGYwhktV+xwo6FvX6N3xkt6XUXaT5Qk
	 GewIa67IWhquKrd9cY2RT4jCU48nsGuAMWL8BHbWoMCItW9NKft1KnuTKPNpljx6QO4Yi
	 PkVh5AlckITP+0u0/pve91pFmqwf6GlSOUJqRcOd5HjfQlJIaQJjEnrmZAPaUkyYfGZCy
	 rF20jBbRnTK8Y4xRoJuZypC3Of6QAX793we3CRdgQYn1yu/j4osXxrFsnAWSol0c/9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6FD606A6B2
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6FD606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so10650275e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591133; x=1798195933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=fmDBLBnmNONyhRjNeiBVoi2bTz58BytpSlm/ph+mfMpxd+ajrVwMHIC8cX1Yj5qH3T
         4zdi34qmE587A5TjQMNZH3qNX2eKPYRDqvXgtWuDtLavaV7IOa3exWMFC+qGUqNILWfk
         N8td9ouoFfOMyfpI3fUQ0UwYQZ9CLrJvrpBTCLTWusUCzFPD+3jZHU+cUU2SxKY0UbB/
         JP537hN5DWF8X6Vj9M7kMKklIGYyYfC+c1l+2wjAHgeKOjP9bSDNkOAI6Z6y7gD9yauX
         dJvXkNMU173d6ISPupY2/uc4YXLmyBjIslXjDmSYCX/8Wwxf9zlGfZfeKaTxd/wetXCS
         8nLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591133; x=1798195933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=xjaXvLaR+tmGeK+hrK0AS0Ke8i3VOOYUDOnVEQmofG2+918+kpEkoGO+tDhixBNvjj
         QToCf2YSN8gNz1O7Fsq0JGe/cuXfAfBlc56tIjCbfiPx9JRV11aQlHLtPDPhxmKTTEcF
         g0fQo1rTHiOTQ12Pm8XaViMxQfnDcGvIDJxDU2/GMYnfc9UdvB7pRBkxR0vety/StsvJ
         egWt1Wsxffn9MI9a3VQGghjm4B1wQXdn9TRsfA5AQo8xMp5XWzW771ypUVaa2dHkhdGR
         ssuwsm1pj1pSlZP/2WmBSjxb88G8iijIIT8O5qVDpiS7EwcPSLzXzBG16l9/6clQjCfh
         A1wQ==
X-Forwarded-Encrypted: i=1; AL+hErGcFKNz9huLM7Tfku4Er1FUgl64C/ZsewQ4N0I/ra3FM3K2w+XntxZMDFXuLKgcbI07YQpQ4hP08hc6i1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpixHLQs63c8mySrozFDzLrK2Lsgo1/f4zHW5qgTmXr1uAWOD+
	hXVJx0Bsr0TgsBUuVVPiZQLjj2Rsjj82nWHmYgIQS/bo3YBqzBLNZAFO
X-Gm-Gg: AZFdTZc5urfxEjbfHZpapyYa4SkGZ+jDSKjVllYl9s21JQmoJg+oCejyu+Cn6eVe7oT
	uHAbA3KQYa4V0z+FZrljXvrfCkH22okke/Uc616AK6QhpC70ZaBqZ7dmefM/izKXyP3MDaJJpPX
	Xsf5BykPqZCozSsZJOCezKOFvjJ78zhkIVooZ/FL+ecBfa9FXnyaIt3l2lmxABayXurvMBx+XcQ
	JPi3JaeufAKR8z9wQz05+3c8aMfWNXGakrXJmXmja0edms0ribltOk6AErM1+MDimVkru3hMRCo
	UkrsienexikX9zjFSOWKx5FRxLDr9YeqVL2UOBe22c4YuhTE1brVxwEQK+G2wSbbxp7fc/ea23x
	wZN4xuS7pgwbNqhrEiMXN4MPt5NbP6TtLi/ZOLzRuurBe1qsp9T6a4bRKse/V+cbXtS5EgemCyy
	9eZ3vqrlQfq2l0uqzLip8MwqNpntCT1wpWvDJkuWsECLwkzEvIA+37e6Voriqy++wms5ws5EPVZ
	SkMUvVjM5e24ANVDCZK5ZaTAfWx3t4kg5crGHzZiSt0+nvLkR29pUn8RbvfGaZ44eqxjx3A/RxT
	ppsnG5AO6n2j7ayIgfTamVARBK53dmZMkL7GNAGnO6gRHwQnHXNSuYABFdI1dQLb6v1IV9Y8Zs1
	SQQ==
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr25207265e9.26.1797591132725;
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 5/6] drm: docs: remove bootsplash from TODO
Date: Fri, 18 Dec 2026 11:51:59 +0100
Message-Id: <20261218105200.1179158-6-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Francesco Valla <francesco@valla.it>

Now that a splash client exists, remove the bootsplash task from the
TODO list for the DRM subsystem.

Signed-off-by: Francesco Valla <francesco@valla.it>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 Documentation/gpu/todo.rst | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index e6d36f8da086..5e987e18bfcd 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -756,23 +756,6 @@ See drivers/gpu/drm/amd/display/TODO for tasks.
 
 Contact: Harry Wentland, Alex Deucher
 
-Bootsplash
-==========
-
-There is support in place now for writing internal DRM clients making it
-possible to pick up the bootsplash work that was rejected because it was written
-for fbdev.
-
-- [v6,8/8] drm/client: Hack: Add bootsplash example
-  https://patchwork.freedesktop.org/patch/306579/
-
-- [RFC PATCH v2 00/13] Kernel based bootsplash
-  https://lore.kernel.org/r/20171213194755.3409-1-mstaudt@suse.de
-
-Contact: Sam Ravnborg
-
-Level: Advanced
-
 Brightness handling on devices with multiple internal panels
 ============================================================
 
-- 
2.39.5

