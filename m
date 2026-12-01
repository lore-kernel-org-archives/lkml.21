Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130754;
	b=hnxBYtKahy753ID3Xb+3hcXAE7D+gtAhck2PtE2mGbA4aijBhwk8Hcg9x0Eg7bhhPRlW
	 eGz2w7iTzWxG5wAZ313ONFvXwLIbqh2xQJWF+3suh+5tHusJIPVsT1NhIbaCWh6c4y+dZ
	 qtQnWRIUV+uyinE/m6Of2AONfSRCBqzRupE3p8QglLSaXbdvu4XfRdJqrDjd/4ZAHUy1X
	 vgsIHkAMoa4rrisDEej2O578w7zS3pSlk5RLRknN6MOKUklaYEaa6rV47FAM9aTbQ1+2E
	 Td+wuuEXnzVfN4mjHfOym7TojinN9Nr9ia0zTXbCQwtBzL7C2rVVddinyyZQPlFSj2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
	b=uQpbNCEbRkEbwrb0Xo+ZULCrQ+vZhAkDLM7+7tIRJ24Q7BiAjj4pnspJR2HHjry/gSU+
	 ahKTbwKs/kafRmdvOr6MjSGBNFK/ZkCJHn3K3eNnmDUWnOb+NaglKrS3Sdw5QtgGA2mhW
	 1CeH7z2XZuB13C0PS18ZXv3lgmc2FXuX+bMdGRCGhUh1+1Ib6mQBV0L3teceliOp5VkAs
	 ZQ9EYHNW7N7t5QvsTDEnrAo+QsaZ3IDU3SYXYVNeT2NONlG1zeUc3s1cV+xEQr6qqbQj0
	 RiXaV4bO9yy1yceM1YAb2v3ipbYV4mNPdUseMotxnp4eWHPr6mRjGPgQzbG/3Yolt1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jEW1V2aJ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE46606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE46606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jEW1V2aJ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso84218315e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130752; x=1796735552; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
        b=jEW1V2aJkmdd65Rt1H21gmjCrNmt1YBpg+RbDGKLiqwGuiJWFCfYr8BtkDimfEzt6I
         F5IDCGzz9MzKoiznT7Hh+IMVLYuG2OcxtiANa2AXxsntbY8oKijWcyYX5ng40wk/LLs9
         oHr2WYNK2tAXEZPcV4nKT72jctM7HrECOw/Pw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130752; x=1796735552;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
        b=LF4LWXmr1zRqYtoffXyITH+C+lngCdcd74urBdKHprhuRttBvxZD4tDy/HzgPjF+iB
         0EZLcuJIkIeCajXKppaBMF+RlVMbJGd/NepqSVxjQSwMbJ+MV1ToapInbqO5ZmGPaips
         i03Q8cp4CYgQi5ebaKRy7BTtzKsjmg+5T+SFwdWYGftquhaEm7EgwuNZHWp5QP3EiTBN
         nhZxhSiHPqTHvVrq9fN+v7h15V/CUQk8kKBuFHcfSTpf5V7XcRvRcFgb90KOgxrMdZvQ
         PBnOqG0kjQR3nnD8YUZRltTCbgXIJxE2GyI8aH8yPFSwBO4iZdOtARd623g/JsYRpfVN
         TS6w==
X-Forwarded-Encrypted: i=1; AL+hErFMrHcP3Yh1hn/L7zT+63OLeD5fgrA4arL8fiJAzSt82UtVaTq+v9vK9F3JVN8SVNHfjvr2gBoTmt+DEZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a564JQEYnbn5meqxXGX5fSyBLsfzw6nY+m/7JOM5XWRgQHLAP
	oQIdc1vIxfbA6iV6vOAG2O9lOG6U2sH0C1BtZ1IijjfMNJ2rvVJ2U0NptjNw9bjkX9A4cmAXock
	I030msdgryscvFLO46RJeK6PqVVL0qigUZ0YbGlayd5xY1MAzmIjQy3vmY/o=
X-Gm-Gg: AZFdTZe9ofOPhVY+F7mQXZSu5B/xMnECANFUsFZUQSfcmHVdxcFitQOwgET4AW5AhMM
	D7PVsakpzBqEV9rDGkmaItPNMWRtTGW98X4ZC85j79708BFf8O4+o/x8tbbRVIcIpJWqUF/B7b8
	8cjd3PLvIWHz12q/ggilZkLg3Hxw/FxgNIzs2sZYfwu8CCA9En0DwO4cg0+8jbcYOiGd7emdH9A
	e8l4Km2ymjimJunjYGpOzo8sm/5S49llJrGN5WnbYHu0kin/+SSWMLdHPRvFiVIKDho/dk6o5rA
	tPxP0z9Q59hWNw7OX6Ag4FGcg7XhQf2fn9/sa2XYxZVmyT2iASqOWZs9dVN4imSlYU8NQ/b2md8
	TRVSpzbOFOBuPAHeL1pl61iICveWyBexzHGqAoIOkpVGHjRXzjwXhD4JZUwvDo5H/qNOIlhlcjh
	3HbwKlAZkQTGcGu9a8g7ChBekUtifhHo6CeK4QxN+Ll0Q+eenaLCTybD/E8ECK5UvfLhtO+K7E/
	1XAhUwCxJOeY20Txu6UYp5hgMuViTgP2BlPpfpLge1R7afhSCQYtCir7qeXx8dOAU7B5/L2YSMX
	sYsWkadM898iB2WEv42IzVIOuk0+7U6bglM0FzcJajwR9wXBPUrCZTwWAQEOkA==
X-Received: by 2002:a05:600c:a08e:b0:4bb:647d:dabe with SMTP id 5b1f17b1804b1-4bb887c3afamr783584545e9.3.1796130751671;
        Tue, 01 Dec 2026 05:12:31 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:31 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 4/6] dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
Date: Tue,  1 Dec 2026 14:12:07 +0100
Message-ID: <20261201131212.161224-5-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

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


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
