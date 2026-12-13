Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156287;
	b=fltmylTG839iryvKeBxQMlICKZQsXS8dsCB8QtG2agHixUN3cuwGWk7Q8TwCvhkIcz8R
	 7NeJstA8rpjiS35JOdaMcCfHKmTX1pxLIq/CQlA8su4e1RY/Mfe5lFTaVoRDHKS4be3Fw
	 ui1ddS8hAv1xX2znHWLl/x3Vp7stm+yhtxhaD7Mg2xcceVoCPtnci5B6043I+ZbQjRt/Y
	 JfU6v2HKGhMBAtZpQSwWzAjEhCpPRR6U1BmN9OfFjfvngxQUPaq+CAVGryUVIO9LINWoa
	 7eQLlq6SsdXDMaRtp++a3WRv0wDOIkWHn2nNvEshK4Kb7Yezy53REEZHwkf/7Y1Yeww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156287;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
	b=UrdAUZTIySvA+sXSGXIbiknfxaj+g5vGdC2kT6BThFpAOXbgOHhaPGjCyJb2dBOX8xOI
	 993bTtuDAM7opm4QTxhyTrzaQFByujTbivhDmomkkony7S3eGoHEggmOeoHPtTaDCu0eP
	 tCRAm/00YCMQ4GuUMpcTUJiRQDfiO8wOMV4VDUJRgD6sbL9M8cttpqEcslAz+nElxbJdp
	 625mpuSlAVVtUCQ47A2GjiYrpCo83IAobiHfvL+NZqxWNYIyvf3XPYXe2iHuGrOqry9uH
	 ESFV7VIm8yLDXtuBeVi8DPXzFnSCNKIHOPEZLWiywXYK6nJwGcKkrZALw8SauMrmOhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67202608693F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67202608693F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16445675e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156286; x=1797761086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
        b=Ii8CWorBvNdpefr4J5xzLUcy3blp4iE7+CodaFICphG3vz/X3x1sqOb5F9q5G99n9h
         il7DeNTpzWvS5/kTT0Vgv0L570iKuHCA8ZyoYToZtkp7QJ8/j5+vbmRoMBZjuuGk1MXO
         5igD82vhE0ACbsNvVwcaZzJiWcHHXa0obfSHK113bXaAqVcDr6l2kpz/eH0O4kC0Kfqn
         tm4To7KFcYNcnSZDfYjSswwbBLeUXvZHkIX+BZ9VtaIDWnr6WTCXHvEg57+r/z2ohsmH
         1KXH54Xsxfs4vCKRGVwgNysBdO5HyNIpK/bavRcRAPwAzjnJq0BX7xycHwhdSpBCyzmM
         uoIQ==
X-Forwarded-Encrypted: i=1; AL+hErG/trGr/g3jE0n6Icw9rvibdchheOZAjOTkrWejElQyp1Zx5Q6kPGtt5OqSS+7qOdB/hMRQNbca3kg85U4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+0IuCTaRQ6xWTPnh8n1Bo8VY0F99KYoV8Rs/RgcmATqB94NAS
	Th5YVNzGQ29iH+5Z0kznuAVwzLpmo8LA9RkUgVpGrgiWH0TjJYyexWAe
X-Gm-Gg: AZFdTZfwbrGGAGFiicoqTWFXGvY4NaTlOpmFAebT1rN0C9er6CykckWs4QadfJ+KNs3
	vs5De/73tR7tRYjD6x62nYOS8j6mvSjp0Par7to667VmiGhKzYGriHWSMdtAYnQIpVwKDGhAJtE
	DYDjILFOlDHETL5TQNXvwK9n0YPi1Y4kUFd0oHWsSehwo+VhJ0MBv+ldv1pO2Of9SOQ7F/l4Rbz
	nX/71AYEa+B9YgZeBVNeFvXsM5MnR+AMKWii+tgPuGb8DEm2q2LxtTr9jm5gwneSuUpA308/BnE
	uAm1OTb12LBJCaQScdXmVA5r9dQ6Q9z5NjQvdDBQTw4zoKl2N1F+/hHkv3c0pReBNOq1yU870fL
	Mw7shyJ5449HPe9o3t1v1m4zZP4kkZ7gPhz9FvTNq7EueS18Ne9/VWW2dgwAOzNhBta6lvdaeAN
	hrMx07/w0b9uvXZMjJ2sDkIShbJe8azeYHmqnh8AC59x2c+8uIGu4Xt5gAjFoiutMRdlP13c+Pt
	cFYjZ5U47kBQaJK82844Klpha6IhbXwy/9NNG5x2+eUlbdp1KVJCtVc3iMNY843hxwb9Bxew8gM
	kVGSxrPGVi/nE4jgbl7Og35Uqx3oq//ow8v9vapXsC5krDUhn8VQ1BYV2S1ts/F0WlNePzuCRNw
	ZhuKUCc9o0ccD1kzQHZxDLwR2
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892;
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1

