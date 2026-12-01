Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155821;
	b=y/n2d4Pf+At9OawFzcCK9q/GZxQ2yFRzrkttbqxqdKHzYLwLLugaIcwhjrJmrgcPLSEy
	 HYOfENnrOCn8rsbNdYdNeRASgaHNMcdAr2j7BZbkxgG91Bprke22BgPYKwMm1vGDt7jkp
	 d4SHZsf00iK2ueFliYkfWybvxsC4ds1SWrU+q5So8UyHmv6mHysXixu9q74p7OkuJ1z+6
	 p1v+c5HYnLjzq8gEcP+h4qFN90MsxCnAO44GI0EN/n/o/zwm96GwxGop4XDaVNUUmxe7V
	 BihC+P8Gdi2JLdxTVx9SjDz24YaGMlhjdhngPeJX8+XoQIXRvX2OReFG/tI0TlXCO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
	b=rzPZEK6PsQ6mYKUinDWSfIHszmlkkaiqOBgLSSCeR3MOFNRmEPXHotTJYgdnsOQSw3AR
	 CYBjVUMYd9msBsDGu2pcbTPDIpJ1pHX0GeS8JCYevrWmBpU4tJKlQW/qTnjnqjsHzCTKl
	 8E2H2Qqg6m9GNKDzBndRdISD45pGHzZgh8Bps3aYM4L/qE5pvMtkNxVPRBF1LubjD8JtC
	 bgKHSyj9iLT6BQaf3e7Yg+j8/SAImDSHFWIQ6SAHO3DrfUZqIHWIDyZbg1YLNTzXbE8dx
	 uNiK3KcixDfsQTgxnL+k7FYJuLFipUbTqizAXqkDogKrXuTMMaf9MULg/LSCT7lPp1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A760bJ0E;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC97606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC97606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A760bJ0E
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so17265966b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155819; x=1796760619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=A760bJ0EnmcGz2k6aiMQ7vdL8TQuUiK1R050/fn5apyNlfWwT8LzAyJCKYh16zY/bs
         aZ/yNEkDWRW/G1JtRx3AHpo8JK4/wIMKzXyHumEzbVJn5sKiiwJ2fu/wZ7QixGG4UjOk
         PJBegTedxtU0OyNhWWHoNs8NxG41wkDLlhQkkzgVz7b/4B9LzxSWRuSwH3K80q3zkuuf
         kPPtNXqPYmwxy9DqLIdEmSwAfO2t53SxjbNZuexOwO246iqWI7RGzLrPkXMPx9pU3sFo
         ENI1O/GCB0r8mlVr9h/pNXewFJSbYhn5oKniteQecqw1HPLXdkGEIS8ynAFpdy+JEUQw
         H34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155819; x=1796760619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=fR63nUVZSvzQEQUbfI3ftmVoQ05dDmAiGZtTRQJAu00J7E+stu6HzU2pf9FcOQnn9d
         FvShXiolKy6i/aIuMKoy/KJ1mHLxjVe32AGb3EthbLeH44ANFJu5uRTEAcabS8o8ygcT
         cRc2CXdK8riUkTH5QLtfGNPu8u+TfStaOG8jx5kFadE7VfQc8meTLkYOL9+qBB2jzSpj
         AiU2krULvBkby2Qj8h9cphkrcEVMVw5GQlGRinXtK+H/WdSwkTDsWPaw41mR5gnSXiGD
         +11T+ymnFm+6r4Sr3ozddkCOz+Jxxj56W8LxlEqIVX+7Nd0G2mvgJhMURTy9tLn9iNMs
         NZiQ==
X-Forwarded-Encrypted: i=1; AL+hErH0A9ezJjtwExHH2Yjs+6bh1p27spw2X+NIkJOGTuUe8sNlZkAMrCKQjkkDY/T64gn+a35BHcNkuGBrAaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DDqlz94dInl01onnq0UP/9vjRPC9nblln+sfSv54n9yd4Fn61
	0aKZxy5a/7AJ3zRfmdVsWG/czWB91iNyRlYWO/YHiumLp4U9oG/uu0nZ
X-Gm-Gg: AZFdTZeaDewIE3JnvlUPj2qO9sPTcv5QqjZbeyyAFkoA+8WDjZw0DEBbzzm3CpVChza
	oKj7d1SdIOubQbZYyGgFD7iubqCE6bdB0Nq0u/du2YX3wraJO3GMJxqrKAvyOPzqD4PNjuOBLdC
	Qy0tY/6w6P7YQy9PcYETTwEd3r/s8IxqtRV68nApS+49brQId8WxuNMZNi62Z6CCa6oMtT67nIY
	XMj/aBvacaJ8l/F/5QNVWVS6t+h4aEB0BEoqGHPUZruq3evd8cgqwELJ1HYMY8XJq3GFyKDgzZw
	IYQhzxy0UdJCxxhRsTVQaWN5tyq1tVmOeyF0HnoKtl1KxMg/ViPnTIjW3lGxiuxY8ciPTxxC3DR
	jdHt45QAnGrG40jv6NDeHhVmkFfWua6I8B2lDkPADLl5gT5H8hnewTqp0AAqmcFeFpMqhWEilvf
	Llq1pzvvC+mJstiW0k1koN5kdTXcv9AZqoVDW3wN+PEkQm4zLPLt4xVZnA7+m+S3yorTAFMdfvG
	3x6+gcuFzjMI6eYAtUeE04uGQ+HgBLGkaUgC6YlaU9+Am9opo9CLwWc4ECKtEoQ8nsbvLr9JDZs
	NiHmk2mhas2uW41Ror+I1vklhho36O7XZMvzFToqYN+p1YjHjh99lGPoLFS/g6Pv6w==
X-Received: by 2002:a17:906:6412:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c513aabb094mr2216652666b.42.1796155818722;
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:04 +0300
Subject: [PATCH v4 1/6] dt-bindings: arm: mediatek: Add MT6895 and Xiaomi
 Poco X4 GT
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
Message-Id: <20261201-initial-mt6895-v4-1-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Add the compatible for the MediaTek MT6895 (Dimensity 8000/8100) SoC,
along with the Xiaomi xaga board based on it, which is sold as Xiaomi
Poco X4 GT, Redmi Note 11T Pro/Pro+ and Redmi K50i.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..13e5c31cecba 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - enum:
+              - xiaomi,xaga
+          - const: mediatek,mt6895
       - items:
           - enum:
               - bananapi,bpi-r64

-- 
2.56.0

