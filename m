Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124280;
	b=LhgmXM1Lt9H9inm/0cKUB3pNAGGkYoii28AH3ZbEn0K1qnYzkrSLlETCmPbe8y/PafXO
	 DyqyzlyHlKs2jr9pF6XAMy9r7WS9PdU+oXtvdypRC4O2B6R4RWidLspRaZEbO1W2a0e4M
	 OT7rH8JQ8/FupxPDCDnTlSbK/v5hTNuutU4xxaYRauP8TaX42clfY/l+njE06N6BRaIkJ
	 2GuDl5rWTvjgEyLa9aSEVecyN6/cnvzsv72tMfLgaLuOkPd9743oQk+uG9/66ell69ZJx
	 FrEMJvsB9VZP19ZpntLqcWKEuHk7bXiB25UP8/+MmS9xR3REi9gZ+aZw0leFa7j3hzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
	b=aFHkWA+GX6/+WnY9QWCvOohCgDVe1zjrmIvLuiAphhE/Ds40aKPzg3Aoj3gCDsZ6i1Lj
	 y+cwTR9QNfokE+HExHQIFcV+rLBuhCg1IYkDQDyOeUU12ZuaEjTiif/2o2mH/8lantUPd
	 /YYSvuzTW13Myb7yX469LNE+GaSxgtII+lU7gWkE+g53cuOzF5h2Iy+XneC8TjYvYeOVc
	 tY/rdcUYZXRIqJTur1j+LZbwcrVbpmBkSnnZJ1HLZyMe7tSrRq9XlDpkqcan0sQRhNyE3
	 i3JLby4mw8yU8ATIu5N59bJuzbd8DQQtw8/QB/A6x9091cXd9eS08SkdomhIpTeTUmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfQSwYn8;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FC7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfQSwYn8
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1435916a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124279; x=1798729079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
        b=KfQSwYn8AXySzosfrDMFgo5Ax/j5VP1s2xbpUd/W5XvALMrsnK1AzdZ9ZcYrkEJdfh
         YOt9A3akm1ppjPDYfsrMCLSHm8nySCkysrJa7ZLDOC/Lp9TqXWi1GMQvd7QW6a8RTNJH
         ZdfXDlOGjk7+S9EfdDLh5ODpQvP+BdTyEGmyos/wQ4OllR0RMLCF6Kk4eaAncikSj9hl
         CckRqhp5ojwzkXJlAyJ9bDkNzYhpVFpCTdHRJZX2G+KEKokJFliSJUlCvxCS6mfQqLyB
         bJIO4vemGixlqeCFZlWuH277z06qTigvPQnCUwzbkMxmoCGlixiFV629nvvop0Z8j3Lv
         KRjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124279; x=1798729079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
        b=jKD3YQW24eyUkU6SCgkCIWQ8QKNCuoCz1SEHfFBplrSyaPN/KXIw5I5c+1mEkVLCUu
         lB7eijV03KWFOSD1P56x8+I7TfdW0p53+TVDwGP5QHvP9KWrhaGWMKNDmjvCTzScja29
         7COm4TZGB8VTEEO+udE6szu4dJTX3LHZkiJYEwzT9jOB/8iC7Zq19k0KGKCUylc6T2hN
         /L3i0DxnVncvEM0LNNidOc9PsO+hQB/5IB+AbGu4ZOj840JHtKRI7rlVdbPlEa6NZQSf
         1f6dj8pCyCCuXg+edKAWVKCl+Z0EAxCzXxCYh2AlsEwV8e2vpSzWWkzFudZYaXU/qGcl
         3tNA==
X-Forwarded-Encrypted: i=1; AL+hErHTlya3O7GkGIexvYwqOcbrPdZK3Kxj1iuFJN+v9vQ9G+D0zPkNULLSGiVkiiGGctFztbPSoPleJz+FJwE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4f4gyTA2AmvtG6pIYWFEoHyWJ7tptuP2JP2EbRC+7hZbaPJvF
	lr2xv6j49Jme7QTIs5f10pcNCqLnH4RXWFM9QBoX0OcIwHdbl2Mw69kn
X-Gm-Gg: AZFdTZdcmo40RaniuVLpyGeccJ7DnpA1aObjPkVNecLw6Ey+lKesDHmXrFxF1Sxzgw3
	kG2X03Zfmg5iDILToLnqD9l+G0zzLnopwm5e7rI70BZ7SKsIr647vmd9/o0X6SFNY8/rcbj/prd
	Sf6ic4zXUZwSPaaUm+V+0Ci6lpgENHF8rDgqv12/OZuRvbQdmd/utS3pFfL4yemBA0oq36tSkEE
	z7674ZaHm0fZ73l60n0II+a5vaWiW0sPzvZZ+gZHQi1L+rjjc6s/rxIupCstTFMdkchLkc9/zXX
	M38ihh+2Dw582PHdIZrdMOYs4kRJAPTwRz86ZsIVkti8rCqla2m8te23KzPeawyvYw2RgdGWm/+
	CX/vqGiKnzHQu958rRnNGHHe2Wkv47pIyIXdM3tRPNH5opQwWx2s0isJu/+4BlFtkP4T5H5LpXP
	zeBJl7Z+aPI1mnIeNNggaa19P9UG27XegZ3bH9sBV99rj+LkRhaUNpeo1YCqh+KuK8XFRycfI7Z
	+LQdCEyNGp3/qmiFOjwQZA5IYDyLzIF7X6LxwTFZxSmq85Hk4fl4PBT6Jw6sBzYrFJ7OMsSbbtF
	Ssj6uW612PeDaIooWxrk5ZGP6XHtNW9k8QKzvPOt/6YQrctZbbqvb/5o2a3VpB5UikbwVePFpbn
	uRtKiemXmewp9t86ZBPY+kyeX0DmTOeWBbewsCekuYpoiSNJ1H+PoWSKuQuOZLkzK4IYc9ZE=
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr7697879a91.1.1798124279119;
        Thu, 24 Dec 2026 06:57:59 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm20644037a91.3.2026.12.24.06.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:57:58 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Thu, 24 Dec 2026 20:27:44 +0530
Message-ID: <31a0a6a0840ee72855bf6fc915d4533f1eec4295.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798123859.git.sinha.aryan03@gmail.com>
References: <cover.1798123859.git.sinha.aryan03@gmail.com>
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

Tarkin is an ASUS Chromebook (CM1405, CM1406) based on Google's MT8189
Skywalker platform.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index c9390d2a8..7050b97d4 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -391,6 +391,10 @@ properties:
           - enum:
               - mediatek,mt8188-evb
           - const: mediatek,mt8188
+      - description: Google Tarkin (ASUS Chromebook CM1405, CM1406)
+        items:
+          - const: google,tarkin
+          - const: mediatek,mt8189
       - description: Google Hayato
         items:
           - const: google,hayato-rev1
-- 
2.46.0

