Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647881;
	b=FqSEw02p7e0/VIIsJf6luYO9vEC/wejTL1MBjE/FuxMBqgGQSBnuPWC6dWWbq6EgWD1I
	 IFL6+38AIW3z6UDo34apPXZW//+CXYDGi4dYHB2zJfdO4ZXkoLk0MP7UqSaA9UYoRtdBa
	 HKbWs4ZQoM8lc5hJ1hYu01U/rDJQz+N71NRsAulTxmDSZpQM2aHx4PXKdRWQm034EOhtZ
	 qMFpPANSZIWNWl53VlJzmGee62PgW25R7fj8Ua9MG+q6K+tcyjD15LAN5o6xHEnnWtQ6L
	 NUrL8oETTpIuJbDscdXoynXE0MoxP4LF7VYE3NHLmdOiwtTw5uwVjBa6eIyIqMfIpWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
	b=ypyleoAqRm4i7TuxsrHflcdbOyQN2A4so17NEcuZ19qfhIEkZTf+nGSWraGLLTdcO3c4
	 QZqwOASTxohlUFNpn3Gf5MOKzfDSYWizwrjFy7vNUuJEETKUs9BqNcly6heMm8iT0x5Q+
	 KoporSPDKw2sHKs+pBr5BmCK3bU/NhEaUa6IKWnQ3VVh1Zx3TrwCH6PeHDOc/Z5b1+8WN
	 f6DMT8OUW2vbkncYa5OmMJR5wWRT50j1lpASTaCJRiu+fh5LiRcp8FD4tAF/p8GZlTRoF
	 aQwLh0+l+GpnFAQj0WugNZsCuszxgqp+mcoh/ATrAUcGL7U9zdQvObFEew9Bzxgo7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayfp2+mH;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4929606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4929606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayfp2+mH
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21814065e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647879; x=1797252679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
        b=ayfp2+mHAKhsuJQn/GlDOmNwYnXMr/mqIJzAJaCfeX9cMBaZ6X69yZBPVXYqupPqKC
         NQG1NiEK2ZBHi5yfixW+M+txnMM5HfJiXnmC1EzmjrJh9NJ01M+/K3AVznOfeDufD8PS
         7E5lZrO2VaSC5tdEg5Ry6cb7/p2JHGBXo7frx/YWjpYpXJjhZE57479t2ZoCF2BS7rOl
         TQ1WPMIK02um1G/wKT6rzwO/zX/+oEql/iAux2EGCksufNyWrBXkx/SfQj/P8om7Jzgy
         WGFwQN1ojl4hAJinY26xOFFmjWMX44d/VQK22pc4P4zfIPuZCNq99JnOg/JNpt/awHw5
         sR1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647879; x=1797252679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
        b=W9glivgKNrHr4zlVUrBCDNdnrig63sQgNZieYlyxGRunLsBi6ulB8Lkryts+YAoasl
         VCUi+njyWx+PZXgHP62dNUoaJXUSupDIEGZQhG9WB4+Hnxb/Kyp/whUeNIjnP5OGh2hD
         aZ47qF1bFUC7clh86hO3gzrP+EyCN567OFGk9Bv3KX6VbuBKycIm/e1R62BVQuLAOJQT
         oEdREZ6zswz3nTzQL64Y8lOBU4sGsXWJVmWPKo/ojp/cpNIjV20F6P8f3NSCt5ke1L3E
         gDfhRAGsr0Txi5g9kGrgl04uoeVwfm3S6MXAt3kimiIZtjY2yNEF5HkNRx9Cpe6yNl5d
         BFHg==
X-Forwarded-Encrypted: i=1; AL+hErHqwG6+Fc/g0f0C3swk44xR0SidtJYO2B2kv3LhX33cHR+1G3U8hgqQPD1DhmJcGwFmZ1EECXRhs3TblpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8K9Ljud6fyN+zU89WB1cSRBOqWj7iLIVSlgUOh2olvbl9/5+s+
	ccfzNVNHemE+xcRTErShrQs4mDG4a7qRa47FtdbcgTT0GIOSTQ1xu7L7
X-Gm-Gg: AZFdTZdITZLCr8onp3Y6k6iKTbO+rxkwnA1t/MqwbFO4rLhyp3sfBGQJukjN9+Dggm8
	qGyCZTlt2ASiiHt2+7jlN3ICLeS9W55b/BFgOcfRb+26vf+dO42+dZcTXbrVK1Z4B5BTkxkpa/m
	0gmtCAt8AyobhC5icxS5SI5k9A7Xw765Xy1qDSqO6GnKwP4WwqEjftIEee1U/xxwdOigVExGIoL
	cixLDhUL6WRj3jMxKmiaflFhXifBHd62UuUXXA0OR9Y4SpvdH09giyZfERRJwyclrTFmC1wY3k5
	BCjUXsTWjT7glH4O0C+Oj8cPB6Rlr8/QIu3bE6I1D09k+FpNVP2u7ehz3eWHMEIhNDIO4m49hrJ
	lghWu7mTCZpsCOJ6QGSP3Gft2xByC62uoMyVlEqVAd+IOu6gtVzfErYWieTHv4ZZH1Ry4gOyJWz
	dbKUcSO++EZuVXr8r0go+lv2pF/ptFoW+EsTd2CGgt5EeMQG8DzwHx9W0WBlwvCNAlNuoHIAFVt
	j7XaiT05zlUm4JACyl3x5lmOcwoRCPQNqlkmyUKTcUtO1ztntkbV6sWjrQtnM7+4ZLf4MeKqu7t
	rIvOVPhBpNeJZ62gi6KFvFZM440wM0V/1fQK6KrwolzYeJ9+
X-Received: by 2002:a05:600c:354b:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bbeb8d43eemr206726885e9.31.1796647878933;
        Mon, 07 Dec 2026 04:51:18 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([86.125.23.23])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm530297f8f.42.2026.12.07.04.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:51:17 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: bjorn.andersson@oss.qualcomm.com
Cc: dmitry.baryshkov@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linusw@kernel.org,
	arnd@arndb.de,
	luca.weiss@fairphone.com,
	ebiggers@kernel.org,
	michal.simek@amd.com,
	sven@kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	tomeu@tomeuvizoso.net,
	frank.li@nxp.com,
	daniel.baluta@nxp.com,
	linux-arm-kernel@lists.infradead.org,
	robh@kernel.org,
	dri-devel@lists.freedesktop.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH v2] arm64: defconfig: Enable Arm Ethos-U NPU driver
Date: Mon,  7 Dec 2026 14:51:06 +0200
Message-ID: <20261207125106.11928-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
as a module, used on the NXP FRDM i.MX93 board.

Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
Changes since v1:
* addressed Tomeu feedback, modified commit message to specify FRDM
* dropped RFC tag
* picked-up Tomeu Ack by
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 331ff5827dd6..0565af5624e4 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=m
 CONFIG_LOGO=y
 # CONFIG_LOGO_LINUX_MONO is not set
 # CONFIG_LOGO_LINUX_VGA16 is not set
+CONFIG_DRM_ACCEL=y
+CONFIG_DRM_ACCEL_ARM_ETHOSU=m
 CONFIG_SOUND=m
 CONFIG_SND=m
 CONFIG_SND_ALOOP=m
-- 
2.43.0

