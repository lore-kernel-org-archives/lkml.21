Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908107;
	b=eKQ10vJ46h6xwdeXseX7RuoFvtg7UJwJqBqztwmeeEofuHJNuBH5y/ZGManNSFFDRdUd
	 H/piDSw4iI71KcHTJoKkJrZ4nycbto5SIqJV3fUcyy/HaefX4uZYA+0eV92NBhqSfDfyu
	 7jbMYOQE2x5VbLMcir7Fa5JtXJVUzMCgiw8OWqxEtKS8YZgiT7PfJa6wD4Je0o1aspS4e
	 ry6BacVj0AT0hCCCflbQ0cVtWmBpBxcN+hH8d3jgDpDXV9Q3wiFlxglAHhxHD4QeFj0BC
	 qMekWyR/YP2isD2E7DxbAyjB+d87TUf/OMDqemTAWGzA8A+QqohfIcXAhlWra6OqM4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
	b=zqGr+sFOSwHTTvbaLffvLad9h/QSbT9w8MnpodNvmQtcidAqoo9BcyNZy84Gzn7jCGEP
	 tT0ecBJMk8X0KwDNZgbZGlo/cfRGUknpCTNKL2rFZXVi+moEsjVyDyx1nDGBvGtFPyBxX
	 Z7phHdWmjiBj6pleSBBB60dVS/07NFBOXfaQMM2I4oPJUHqKB85i3Mnqw71FxP02ksGMH
	 pkPE9qK4MG+3vv/hAgvzSM/XnhOBPylE0QmgO82m66xvqyGhSAQrniX/I+9SBZwiVqlq6
	 v8nHDqUs7ZSvXLyxDHTcUTzRrI4UN2lbb8boj2Y9b2hdhxd7uoiQda10KHbFs2mIW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DT56g5+B;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FC5606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FC5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DT56g5+B
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so15458725e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908106; x=1797512906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
        b=DT56g5+BqlxSp5R08u30a23JatqXa1pO/9OucAKl/WHd57cJmyBHekLqlRwYrJQQOH
         1yG+NMWDuS1chqtFNBQqDzjp3gJ5Q8hG0j4VeRXwYP5VJ4/Y8zPZksUjbnxX1GiltBjv
         G/kvO/RwjQ7Oh0b1K4vgN/THryW+0WmqLoK+c0HX6iJ9ov6zwUXYe8WXPfjy8monXM1P
         gN0N8VLzPEI0hCuLr5MBsUX/176Gxh7wfQVZJWTHJEbmMI5SS1axNHvF8yGnrSFbaE2H
         fGiG6pYu277zq+AswDBP+9CtMiF8KKUl7X+VSNgTHwSQvpBGW/kMmROYX68aKdIN5MSI
         0tYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908106; x=1797512906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
        b=mmC2ZicYLfaU/YtLfaHrDdvQvuhpY20jKDShBIvrtv9Sm3iv699s2TohnFmge3xAxZ
         ZfbanSvtzG58UWjcCL9nPH0j9bG7cg4jbeXALFifnyY8dATGIjul6HUCeRFh1W1jtAq1
         Cr1FLsz97uV0YUX/cpix6+V0tKKEdB6yD1Q/wpKNUyPQWzLW1mus6OXL7vkhVr4JtCWf
         p/m7HnFNrW6jaULSlOwLqOHXP959ZkuKsJthR+/zcZg7ip3fmtZWO74rrHuOfu2XWgJK
         hXWaTbVZPb3ARuqBsct303MzRtnTh4Idu6I/ZQXuIWjgs1l25cJPRhVIJgNUrXqA1Fo+
         h3TA==
X-Forwarded-Encrypted: i=1; AL+hErGgwOFv1G4GvsDuonX1qx5cn6d2VtFVsvqDU5RtM1wewyziM4kIfLT0Yn/GyVNZkwKCgpbzSnHYIhF+qC0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+euMJUugmeO6TtgiXsHNhJdASn5bexBEEi1vt3Md3LbeWddjki
	Trd5ssO+QQ/t8eWnuveBBjjT8ugMlmkT2n/JBmkXhHf5bZO4qyuslArE
X-Gm-Gg: AZFdTZfaJoqfC6Ss6GR8W+4SHKORqWpWnonFaqwGh5R2bqQR7gILYYEVWnJZuvC7EIe
	r4oT/44ttynbjX95CAy8NvsggQwIKupMnfkF+h3DXY03WRkfDXfg1azZv9aVjZDATPBZHtIt1bW
	Ir61pEgrPeq00X+w+c6XcubUqXWbN0LA5XwWoOasOwpAKW7a4DsTinRVezrXRE5gPB9rfryvGjU
	x2GJ2xCHjGa6pf/kMK/Et/JBhqqFFs0D+onuJ1FiJkmCnsWpxxSd0KE22rHTd6Rad3QWzJEFShQ
	zt3epeuQOnqvifGKEBRrT3jf8UBhW8tn1nAlqjwsAPE8ODDLBfHya+p1C0BNyoohru464s+wI/Q
	Dj1BevY3CtDJAqwKWDAkDEHwKlRRDInBJGZ5zsh43T2URlbrLSRSNL/2c5bCcg3JsfWU5onhfiB
	8tlsmzp3ItLxTS/C8lskwdFn4jCYVfoqHVJHc69nQaxDwtHTE9DeJ2SgpDJrPtk5IP77ZxbvMUE
	lLE5Rd8nB0dxJWhEi20twgW661dnm2Xk7dFT/qjih6NFzJumV/j7bUl8027z0POWzELCgm2wAct
	Ifjjs6e88hmDLUPQTT79C8uZmmY9kxMUL6XipVhWztctd16Ma/U=
X-Received: by 2002:a05:600c:6d56:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bc0ecc7b1emr76082355e9.4.1796908105760;
        Thu, 10 Dec 2026 05:08:25 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:20 +0100
Message-ID: <20261210130821.2029783-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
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

Add the compatible for the Luckfox Pico Mini A, the Pico Mini B
without the SPI NAND.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 2f72170516bc4..ab3781dab363b 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,9 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
-      - description: Luckfox Pico Mini B
+      - description: Luckfox Pico Mini A/B
         items:
-          - const: luckfox,pico-mini-b
+          - enum:
+              - luckfox,pico-mini-a
+              - luckfox,pico-mini-b
           - const: rockchip,rv1103
 
       - description: Lunzn FastRhino R66S / R68S
-- 
2.53.0

