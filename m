Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591127;
	b=UqdlbVxLg8zVfn2hFuVNV9DCY05vj8LPK1sGiRzugq0Kls9OqK7ubEbzaxfzRUtgGEiw
	 4tic3Mwd8RhWKQKjOeokGlZ5wSLdCXYvekQKEQAVE2Tbl0bOvVcLTCLgc/PzSfEfZgvW6
	 rVi2E+kEaDTi1MHQHYHgGG9SV/6DRnG8a83ryL0n+1dZ/FYp3Ok2CtcTf+edOxEsr7132
	 lpNEUQzTexfgzfrDBLs2S89bT0m3MG3lId0E9T3G/sbhlGWEQ5Mtb+ifijzLiGEAZqjmV
	 FMooQDxHsFjGJH7iaFcz4vzjoSY0TXNJA+g4wt9jEUNPGSCuJ+AnVEZ8xJ+G7GklsZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
	b=zBsQCfXpLPUrj3MeZs0Rv5gXj1IStQR39QvzNKUKwv/mTWsnv6c75+7SC9/b6VAwfU0N
	 tjpyOtnB2El4NhWa8fwtk7TucwsQ0+043y91TZ/tq3kopArKT6FaOk1uNZ9pAkPETGLqK
	 Jn4Q4eCdwRwJyovriPu8T10bG2xEnjH+A7+8WleUyix1leVcJdVAT0BDs8Iebh/ifOOIW
	 O1ouJ4pZyS5kl0ohic5Xb5I9IKOo9deVmofcX1v8RCb13OHLzewG0Rk8JK3tioMbi+ymb
	 Al+P/54xwEtPZC2rWpgo/lVA0TgVIBUAQc/JlGWhbjDz9Pk6HmrLHZitj/COScVQpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A31606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A31606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so326558f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591125; x=1798195925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=aDtGGhiNb6m7YNwhLz7KvKXW8/HknGUNLudaY3LpysD+PQYU3axHiQUSaFVRfDBN81
         DVvEqqb+xknlQtxMowYUFsxmqGlCg7eBq5ubJYBqtAvL1LV/41YdaemVR46lfg3up9/p
         WM4bvLMAnafIgKU954NKkyujPjeWrfMBCq0G3wggCZqu5rCpCBuPcOOsgXbsxPtwFN0D
         su1vgf50APPN8CaggGZ9CxICN1UlhS7UfbCalNDUMekdOQV6He5DHQVNEJPz7MIYmwca
         rgunO+DG0WBXivrqOD/rhSC31nkewKTSsQ3skS/0UFD7bLas0j+BijHRUYuMcAmTQ3WP
         pT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591125; x=1798195925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=vDLd16zGTOsdCVPvDxOKVqhcUeGh2DGzXlpt2dMvrxhGD5q4emviyzfBnoG+hbFxIc
         Z67YBLPTaDgjxvE7sZ9iB1WlmQZs4kJCCQSZXlC0UybM8hPAtX8Wc1L5d7TAPSz1Y27I
         h1SpKfl8JVHdQ4RPDBGV62pNSN6VYUHZXqVdxM4L4k2Xd8iprknMsLtW8vtOv2ke7Oon
         piW+zgzy8bDFCTiou0kfvwlzMOHdFeZ+tuVr9sZPd8EL2KkWefO4yab9I9LesM1XJNcK
         OCqOuAdAF+xHYRubvXNPybt7YXxRY084FB4TWDY4keab35A3OxBr6SoaQfL+EDJsU6aw
         W2rA==
X-Forwarded-Encrypted: i=1; AL+hErFcqTkpImkf0Kq7e7LkI87xHNakrGLmzeCQBeKL5HMo7Xj+GAJ6wPZiBf5XHpgrILh8k/X+Tu7JdI8dzyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmsBttnqNNoPMRwrnzX8Ehfab21QyioOW6N74vjCftqYWNWVeU
	Re7Op4i+rY7u/8MMdPkRqnSlyh4CENntsv6BeIXtKrsrF/pY9lyAC7MB
X-Gm-Gg: AZFdTZcTfRtMyiQYoEyuZrN4YBJhU16id5gFEOrS9MtpmlVrkeOKxIdF6Pb0vOfaUBF
	LDrfRhJJ6KMnQ3SEToiUdX0cIq9LG8KFpxWsxtDp+aN2BirPkJIVVP10FIv66NO9k2qvknPZB2O
	aSY8/W1gYP0LQ1+iG0ZumpCa4kaNb9w2LZXBD1pf8y7PCwZ4tErQ9gX0pjWfnezKh2+solQ0tWO
	qRbjlOvUvB5H+mqUlonEQSOaE+0qtuM6D9CQ0rU7di3j2ACtccGZgoCTYkUcfReYHAJ4AJfuDBT
	WqPZ47VCijSYRbxyeqo2e7/vDYhQPoHWeBTGFGPlrRBEwRhIzIguP8ZjTBTFqDOvgbN2qNzUYHr
	bgPyy52O+QL8NMaXCHkaCgBQ5o+Pv5IZSVXpHSmtIXLSvpd4WXLUiyf/oTgx0q8YUakuqM5ZFIe
	itD1GZWlsIYGjsuXwbrXpwsxhHZFEbSjM9zKQ3EiEubo5JQzESum5cSxqsI/8GwOmfC+nfd4OBt
	hSKcMo7AFJivXfu3A7yrYhqzbFw+W++pySy+H6y/hEPPHYkOhpLYLS1i7hD/iPAoUOClrwyzS4m
	XQwGO7gVanmtyx1UVtWepFFL5gFd0hKFLUjYXxfdiU9yhtd1ENP83MylPUV52fnMLZb/ItjGlIP
	I9g==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr13118230f8f.10.1797591125107;
        Fri, 18 Dec 2026 02:52:05 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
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
Subject: [PATCH v8 1/6] drm/clients: Kconfig: indent DRM_CLIENT_DEFAULT with tabs
Date: Fri, 18 Dec 2026 11:51:55 +0100
Message-Id: <20261218105200.1179158-2-maximpedraza@gmail.com>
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

The body of DRM_CLIENT_DEFAULT is indented with spaces, unlike every
other entry in the file. Use tabs, so that the next client added to the
list does not have to pick one or the other.

No functional change.

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/clients/Kconfig b/drivers/gpu/drm/clients/Kconfig
index 6096c623d9d5..8d8bc37ec9f2 100644
--- a/drivers/gpu/drm/clients/Kconfig
+++ b/drivers/gpu/drm/clients/Kconfig
@@ -114,10 +114,10 @@ config DRM_CLIENT_DEFAULT_LOG
 endchoice
 
 config DRM_CLIENT_DEFAULT
-       string
-       depends on DRM_CLIENT
-       default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
-       default "log" if DRM_CLIENT_DEFAULT_LOG
-       default ""
+	string
+	depends on DRM_CLIENT
+	default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
+	default "log" if DRM_CLIENT_DEFAULT_LOG
+	default ""
 
 endmenu
-- 
2.39.5

