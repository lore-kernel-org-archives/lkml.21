Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335917;
	b=VfFKjNiN0K9LDnIqK8WGHdu2D5CEQKAsDvI2pJyEzVa4MdQ8m5THFV9Ffdx85SIOHYwb
	 lJodpoG3vqVCD1pDtuHGULYfXa9EhE5HEfOW17CrVVLiXxvC7DTgD9zfeI3tp2UQtR5ms
	 VIIHB+GbHD9wLeCaEi2Zl4IfnwZt5Nx0sW97oHF2qU1Ywutf4QVSQkmjex9UIX81G7uWL
	 UIIGFMa+5YN0qxjO7OPNGvGl4zJXlUEmYK9uin7aP8OKPiuFiqVfkVRMn/GVdCAo1SNkn
	 LtkorqUx84PHMyrFumdjHztfrqBJPvxMYimM9YQHYUFz8c4gaEplTCSLYkudtDnV2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rP05S8ekExJy6JWthGUR0O2HB+XFkT4ApZm6bPpOUFg=;
	b=eOA1lxbrgqgNuf7Q8OL8cSadni+9G7MyOIMUwlTiaHeVXKkwTMjyjA0FjMhzQsIh9jiu
	 UCpbzN0305MZZDXzxxAyqi8xDTs4ndtzqZm1OlGzzRRbyeoPBTM374ykRCzNND2qzDsDy
	 H8spSV13HDJeHFQWnDXZil4fw1zTBbev3R5DXtdVp8P22sDS9QHm14hm7xFQ3Aa9ilisG
	 Hwkbylsn+siYWqzvmI30nyFRnJ6C2MxvOETuCHwpD7PKmxd0ehMtmgtur5oqfaNRT8BcW
	 fXk8wifeYqRza/M+tyi43VvbhRugtcfKGlzKm9zDxD/BNGlP5VZuPjkZ0994Coe28gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FBVmrUPO;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977CF606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977CF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FBVmrUPO
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so627180a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335916; x=1797940716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rP05S8ekExJy6JWthGUR0O2HB+XFkT4ApZm6bPpOUFg=;
        b=FBVmrUPOLgshB0FcId5+0XuHf0px9/NAxYqyPQbJqedDeq5zy5/T03yprfS14f6Abi
         8HwLBkZ+kEcPWHtxxsDC3xl+3Ggg7F/dcEK3fvYmhiv0aFqTtqQi5aUVI87ZKyiV/UQx
         haeSg9HUalBCEtLcq68BNOrbmKxKEljezqwRJKtFI+5jLv7BKIffoMn85bIYiy9Bl8/t
         pI+hP9adPHMjMOrJq2btR8Y0ToQ2Wh5bRWUGRzLA7FabmwKjumBDRxGX/glTlTS32mmt
         ZvqWlHBmx6yMsizrDiPo7OiKJiJkRSnWE2yqcv0BgrFHNLbnPI45UggG/Dhn0ct9gd44
         UZtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335916; x=1797940716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rP05S8ekExJy6JWthGUR0O2HB+XFkT4ApZm6bPpOUFg=;
        b=oYXLBhiywLRIx48FBM1Ops1ujT3zdsW6hUsb/aIRaSi0Pi2m1zgncMRwYT3Dlpafad
         nzjRqZJAWjKlq21BlAuyZoSG3YHCRkwMtDmm4Fem4r/g0IxbuDLfwc64u+aLxz1p/ro0
         MwiTdgXwcJkjYKlhGfEss+zBJXyQ7pYIYjqyq+JEHco2fU7Gk08admEz8JyicsxlwySz
         KZdxz8sE0z1Y4sY+tvidLt/pJdHI6lhhT5qw4abqvVA97BlmJ9gBD0MBdDq+VmkC4fN0
         KsVyz89wQYsrwGUp9h0+mAQZTBLd4McA/mxssltozPG9KR9DHOS8jdQhPKMKOJLUFqqV
         b4DA==
X-Forwarded-Encrypted: i=1; AL+hErHtSb4g1NVSFH8nLLIAPoJ0nXgFdHY1fadorgPh6EMcmKk8dZnXiQtyjT8qslSd+S/IObXLOo2gDFIKaqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+cNa1QHypYSrEBRVekf8V0tI2oCLaAp/Z7HiIQsZw4cy2DWeI
	6YPVCzdTBLOejFFe8SDoT2kU/OhvWgFw6udLaMWV6yt5bhr83ny9xCRcvyI3pLxeyw8=
X-Gm-Gg: AZFdTZcR1pdvgXwbE/AmNtItUroppCiozA8/3dRiniQNj3433x/ijqwXPltvyErvYlG
	2SYGw+pyPqmuai/qWOYMb/Lg6XPcSTusm8/qtwF/JH1ZwCYCDPhGNE4z3U5jF+kyRKXh3FOxdFI
	GhvSpRBKxP2pnULOmsBhiPQfYnAD6wfJot+FrQ+3YNnSeEuYm5vWIEW0xhrNpeOhbCQ/7TadTWV
	9lgSnN9/abEenPBDrrqyBafLuXd9Tgxmt8Q1tBn34R6pDUH48ycq5YbAOIogPA827h10UtjokSF
	b7Y/IJmXoSdVkaCcs2ZBxPz/nV5JnC2/EAgXUGI1Hyp2dxHHxvlFbCglB2tp7I7SSxWUPxrbbAm
	OVM5gY3JugHb6gaZnScqhyvwaRwfJR5elkFB4y5M7bDnlRzHfQ8QDCgI9NJJfwi7DUEd3s3GLHJ
	kf/5TqtWak5xcjetCI6aWyR6Bd+Fx1HnJm+X1+LXSYa1VXZRY8MIYJIIxAL0cfqER+san/CDu/+
	1FKaJvrBhiQhzjP0xhfjKHLzSH08JWpri/IoNPEcC2RCDC9sawvQFgJSwtT287qXboaHkMZEuz/
	0UwKq/hDkdcDq13Tt8GcOo/CEKBdN4Y49PVsRg==
X-Received: by 2002:a17:906:7310:b0:c52:750d:881c with SMTP id a640c23a62f3a-c55f3bf1f61mr657035366b.42.1797335915628;
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:35 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Tue, 15 Dec 2026 14:58:27 +0300
Message-ID: <20261215115827.1302369-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215115827.1302369-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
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

Describe both SC8180X DSI PHYs as v4.0, as identified by the
downstream SDMshrike device tree.

The generic qcom,dsi-phy-7nm compatible selects the v4.1
configuration in the MSM DSI PHY driver. On the Huawei MateBook E
Go LTE (gaokun2), this results in a noisy image despite both DSI
hosts binding and the CRTC being active.

Use qcom,dsi-phy-7nm-8150 for both PHYs to select the existing
v4.0 configuration. This restores readable display output at
1600x2560 at 60 Hz.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

The visual comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
matched the patched Qualcomm tree byte for byte. The live DT showed
qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
and enabled at 1600x2560, 60 Hz. The second run did not independently
verify the image on the panel.

A probe-time PLL lock warning remained during the visual comparison.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,7 @@
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3253,7 @@
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
