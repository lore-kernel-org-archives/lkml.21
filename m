Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861893;
	b=LKBcTvakyzRzF4mX43cZmEScJnZYgP1VH42/85Fix7nEQT1aU2snbrdkejMD+VJO4Oj6
	 +m0E+Vr8tIQEx0RXyL3OrtoqumeJCnp0Aay6x8LwoRjOqzyHvpAVcBCfbQpaw+z6flh/5
	 iVJUeBwbE49nJYp7VaSv5UKrBIsFTQ8avTa7Oh+opGhp8zGMJfbMS6b2n0oj80fU4xyDQ
	 BkHHUh57j4Uf8N6sBL9S31Ob5yuFaxZ6QbKma+R8WWrsLYrxzd0JT7lvgAO2CUG/2qOEb
	 p409NFZBRl9VTFAh3O9j6Wa4RpeiR7FjqYT16iCsKen3YxkNxCelJMjMqMYgSad5kMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0ztX9f1/BlPOoLqqYQ9yhRIygYGkzu6QZe/ChJ8aQk=;
	b=cstVu9Xm15rYAMYt1W8C2qM8QcD+bZGxFhc1u50zOOLl8SwQwTfpZ0aqi2OHT+xT0Ajs
	 pGWx/hBlM/B5Pvu6Zm1W9laH7IIszOzLDbJC04bZHHsaRhopTNCs+DOCIm3JffIcPjzqg
	 iHN443c5UYZOusQ1I6War64Qr4LEx1NjZFgWkGb8cOSSJK9EU1yLSmf1YKNoftYz8fTOE
	 IOPuhhAzb+aGE/7KmLwxzB2Cu6EHOGsI7Qwwfq+2iMe/bXZJ/OFp2cQzgRh14ak7W6xKj
	 WNPpd2CDfJ/daJSYOgMMPw0GCsiusoiEo2z2owQFy/2n/xb7KQ/3+FnPBwKerWI2+cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EqvFV+oS;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16192606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16192606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EqvFV+oS
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so31969565e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861891; x=1798466691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0ztX9f1/BlPOoLqqYQ9yhRIygYGkzu6QZe/ChJ8aQk=;
        b=EqvFV+oSGYxFl/81GnDyq7zl4SMuwVRsWR+X7QjfIQQxj/MPjGSpi2IJgPn95ZKj5q
         LWrSvSZLBJkSvL28E78RuxV5fFo475BgmMj/+REyb3hl8/+UnBDq96v8FTTZL5zXPlcl
         BuY7NOxorydGVoRLBd+mbNWwEroPlDOcZ7ty+ziDE+Zq5PhJfqGaBAT6gdjGKiJqvL9B
         MnBXHDAJ5V24y5gPeOxfrYtohRaty1Q4//O5dfVLaTtkNcspk5A5AhDM+8vUywDte8b3
         JKZQJZNEtB0gisIpytxNMbymTywaEJW+9cA3IqYwPbY21T9xIepbL0HLplKYGq5tIrQQ
         Sqjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861891; x=1798466691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0ztX9f1/BlPOoLqqYQ9yhRIygYGkzu6QZe/ChJ8aQk=;
        b=W0VAdv575TF2cPZscHA2H5PhcWOh3uLFSW+cJloKUe/uqE7/jrIQuUVY+209B7gHew
         noNYSzpg49JFy5JPsV4CWUMgjLRn7SuYiMJzi7i52hZeHtJ1EpI5eaVyCIrR/Q3z3yoc
         NjQAyHerAkL01tvDTGRcS0NuMiy7967wasYIfw/xPR1y8PIJGdD2CBXtZJmLhGhWCLC2
         QPt12L+9W2d9EvRUfBpr5ark1cWqbi8azs4s1VRAPLJWDLdWnucIhh389434BoHy/pf9
         j9GTxg9ewIxj324EEyRgsXzJf4Qv7v7Ia0Qwe7WsbsJRmC21yOyJOeOCetXUgX7sb/1G
         alvg==
X-Forwarded-Encrypted: i=1; AL+hErEYXtIrcO911lFJuhfDu8KXyu0khjRiV3it/WqaWuHPN3BfRHTuPnXQRPyke6Ck2EE+YLJUE2BxmD68qus=@vger.kernel.org
X-Gm-Message-State: AB4q+uGue6D76uG7ZyjC9Es7mknKAKtYlMFV/aUS2Ky5I7samBpZxGhV
	ka9aEExh3/9kctOaVBo/VCCOL5p2txTW2q+YEVmyQ8Gcv3A8CndIQ7DNuKH84Q==
X-Gm-Gg: AZFdTZfvxmasyY93p2bg4yyMvUmPb+figBeULIRuFhVQW3JRIDk8Ronk4OSDr+Bpvxs
	EFlFRHhVAEmTM1ukQ8UtX7b1nI6Je2tkXGYnCAA4Sd/HcCYJwrv2/IKpINoB7WglrYabc0j0l0i
	U6PnTI322KsS8Av78LaOPZzY+5wfb/6nCaLDNQSzXZM2JXjCRG1PKHQNZTSR/kPby3Q7lVmKrBq
	oXc6YyrABL3wRr8mcK+ZOY1Trktp3oQfneT8tPINPeGouiABkJOKm4eBWkjQEuKwX24ZVH544JH
	1GNtMufNduJyGBFrwrPofYKDNT8peWXX5gnY3u04YdkqYKfdUFVfwmv/7I1KUwjJvJ5xGPGI6co
	3TrBVjdw/DVLouWGSx0eXGHM+xGf/L8pm6HkfxE2xRMjEca+0wbIGyZAL04SMSH0IkbYuPTML9y
	dPmsy3nkN0j4pEVfFwpg1ge8IDUu5yKyZAwisXqd3SZLteSZ9s9msqpe/XB29Fz6EBQ4qvaUbkz
	/qiET/MXUCvUHCqfRnaJj+HlhYBr6Kf6ZR9eGczMDAEKJxhct5YZJEiz4m2Zzo755/SKs0ttP+U
	Ju2Qcc8hJGkSxo6fMaA0XWFkR6+8UmlHturhwj1yKzUw0OS7+O1hVnHcQpVsK9v22T3vDMtvsvZ
	A/4obINdj084=
X-Received: by 2002:a05:600c:3ba8:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdb253d6c3mr113510855e9.5.1797861891209;
        Mon, 21 Dec 2026 06:04:51 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm280968145e9.8.2026.12.21.06.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:04:49 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <icenowy@aosc.io>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] drm/panel: feixin-k101-im2ba02: Return init error
Date: Mon, 21 Dec 2026 16:04:36 +0200
Message-ID: <20261221140439.916486-2-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221140439.916486-1-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

If sending the init sequence fails, prepare powers the panel off but
returns the result of regulator_bulk_disable(), which is normally 0, so
the failure is reported as success. Return the DSI error instead.

Fixes: fac47b1ebeda ("drm/panel: Add Feixin K101 IM2BA02 panel")
Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
index c58d8fe0c384..ff92cecf65ed 100644
--- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
+++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
@@ -336,8 +336,9 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 powerdown:
 	gpiod_set_value(ctx->reset, 0);
 	msleep(50);
+	regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
 
-	return regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
+	return ret;
 }
 
 static int k101_im2ba02_enable(struct drm_panel *panel)
-- 
2.43.0

