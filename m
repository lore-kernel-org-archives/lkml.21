Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985032;
	b=hkuxUugof9BZneARs/oKBZ5uyufbEDXHARUab8rbz/GuDNUhwci7GViu3GW3G/u2oFG8
	 tEiH+xaaXCzo6OVQs2o05uWHEDYVSo9/tV14ugDyVrMT8ntxPtzR7xOl9XA+AvNXjRY0E
	 nmwMAJRavCS9/UVU/oQu5opKht7hJuVUboWYOhfYnACq90GpChxD3GKGks8XsWg+UJwi0
	 eXMeSKVHJ+fC9KD3axQ2BOCXjodoxJ5SHEycNgsXH+jDz3MRDgVyhk2XFwkxt4+bhAC49
	 bbn5EOpuRLz4YOia6wulP+KcyFrJPLCx6YyGxdPR/6zAgWXdVFoD/OaVGu6Jjf4Bg+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
	b=xOWKrngdl+HmKnr9O7nw/cVgwJi2BzE1vbwj6e64NvBrkAmndI5aHp4PbbTxdYg+guY5
	 qx3zYfVcvAr9MNw+ANtRzYdN2z6DHqqD/K82gmDcJA0lWkaoFrMXz/GtIvL2G8iSDjB9F
	 hg869Jal2xCMwFN/oDU+vtL9avjtYRBUTLrcxpLYKHbBc/BTj8lZxG7bzZGFrKPXt9on3
	 LE6VYVCkeVlPBjTaaNJptez8yK28s1vx24g+rGiSf3rrbe9SAXh3xvW+0AWMmWs6HRA3c
	 dx2SpnjAHAZj4jChcVY0xeX8yrkVuy+Fw3B5mcAcERd2oZTz7JwXSj+4PdHbVC+01UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cCmGDT8;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2856606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2856606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cCmGDT8
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so468203a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985031; x=1797589831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
        b=0cCmGDT8TDpRSQPk0TVjemUjgMs9QnyF6yyaJZa/axOnxG5DVoPg38Xl/joYayTy1X
         QxEjCaNw2RV/77w7DzyOMpH/BB7DasjIfNfceh9SbSKFwZNpsLc6IStjPv3Szs2+cYVh
         JovEPItI60KoZrfsiiN4sEG0IwQuAGLW9kqIVEwlkvKiITcwr+FWmdRbvMkHn6jUw5lB
         iEQ+o7MznllDTvpCxBJRdYNtEXFNXBEXN/wwMPRIaB+vT9QpLvJiSxsAzfHQQQCkHbJ7
         MflK/1cgY093UoebJqnnVjbIYzv9Cz/Tc1yr7JjzkWg5GNopL/GrdUsLl6Vf1lgFpC+W
         R17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985031; x=1797589831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
        b=srMAp9Vzuo1xiQhGlnhp+ovPKUCZAwlPjG6xu13pZ0Z3QVDcMF6VBDjvT/AymHZXOr
         b9uSQkd6BRfRgja8HrriJiF/HuSFFLCZmtK2ZAd4dSIpjb0xHjOvNz0akL9cL3Mh7KXV
         AwMEApbfjOL1iJqb7o28GFc5ulpoKxKI0B3Xwn9fy0e+Dv535+iqCn6J9Y3hRJ1cHbEl
         miCtIotKp6n198Mo0bw56zlnFEr8YEOAiyjhZuaPOCiVAvXunxfozlXsHecZPn0JSlQV
         zFH0T+b/Um6IVvcTlSYqpOCiRTxAyjRyI2amYgN+r2mBFVMuUu/eMJ5FqRphr7Mv0rA6
         joKg==
X-Forwarded-Encrypted: i=1; AL+hErE58SGN6ClZBXtw2gOpfwuVQR+CU3GIpUxGbVWH0eLmwOTmzDaISbx8xcS5NB5mCBD1TDcW1U7pne6pAMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQyT/Lpy/4WKNG90d5MyONHy1Fagc5+/p1jN1lGedwjSPJ3YmL
	pbHsHSWho2ihKNRnQkhsUeESJpk7+i97Qf0aVpKBmxgU0f0pslogE9ER
X-Gm-Gg: AZFdTZenZxp6f7KB0wbAKcGcN6sO9OaQg3W9/g97ovit8Y1kF/Uz6LuS8OUnpbIMTCp
	WYj2tiHxuhZRiFlhXJeNLeTG2f8Ti65/qZm7pRbi6c3g2+chw6NZaZumLRVRWhXn/g1biyKETE7
	5u0PIWSgAloJXC+CzalVgIT9AVTlNDVa52UM2/5urAvFHCxfFYyl5fUB/5pYNh1SuhDK39vN5I4
	x1ZAgUNLSplItW/hUcef1J7QQh3ff8f3wnfpT5tvI8soKGamYjF2XzqPI3IbDY99vt6K9+j8ZOD
	vAn8qXI+AOjMB8zVNB1W/HJOB6Tvg8iOC8+MNqU7xyEiWMCCYA+siPCpEcDB6nvcc3v2REZP+2r
	TKwoZ7ErGrHrqe+VTsHRW9Sc0JsWayR9fCLp3hK8Cunb5h+W8SjnX4ouh12FCkGAKz5aQ9aXFPl
	Q2PF9g3NHemJVHbCQAI56s0vFYlz2nTu9n6qh8MBeqwFtgpRzCdgat99T4yimaA9OhxjC8duxes
	ydLJxOk2Md39xwTaaFEIEBXSmm9eM2DidP/A7qR8SVPNbc0NUqDGlicS970iqlQgkCsEgegS9CE
	UQNZedTAxlKTXM5ICETSJsh7MjLsA1EdAKx0zN5Xa+ygp2DsfDCgrhQplKWUbNJGdRPqTuqeRqf
	Z7/hhJgJfCCz9TzQarx5+xZW7
X-Received: by 2002:a17:90b:2e04:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b8ba85a7fbmr1874483a91.54.1796985030797;
        Fri, 11 Dec 2026 02:30:30 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm1953004a91.3.2026.12.11.02.30.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:30:30 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Date: Fri, 11 Dec 2026 18:28:20 +0800
Message-ID: <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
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

Add compatible string for Facebook Baliisland BMC based on AST2600.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..0a5df81f4abe 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -84,6 +84,7 @@ properties:
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
+              - facebook,baliisland-bmc
               - facebook,bletchley-bmc
               - facebook,catalina-bmc
               - facebook,clemente-bmc
-- 
2.43.0

