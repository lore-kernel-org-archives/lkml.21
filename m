Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=sGANIVcfZwZc06AYL47pzjXwSubnsDL17OxhT8t912BrZR9PyzCly80qQuBDwyup1Ogc
	 1PlQTxSdFIf6+1L3qKrfefeG7qlVapbw/OsUvrS1SBroQ+1FPVoL2DeX9HRsybG/0M4Ed
	 qV7EeAZntFlKdvR+pt8pY53st2qLaLqyaqIq2ceL26KpczUmBSP24XqCgR5mlkfSVLKKN
	 /kyJQLRsXLZjensuSZ5RXV1urNzSZMv0MMrHB9jAfIa3QueB1E+6QkyTv5h+qP3+Vq8lx
	 tDP6DOkPaM8FCrndKBGij3oo2H++vblEdxDxlby0Rh3NWNUvLhgltjCydRS5zYEUn8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
	b=gsGJ3/3qRV1ilIWs9JUYzt8EiziFM1n3j5qdXuaCh7c3p8OIXgom/jXnxj2P2VI9DRoC
	 xZs7ohqMgqzMA/h6hNdINs/bF1HLw/zGaWOMN2UKMUbPvY0JP4qanciny5ha2nToyHU4O
	 mZrR9KqeP8GD2kadCUo2zq87XMi1cHVBTDqDJHgjmOSkqhd5cnNIvRtjq0LcE8QyifZU0
	 iqC7gYkQNeEC5IzEWr3NqS1f2nufLltixscdLkUHXNgKFrPIY9J6zZY4N21Zq/Fnn+kwR
	 qcfyyA/XjS2mzr+VSSlpvJPlUlat+e3SAcsmp2NZ+TtE9DYA91xfUkFJa7Qv8W/ExSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=sYFFz3a9;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7218F606A696
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7218F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=sYFFz3a9
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c59da68672dso139560566b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949945; x=1798554745; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=sYFFz3a9DwSg5wafXY8wF+XLRafEJSu+IyLrdfJO/BohKGorNeQh9zgg4emN4o0YA/
         vRNMoiy/FV/6RkMPHdA/cKW0hNRu6VpEPyX+lgEFsG6WvZhZYThwpzdevJaa/9L6HhvX
         sb3M45nuxYHxXEfHM/5jlWjdMmxb3tCdFSOPhmzQC41oAdQJHVR14AN3sSxPNNzLNSny
         0kuX0scKv+XSq5rnEul1hT/A9rfwV2FV0hMj7X7TzYBzqCFSVy0r6HSqiAZ6vM0GNS0v
         h3PeYp6R43Y/cNUpxmJ4ZdfALj1pX7G3aKNzFKXy+TjHQN1We4Jc2jYYjB5GqB50+jID
         JGlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949945; x=1798554745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=hkJa2MUu3Z0/+DImTto/gjQWR7eq14VfCB6Q9oOmwjxKu/xxuPGPMPB2DOiAF3BtO2
         BOCPMiMzFddXjB7LuC9ccExhuhD7gfNp3ZlktziT/rf0UXZH1+gBxpb8TMOt3lQnXU5K
         mO2lQL/RTFRF12rx3vnYbFTik0CzEDLtl6rX8puGLAOOOGOVKBGrfHKv5fVX5ZCAqe9Q
         cQOf+f7ni4hZ8WW1XqLIndHrDyUdUbMKxtAYNK4Qa846AfAtqo4wYCpiaLV8rAQZT8xL
         AtlcueoiQBVuzjCOs6kXeho+xjYcBOWANXsjk4vsAMVC5D9zKtiVQBTjl41inoNAB00t
         e/+g==
X-Forwarded-Encrypted: i=1; AL+hErF6LJ3lYlVBR/mdZFhZT+CiJsruFIXTCSmCf+KON9ESTBCGo1/yfXdL8MSZo+G9YBBD0JUVo8SgslhCCHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1i0mQX5BJga7OPZfL+FQ7KEOTaNYqfBW0fvWwm/B3MjKt42X0
	JT4ijk43wXCSOVCK+kn7CVNQTKK97zMXKZ5JICQ+AVE+fhT4vky/U3BCmNYoI6jwHIA=
X-Gm-Gg: AZFdTZeVJHPARpxZyeNzyMBXA6NTawjwtk0MGQ/3URaKv7SDg+fYZkshtERWkSibwwh
	bzAP5rsD/g7mz7Dud9UA3kNYdHQYs4G4NiBdX2UFK2bPk8/CsQXawvbKBflo/IWEm2BRe/W99e1
	hHCuKJCSdnhRJggbNjevoBHRFE8iWTE6c1wq0nNomht1OThXI2yObgp7eNj64pmAo1aV6bRl5pV
	93VKGZzgIITYMF6fFHR7Snwb+YzLiqj5Kf9lM+7Jsd7XB2QZ/ziWqLd9Pv3S3g3/L74HFXNeZ0+
	M5D6UrTHTEGOOS9fkdkscZzmCJ8f+0zDo9Ht2SughcqZXstq+2SK8e+uY38uuyQAujbSnOUBf8Y
	LFQFh6uOJwrXuox57uTEbNckwzUZX/FCJ2nIQYCvXrkpPCe1po2rZj/IhQ3VyZZsNwPiBO1Igh3
	dEMSpnC+jRB+rC2VoLCH4DuOQiYnhmi4fRd8LpMbi3Z6tENybSWwpic8qbSaKjxgIa4XdiIBTwm
	PXk0QcwC9ZD+80lLIyasG6OxPSPbcChF63I3tE4Faia3Xm8MUl7L5745S9VX6l5sYycUK9GkIvO
	blvuZhFwiy9Ap7jR7C1jRdx6tFhi90dqXALnIuiMzts9IvDKqxxqjWR8H96wDW9Eg8zFCTWNQcX
	4Voy6rc7aTb+Js8wxMvWceRweP4Ko
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id a640c23a62f3a-c59ea828400mr147042266b.37.1797949944981;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:18 +0100
Subject: [PATCH v2 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-3-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=b9fEIpiwXuSFE2n0kGYPtpm9jQaMza/PX3pICfbtwOw=;
 b=01aT5kZEfdUVelPTV31ShmNr9DQ/ojQndPypawkHawTr+lehJRgYlIaYLqcMI7o2k6TfdbBqN
 hfxDISKQXIBBBsuFW1A+8G64IHaELcx7Fc3KF51EOONpU2zGeVBL2yN
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1

