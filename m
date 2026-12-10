Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942258;
	b=NqwZZauMBoIQoayuZTSFArXQsAYDwUfOw7yk/A4yqs9gySMjQLLfesUTGpqfLL47TmgR
	 I63LhfuncMFKeX4cjkFrZtbRnAWA+1PJkJoAe7vp/cr1d7SzpUY8DE8kBYt2NO3m2aGc2
	 P1fr/9yQbg/ccZJ2uWj2nn3SbHY/uIZObXBtsrL77HKl3aID2O7lECh3yrSlDNXx2m5jy
	 LyAEHYrTymZ+JQSR7Khxry9lu85zKxlUdqHskC1VuCa3vbSpmVR2iablDPFn0ZRu64VBb
	 O1mbXagUdfPIRkUoQt6SpcZPwUUV4IdJcpdtkI4HRqxMavXLzHjNszu9VfvoYJaAqYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
	b=H/YJTq40WV6zLg7LnuQZL7Xb/MTiiiU2OkEIRLe2N0gg3SQtzizIFY9gNPlmg1gHqsv4
	 CayfWblrFaK6xbvy3zcIGI2S1ae+HvDBk6HgIQMOKAhXWVgCkA5X2jVmYiZOVekvxAIyg
	 JqxuQ8K+tA1AmZ9NQuf093tlrFSnaetwrbTZMkdQHJsREDiMau5AOfMdhtCMvHzo4kR63
	 3TXUaSDid2M26Be7usSfYl1yh6cY0lKqmXyu5rkOMcVHBDOA3v/UfBWJtuXCqHVx5FN3r
	 9hpB1yoDtm3gIZsXeyYbGpXkTSnIYbTSYQNLt6SZqPoRHoQ9c4bb/cQ0JsjcSNrSHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZDb58rIS;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2197606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2197606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZDb58rIS
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so166321f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942256; x=1797547056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=ZDb58rIS8odB4lSjt6/9fOJIt1NZC5FaN5UGIcXqetnhX6DkOQWmsTSY6+3VbxLjis
         rkl87+N9p7Jy7ZTMFX6U3a4VA2rbibe3GYFMD/YwgIXc58w3IJRS7dzvbhf5zuqJLe46
         fuNmyzufxf03qTs9V2P3cMJhgre2rGVl2mWLbPNXAs0qvi+dNp3+8v0p8Uo8r/W+kkbG
         WNpruHZh9NIGdi0oXyJWOFZ/S4vPNKjDIet8JqYj/M8bi1Zjerh2YTsg+q8gRgWi31Bh
         x62Tguj/c/4YK5cD/ZgwjigRMcnTKgbxtVDRQcgh9l4pe5lIXWTj0e7D++Yd7H7nVVA4
         jAGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942256; x=1797547056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=K/NkKUSK2adINeDeWoarDa83MjD7uCTG2kA19dSNHmz3wchOoTgS5qlVWYV12cugPt
         mgBXeUqZwLu2DhMOCjyv6jruf4SpUKaMJK9HMJmOAUbsn/p1MDLt3GjnsB+ZXfdlxTVy
         HgSr7/ESp/Sjh8x1wyyHlLTFmpse/r35lb3VdJAvK2ITeZZ9SpyoQ6cdxJhDtCXRmUBF
         sd1EDDQL1x8KcDIc+NunRDIfpgPdzwO0JJ5EfMpWwemAxI1bDNG5x3uFKjT+WKu46dWT
         I5OPOTUgq8FQNh0Ygi2NbuVRUvdEj8QnGD/8GRxvPCM86VH0pDDeGh8sMamRk+DCL7IQ
         M0xg==
X-Forwarded-Encrypted: i=1; AL+hErEei2A+RVXQjNXIL9puX7SUDlf7edy/V/ikfc579UvHxIK2tZ9PAx3fnwf+FecUSO0yRB5z6iBY5c4OPW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaowan0IXHD92A88NKfMvABCiYVXvkAyuzIBc72+SnRiAuKmjN
	sWN67i2wuYc8vLzBJmJkv3TOzlTPwtG7m2aOX9JLbCNcGWfsgKc881HxNFLviaWsaQ==
X-Gm-Gg: AZFdTZdzUFOVD7eo8p6u4WC3drR5BYAQJeRG9FdNL9pHXOdc5fdxgSGjfs1q9tYgJGw
	wlB9iY+zKHDd/Pi+OuzuQzA+3+TAEIztuDBBp9AJBw+BGLhzzgO6FwvG6V6NSt80+MmjaE2gicv
	aESjpsol4u1EL9WhTqLXLidjb7L77Yo4I4qFehOXatBTn7zUV8rszUy3SIGl3uoQUCBGMZMwlJD
	Gpl+NaDOzfom516UrcGdn5B0QeWMcATdJIXFriyFffCCt0vvcsfth4n2bPlX5FtMvR+3SsvC8+R
	wN0IcHk/efe3KYEJBozHBi+PkM9hAtjn0L5XtYKbfYSxpcz+3ZnDFgB+jUF6MCWc0y0YHIno1bB
	+w8DQ4Z5FBYmRQ0GuBd1m7MAk2rDY8jTuRcGHAo6FwWZNueZL5kN5I80yJbzNU8ZupHPBTMNIEX
	JYYbSS7L7Ar+BRozovCoX/i/ZzG4ghYSoWm2KU2yli7LMQVzfRvPYU7Y+CU8ImS5B0TG5CrOngL
	69/t41kLdc7udjeuVOT5leU6oztEFHD6r3OjPCuzVxmewm4zVlgccz60hsRPN7amMcRJ7G35Wsu
	142LVYcXfoZ75u/oi4iKpEFZrXMxc2GQEh2Zmz8=
X-Received: by 2002:a05:6000:2ad2:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e3404755a7mr562317f8f.49.1796942256108;
        Thu, 10 Dec 2026 14:37:36 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:35 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:17 +0100
Subject: [PATCH net-next v2 1/5] dt-bindings: reset: add HPE GXP reset
 controller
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
Message-Id: <20261210-umac-v2-1-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1545;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=VFaa/Xy8B8aRmXvyNvBJnj+osyfLKgrRHbfYJguuQqU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymjbkWTRmnrUsyrOVEgEALw9qnInlLvS6st/
 QuzE+O3PkOJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxspowAKCRBimpLMgN6T
 y7gKD/9iLbQavEEg6Nv7V62W/O3wCiS4VrjUZtjY6Zxvp9APnsbV3Bwp6kRRxHpHnSxU106rjft
 8YeWHGRJvP1l8ciKYiNNlKnJkfQrlajds2ZnEvl6KjFfW/yRp1XaVgDJSm6FVRcd1K6hP+R1Eds
 Nuz1nU9xqy9spOG+j3iL0pWBR2yqG/dHrI01HyG/w0sTiHiOHA9+S/dvsFQZ0DrGDfx3aaB0Ih6
 JrI5GBOX8iPJbH9SdP+Rq8kl7pPCalMTcQerGcYNyj8XlMJr43JlBlqd5NWIcKm5n5YrwPD4GEQ
 ANQq/v3nUSEWX9USbdBPR/6ASJAVb4iMUJ0uYOTQyEZcsnjejpOec7N3nd/vsTbS/flL9Ie0K93
 PqB5NOTMgjdLan0zCyjHryDmepN8elPQFD5qEPrJCObZMRv/1t9S4EdNmDa8zH9wS22s3Km5KeR
 87PWl1COaaezK+QKSJbTPKPJ8g9m6IWkCdSbqtXg6Eqaz95zkrWbv8litiNuwnl24j+CjgIl+fW
 +p0RDDF4UtQ4+ixH0842OrCLnoRfXF+NlZKHL/R6ju0r/BDWc5M1WdkGJOvJERp6odH6M/e6qR3
 rcfGhFKMd8ua/8EilFUsDbAbWG9kMMi8md/4BkcpQtbRjxkgV2//D+jhnU9TWthqIp8PPG+XxsS
 sa4s2vEOg5ipoiA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
new file mode 100644
index 000000000000..715e26f8fe41
--- /dev/null
+++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP Reset controller
+
+maintainers:
+  - Michal Gorlas <michal.gorlas@9elements.com>
+
+description: |
+  Reset controller of the HPE GXP SoC. The register holds one reset
+  line per bit. A line is asserted while the bit is set.
+
+properties:
+  compatible:
+    const: hpe,gxp-reset
+
+  reg:
+    maxItems: 1
+
+  '#reset-cells':
+    const: 1
+    description: Bit number of the reset line.
+
+required:
+  - compatible
+  - reg
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    reset-controller@c00000c0 {
+        compatible = "hpe,gxp-reset";
+        reg = <0xc00000c0 0x4>;
+        #reset-cells = <1>;
+    };

-- 
2.56.0

