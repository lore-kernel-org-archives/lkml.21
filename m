Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417176;
	b=JP1VSUKFxq6ZTjKiALd98NlXalElDHmkKBtYRGzVFwglcobGel2WvyDWGKgieM4MPDvg
	 1pDno+E8FcBDxhk2PN7mBG2jNMSi2oedPbT1/v1Dps8IfQDvvNu6c2t6CLa7H+jzCKCib
	 RPBXOwxusORatir/YFijEP0MjpEbPKEcnw89uZqnlKrHQmhXAyd34a7sGj39WkxjPa/HO
	 mlgB9GgnQ3zL38bn4p/QVREEo1ml0qlQwHKpizuriv8nt4McW7ryKMSC29xyc4iAY+Ww0
	 /ZH3At9aP94AF2M7Rt8GqgHcHEUqtLzZzzQK8Frh/JBFoDh9hEaBWYdHjBQEsPDCo2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
	b=pt0h99vGSUTpDqJ7LKMUIz+qVLTSZ+GAcbSm/PUcgN9H+0UNy4jqOYu0olXTTK0bBwod
	 ULXlOSL/yf4GOCj/IBBF6FPGY1TzCbS/+VNXUAOYhDTQLakIENRGGnIblYtsmNC1o3dMB
	 OEQDj3MsdnIH50HHcdlNWJ0ONG/TtQENRQ6wWiNQHYVWUT56p8BJyD53RtRE7e/OyZIPc
	 oQwn0QoUyqhSbMk1bOb79Fk7gGyU5y98ZvgkoKCWPT3u1nbfrxTBOroLd4uSdUnNoIp/T
	 7eIRRcbZZTGk4TjSZmynX/K3OMgootLs/yJMKjHWX2K/xNGpvF02GhpLmNCv3MjjOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=REQjpOxz;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5BC606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5BC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=REQjpOxz
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5588e01920so378284366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417174; x=1798021974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
        b=REQjpOxzXQ6DbddLcmK5qn1OZ/hteuPAdsIZc28qBHnAwu3UZNHkKlkt4YsVZgHGEp
         A4Qf+ASA+Wthcy90itrD3DbyTxoEHAn96MHJA+2hbtUbs/FHBO5fJ/T8VNGWQxi+LTDH
         QBk5RQk9V51eX2D6eDnG42HhZDxi7B3SBxePjJjtq0c2Y2ijxWGE/6ADzXQw+1JnsrhZ
         xdFxkcGXKGgWZieA2Qn+ruPtuiny/cVq+URRHlNEin3f9MOKEaxOQj+iHbyeXKB8vGOb
         65EgZ0E7dOopP0EiEsV+voI2Z5CTqOUuKBzy9FeTHkJVIZvYhmH0GadUXs4/zV0GhmkK
         kw1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417174; x=1798021974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
        b=Vfs2v+8rMSdRfOFeRCUYYOPf2Q8CsTaFAVdnAZx+zBv6qhhj9Czz/S3CBH1npqR7sG
         7AWpjiLMpQjGrkf4Wur2D9jauXKvnL0guMJqZdIr1y74eLDMIU9pOxA3awbnC2dEXtwL
         3ta6JdQbZrvJOegKgDwHLZvuiQ9AxVb+Jjdk7eZ/79c5BkPFq69RYAufsFsAoB3wPIlb
         EvRaYxICbgJMQ3USweRTZNbK4FKUzaCj4R+XXObNZOW+r4tOU3wGSEjnJhWryuJbJXQZ
         Q+dthLKZiYA2iducvivjtXoUKEcudcT0D8bUTgH10QvTFgUDhrho7RNl9o1hFeYaoy25
         5/cg==
X-Forwarded-Encrypted: i=1; AL+hErHrKFD5NK+TrMGxxqbmfCEtCmi6cnEvtoqP8qztnNgNZmJp6rG7R4XaAVdkxQsNUNfs3BS99r8v1ZE03Dc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9BaoWJPSx/qzCxNBNPkGnjxqUz3p7chQpUTfIQ6e+KF/KGHZU
	X/xTQp4jTk0U6xGMpkYu2H4my/y3jBGBvedenvl8zKYiiu7QkaqODR48Xiqsjhz3c+4=
X-Gm-Gg: AZFdTZeHgOZi8LOfjNVMSEDjvsxY/gP37DcsvKFlOmL2ccf6YSNJ09AVnE4b04kKLFE
	OV0T1l1DvFFofEyy/7LaDsQx7YkEt4RWz3sonuLnAbFdsU52rKVXVgLNBTACiBuqFq+EVa/puGZ
	GM8UTuS6dMlpfGmequUlQrho1Oa342Zu82SOcquBsqyWRLrcySPL2xyY7cNhLtfqiAXM2pZJSEQ
	8a7z/xUsE7FLT41OI6PJiTjEAMn4o/TAQCXEaPvZqwOXlz1o7wnBRzvsqzHymA6Vzryi6yDcw0U
	xI2PkCgJMW3epEk3WjG2nKeEC7KpIz1D4z26zTQS34c3zPvBOuqzTlRvuEiQH3e6kwBrzJyy6xm
	AN97RnO30R0Qro21ZM9aabS5ix6NCLsSSebBrEIbfhhQLN28u7crUH27Er/Hb2V4kOc/ziV0AmI
	K6ehBdNkadNqj23QKjl7bpxNDRAOAwzf3re4DHqNhmjVaWyu53tsyDbCWxnBHLs/WSZxQX1AI05
	xd7uSkt5NHvi40sBiJmYizT8KgriSNMUuBav+gvLH5z7KYJOX0dadbCuHn2WAcw89rAjVb/2zVE
	yinctrs+kgLbgMsG/By7WxmZ9atRBpFebKJDGAA=
X-Received: by 2002:a17:907:7287:b0:c56:752e:9229 with SMTP id a640c23a62f3a-c56752e949dmr126108166b.20.1797417174364;
        Wed, 16 Dec 2026 02:32:54 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:53 -0800 (PST)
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
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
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
Subject: [PATCH v3 2/3] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Wed, 16 Dec 2026 13:32:42 +0300
Message-ID: <20261216103243.345527-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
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

The SC8180X MDSS binding requires qcom,dsi-phy-7nm, which selects
v4.1 PLL and lane settings. Both PHYs are v4.0. With the v4.1 settings
the Huawei MateBook E Go LTE displays noise instead of a readable
image. Neither in-tree SC8180X board enables DSI: Qualcomm Primus and
Lenovo Flex 5G both use eDP.

Require the SC8180X PHY compatible and update both examples. The PHY
binding specifies the SM8150 fallback.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Require the SoC-specific compatible instead of retaining the old
    value as deprecated. Explain the impact on existing boards.

An OpenAI coding assistant checked the in-tree users, prepared this
patch and message, and ran the host checks.

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
index 00e82bdb..d4645c59 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,8 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        contains:
+          const: qcom,sc8180x-dsi-phy-7nm
 
 unevaluatedProperties: false
 
@@ -267,7 +268,8 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +341,8 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;
