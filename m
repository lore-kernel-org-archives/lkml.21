Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472923;
	b=dR8LtSQtll7DHPANzYbf5yB9OD03pElFgK0mjYj2hTolbob+95tNg7kmpN9L5UrWmsMY
	 ww9W7VQuSCQaO65R5Y4nFz1ukbFfAxiOwS1dljsvSMhc/AbUT08exgmu5+n8aS7kMr3BU
	 SLHT9mN4dEYiYuJ70QqoUDiF5r3CzJ3rQNpFWiSX7UdwI2S/XEa8uF746u9+eS1X51Ysr
	 dXc2mvE5gIvWtIIeimOFF9E3qRHh1ilas4lZpt/VSTPRfzMzdjvCN2t2WLSR8f+hp6pwq
	 nKAK7lYYN43Yx5N+tQA4mZMqytpzBfTuAdyxtOXVak3QBfoi0sqq2AYEhS70KSxPfyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
	b=AtHp2SFXo/MXI99szCYHepUChhFSLUWdDtanNqngdER7DC9Vpu36CkvcSwXHAWq5Vsp/
	 4PaWYKR8GpUjHUdvuQw33YCsFqw/Yxn8yGcosgKVSWHe9doJLBcGqclLon2qR3gNXRLoQ
	 8QOGl3W2TJwSPzSrBIGJ6Ht+mKL/VyXscP/gIgaC3IfIOXq3vKJin6KfOLV0fT4ce7GkL
	 FbU1m+D2Bywjmads8o1UoVJw3zXYI2KOUaRzTXrobyhM6xbBPQQPj0yL1DIHe4FgVm08s
	 b80ZhyNveuFy3Ey1sl93crgxN2Oai/yb0yz3S7AapYQ2tw0NZTVtUp4rMW6oQNsjyaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saEKODyz;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FABD606A337
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FABD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saEKODyz
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cddac941ed1so812136a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472923; x=1797077723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=saEKODyzq4FFJUlHzt2t9EDLusV0EijsFEsTb2uEixIePI/8pLOr203YmM+y/XW5hS
         jSNHoUqIjqKMIQrvE2ut6wFj/iQeUxGXEajFixoSZ6R3WT3T6wj4CC+i/IyEBRVbBgrr
         5D67mL4G4rpX4Tp3mK3ZooUuaX1AMlPhQCMbG0Gq8q7Zk013+JldUx2IGiBEs0szN1Tw
         pzXMBIZyMg423DG944fZ16QbIrOIpMFaTiOD2s8kOGLJmTsy/WZfpATTe0uCLcAKyOrB
         Rw5wmGg6ydwnri63HpN5lSpotAMUunHxwzvU0ZJrYl954GGYYfoHfoYUJUtsVLFd/+YL
         HenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472923; x=1797077723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=m/AjuPx8ixviD5e8zAD+KoBICYNZWFC5Jwgayk0D2uoKJ1+YChBkq9JdpJpVVF7SjM
         exP1GToALf+6KpXOZwmPUksO5x328gng/bKsDmpAC2mOaFwL9MvawAg41yOr72eWts10
         N7hZlw8BjUK6Dqo6l+tP1yuLNUXKMFQ/seVuE95VwWCysQIvcgyWeVh/z+tjPHycrsMG
         OEAgcfQBZyE9MhOoGt+z8ImvjRJbdh3lwevsh4hWHgIqjKD/XdX2Ij/aJek0xlwNggqR
         Rgflt5V1QaxWId2tSdrTqLUGf93JIwHpXluEwDO+r8S0gKlrDO/90sdPBC2pUBebKPSx
         YhWQ==
X-Forwarded-Encrypted: i=1; AL+hErHARxU0oh/QTqcy5qsXtF9ycqhwslV0zm/q8jbvGk4iKEkNdqg+8z+KCdurpcx91oagrLQJGHectjhkfQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f9JRjjzBF13dfXr0kBRRV/8Qtl3DbtuaNan4jAcS+4lc8YF0d
	qHRdP9WGAVMQjHbsCTt74uzbaTU1uaQ+9Cnaj/cQnmYFypJxUSakj8640jRendcF5oM=
X-Gm-Gg: AZFdTZcY+ZujpeUEEqiDiTEF+Cqne7kU1m7nGX256Ra2IIczCbfGjdFmwR7Q+DauJe7
	kd9ESHHgCFJmUAyL9Y1M7tleD3AkIcLKN7Hn2jbBhVScOeXqEo01D8qdIosjSLmkuqVSrSSQYki
	tyk3izrt7nzRz1oz6uNVPo2YuP+oyDr8/jATAsOzu0TVM2moOT0jL+o4uHFkORdd8RosWq5VIjp
	qv+0LHtUrI2tjxKzxJzXNdp6YcCP+DgKr7LHoh7zxGP72FSQUVJ/7QUtLFHypUP+dTPupiY0Lxo
	12SSQlflKMsFXWjTbxF1Z0H2FZFu/siMTKhHWXv+z4hU0OQsW4Wb0whjYNe0AC3AVmZFvGG+7GQ
	uymOirQqxq6BDsd3GwwZPJ/E6FFhnxNOh5TScTnprJJHSmokpp5E1iLFvpErHlNgDya+7FmCgq1
	uUA8BlMe+anw/nPlcp/JN3UGsgN2K85ZXIth922xK7Z0y6n4b2JjgQhDQbSfh6pCpXgEkzfW8mD
	6cYWhXlXcMG86RF13cOEcr4Hj48hnI04i7p9ILnPKzQU9gFFc7VuUOPEqtGTmfaQpqx8YNk6XS4
	J3fvHHX52vE+UhFZEzBsmAw89GWoUpoRZ+U9nfc=
X-Received: by 2002:a05:6a20:cfad:b0:3f9:3f64:9b99 with SMTP id adf61e73a8af0-4156242fc81mr4886155637.58.1796472922758;
        Sat, 05 Dec 2026 04:15:22 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:22 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sat,  5 Dec 2026 20:15:06 +0800
Message-ID: <20261205121507.52434-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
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
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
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
