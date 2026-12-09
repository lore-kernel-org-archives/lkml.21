Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835932;
	b=rH6wChUQLVsowhRIXcAOy9aiFQ1jEN6ddrdOFHP1X/NEbkX7+6U2uEXmxN4Rllc1Uq6r
	 rx+sALNwd6ceZrVbM/g0Y4zQtugeLK7VPemac70op1pyN/IAGdDpMfDYXvtFl4FZJsx1G
	 qbzHC8fA85VlD80yHbyaUGosRU3CRp3wHAiEiMKD7lcUqTyAwXIXxMSmwD34bz+bFj2dk
	 iAQsNgA8pCzXkzZgFx09wiwHuNDPZs6rhUK7oOXdJPW8PCN2bxX3THRlotd39KavZpaQb
	 rFQAKJFCtvYdWKoVtFNPJpTFLuHcccHTiqjyUcDqDQr6AfLSiAQvb9OT8D270CGNw0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
	b=PK/mt92UEx0j5D2nBNc+/dIW8z9hbTFQ+jBnVW3Hqs1H69hoXr5az5tkcUAMk7FSOeeB
	 c5hBmaLTC+iYMBQezRzbxV3T4H8yqScEBp9gAJgoohZG1m3qQHoIlkshA7mWRwl/2u5RE
	 OX2oiHK/iBBvkssl4HhZhdbdwlYPmCpiag24hDsxBKkcn1sET0kWOcZ9/uKGjJfyOKpBa
	 BC6pDtRAt0JevuNmikbifegVbNF8itOqWnTfzBqkm8mBUj6LWJ8c0i3VesZpbs3ejIafr
	 HSGlcf+drvX8CQPJfKCNfL2y1Cj1hphnS3ZglmoEZTJnix24ZfHV01i4T426DnMfXLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akpnvENZ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D49606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D49606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akpnvENZ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso689881f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835930; x=1797440730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
        b=akpnvENZUXDkkuEn2jo4YFwkj16KiKhQF5vnOqyVC0vnLZHQeciBtFRuib7lQUmsjh
         hHlTeu6TCIbecblE18V5qUkpi7xC+Iaid/0BPzptXcBjd9qO0G8B6TSg/ye8VJRkwKT0
         0oSiQ/H3xnGw+aKMWULPmX4UFCRONInB/mD3oDidv9tN/yOGT+862hHWcagxUNBfompU
         vJf9/fgKcXQ4cdJ1LhgN7z7DF/ZZx0fYauowiid7JZI0D7h0QLvNQC5AA8lbttowh2St
         n3IHgYsClTYG6E5OeO79IPHfXtPwYLvwyzZkJ3zz20uoBXNzMWAA0c82mjFNUFp/KTOR
         A6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835930; x=1797440730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
        b=Jd2oehJI1rWmINgkPdSG0y2nlpafJSszq59q2Ihd1i5Ul9dQb0bCw6Hjzges6SPU5K
         TC0d5NSe2tBTadvmVjHZpgMpi19lqeB9EHB2wQWtdjqZ5rWcTCI+zKo4wkUcNFdyuN/I
         l0pOlHIShWjJHDv2zXbfkyliny9XzFQ0q2cC7OTo5BnPPinex2qR5VB/qHtjHN/ovXC7
         G2t41LhMIu1WIu1pbd+SeNMDCMAcay6Jpoqs1s2NNYActvQIszx+NRqrT3onm1j4MXDm
         KAjNbFQ+PEKsZj9wef0zGf6DB6Xw4ByjtXUZoWDeUhSivfxQ8YyxNiz2XAHYYZ3h71RR
         xEUw==
X-Forwarded-Encrypted: i=1; AL+hErFgTWRJydiQ1r4YaxTH8JhPca11c1spKOnBdgF7wbiFdKPMHZkW/Xu69I8IoT9LHe3DDf967rz+w/kqiWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkfN+UaidXmK2FYe0FpQszlRrSS1bmzvvlHIx2JDZVPh2rU0zx
	6gTx5/7vku0Ngoq1cqg2YW+mH4+m5ijtmkpI1ZjK5oFRNw0COgX5nm5f
X-Gm-Gg: AZFdTZfg3rEe2/1/huPhuDW/cEz714Sxp0VGzXiCqxRWqe+66XT5Su42OWQElt+ePbi
	l3loVUf8O4YE/YhIxcc2mkzP42bxRT348KuNjhB306LycJXNtRU0d5kJU86iot3YnhS18QRLHoq
	vNE6a/RjhyLxVnvPJCillbZ3TgJ84ckCiYBueU+rrXA+8K8eO0nHRihUoTqXGq/ITraCxdLrp8H
	A879DzlNvv4CIFWiyr8mZJ803no4v0wewDW1m1eoHunF138571ncBimKmWsgHOULbIL1xUdDLfR
	TIbed6sPus5xGPohzeTOR/0bSZJyMz8xcbJuWt0XZifcxX6PxWVXN+mT14YhkUsQFOWM3Xo84Rl
	geXgb0VB9jQmcEYYfgxP2QCaliihfMG3GVxdh6lFddyrSNgoSA+WPPmIOlHhn8PJeb4Mkzf6939
	FtDgjZWB5dHrpIaGReipGU2w82cs9Q1l3VqD1D56+vukOZxxy1xfhsFLkZ2ikA58b4tou/rJ+Vj
	6HVy/jygDA8UQQcSzmd3J4CbfL4M905l1Az1zLyz34y1FPEDriDrQ1eBRdlIPXicfVig04YgCQg
	9UaT5wSIKgeOfFSVDWwFhPN2SzmmEXbINa/MdgVLXC0NpSCDZx+PJFlNhRsySZZvuR0zEk55COY
	zgYnnNAveGCT6dXKJj20WHN7y//FmhEH5ml0WXHB7dlbWUK3BMRhohY5MsAqh
X-Received: by 2002:a05:6000:188c:b0:48d:fd4d:7fbe with SMTP id ffacd0b85a97d-4e18aa3341dmr1149774f8f.2.1796835930173;
        Wed, 09 Dec 2026 09:05:30 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:29 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Date: Wed, 09 Dec 2026 18:05:25 +0100
Subject: [PATCH 1/2] ASoC: dt-bindings: xmos,xvf3500: update maintainer's
 email address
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
Message-Id: <20261209-update_email-v1-1-129a4db93ee9@gmail.com>
References: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
In-Reply-To: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=937;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=oyozhS0ojjkmRvNa8r0dr4sN4b0xZBl7vPWfCOmXkuo=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrrCl6Vv23a9qfHRwF8PptTwXW7KNdqtVfv0ptSNzz
 t6/C/jtO0pZGMS4GGTFFFnq70o9iDx27uk3n6MLYeawMoEMYeDiFICJBD9hZDiZxsY18+g84Wen
 hPouPr+97blqiMSCB1Uzl/Z7rb4UemghI8MDLe3Vy7O+Oezd/XFL1SmLSm22e/K+bXdfXu9SbeH
 9V8UPAA==
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The original email address does not exist anymore, but I still maintain
this binding.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
 Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml b/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
index fb77a61f1350..58beebe0fb47 100644
--- a/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
+++ b/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
@@ -7,7 +7,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: XMOS XVF3500 VocalFusion Voice Processor
 
 maintainers:
-  - Javier Carrasco <javier.carrasco@wolfvision.net>
+  - Javier Carrasco <javier.carrasco.cruz@gmail.com>
 
 description:
   The XMOS XVF3500 VocalFusion Voice Processor is a low-latency, 32-bit

-- 
2.53.0

