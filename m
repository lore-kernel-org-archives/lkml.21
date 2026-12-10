Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919304;
	b=an4PTo8jl66PmhjJo03AqbPzWuqXtwy5N/VR7FdfNMYdCmtacS1NKfWZsZpkYHkjSZcO
	 bF+dR9OglJFM3vqVzOF86EnGkpM1rU2L0uwuVJQion3x01ya+xUtUiE2zva50VyZCc2bq
	 ih5s3gkMjobPxhbpBMjtCkghnC2jHwSSfL6jMsyp3o2NVR8/n0lYoANKS4QLucPIq1sjm
	 c7ZU65QLf0Ul/H7m6QHPZTxjVp7pKl/Lwu3Q+IuJOu9lNg9FIJQrYfbgKve95j/CRxBFg
	 9WfzHQXF7I5vRB9t4L7I5NWaj8ElLskpm7i2V86khgOSagMGFrXSUUtONHi4SdW+v9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
	b=jUQQiocLm+kbDbyXy6u4NOyq6hgrP18OZOABoyT98BQQhrREYKrZ4C6L1/I+LpLYvHvV
	 IOYtfL9kLEPhI9WE302HmWIRWxVXoo14yYm0wOVqWUmkmD0oNOlXlQz9KVpl35S6ywuPv
	 FvCYMkwEdxaK8TqWHyM6ynhUbgfB09BQXeU6ZU87I+Wfm85Y8uDFnbKFLnPrfp4preW3f
	 4kPrEAOIo4hSUXfcRyg8C9MPFL2zRODQ+sdKBQH1NjJPPvHUTcJKmgpMdPqDIISPLE6eF
	 Lmn+rraSr5J3ZnzCl3d1YfYYsd9P4GAvOZfGdItCM7ZPnSNH6vqa744YRrDkcjdkbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=S4RSjnpX;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E07606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E07606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=S4RSjnpX
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so19492755e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919302; x=1797524102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
        b=S4RSjnpXBGc7qr6FY+xbOxuz/XRHxAkLVVyNyGJBZekdiGfTcGQvrGR6wLVhWb6IjS
         ixUPHUFUhz4yI/3rvOgpU2ta4Lwe2yszHbH9FkU2Hnl6MJfPoBZQGM80tlPDOVcfGSu9
         zNR+f+r3hsEvWVxRb9TgYuf/HMTRjzcyGK/xs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919302; x=1797524102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
        b=G/eU4RJU1hGKtV5mF9gf5/qla/IMI0f0OMRy6mExOCaJshsQTo1m8QOIxUDxQZpKiF
         +XmyvE2eL5QoxwuZL7x3ONW68K1o2UVttVyWdSMYnIlB8Gih9U8sXfkPAowhE3G2hBgW
         KBKeR/QMIHnVZj9rsj3NwGv+LEQFiKQdbAycr5jHjSPOBhhIaHl5+vZF2M0Wv1X5IR3+
         g19+d8kPhgPGHwF6XR1CQ2aYrURObRNnhJPbw6+mgubyznXTXKYO0QXhTPgpV7S+ge8r
         Szx8pKxvNU9Lum46qemRS/m14pnaYYB1WWH3OahI4+WS/BRpFqVfWyNcA24YMxP0ipDa
         LPGw==
X-Forwarded-Encrypted: i=1; AL+hErHkGXF/j5oB2weUMkPlldIZv43mXWZ0m6Wkc0PRgkvAaQBwV803WVuOrofmuUDV9zh0K3WhGPpzNd26VT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hhM59CT+zSxEsXYGEvR7wG8i20UYQgcUuGRVE7xKfmjTCP+UE
	Lq0sWo8tkvYifCLzUbz61BAElXx5c0KuAuIPN6BwgkQzsczjkDI8sGPd2k37e7HuANU=
X-Gm-Gg: AZFdTZf9hpnOBm2cWsR0yv5UBrvInNXrDNcZM6So76+Gjmy3BRkGRmDEYLAYjIllVth
	TpW7KK/Xp+ar5coqF8jSVha7709WoupSAXRt2EJtFX/uLjZuQLYCmqZo+rCxxWS/qgZLfQ1QZVU
	Tv0YBTBJToU4rgY7jzPWvpLQITfJ8OWcaGt7JHuRYKApG88xVjNfHVXK2jCGObUoyIFF0uhfzKd
	FbaLjj8rGMD2y/ycja6ZOauuep/o/GtdAMLCW09EGsjg5eog13qf913zYeRhKlKguawcAyk0nJx
	NEiIuhOiT0BhPAjsH6tJVpOfqHKRmSJtR/u4PKtPc7+B9Uh00V6F088X4grnpkJF2RjSeEEdjH8
	pTTlpWNhssgOkAgs7R1tKqtVgfDj3hta/5weidi99w4AVC3Lt2YdvDoy4qp/tv/8Z0uERy2ugqM
	fyOSdMAEWeg1qDwLsJDGe5BBxiJ4FFenSm1/xoU9n0fpa4astCllm9b1DXAMz6xI0nTFfFSB1+b
	dMkaGCWeXoxl8b0Wx2Zh88zyilMR7Gwx9xrFrHUDPSHO9g/tT2nHv0eawJAjXSF9k6CtDVHs3Cf
	bCXT6oTwUxKl2NMNRV4qbVJ1TWSrNogKTX/c2EKGePYTUMIEDSufMW5YU3sdfA==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr114965175e9.5.1796919302441;
        Thu, 10 Dec 2026 08:15:02 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:02 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
Date: Thu, 10 Dec 2026 17:14:55 +0100
Message-ID: <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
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

From: Riccardo Mereu <r.mereu@arduino.cc>

The ANX7625 driver registers an hdmi-codec device when
analogix,audio-enable is set, so boards wire the bridge into a sound
card as a DAI provider. The binding does not allow #sound-dai-cells,
and with additionalProperties: false any DT doing this fails
dtbs_check.

Allow #sound-dai-cells with a value of 1. The cell selects the
hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
today. This matches other hdmi-codec bridges such as lontium,lt9611.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
index 6ad466952c02..e9eff7b43806 100644
--- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
@@ -21,6 +21,9 @@ properties:
   reg:
     maxItems: 1
 
+  "#sound-dai-cells":
+    const: 1
+
   interrupts:
     description: used for interrupt pin B8.
     maxItems: 1
@@ -226,6 +229,7 @@ examples:
             vdd10-supply = <&pp1000_mipibrdg>;
             vdd18-supply = <&pp1800_mipibrdg>;
             vdd33-supply = <&pp3300_mipibrdg>;
+            #sound-dai-cells = <1>;
             analogix,audio-enable;
             analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
             analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
-- 
2.56.1

