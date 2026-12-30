Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619067;
	b=CA8rmz/AAIxrCdXU8daPFALOu8FecA/Esebdo/6AJFmXxDsh+NEbtl+6+xfmcvpeEJZp
	 XsuPiuRAQuDuw5THjCb4EYuVNNyguv8emeHVdYs2FzbWFlBMeYUPGQDFnEMvI2EtO37/X
	 S+TLxKvf2nUEZot0Zo4wP2fKdE2QKJ2dMaHG9qTRB2Q7pGdxkL5diQ7qwIXiTeTjvAGcE
	 RqiJBNtOF/HKDwOeuCj6E+wAiUCdVId/Cxs7svkaOFAMxWhoVsoAvl4fHcpI0qVHsNBkK
	 egKe+clQUH+HpPF514ZZWM1/livvagEWx7I5gpL4XQx7ZEtV25WPb7P1GjPhAXQbePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
	b=TOrZ386Swar/KYFQPHBBmbTUrJ3y367/6UJy+Ab6yXuLlLiqv1BF88lavoNpudqLVK3D
	 SpysDCcby+/AUVvclBnCDgUw5t+K+N8gPHHMa7ViZByJGiZej9SiDp9vpuPxZQCIreSza
	 GOWqoSKPWqHgW1mkpGEnGgi8b4GAKC3dS1TwgIVdbWjdZFEVR9CcfqVA/U9xIgubheuHv
	 eyFh7IcDctM6b6u/AxMEs3qXUr2UBrJFzBppdixwPV7QB0FiAirB1EdCX4dx+/au8jSDp
	 Nm/bddaxbLTIUdr68n1b961lA2Ft6UASQkiuV0/ez5a0V+ifAo+itauhbz/dRxy85Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6N8Rf2y;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6B4606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6B4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6N8Rf2y
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f738ca2b60so37120795ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619066; x=1799223866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
        b=p6N8Rf2yAGU/6Y0QTycTY0b9x313A0ydJx6mZl94AWr9MS9NdVWll1sXUSepM1rEMv
         qIqpg7TsPgdhOAWCwJ7IqOqi3moeA5XESpHZyvoegKdFr1cgKFqKfgGa0JFGzsomwOCT
         LKgofHmG7q1UtusmPEyI093BZgTwXlA7Jk1FDQBakGRLtBCWratzRKHut6a3fP6IX3n2
         ENE2XinReomQy0gDL0jrniVlXlWVCiRAuTLHfXtSPKnYx+WGk1geAYJRtPO+3XCXvRqD
         ZsW4eil9nnDPpt/zE5IGkJAX5/h7gy/6IXjGdWLzU9ihQfyP9/i2DgA8gIQgq26IOw1J
         I1eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619066; x=1799223866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
        b=L8URyb3fsHMfdKAwUEuj1S8BtWZqgc3a4nG/Rkek9gs1BkVOLs1ARgm7uXo2ybZlhG
         0CasSpuKaOhS1RlamOYdM9oKC98TmmhKhq3EgE1Yi4KnX/QuaK2NJbD711aCAJfaueI6
         ViEBCz8yEUVkEAq7u4GTD1NXKrqfqsdDpN93ACdaVr9SRWsnHEUXkNRzaj1vVrpOOHg1
         n39DtOW2pNaJ7lcUooUbwUj0a72y++0c8M2k9G31X+ul5wQCfoLuXanHB1vPi2zFExrA
         bEgAUhdtaNQXZKsVpJ0n7ThpOPQ7+Ax4wbI/I6qaP78xT2GNFef1OeeCWf3Myc6Jij4O
         Mwkg==
X-Forwarded-Encrypted: i=1; AL+hErF11sBwVv82fdLtocLX5hUSblJtYYsE9p4X45FxQ4c3IZFN65rW2TeA9VZwBGBuppqDz8by84FfBptDDRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH60upchKF8VpBUWF7A53ePcjH0/IZDjOyMiATZ4bujo4awfKVg
	30Z+0UxIybSOzkYMYy8a7Avb8BqoR0X6rMBLUFeTTX7eUk00JEqJOdA5
X-Gm-Gg: AZFdTZfdanGerh2hxxDbDhnP25OJFky4uSk0QgRZVxQHyejnz4lyZaWHv2WyPMaN4NS
	32DIaimXi+4FzaM/5fDfxOJRD8VtM42a4ihM2hRFKUrPpAoGvKDMSSzQxPg3ur50amUczLIim0f
	ejCbCAeHji6DDHkUz047D7J6zTQgm2k3uC4fOd3ybsWDRVMeYeo9EnOaJbATNEHgc0Z1/f+81et
	I6g8qy+FugWP5cEW5s4gnbsR1MgyYJzD4eZ36tmhBrvFQ6NKcYf9cZS7r7Yz6u+dVtDsakPsuQD
	6HTRPYTvWqWlQePOoaWMIukTAmBVy6w/UuHEFdWvZzIn8tS6j0PMZxrESPtO7lkTo/TVUA/O+JT
	kTqKJSCmjneLp/biPrc5Uv7oq5zJ2YdAsaxUW5mvH9VpA10Y1lta5Ow2RHl5QAPv+HZpm2VaXBJ
	JX50BBhg59wHaZuvxBpK5dSNOxyVSuqv/wUz6JXh1pPv/pk0pftTn/Y2Q38mM4b81OpFE9iC1Ga
	P7Zh44b39anFO8w0UhSkHv3zJI6OhOnxuL//reVMrqnTg444RYByDkm4rIzM07GflQwqDzIXHjZ
	lroqeuZI3yBmhgGLFdDXkpesXjhlmjaNVyM9wVreebHjPt4YGotCTOulM8CPRLs/pOKwyWXOrSN
	2oKF/Neid7nvqttyEzLiMPcgw7lmURi+Bn3dErT1n7lk=
X-Received: by 2002:a17:902:d4c3:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f77237ab3dmr205768835ad.24.1798619065874;
        Wed, 30 Dec 2026 00:24:25 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:25 -0800 (PST)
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
Subject: [PATCH 02/12] dt-bindings: iio: accel: bosch,bmi088: document drive-open-drain
Date: Wed, 30 Dec 2026 16:23:23 +0800
Message-ID: <20261230082334.1664618-3-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer interrupt pins can be configured as open-drain
outputs through the OD bits in the INT1/INT2_IO_CONF registers.  Boards
that use open-drain interrupt lines need a way to describe this in the
device tree, so document the drive-open-drain property.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/accel/bosch,bmi088.yaml         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
index 13f6e3a08073..27f950dccf0a 100644
--- a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
+++ b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
@@ -47,6 +47,12 @@ properties:
     minItems: 1
     maxItems: 2
 
+  drive-open-drain:
+    type: boolean
+    description:
+      Set if the interrupt pin should be configured as open drain.
+      If not set, defaults to push-pull.
+
 required:
   - compatible
   - reg
-- 
2.56.1

