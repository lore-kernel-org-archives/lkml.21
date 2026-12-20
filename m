Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743162;
	b=1rwfjs2xtq+cySN71MyjpDiksQZ2hc3aEs+U4RRGEXF1Nph0OR6yhxKOe3QCBaJzrsrn
	 IYqlnpwzqSR+Zi0/Tdju59AJsTIuEiT3VqufJJyfepKp8saBjLGbJnbt5U3EQeye9ZQ1b
	 tXqoV2cfaNvxQ3L3fFoamJTf4o2BT45x/5SFvxTHcxn7Lqru4AB1VzKFeVNLi0sn+tnnK
	 iwO9owC40+UW/uMsuNaGQ61C9h4ktHiDw4bFQ0IyNUmiqFU3BJPLdW/zj8ppWzoujZih1
	 WB3GTmfYAP/fvsd8G4UWR8Z+gnlwu5TowEZAj4qrXuB645UTa3ullmVCb9h7J6Mc+wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
	b=dLVdSfz88iMojddmUXnuBfTUc9xeudmQ2iIXB0MnLinykI0oRESWeZB7ju3b2YktS2/e
	 C8/7LE7Nkejn2rDxzklCVbBIYw7Yd8eRGBlXXMZ0pvfqoCD4Gwc+hYqgTaIi0EWwCVAWS
	 smzuQ9Ynw6vAmqHd3IQ730agEjjEh3RPnUCp/1Rvsd3vKN/dhhW7UegT35t2NnXBkCakw
	 9DpxQjQ/MMOsrA2E2kiKlFUnCt0pblHKLxa69rB8iNj7qjYKpSBMl/jiBj/a07/2dMjdw
	 F7ePdwfmq15NwlAjuiRB2hUkc57bI2HlHaebU5ykezHP1pDSSE5nfiLWUx8C0Vy5//A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/K3lrb7";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13BC606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13BC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/K3lrb7
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f52b18e6d0so15295355ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743161; x=1798347961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=K/K3lrb7ZbqMajQLxDbYPqrJ/tpriXAxereehEkm1g84t0zsJhiZSO7593VkUsS7Zf
         DantRqRJ440v+km27j1/28SZbynOB06Hvirde3LyEn31WDEk403A49qLbmgCYZr1kYiK
         32NEd6Qk8WzzWJbOQDAY4C4Yfx/5LP8cAP8f6cG5tN0U5NF7q3ZQmRzDK8G9lzPNo4II
         BJ0NBbKaO9uN25atq+U7cqz2RFRtRsf+BDLOZ+lniBX400n3K+uZYnDO881SD45kC0sE
         59gNlUuIvLMi5r+FOuYytv5OJSVroKkA5OGN3Yw7RiWy6y2Fzj+D2IaAsYfmRoYKky2u
         pBZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743161; x=1798347961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=kE54K4/CMJPGOQ7EKGhJxM5TNYQnAK0iduRacGFbHC0iY1u62XFf9IekCNpkjE3HGd
         ECnEFUl3Xa+w//siKJkOGiKy2KTnzZQpED+HcpB/YdFUjJ7qyRzydNuZ+VPiLJjK+Ls+
         lyKcWpGC5rVRXwE9hbaNEL2mJmVKWjPiiq1tw+kLqx3b6dw/gjBxNQFvrs9MHP7Op92x
         xYdJEqilm15Eb950dRBEkVRL/iUs2AU0NqYzFSUbfKGp5SLT1oCQ6Jf4UihqdfT9mtGg
         3w+Qkz69Ao9viSbmrzaF3mTcuoLa66XsWHbpatWas8i3znTMcZdeAyP/IHeqxCAaIpju
         2jwA==
X-Forwarded-Encrypted: i=1; AL+hErGzNl/7bDaaw9oiBCZn3k5c4lM8wWYN4cVjNLot+MHjFYEmvdr6/Laa7KfxoHtADG23WeEmw6Uq6blmhNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeeIMx1667ObomdgFZqCX8BPzoR57PqZTbHtjWTix+45fPqK+o
	pS2h4gnw2ChsrLJh2eibyZ2qalDUw44rur0ewlhl8SPVXn0yaS+p2dtQ
X-Gm-Gg: AZFdTZd1oyjiyD7ZCLh9waD1+zmedLWF6cO9RVBoOe1dFVUDyTBPJNXyHQD4c03Hob+
	V+Y12jxTBB6D28y6nPOT1rfmn8x3uJ355/7/JTFhmkSl2DgQvm/SgFRhG85kSz7JT8D5oAfKvv2
	7F1CZ110tvAZqEildPXCDHccQhQhIoPTIDzADIWUoc3hXd/eGUkLqVW3aTGWPt90RQkbVmPiS27
	OezC2zkdbA4PkPSDfnXxtanL3Tw9Bqygy6zWo/nwf0IKViUl+zFn3DdEqBo2+SjuDEVXrMhzmDO
	m3Qt3w0wmBPSZvjRKxwzicJDInDS9KUby+vcq1UtJjz7p1y9vLajUEq6NkVHK+t3Pn16Dp+Cfa8
	4NGJW7BN1VaCNhyz91kYmRpb3DjrSJNpfEYzAnW9Ib/miK3g9nPWbQqwJfwx8LPzPtrxqUJW7g1
	lgIr9kbB253EVO4kVvc/BlOHEwbtvrW+uGiFp4Mk3OQeOfFvmbsCifW4IVMxEHlW/k4y+hGu+pb
	61xCZQta0uLXlEftK87ch1AeZi1DWG6/BZDfMKEqQZeMCn3USE64phNrGDV/VavTVrMFuI0yi/K
	9EvSmpckryIDNiLpxauwMd38PkiEcdvPS/9sI4TPG4Xaw80wcmQIxLtIfruPGwa2M1V9yVg1Y2Q
	FTjc/sZjJlr4W0w==
X-Received: by 2002:a17:903:37cd:b0:2f7:12e6:2dd5 with SMTP id d9443c01a7336-2f712e63074mr11416285ad.44.1797743160983;
        Sat, 19 Dec 2026 21:06:00 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:97bb:12c1:1453:27a7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm1635655ad.40.2026.12.19.21.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:06:00 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Sun, 20 Dec 2026 10:35:39 +0530
Subject: [PATCH v4 1/2] dt-bindings: iio: magnetometer:
 infineon,tlv493d-a1b6: add TLE493D-W2B6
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
Message-Id: <20261220-tle493d-v4-1-c46c96b0d14d@gmail.com>
References: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
In-Reply-To: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Viral Patel <viral8854@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797743149; l=1913;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=G3DOmLo6CeQyb1UGLN4bpicfXWj6QH+XApIWVhYRdDg=;
 b=h3t5aSc9ZxsEe9L0TgPz1TGc6806FSyNxL2L0/a73pclvtDxSeESdVAMN0PfCn4Zl1Pio0e4W
 PEp8LqrS+XgCY7ms9Y3V1WUkRUF9L1EMo1aEfM5Lwj/p8hFmiEHBb93
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

Add the Infineon TLE493D-W2B6, a 3D Hall effect magnetic sensor with
12-bit resolution per axis and an integrated temperature sensor,
accessed over I2C. It is a second-generation sibling of the
TLV493D-A1B6 with a different register interface, so it gets its own
compatible, but it has the same supply range and the same /INT output
sharing the SCL pin, so it fits the existing binding.

The A0 to A3 variants of the part only differ in their default I2C
address, so a single compatible covers all of them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Viral Patel <viral8854@gmail.com>
---
 .../bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
index dd23a9370a71..fc1163a94910 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
@@ -4,17 +4,24 @@
 $id: http://devicetree.org/schemas/iio/magnetometer/infineon,tlv493d-a1b6.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Infineon Technologies TLV493D Low-Power 3D Magnetic Sensor
+title: Infineon Technologies TLV493D and TLE493D 3D Magnetic Sensors
 
 maintainers:
   - Dixit Parmar <dixitparmar19@gmail.com>
+  - Viral Patel <viral8854@gmail.com>
+
+description: >
+  3D Hall effect magnetic sensors with an I2C interface. The /INT output
+  shares a pin with SCL.
 
 properties:
   $nodename:
     pattern: '^magnetometer@[0-9a-f]+$'
 
   compatible:
-    const: infineon,tlv493d-a1b6
+    enum:
+      - infineon,tle493d-w2b6
+      - infineon,tlv493d-a1b6
 
   reg:
     maxItems: 1

-- 
2.43.0

