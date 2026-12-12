Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064006;
	b=pCzXeXJdws0ct1T5duiouG8eqkvp7cjbGvr8BiQNJaR+3hjXrJiTuF4t5xsTZi9ZCmeJ
	 GR36Sfk8UylDUptBnjAyqHCKTL4RH8cDL7cBXW4mj6Yem8UtZVy1i6ZeNo6bgVwkCEfaX
	 sC2e7jvUjL9si+/Hall7WEjAQpD9YysdC6dZLEAwml7mISE5I5QzrG+uS5sLhCHtl4/ZT
	 KqK9pBFVNg9vd0sr3s6+RKf1XjsKcpxpR/7aCacC4ZEVa1Lbyju6SJRNhng/LzBCn0kD0
	 uhSWHKxlfaaSXUzkJFH6bkvEQWNQ6lpkXsQbf3AygV/A63BhV3M/wPzhuykL4q0lhdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
	b=EGerstSp1RwqBGrvWSWufoWhlZHwJa9f/yz24jQs6Y3zoYJLabtIbrtrgxye1W2bI0Q1
	 +3T8f8Q7vlagXPejVAay9+TeXZJSXBm/lUsZjZ7rrqXRRZT5SU30etp7A+Z4nbILsqPIW
	 ecu6W2uKpQa50SqS/rF7cRMUqdBLJshqKuKfea32BjYHgmGFal4FEl9p/TFbFQGZ+IAjl
	 ovQKXPy3pQmbWzEv3k7+Z2ui1t1B9QKUNk73LlxF9REu38reUH3uEkAjDWu1JVOfjJYFN
	 mgloMz7u8wGs8Ne2XX2p2Vnpi4vHWCTZRr3WyT8XifPR9kpti6okFhDLe2mhoy+pSVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGC0N9Ht;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6725606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6725606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGC0N9Ht
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f020d0169eso8296175ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064005; x=1797668805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=aGC0N9HtvondK2+PV3cOxjyhM0p9wpIUm3nurq5FIXZwhpFNOKtWKV3Kg65t3uExBC
         lMUdj/QP9NLNIOo2tpNErHeCfhEu8tc8SiPmLYdarx88VxzkEosYBJgdZAMmh3VT4Pna
         +zzXxsvOc3E5UY5lSQXvJi4IO37rRv6WZWDkvDr8K1tu7CSBCKnpbP/uu+gX2K2jls2Y
         dCB0dURg5WoydLI+FB3mGPohjVI0pD0fJ+2PjgghTymSfvgi4i1cYw8bamD1ORziLCfX
         sWzxVkeC6V4IlJzKamM50J0vcK0hN654kpTWJKg4y/yJgpwisJvM7P8V3rzc6Q7Wl0B3
         dG1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064005; x=1797668805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiDlPH1PhPGRsEhW0fCPxIChGVHv6IbviYF35Ijb9nE=;
        b=cF5CuNXDs7IjZ8DiyE0JvKp0KIGX2oujS9dhGCZCWa+xSJ5XuLNldwhPfQukHav9nO
         I4C+oWz5YDD9KbEySu3PYSqkuntQWi78Bf/gG9F5VoeAsav/3M5UPrt6KKCopUFJ26cz
         y29phS9ExSAU3EOeAUnHF+P4ozwyA6zeYhK85DxoYYKk4Dae/iITNFEv1Dtg3+JbpGLp
         IjutQbkmFr/nkejhqoqw3MxiSM40sqvgCshBNEe9ckJrXPXFfjU7NQs9FDX8KStu4P9K
         JDRazPCZl3d5xEndFWTilM1se8EbtsfNShuNkljGJC+M1PYk4Tqo4nVBUpk7MKFj966d
         dk9g==
X-Forwarded-Encrypted: i=1; AL+hErGB+NFEr/WOVGf2BfS4UU26ZBvqEJrEbYdzEyecEKELoknzbp4QZhxtwADJIz/dgWSEhcOtHLN2LPnKAsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHAQRPI/xbGJHyNTAQhO4V8FjnEq712SrS5rBK5p696RMjUCzr
	S/ab44cePzSzKS+KOozTYqCLvgVm8koe3Grf4OKVnUQ0a7cZclORNOEo
X-Gm-Gg: AZFdTZd4jFE4C71MZKKm1ncoqLyzbpprV3bg270qE3fgoo2C9jJyzKIaTk/DosFUCNG
	LLEacqK8woE/1uYK/xIUxeBE8xQs8bg4uuyiSIw7ujpP1plrPRMai/bkkSayAGAsM+Zd1i5w8v6
	UDEmyMlR4oPUdXSrnX2IDp7ipNzlW3m6z/JDlEogUslBSgeaaom4IKOmQND+x0TeHfK37K3WuxO
	1FTtHaYICDujDqtz7fXiQcluBK5hIaZCylAtOiLnKhtnoPcswb4NayeZyGtGdPB6ANBX0dIRu7V
	mv4X2uoaniqLeOnYnULHjtVZZvWsFBZKydQ0aFxO4221S1/gYUEzn+Fn+THRSMGGNY6nU43CDmp
	doHgzzLpr8wf0Qdxv9HTFIqSwSsKUhOvefalR/HMCPyt40GqgqPVbyYApn65YcX3u97y5Xmq05J
	D8AG2vw3I9ilgD61bCumyhujKMwDIkRH0N+PKZiKFXkXfUfjuZZqIEk2hUgf3d5HB5H63vp1RJy
	MV35YRMZND/ardZ1qNdW46S/CPcqgDc8p0WcW5Y6WP/2fIo9jw0TloSS/A8aVhE6ssywysdEvoi
	XLjKZF67mMS0iaA6lLIY9BYKZc7o5hXeIaHA4osywosMgpCHvzql8EX1j/l4Xocf2GXb6hAxS5j
	LEd1+s/tI8Er37KWGqqw=
X-Received: by 2002:a17:90b:3ece:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b8e9fd888cmr206941a91.29.1797064005185;
        Sat, 12 Dec 2026 00:26:45 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:44 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v5 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sat, 12 Dec 2026 16:26:28 +0800
Message-ID: <20261212082629.81478-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26f34..5bffb090cfb5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -904,6 +904,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
