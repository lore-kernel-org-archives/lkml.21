Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=Cs2kvDK0UQXeu0RZsgAcRrl1v12D7m88fBTxK50JsadPpNLJ8SlGlN8JVS01UVHYSG4V
	 MQj/UogDavwDwzJPpLLOsuyvQUSrfXFY1oa9BB4XGNED/vOnQAHmUDIhbrrjlkUeTKKvx
	 r5rTdfoZnA2jSe9dHB18yVd58KaqNypoKOKfseFDJQgLe2bLcLUgQqFXCeXLGmtT+t7mn
	 2kl5PWKyIr3eI3pFO2ryVnv6kiRIpAYKlUNOKm7Z/i/kmAvoaLCd3g4uT0TIHM/Sb54Qe
	 TV0YvKwMmQ/r8XibT57hG8rXZqNwjKLG0m0F5Q18/g/v9a+ajwndljURkECw4r6Qx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=;
	b=NB+xCHrEaXuDgM+pK6ljJO+m4Qoa1YiE4AJTR9U+Xxv+v3N689G7j4yjuLSd5cEmPY8L
	 MB2KQXff1j3UU3jcn6sscMITseWL/qUB2nxhdOVHvnyGv+7hTdofEo20UwJzZs+blA3NO
	 f50vRrHhQ6hIlOpS+JqI0TVFFo4IMKMi9VQxjkJ7pHKoNcq5VMwy7r9zJxXvk3Ny8wy93
	 5gCBsVL7JdaJXeArZoXcnqfgnYCP/rBETCu5u42eKAXK+3Ww/8a2qPsht1/wUVNHK1ZuH
	 ZwiTk6Qt0ZUIEdTKvYdd4vC3bJkUMh0sH7zqns+l1qItVqP23A+HhEk/ellcI+ooI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0fJdhSy;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A50F606A687
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A50F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0fJdhSy
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4395d31228so2236945266b.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=;
        b=f0fJdhSyZKMfEHIlTeaiqS2A3C62iAApwk7PpGgGEa7R982CBupc4BX824xivr8SBk
         oq92VoCHffQeQ7hUDg2qvHqsHUdNSu2J9E6HIyUo+wfCuua531eZ6fXjpidF43fZGecr
         caeJOJ7hnOKwqRBL2i9+0SciyrW0UOcZt3AmPQAKmKjm0spIDF3cZvhJoOos/O3QCs/Y
         J1cZiqtFV577WMvNsCj8Gw+Y+etGwlBo1O4TCsCScWDgnOfABqV++X0TZIrqoDT0ku5e
         cwbaBWZOu99h6/6bZHwYLP4bL8d7v3L7N0Z2FFef6tjSZzgyc0sIXeuwaYVIjVqac/hW
         cg2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=;
        b=e6vfp8VYuPxIydsN4i4IsAbFD+QTNqcho4g5T8LCeSFz7t8uNTXvFRcy4D20q8WkwF
         G8rdLEtWxQ+u3xmMO94Ya+FNzngq6FQUZgW8k/WiF13y68TbeaQTTmUVYyMiJUD4XXKu
         BdQx4jcBy6UxoxfiG0MBg8M2ut+3nmh4CLF0Z4q2Zy+HrOqlncgtpwycmlB1jFKTcmCm
         U9LmaKGwHYBXVLyvQYO/ehlAoDQxWblml9njiiao2eJ1rLt3Ui0LtG8QDeYl1y2pYqjm
         iDL9hfswEG1XHo0IHIpwrDLmu2g6h71GynLrzslBK3bqmCvpXM1uQtNNK5JeH+d+E8na
         uiQg==
X-Forwarded-Encrypted: i=1; AL+hErFTm0x/gwUbN6OptqlIfw/gZFjK4jTPkAHzyQSJ/KnHdejh7kk9tZGyEjL2g1oUou87I/mmlO/4bkjl9wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CZM2umYSmU99EXPQ/reZcjlfAITQvv2zpUI1t1Uzvs1x6kzYl
	7VqlxEIxlyMC1DG3gIGKN0QYNzQEZDhH8YfkPigPvycuUxC86is2rL+T
X-Gm-Gg: AZFdTZdXQVjqhx033yrPo8uiAdtTY/EzYRzbppKpk8a8+DroEk+9Rng96IEH4TtdzwR
	cgEfnsnzHhGRJwD/l7bo7tIYM9xXkiTG58cYeS+vpfQ8pidI78qkgWKwPK9A0inxLH55OTeErTT
	yspjIiovl5TL/eO9CHrjExDS5XnaakXlSlyFktcC7ldt4qfinsP0D7b6t76PS7Xi+UYLjzDX7BP
	VuMOS57UJNSvaR2g/9hAoBFP1yh+7shVPm7hWvfjXI1o2mtXeZXVClSeKics4czLCKgZHpeD4Yx
	4JSerV3MAhmp/L/YMktspv8EyN/giCmvqYm4nec2aKVajfC10mkPfdSVE5hmjmsmL6nFayetfdf
	XvpAtYsT1Y5iu+8Ej6+Lfo4+0D31YhfO0RZQR/C+5kHgXWR6RyRbTNmshx8KALb/WYYJ70akTNY
	QX1w+eZ8Va2dL116Li+uJ75LR9uDdrF8un4EF5Q8EDQxHNN/io68MUSGxvKMKknTrMXFI8F/yNN
	TBYJ3Oofa5FnxKJAh4PcxW0Grh23Zm5TgnkI6bdJSw9i0cNWmjZz/Q9+X7wBND6JqhnmtnpiYLk
	Of1iCSvqT19sBkKFbXbD++rbRpafsm7/gBqIKpws
X-Received: by 2002:a17:907:d02:b0:c51:558c:7654 with SMTP id a640c23a62f3a-c51558cefc9mr3302207066b.7.1796205609310;
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1313240866b.62.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on BCM4908
Date: Wed,  2 Dec 2026 11:00:05 +0100
Message-ID: <20261202100006.157858-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202100006.157858-1-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com>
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

Add the TP-Link Archer AX6000 v1, a router based on the BCM4908.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..c766c16d8975 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -45,6 +45,7 @@ properties:
               - asus,gt-ac5300
               - brcm,bcm94908
               - netgear,raxe500
+              - tplink,archer-ax6000-v1
           - const: brcm,bcm4908
           - const: brcm,bcmbca
 
-- 
2.56.1

