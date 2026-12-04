Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391095;
	b=WBLF6mFV+FN91A4SKxqpe4Ij9UoCssxIN24oDecD4u1OZzqhcY+bgbUvEHrGiL26kQD8
	 LECPiCy293gFa8/1rQYudd2gec1K6M94Jv0nHkycZjmk9cHBCdLclNgDP2f6rlH/+0UmS
	 Kc0OPmhhHb8D8gf9+NHtIV0OLxNiYRQTyCpy6cHfsiIcIceyhl07sOxSpDwiE4knOxjQz
	 VVDNvBkCQv3hObXdjPs586O1UY+b6K5858jrBy90yAkWZu8fvQUPkwFGpdD4x/NPzoHz6
	 hcG7vIZpOVDUGE9IqGmOJhfdLv6tWqocFs8affX2Za6TPoBRCHPLU52o4t7u9DzDCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=;
	b=SIRAlJEBGTHZ5LuzGQlmbKzeq4gp2IhxIhOZUboq8dOsRNPla5H1ssQr83M6ToVGYmeZ
	 w1fkxF3zrWy1lfVyT2jItAwP8qRWAqx8AzvqgRgiGx+47vSIhgNQ9uRM4QxdxtYWYBZBr
	 ey5ma8QIU1dELmnPkeEge+gdB1afm4JxDqC7QvDlQKRr5PH2IPsJO2teraMGLPVw6kY4r
	 Bg/xX+GMzyU36Q+PDVHGbu72f+5wIv8djrxxJ9Sysn9Pdp+fuUoBNjg3Y/ZKIWRnguIKX
	 /hEh7n5p6LG/xuz4X61GVXXgHaIHYQtZcqgt7uH+wCU0FTXkJWy8vZGcvFSS9jEvndg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7aY39BH;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8289B606A33D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8289B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7aY39BH
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so8980625e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391094; x=1796995894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=;
        b=U7aY39BHMgWp7sp1Zhm3Keg72+MUAt0RfPJQw7BL2ItzeAUUFcMoZn1eRXSiPZyFZ+
         b0hinzm1XoAB29ZzJ4pU1AuirBGYYDGqu0AZC0WKe7aVmJ7tBrLwb6TEiKE+CoS9RnoP
         bwxJJTRF3CXlbNNwYOIw/3FjQTynZnDOmdF6hjBXFS6xs2dXD1Bbc9S1hbRVtV59YJue
         bBz/NOqKCCnFD6kD3YVMWsj4tAMwcANKpnQSNAXsEXrnY8HSDqb9mXoY5dsW4iyJQYKD
         Bj6QxRIvw0nAo6GSnFZ+qxYvYaF63R16YjuVy6RdcQQVEcOaAMtsaxYJmkHjnZmtXZRl
         1law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391094; x=1796995894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=;
        b=h7ZykIfGgCLODrhEE9N1PMEzCZuYzopleY7Yz9UpHNP/qqigbHGNsHtRazsQfxCBPX
         ckil+RFOdrYFfMdSwf2sjeGCvAYrSbFFJh8FXKo6Bh6i9+UK1WiQOMKP/nsOi7yMXUPc
         /K8FLTRK3YI4nKKmKIy6kkLoHHjGosXxUVKlQ5VRVvTbMlzCOIZRAHl+yu71Qv8ub7o4
         EjOcO02i+YIomhVdDp5IKtKx/lKDdQEE4zfpkWStEpufh7ZDaSjdGIwxpunAosdMeie1
         wgTXnPlAZzmiIgnzBQZ4b3kdhcaFpGpgbSmBTpIeFOEQSPLEv98WfCtcomFPsEPZ81eD
         kDVg==
X-Forwarded-Encrypted: i=1; AL+hErEp4w/KZrHWgQ2DLe/VxZujbVg7c9uiB15Hz63x5xOJ8G1Ooewy8xAko6Fq2nailThlvZCLQ5SDMVHDFmU=@vger.kernel.org
X-Gm-Message-State: APuU4Z94h+x8nCtlTqT3YAj6aGISm5plGVRPuHZUY6yZNvEs/ZRauK+l
	jYqRyMV04qq6WgMT+NhqOpE2mTgE2TQF46jhTs8b3x4+wn7sC7l5nW30
X-Gm-Gg: AZFdTZf0HM2rPKG3J7GCO/2jNUUH493aG+mWDEMF7USj9N2ARqogz1Pjc6VEAmC1Yvq
	sGzdXAJAhpo93VtpjwzedKo4p+4V69MgswyIsLhaHxcqrPu5hXeXxOj1DSbuc3TvrlKGH5HeR+L
	ilt86bpUgW4vyWQwV4MsTFgfymN9IKG0mQosdr/kPUqwkBZKJ6m4RbjNCRGW8xWQYSA5BPOGuv0
	z5Z1qMCs03LM8KcRvX5W+NVw3G8eA3VQc9BSfY3UHCJFxE7bfSO+gdspQ8SU40FPwBTm643quat
	Dx1voHF/EzGXMU6hfAy+ISXFP1y+zDTN6O9zd0z4fIm2DJ0dJZ4ZJKIfON8aOODFHjlHkyu6TFU
	0o5yiU7WnPJuNxrHYIQS/NHfM8zan5kyLzWsoKMCRyh+dwJ5fDvMd/6satYQHk4w+weszPrgcOv
	SDDmmm+3j1nv/VCuWI0xEzDPQtxZlsAdHZHBRU04kvKOWATUcgFtCejBE+yb6sEeHONSOyTU3eh
	/9rVrgthOCdyiD4Y8t8H8piRfSivt6xwrDv06xbkRGMYvVvbqfO2/vOI8+dKLHD5XYiEMaqHlFv
	h6uUjchR7c4X8QDDgHRYokwfgDSTuBb/xBB7pqfDl8xQd5D15X90jw==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr36981665e9.20.1796391093741;
        Fri, 04 Dec 2026 05:31:33 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:4cb:9010:ca11:1cc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm37826635e9.0.2026.12.04.05.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:31:33 -0800 (PST)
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
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [RFC PATCH] arm64: defconfig: Enable Arm Ethos-U NPU driver
Date: Fri,  4 Dec 2026 15:31:16 +0200
Message-ID: <20261204133116.22874-1-tanaselorena3@gmail.com>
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
as a module, used on the NXP i.MX93 board.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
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

