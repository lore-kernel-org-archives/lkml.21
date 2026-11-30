Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048384;
	b=zLgip7bDwcwOiroauIGdnR+ZhQi97Azg2X3PmZge95RyzKsE3kuQScJ2Y80Qf1UuCL9d
	 DpkpLcURu8CLAQ/BJ6/MhP0i7PV7mQf7UY0nq+9NAH7cDVwjwnKC57D+BnKju8PaDMYIU
	 OqbEdl8Vjal8WoiWaqShRJLDUY1x2CJlSz9Cx5hzEmvEwy2fpTDpQnHM0hWhOdvGsFm74
	 uQ5JmyMabqSLHBUGWU+yHzwzuw2DU3C/aat4qwX6hluozsHoeBWy/K37E+Qk+lHJScW+U
	 9uo2YeOdcPp7Aatai8+g1TbHhn+YQTASdbRbY6pLzi9ksf0Jz3OcazNr9U1lh1FB2oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
	b=OhyGJOF1Bvh+7SnTCxp4zKBDZpLFkmhdezZ4vw9in4kJlmWjEgzHw6H9YbsQVlrpVse2
	 NJYL9P4epAjw9+qLAbjzb78/ljkv2d9daz5NxejsRjof/4Vt/rrsukNq9lKElk2g8hx/r
	 x/S3zn7e52OAb6bZaCD6NmDpJGVeHd/AzUgGI+AKjlQsLeE5rUmP00vRlV6Kq4+3ME5Lm
	 5R/Jdz7Rphjn+zK61sdVltFbbbnMhM/qtNpGnsTPtDuNFxz79VBm7Hr2J7jqJHz7KJum6
	 DLaJCbP2m1yB4gO38VuOCrL7xr1qjpYYvIAo3xU3ZBAiuXt8lHd2jRX3XhGyczsUpjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZjFqkSzL;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44F6606A68F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44F6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZjFqkSzL
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so102454705e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048382; x=1796653182; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=ZjFqkSzLh/L0A8iX4Gdr4GwdFGLQb1pzoMH+3hKZB09UC9J7IEGTa/MPrJBxeIlHDc
         iV8O+wybdH04L+HrYI9BBQxJtsCDNkCKVCny8j1dI5q/9VmCsGqc43YTEcNn5f/O91iw
         WRX+Hb6oJECbKfqS5yFCqhxOgpRwtQ21Vk1bBw1S1QinW2NF1zTlpKrpdRlShlT8l5An
         WbOgLg+QF3mxbreEUmNt+MY+gCfmFrbsSJSvJfgXAVqCbjnjnQd6DYlk4R52r4KU4+N1
         +gR/Co1qnrpz7tlFZtg11g+fzmWPgJelcGALe6q4Mneoyc9IZMOoAqhML2GDSmVC1Lff
         gy3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048382; x=1796653182;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=l+HOvRrfXvU/VcFs3FiiCDpweRXNnm/hgKjjArZ48bUZ6xs5tHS84DoRK2bs+SLBls
         YQKKTepryMQ4D0U228ISMGa/b7nhFMZ6b5cSlHb6aSsa7x45DK60v9vfP3Lgxy6nTb/f
         cueCboZrZ7XKWBGKVJWbnr/IFTDRjdtGp6x9fZHYq98yJCxduIo7FU+c3cErkY/p103a
         jB2dEqmeASzuiZRxVXQ9DYX1Y2LH9KPGCzxVOMGqwjJJ2eiN/8Mk44CQ6AIP0xNRTj5j
         YPIYDu8HYhXsBh3ZAfFTOE9Hrm4LD0J9jQRod8CsF5Ui6dz/YHmx0R1L4yiacIyCoBRt
         GuPQ==
X-Forwarded-Encrypted: i=1; AL+hErHMXsn/eoRD50aMZRA9Ov6D94PSTOGQrsGqmyLMgSuY5YKjZ1Z5LxVn+VUJBb6kN4bMNgGPO9VB2bxtzSU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HPKhhkKczM+G+4IgPF2qa1qn13b5F8F+S+yezIwXdupag+y9f
	FIe+SKm7OJeZcddk0OCcujdCWI9z7Me/Mpqj8y6fhoLjyWIdldALbRq8LY3gEWbQv/avOC6r50B
	w+q5ul5Y=
X-Gm-Gg: AZFdTZffY9Qik4vZCnaplho3bX6cnC14k28VWunVe1cMrH0ZNjLfnGgsT2OEVT0ukc4
	gfEVPyUcwmqk27+63t1slCVnvnMgZOKvLoOQdYWvUE7ffQ43iUZlXCP3j1XCG6G8hdx0lj54x30
	uKIdZMN4bUbYtpzlWun8ZciRg1DDTPISr+CYFTU5lKlEwvg2auhvhjKnngBzfs6LxOHuTijbAPX
	QsDVoTPzrk92doKuCClzsgUVeA90pq8+0Jcqbgqk4e1cVNpYIkl+yuMVnyhaqW4L4BV1qOLNqu7
	SFsr1OUysiQYSKR348oGnYPiMhyyFTzJy/cBJBT5rRbtEXFOAEUTK+VW2BV+QDg8fqMQcDk2yGA
	gFSZ6yqQtzxbar/ZaU6ndyuyDl8vpuL93wkAlbEWkVXtRDWOtfwtM0WdMOa9dAy4Zz4O/6Gj+iL
	qyd74KrExBBr85sxd/vjH8xke85LrAG2qRcqNkVvtwAI22dSTBTaJuTZ6X5Fr9qsCZl358GH04g
	X97P5UPkO7uq8THwHPzCaRnk5dH9uPwgq6wUajiy/h6wo+du3FvcitXcEkJRFlwp9kcIiOaT32K
	VbeM6ZQROuCERJA/iFeqhilbOiMLwn1zGhLj5G8iI1FAto6TESONHf3B
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr396998435e9.9.1796048382128;
        Mon, 30 Nov 2026 06:19:42 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:31 +0000
Subject: [PATCH 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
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
Message-Id: <20261130-mtk-mfg-thermal-v1-1-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>
X-Mailer: b4 0.16.0

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
index ba7f506dee9e..173a5a72ecfd 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
@@ -89,6 +89,9 @@ properties:
   "#power-domain-cells":
     const: 0
 
+  "#thermal-sensor-cells":
+    const: 0
+
   shader-present:
     type: object
 
@@ -133,6 +136,7 @@ examples:
         #clock-cells = <1>;
         #nvmem-cell-cells = <0>;
         #power-domain-cells = <0>;
+        #thermal-sensor-cells = <0>;
 
         shader-present {
         };

-- 
2.43.0

