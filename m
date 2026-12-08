Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749197;
	b=h/QAhHFtxqEj3d6jxKoUK/QHf7PgZ4HXpkxLXBl/vx4js5k9g0OlheFi/zIuuncsyxJW
	 tGrxWgiL30c+SbRwujJwxxanNS+JVsvrw9XHc43vTzlFZDF5Kjy9roPsrnT8iuSr8pcFz
	 c+jbcuvlGW0Q1WRk1rUbaSvjscXNx0ukkSI8NpUXYcxF22oAlbE024torGjz57jWLixbZ
	 HqKsKbE3Kn47JctWjdqCzibT8rRjJ/j2Gw+UxLK6zqwPWnMwzFI3IZIytOoIBq0CHqatl
	 VIQEiXiRBMFkmEIEa5QHSxBWLsaaYOP1tPdmlf7RZ5wKB4zC6lJoW6DE1+lBYcZHbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
	b=ifT5wLaEf6oehSPIjagWMQBdRCGu9Lo1PfxuR0FtqGswRZ/e+nOOWap0WMKWFK6AC44w
	 O6l+Zre0ri2UnWeiayVONdFA48gtlYmVHdJP81J6qTSMLFpeKFkrBKZBT7eiD9PTydGkL
	 B1jeFGOkDdD1k+cqhmRA5Qb774FwA2O7uSoFh6GY/hQP52CuiPsXW4Gq/u9w96R565ilh
	 DwSrsWrjUEaqhbFfliQGUzj514D0ZvtzGv6OvJroVGuYq/WAKKqNtrKKDfzmxXnHQT+TF
	 rydZ8JT/ERnRbn+ze6V2DzBX9s9JmH17/s3l+uN/G5WWgy3pL7IofGz1p4/73LP3gNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g32N9WE+;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3621606A689
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3621606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g32N9WE+
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so6601730eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749196; x=1797353996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=g32N9WE+7qvmQD+Qa7f48zqHo7pTBjmtN+f6FG03e1Y1+yp4VjoIoLVId71LkVKDXf
         N9U0AMFUSeL+4Hj8Mx8GIMWJHPMarcTdJBRNiUwDhNNtSKYGKpPolqhrcm4r9f8OGCAo
         FLJJMq385vXjzn3GluCavpd79K/ozpBj8tNAmS2W/yUZpuFdbRCosSq+js23WvvN1vdx
         a2U0rzkW2OxCVCot86hWtfVAAqLZ6yHYNYTBLnHdvCwC9NVJS5mneWI/TXSKVfspEVmX
         9EgftX+7KiyuQIpuP49TmKGAxcm6/nWJfkqtvP3oT1+1vyhR3FzujwutP1xlXzYi/RmV
         ggBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749196; x=1797353996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=A0fNTMafgj09eTIVUBgQfuNvIfqR8RImukHMJa8TN9tevOgil75Lr1biQ2pb4lNNqL
         rUcEMpoYOCIb1ZuYIzgqzoEsPxpTY7JSBd6/GaqIg3e3VfFF6DASG3PfTVuiw+ugnP0V
         JdJtNkkMx/RFLyaL8BG5D0T6Qnf2ZUzhwO7F1HHDuJ1UHujJb8jwRJ5msBaTNJyXYdPX
         QIwOzcHvqm3j21FnAEku1AyQHXZM/j7Da7AmS2+XNM64SlP0U0cz9Agn7mX0ZwTHtRa9
         IYHDF1QdkUJ/zW1chhqcfwrFcifw9zGCDYUzfCldWGocVyu5Zpm3iCl06Gtt3hsAIKfG
         7x3w==
X-Forwarded-Encrypted: i=1; AL+hErHrYY9u7MyfKlQFfFROxnTgvI2VA2mObzgrvp7QHA1xKfrzFRE+ZwTHbrclE/40x7M/prECV82dFXefz9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRSJ/Bf8Qc0ZcXRZ+mpv5jsGXX+tMy+oR8XzLjU0cSvFAAreT4
	ofLYq0TBt4q9lDehjjXUhvT0+3anMpe1FDOZS//gyJt4OhTajWhUv/rQ
X-Gm-Gg: AZFdTZf1x3p0390hxSlHGxMLb3gg5wg5aGIBBkNVGywmcTCv7MsNfzrySB2kxM80W51
	QoShMggWliZH8AbSd0T+57NTQUl6WRY6ZKC8hf0GO7OxJ5CjYhevwnmvzfkCzIteVMkzrK+Y2h1
	hAR33NwwbilYvzPZzrYo3OXCCuF9iD/JECuZ6BUTsjbel8BfvqncAT4lQLYemcXDOYCanNUrfY+
	U7JQZ8UXaPk84lmZ+4ckkt7V4USYFdlDhoF+pBC7Vxr6l17yCfZVnqMGqOVTs4DrmSGKb4B6f7a
	UNkTiiLUlYsbbZWKt6ZoDfDNq0WSgv0HoUkdxQ/h1V0YTR01Ta6tkKnwJRprdW0gY9GimHzkWGt
	c2PUMvPJVUQvQd1gEVLN9faANqZALees6RGyZddByCutfz0XsZxcQZW31a+v8sdKymhiomf4Rfh
	uXq9IPQ/QHvwJjjcUEn96QvgZZy/9aNS/USb/H+LDMOlVuxGu/Rbl1fT8lpJ/CAr55IiaNwxRmB
	02wdLc+DTbLLWZA6Hq+ElXiE6vX1kFCxM7eXqqhEeKZScqSKMYkzdI0tNZIcQ1MO+uPXN6zvbAk
	EpbxQlB2RW/OesIB75Bg8TjNVLiy5bz3PNKkNbejJA4lEwSLefr6s8Jy7MH4ygfJZqlHXMltatc
	=
X-Received: by 2002:a05:7300:e9d9:10b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389bc5627dcmr83096eec.6.1796749195872;
        Tue, 08 Dec 2026 08:59:55 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:55 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 3/4] dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
Date: Tue,  8 Dec 2026 16:59:47 +0000
Message-ID: <20261208165948.1280063-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the compatible for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2 and a 128MB SPI NAND.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Place the entry with the other Luckfox boards, in alphabetical order

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..2f7217051 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,6 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
+      - description: Luckfox Pico Mini B
+        items:
+          - const: luckfox,pico-mini-b
+          - const: rockchip,rv1103
+
       - description: Lunzn FastRhino R66S / R68S
         items:
           - enum:
-- 
2.56.1

