Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630085;
	b=pZ2gvcNpuoiUPR1Gst4+lb0jGC48QE66SBJPq3tk2xNeWSIvn0INYKHl54Da9jVRk+Ux
	 dKCL4HGAAz3yJzCVBQJxoXLod/1cLQyJrIqHR4C5gcyDF6oh4NzUse8LySrTaI+puXWt3
	 DqPW7HAhFm5SwByv6TsdpqGPtSxtG8928IJjgjYfLWe7/FAgLkE8IvMEcmQ982Sq0Zt7K
	 GWXSBHXIppk1Q/lMwSZv+CSBxUgAjhu4AuciiBAYwFKKMro5cmntAl/VOC+iMYC7/PBYK
	 wip3/KGRMcW9PIU29pfWJeDdfw7Mpj6dQARgdiDBedo0VEjQ+Y5YZJvGz1LOFu/RV2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630085;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YovYtpIplOfj0EN8WdV2DzrNcKlTe294T852RePS3j0=;
	b=SdGLs1g5pgjis1JDPPEz5Ul9K4LzqLW2B2x3i2P2OgRyvYG9v8dNmvH1hEFHcPtHUdCz
	 T7TmJFpmKfnLlwZSORJ4jleGTYgyG00TnGPG9lhOFksOCmgH1DtmZrKPfd8tYzV0EtxLH
	 ZznzeEX5Uz6I5TQIiyDuXbR4fq7Wp6ANhx5pc60T1hTumgUgjU1b9ehX3Sn9YdiCaG7hm
	 DhU1P8a/LSOz4xwvSJVvZCSGrSFc8Y9xURLfdYWqh1Vy9feqEVgVH0VrI4HaUGza8jGo+
	 NEgNa1QN0yYLnRoRYbrCDet+wAISHlT1fvz5FekXFKfSYgc9lC+rWjYmic9tr783Veg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krmdqsSQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE09606A33A;
	Mon,  7 Dec 2026 07:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krmdqsSQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796630085;
	b=Ef7EYscQbppeaT+zOMTnwNmvEpTg1y9slk4NBFccM8T/C686pCbvisg/mJ+PdUoOGb/d
	 YqNxf/rFKLJq3n3dSdtofLaVEbHN3uSv+juhS9/BimO0AhO8aEFvNsgUdwckyPAT4sMYz
	 P1OaJrwknokp0AaUQ7e4VJGfRK+9cNPNF/mK2F60Jj8cncfSg1CkTMHf+Dgtq8pdYEkKL
	 SCug97JpHLC+HqgVkZlMiE2nZdb+y+3Y4pKT5Yq756znCtrW/0a7MdLieIWGdHntYZcWF
	 ft40ntM/aov4YI1l1erjPSSJa/avrqH4grpPl2HiOKLevX65vx7iqC/DvkVv5VUTzZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630085;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YovYtpIplOfj0EN8WdV2DzrNcKlTe294T852RePS3j0=;
	b=LRqz+kJSpPKdRmdkVnWPhxXHyO1dH1jXn8+98altmzOH3SMSrrmksLBf5EMQeIE7x0gB
	 5opexbbBouzI3QHZmqeymYwPKnUnR6GKWSiMixD1diEIfJdhepbMKzxAv+r+ZUeIVvpFy
	 gFjA7JYaTGKVrmq54p1GxLUnUeN8QchjcL89+GhLjRQ0dU8Vv8uJgImO0HIZ3E21DhoVj
	 /Vl511npIpE3hYnImU6/jakQtjlehtg1KTRoY3O/jvWsBNVNqSFLe+QKSVAdLdP/2jfHd
	 z+16WJ3uyh28kb7e1nfeVu7PrC8iBVRCOas9bSQAOG2EqoGPt0S5QXo3nHTrh64chcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F04971F00A11;
	Mon,  7 Dec 2026 07:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630085;
	bh=YovYtpIplOfj0EN8WdV2DzrNcKlTe294T852RePS3j0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=krmdqsSQjJVLnnXlJPTOLvqxDmlvHZKZ+QKCwfEWTIis+sMaA7DrFzGXMaaN988NU
	 s1ZE4AekOmL2BPDUp+9Dq0/f6pnqm3j5q1s7g6h3K1VLqmI0FgvtTKvMo29bALnzdW
	 KyedeJAG6g0pMyo6aBbhNAC0ueTxhSqNzJGhbJXkpJf7kdJ8umudLLVZrLn6fOG/NH
	 RH34fBLYvo7c2MhtaCEwNpEIWrAUYRoBU1gKUkZ3fAd3AO5PNqiAjLr3myxsSnhxsE
	 +HVEoaJe4tchsr+WLons7SZua5kR8qJBAwO1Ov6LGhkd8OYe02SulNyMw84I0SlxOb
	 PDX8Ko2YQrPrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C6FA50BA0;
	Mon,  7 Dec 2026 07:54:43 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 10:54:43 +0300
Subject: [PATCH net-next v7 3/3] MAINTAINERS: Add Cortina CS7542 MDIO
 controller entry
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
Message-Id: <20261207-b4-cs7542-mdio-v7-3-6c0301b27eaf@gmail.com>
References: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
In-Reply-To: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796630080; l=887;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=nLwQJP/UhelgqN64URv+w+zJr/kjQGWkSCaIM/mIwhg=;
 b=E/tIkve5Ch5/I90I6nwaYwJ2PqsxLmavgoZIeHqk01n1FVClfwSyHwD+t8JTaS5y5y8f8x8nR
 Ipi7lgY4YyDD8mXpGrxYb91aMHQApUpfeClVOZg7/4DSlM0XFE1eKD7
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

List the binding and driver under the author maintaining the Almond+
platform support, together with the appropriate subsystem mailing list.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..ec5053dc52d3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6933,6 +6933,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 MDIO CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
+F:	drivers/net/mdio/mdio-cs75xx.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


