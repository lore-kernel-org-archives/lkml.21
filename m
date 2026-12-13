Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156269;
	b=B0drSFZSU1HlgIstTOCeoxN+WQX2sA0w62aXtddY2+kgUA/O1VVTcNc2+lX5m+NssFp+
	 VLaHo4Dw+W1eD50VNB+YBSfKttYO0bFK1kpzpYPkYkK1chbdtjZiaXNfdyuhBzzcgnled
	 03qNpcjOwvQp9H9uFHBP655hp3hsKCo/GmOUlBnOxwkG5b/m4bHh7dpY2s7xpmLiNROqM
	 PaRwzAXe9Jim+RuUzMmuUrkDeXq3ncLHSwgUIDecASwoeygrLLVtmN5gqfHCq+lOLBV69
	 aT0PLMzyqGj6P6wKthKxeUGAY8BwPavIhFdw8jc9tsD869C+/CLvSpAv9VRdG84PfSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156269;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
	b=3Zvp4TN6om6Nxeakc/+SZfdykTwfDjWI3Go2+vPLISiF4Iox8e7+ftEFozid6LRLix3z
	 T4jneOJDzvUY58BcYTvT/mPO/6Zrs0R0yKztD/E+PQmsC/ZopCg2t+VNZ2Qz/NO4KsT8U
	 DoatFN/fM5kMFvZy4SVuH5/Aiyq6Ao8gPPa0aCo6Wag7LfJmRegxz+FayTOjG5kPVAqp8
	 FMvifmTbQXdvFMzxzE0BvZyqspuBB5W6JocOQRXIhWoXvOXucma7PGBHJBBYTiQ+okJ3/
	 EMfDPSxEChT4BuskbC39u8jvh/mg02ZNVydPSK1ygbPEDnVIePf2pHco9HV+4vxBIdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A641606A699
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A641606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc28257948so20861345e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156268; x=1797761068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
        b=S7x4xHev88ST70gaM2l4qcSS3Q8AjugcvChmXxfFbF1tW4unZH6OT4e+jHO5S+4aic
         DfEsIWseq+BzVQgJ42b+eMhOYPDR3cgP6NGZDPK2HjclV6RJ5VRkjsUa+MOPqY2xitv7
         RR9eEAujUNWuQQHr08EY02DvSx99M94kVObEJ9ZhnjxZS7uQCHHsv5fDkIc2c0js1g8z
         fy9NX6RVOmou4YWHmpEBhTFQgUElUQajDudFHHCHCObGM2L9G+phaAbOhBf/FjTs9wdZ
         7xr0OAC8fBkRtac7ExX/G/ld7NfECjuk3uwItxB+x/jeYFN+FykOprT/NY62vSPKn656
         pB4Q==
X-Forwarded-Encrypted: i=1; AL+hErEO2HUJ+MQzjhyFK5zHfwkVzXz5dzmB1ccrw0R2ju89vBksY/+J5Ietl9tcaTzL3IuqIp9Rxf7QbagdcJA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kh+4NC2lrtbXx2tN+485qR54ewH1k30GtUe/SSRAfr81x5SLx
	5LK+OwvvlE4vsvDTR6RHytnby2RZBmgX5EyQ+bIoD90e9ejTMbYmYJvb
X-Gm-Gg: AZFdTZfxd/rFrQAgBjumCtrmnWRaa++oLkAH81nvuVX57jh6RVjKhV8eQ+rTRIw5cN3
	5WkH7fcVHX0weK1JjrPKf0UtcFlr4kOxJrb2jO5aGbSERD1r/WzG8/3hn1UVsdyPN4Zyd3iPYps
	0V7xL2KMVIGKp1kZ+LXQpvEMwZQaBnPpWM2i1B6XvwezBa0xzzBFdIy5YG/X3IFIcQywGn6qzBT
	sYkZsEBqg+m/MBF/YPyA4GoDdEaNa3EWGR+Zy1iYD/w+nc9rEOH+RE5yD8dQIxOcTSZO+4rBYHb
	0Rqm2L2juQcYHxRvtTJQRAgBm8x+sH+1f03tLm4K7FD7zSRtWgFMC/picZlSjwKA2iJVetcL6fU
	JSlV89AfNffCEm7TDHoViSLfuryyHjT8jYcaWIKVDunZvAchCwwWyHPDG90KW6OhEdsnRwMwRCE
	4rxXs6Gm8FjxoZjh3C935BBX9EvFK1o9+SvZnYwBhBq69ANO527POv8DKN6dYiQu6YyKIDZrvXQ
	jN1WVUH5dYZckBhoxwx47ooQlfESmx4p2Qd25E8x4gqGVC5WRn0gczDA/cjKt0MlhfSJzi50kFL
	F7wixiOkVjVRow0IO2/2kK+BfthIaHB/QCw1DgSoplLvE3KvdzzYKFeoTjXt6ydrmwEnSNs8OcX
	3QNCGcKniq5szlj+30rFN/VWE+jHuMxUi9g8IEklZABvhUg==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc350790a1mr65584685e9.32.1797156267737;
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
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
Subject: [RFC PATCH 02/22] dt-bindings: mfd: syscon: add the Amlogic T7 system and power controllers
Date: Sun, 13 Dec 2026 10:04:01 +0000
Message-ID: <20261213100421.907799-3-tanure@linux.com>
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

On the Amlogic T7, two small register blocks hold bits that several
drivers need. The system controller holds the secure enable of the VPU
video encoders. The power controller holds the memory power-down bits
of the power domains, which the secure firmware does not switch.

With no binding for these blocks, a driver that needs one of the bits
has to map the whole block itself, and two drivers then own the same
registers. Document both blocks as syscon devices.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..5b811d0fd832 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -41,6 +41,8 @@ properties:
               - amlogic,meson8b-analog-top
               - amlogic,meson8-pmu
               - amlogic,meson8b-pmu
+              - amlogic,t7-pwrctrl
+              - amlogic,t7-sysctrl
               - apm,merlin-poweroff-mailbox
               - apm,mustang-poweroff-mailbox
               - apm,xgene-csw
-- 
2.56.1

