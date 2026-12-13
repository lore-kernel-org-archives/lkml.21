Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157575;
	b=1gxmpq0ay/HBWDYdlK4gDMi3drdH9clT0zDqYUSRhCuTt/QOGqBw/YUmC51FCL9fDEwM
	 dQZTDJPl9kewOh7m3nz+p/L9cT3BqHBIjedyUyltHYmqS5lZZ6gDBTU95HzeOJLieKPjA
	 CVMfEuNiSH7vJGQEqwkWhbnuz97DduJC02rBTtEALt/IfUK/QWysqJS6cqzeCkiNUIqnB
	 97cL4gKbbQLuUEE4+Q7GlvkM/5mhlRJTBeRZm+QkPcq5OVfUSHaLlQHhoe+BduyCvIKRK
	 D0/koUQbxcBUiAYSGdQg8NLZn+UillvqceWl96J5fzXcGzH7HLBeKWtKdK6f5CHLWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
	b=WALWyWTcHPQjWEBvVMVSg0ZbG0isqmNfg+0lEbU+vuznu0SIyhJyK+/RI0fpHj3iP+t7
	 vMilmfeuvnikUa6XOk40vRAV/g8LfC1RPmxneDKYAzO9viuUUL0IicnsMoUbaNVPYTy1s
	 dMjyY4VvWBNbQULU0Av1tTTCAagF9J5TehuR9Bfpk0/7zMd/tT6t0iSQNu+CKWq2NvqAA
	 jjQQ/uIhJGBFtd3p2QuQTN/AlGVGagYGJJ8DTeQQ865X6vRVKOhu4o6hfRxzPq2kZDJSI
	 cGBqdVt+neV8tgXA27/ArDpEc9UkM0YrMO2XH3XvYSOqtK1aI513NOyasxWQ1FT14gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E7ixPYnr;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66EB606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E7ixPYnr
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3181641a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157573; x=1797762373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
        b=E7ixPYnrWydD//ldrR/9ty58fhmTKhFLDLg9we7hjwxiR62SmDzpd65AUm/IvsR500
         xI5dwPmCPygJYCnB77gjAXzizDq2DZIeSIknivx2HVt6oXNHarslR7nOQ6GmxwikH/Tw
         MT41rl5QGyS/jpXf6VHOiLsS76/6JvuvNMx4fvoqnuYw0wnV3Opd6sq0dEa8fQAeC2y3
         SFXmSPFjP8NZjC0Q3OGukyGVA1AAh+de6+IqG5urtACimBDg69R1SDPlkxBqcYic2UWP
         /RVcb/Ts+Eba57tecUPAqmkJBDdIXnXApYPTEUTNbmbMl5Sf8cgVua8KiDqokhRjTZI7
         XNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157573; x=1797762373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
        b=ApzkRc/q1rgmvpven43ZJ5sghJNcOb0erROMKATmWu07CqPPnpc7XZ03hIF7r1uPee
         wL8dPA53M1h4TrLOYEAq/nJsN0rMehf60kTCxTskOHWLyL8fveT7V/p/184G/x6A7G1i
         83LEibNExRvBlmiBQ5riMNMlOlaxTuVygNUmTJw4feF6N0Jp0BIaQU+kkCvvDmGa8jCq
         XJJXa+xQwa0Ec17mPtpN8Rp3sWvcLwC9+Fb7/mqBoamUVmELQypyJt8I8LHOp4vAaD5t
         sFi6GRxUoJ5KwD4LhFvQBVRCIcpM1x2Up9kLWr1k4bm8+rLsBLRn3wGT3WKZdAZk07dA
         +1Yw==
X-Forwarded-Encrypted: i=1; AL+hErG0Zd3QSbWgY8s84tNKDloZ9Zzg0vZ27nFGYmQmll1+C98AA7WssSEdN35kTS/sQSLfZpBXMp7Wab4P18o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AfLfGYQorUi6vlCIcumdh4aDSbrPN6XgsnRxTFiwuU7fAIf/O
	ckLMaCZ2b0vDqYXYA9vrM4oe2pTn+7vxzOl/whxobpC8YKbJ3HjoHiti1HHLt8JqTXE=
X-Gm-Gg: AZFdTZfBaNQSgoL018svAFakMc6ZXjcJTVf0PpjE3uCO3ayuXkEyshuiAcTKrHb7aei
	ok1Co9RAZXfHKaVOx7wtgBkuJzQVaANK1Nx4aARl5lAfj7cDdDTJv5YW3tJxGXZbod9LY0ljapR
	C1FXI2bMH6Eh7onAz13bRyO7wTLESlUNszli/qj2I5XGdx9M3yTlDyVV2VaSrzojN37As/UJ8e2
	+6WvBMWXZhhm5g264XBu8cm5t92uOpDgcmg2pADFI8cEbe+0prPTE/rGhQj4MG3GkvDQw2VIDAA
	WyYuqFnvdd+ut+F4GFPSjgoZWAEi/LoAx7DeYxAlIPcO0qHwhMhkaug3/qeAL+n7FMnPIyRT/Hb
	Yp8mirJfdb9dSspz4etpIFKdfbaJq6qW2tIReERx1igdV8JRktOhnve6NstDX/dcJxel41JrXcq
	1DmjKYadlRvGMPB5yDGLrID8n43R3Bx/DISlIZHBfhFYegWCpQlQgUV5iTjsrh8whKy0H816s9B
	otUKworCrBY3zEy+7kb5ehN5f2yfKuNt+eXN+V2bQWAYUsczVX0FE4es0Tdeg53QQWjhQ1F8xho
	r1SOkq0dnXVyy6rWClbLuY7U
X-Received: by 2002:a17:907:859c:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c55ed9572abmr216626066b.4.1797157572873;
        Sun, 13 Dec 2026 02:26:12 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:11 -0800 (PST)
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
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Sun, 13 Dec 2026 13:25:49 +0300
Message-ID: <20261213102549.870390-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

The SC8180X DSI PHYs at 0xae94400 and 0xae96400 are described as
qcom,dsi-phy-7nm. This selects the v4.1 configuration in the MSM DSI
PHY driver. The downstream SDMshrike description identifies both
blocks at these addresses as v4.0.

On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
the CRTC was active, but the panel displayed noise. Selecting the
existing SM8150 v4.0 configuration for both PHYs restored readable
1600x2560 scanout at 60 Hz. A probe-time PLL lock warning remained.

Use the v4.0 compatible on both instances. Leave enablement, supplies
and the panel description to the board.

The visual comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
matched the patched Qualcomm tree byte for byte. The live DT showed
qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
and enabled at 1600x2560, 60 Hz. The second run did not independently
verify the image on the panel.

An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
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
