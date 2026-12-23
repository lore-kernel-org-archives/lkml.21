Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019819;
	b=lxs38Hde6VGxpyqwX0dUFKGYjZ07o1anbrKWSvf4HdXlYEO3poynej3sKZVpZTJTnWnN
	 Q3wA9wvBMFK9uN9WDUmck7m2wheHje2YQd/PpZATBVtQKG9Kz0o+F14eKSB+Ayb9F1D1E
	 pAzP+6RE/25AcsgFZMAGcQ8eOiGUxf+G/9Qn4MZhQC/1RKwWT77FFHwfWPFlncZJZAUh1
	 U+M6MrTw867McHz6k96EIviqmY4P0FWdyUUn72bUx0r+yd6orKKSyKtE8ZRnbqLC+fdQR
	 5tCvn/gz4sd9dGXl6ke4DnPZ1395gPWC0IESC2Zyw29s2vc0YRRl5T4pTBBlXHQsmBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
	b=Olu+Bu8OCROTMQoB7u34GZ7joqm+ndhHnuf8O2/+oWpTuRVrq0BS3fiKmHgfnkD0RLPZ
	 iHbeNb8GJvIsIm6XCurI8jzOWYGnnhXzJWgHAi+h02rcZKyusBuAN2zbzzhA2Sczl+mOG
	 YicLyio23HE/NM0gM+PYIIx3++GyvFTGKBV1ASOQf8LEs5VHRM7qOftg5X7SO07s1dhqJ
	 hi72eHtFYt5lG++PQqcAkCRv5wh0ONa8lNhKMfLiwNdsXV3ZkXYx0/dfyXMcfaBdKTCKT
	 D8Ywuuu/vqF2AkLTJl+skPHkEHw06CDyoDgMkITf8CEcP9hQyC7xaPbM7chrwTokGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrzusiB7;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66292606A689
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66292606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HrzusiB7
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1119206b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019818; x=1798624618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=HrzusiB7z6cLfIEp6NOEnZAu34jYwKsJ8XUuxupbTzuGtDmCUQJcup1NtAF4a1XCUg
         hAbthu4zB7whgckV3yPLvzW8EkdyQbRupe2fqFVCjxAUJ+eOU9JiPIDKm6CvxPi3Yg3f
         ugWtHXCTnNO9DM+AFwJng74HQ1xiWa9G7q7bnT5bptCYrGIJ7AK95Wz0JHYSkZ7jPS55
         6roo2Tekk+OdEuMUfDwAVJz3MXdA6OmneDKiAKPMPdV03CTYZFa11p794nmXodHdMwXG
         InrOueHkmW6FpQuKXmUMZyD+B+zlorOiTmZHJxnQshp5Y0rIOIVld+ln+tOe4qvulaHV
         awbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019818; x=1798624618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4L/07f4wze5sK7tqxkUwt24X40jJHQ0wvit0bjesMMM=;
        b=yxzDA5FNnYx7t994vSFEWFmNBrrJfZFYqrpaXya5hBPwvDLETFuc94JS9uozOS8u0u
         jb0vIecSn2OMbHt7fzpZasVM22ZLd3wQcIiAqQi1Xg1aaKmTvaR0Dp6PDM63y5zPduIf
         jcj/fJVHP0a9/3r74Smc8p/+TpMekM6HKA3fy2zI7FJpJlyPQ5HncshUm64jtKObOzej
         aCtQUuJD0iSMmyQDCv8XIqLJzaQIOyd1jBa4fQhcAlrCx7W+6rQnIYrDxXZ/82ZeEfMB
         DdpAG5+P9UQqNOOmFH065TxfPnPYMypopp8pvQZDheBuJcqmvKLWdr9830eZ+9XhgM0L
         vBbA==
X-Forwarded-Encrypted: i=1; AL+hErG5WYZ3uzT+aUrj2Qj4nQnMtBINUAJbEvx1n7S3aTMUQ+tCYZWlcQds2oWk0hn1uunLpMA1V8+7y0g7YOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9l3mJX/SkWRNtMBuirWUfrM9DF47hoMzvVU592OLZ1KKx/k+1
	hPgqU9Ut5sHYS/qPmKQYwWmtpeKELgD2+WRd6AhcHzXgTo/efPq3pghjIpH9GQ==
X-Gm-Gg: AZFdTZd9pvp65zuYFeY0DS4SnmC/6JqmMxJHEsBSN5l0vVDn29RPZioaTT/jKRw6Cl2
	fXeoejY1S9XBDoSQ2HteUCsWCejQngO5RePI2BcZ7FjO3AMGTJHJ4OghF0eCJGS/31BVmpfiX/o
	OvMr0XfOSxxL6y2Ebe9SVUC8jluhAQ3DC/W41rDE5EbBIGVElE2RBMqJJ1tlHfWrK+We2vp2lb0
	fDqw9Zx4AQtUSh8AniiCLLtfEFGPLLlebHyn4Wi0j8axtBB6ndIhxskZBQVRorL6C9cOUSmV4wB
	gzEslXWcZ4HyWm3ewVEUmRQNDTnWjap46uu9Kw+NGmcbmel88RHeom2HOwVvmn/GJbGzYa0gfYy
	fU2t5gHRMipkF788cJk010sXxtggHmgG2uzxAqDmpXZEU8cPyBq5O7bNGdmRgShPWaI/zLe18w5
	tOUxX2ieGo8m2eIyFH7SFRPSzLzeoV0ECjxdVXnZI9iHBIkmwejCwzhrXJcveQr5TZgEYF2/D02
	VBrx28aLnrt8/2FliFNZL8BTVdMJPkWFir5lnVnwmh+deHa2/UPn7hcWhGeYYwINJNnlwa+yfup
	fORjE2mageilDTlFiawRCYQ05m0sfj44+ygom/cFaJUC56clhnMcJknR/9pqBPT0
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr4602082b3a.11.1798019817663;
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:56:57 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
Date: Wed, 23 Dec 2026 18:55:28 +0900
Message-ID: <20261223095529.953352-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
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

Since MT7629's TOPRGU reset layout is not compatible with that of
MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
controller support") added dedicated reset support for MT7629.
As a result, `mediatek,mt7629-wdt` is no longer compatible with
`mediatek,mt6589-wdt`.

Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
fallback as deprecated.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..7bd7838faeca 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -28,6 +28,7 @@ properties:
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
           - mediatek,mt6895-wdt
+          - mediatek,mt7629-wdt
           - mediatek,mt7986-wdt
           - mediatek,mt7988-wdt
           - mediatek,mt8163-wdt
@@ -44,7 +45,6 @@ properties:
               - mediatek,mt6582-wdt
               - mediatek,mt7622-wdt
               - mediatek,mt7623-wdt
-              - mediatek,mt7629-wdt
               - mediatek,mt8127-wdt
               - mediatek,mt8173-wdt
               - mediatek,mt8188-wdt
@@ -53,7 +53,9 @@ properties:
               - mediatek,mt8516-wdt
           - const: mediatek,mt6589-wdt
       - items:
-          - const: mediatek,mt6797-wdt
+          - enum:
+              - mediatek,mt6797-wdt
+              - mediatek,mt7629-wdt
           - const: mediatek,mt6589-wdt
         deprecated: true
 
-- 
2.56.1

