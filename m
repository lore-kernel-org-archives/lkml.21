Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619102;
	b=Kxe+aWTYm+tLb+FrxtDzeJe7bG2krrM798epzhiEziOFHthxpMeMULOKimTJBB0ZbGfc
	 GZDY/Nj/ucgWoMwsqLC1dURvkzFZKXIOAwlvwbzWRXkfYC9A3Rl04PN6A+L8C2ZTxpoMy
	 54Q0VZABmW30hQgqnpb5sr+8pEhN/HpvhTyhW/JIijmBGIfOi0mEFxOC8sMyieI/XKIj7
	 cBDf8giCcA+/SA+aSewCDShj70DSLi5xXsgTARN9u4niEmQgIsQf6Y5VAV42QDd7p1ht3
	 kxzCOZ+xm7JXZrHEUwP4JXSZWyTYDz804o4NE5VSMWh//Z6l/JeLL6msU/pZT2ce5Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
	b=Tb4zxkJfFHutVlGc33y6s96Zkny6zLrZlOzSeGl5vmmnuCNP+BZhBpjALhSLw7ZQApPE
	 QrKRyiAHVr+FtBzhMsnMJ5Zz7VDjt2zfSX8Mjx5U8RJZqB81O+4XQsrR59rwjns09dQPI
	 NQ0kJJRtgeyy63VorMYP31qbcAOS8PtumcznctS0LbgoKgXQaSzuXDdxfVmNb8edsFKBl
	 Kf/I6EWfeYI2eDIyEGoPk+G/1AFmDpMiSS2fW0Bhn83ttTyiCExeIn5fBppKhLgb/uN1u
	 7S4ApyUmjRGdZf+hMe2rODVRIu8PF3Swdrgkx5UsyvG4PbVei2M7OrGZA6pJaSuz6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXTkSQ3e;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBDF606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBDF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXTkSQ3e
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f775b08c86so38506445ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619101; x=1799223901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
        b=OXTkSQ3eBqubSLpC/a3LWLbz2a0o3+N9ym2+hyImMs3qxR3kmJheggJXQMYfr97Hdl
         3lD0t5EOFKAoOwKcDSUCy7QlXUWn0XwozKI/7t9WxJ7h7x6wSSgfvwPb+mMcb1FD41eG
         1krlYz+uJvdAWx90dNloXH+a7hD/f9FyuQ2zTlAI1TRhrn6S3Wcl+zYXBVuBx5fkooZj
         g2ueWvQPwLT9b5Yx9XEuHTAGcrBL7pcP440k5z1jMxWPAF1ioGqd8aX3SK2MMRbzxm3A
         Scbsj2ATTgjo199HtlSHmrtyYkU3Ftjf9NMMdxDYex3TiBY7wCysS1biQZ9uznK5g3bN
         62tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619101; x=1799223901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
        b=zNdmeBs7+in+I+MzHEJNBoC/ZO9hrbHmqFYFJey22a1fHvOFOtG8ndJnpkiSO09y3Z
         +Ud1vIzaCkuseSVyjEUg0kn0ZgJuhr9U5HHNaqeA0hoN2kdWqeyJmD+GPpy03nZ9RXe+
         DvigfQg0EQHQjnerSCTGT7NkzUDWcS7/UxUj316y6tEhNoOgV5T6vakx7UMsW66hF5SS
         ryA3ayjc2qvse69c7K2RAsULd5fRe28X6nX2FqomZHKJUauGq6uPptRWILme5WJ+iqM/
         TEBLV4C4gqPxOEREZ53sPUmYnIelpYuB8jDEcFJeyV8I7Rn0jkklB1Mzg9kUVtqWH1SI
         cWSw==
X-Forwarded-Encrypted: i=1; AL+hErEaCyzieMf9Fnx6idCF6BKzwRFFfatIeG3cwbHrncHzg5AjVJqhXW4xSdw375XZVCrfYe1HpwAVb+dgnlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC8upAXg6IHfRPt+Lnj+WbnEFigNXe0NacT8TDM/uvlmTA/Ra/
	2gm2wQqsTu2+sLJ9/CzDgTdLTXTHzpIjCBnJtMT3Y/Y6BtJuPL2eB02d
X-Gm-Gg: AZFdTZfIcFP1Eqg45cN8v8puIakWy9dcCgTop/cyrC4fbP+GjvgAC5bK7PbtRrNQBTb
	GdGtjTpRmWt4c6fwUwvbZJuDhjEPZ9ee3vgMgOpqbdNqzhmM5LBWMLKqBqlUzmtIsj7RLM7oF/2
	LHFnkoCLkWnBWmS3qTFZkoDQYXTYe4xDnBm1kzXtKg8nh2h911UJIGD1CWMzVzLtEVNym5CaL/4
	tOuoXlqI8plgCV67s18R5hPACTI8KK2NrpGFGX6koxnBuPCEg2D2nyEj0pnWm8FZMbMTuMtdzOU
	aF9g2uT88UKhPr2DRVKAvNFSxH+QAjKiQIdhZoqTmZRfmbr/j7vTHUrmWc4mdkjyqSL7C7jo9zd
	OYk/e3Ea7YGb2gBmnNRnePOkLDdG2tOWFoR5o9DJYoG0laKGTi6qAcP4bWBGq6Zjw5PQp9PGfQR
	fN3Cb/h9Sdqt/Wy5WUyJOGKph9jeDNKBX/SPtzhL8wXdp3Nzn6/MRCRZvAWOVvyyCp6tqSpg5z6
	gqfBtp/1ivO2q6BZSttRf2fFvDnNNcpfVf2v5io5x0msCzVURbhKLx91EBWE38hG7xWcAwvm5Kb
	EfCym4sDWBBOxJ/nmLVkU6xo/cDABf1ujOPjQXMTGGJWewOc44I0PPAR/FqCEWA4wbxnPK6okYS
	AmOn3JgpeD12QHi6ndrxzSQ==
X-Received: by 2002:a17:902:da8b:b0:2f7:294a:5eb with SMTP id d9443c01a7336-2f7723da128mr197492675ad.61.1798619100684;
        Wed, 30 Dec 2026 00:25:00 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:00 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 09/12] dt-bindings: iio: gyroscope: bosch,bmg160: document drive-open-drain
Date: Wed, 30 Dec 2026 16:23:30 +0800
Message-ID: <20261230082334.1664618-10-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pins can be configured as open-drain outputs through
the OD bits in INT_EN_1.  Boards using open-drain interrupt lines need to
describe this in the device tree so the driver can configure the pin.
Document the drive-open-drain property.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index d044ba06f0ba..fe9db0c4cd8f 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -49,6 +49,12 @@ properties:
         - INT1
         - INT2
 
+  drive-open-drain:
+    type: boolean
+    description:
+      Set if the interrupt pin(s) should be configured as open drain.
+      If not set, defaults to push-pull.
+
 required:
   - compatible
   - reg
-- 
2.56.1

