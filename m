Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812279;
	b=m8w3aGYc66296ZGpnssWNB+PDjhLtT89eQza8w0uYTXhNBiQSv9TBuzulq4vPH6CWcif
	 nX8yM94TqGCKqKkqi8TimzmS7d+CcnPo1ce/yNIs6OChdOYo0zL3NkjBjPKaoxFLNLxoS
	 aMC4eFe2T8PCKOHlh0TuZbA6FMjFHYV2vxWj7ckGKAzXjgGvENjp+l4BDV9PN8IBXu+9c
	 o5ib8oGdmRnTJwR4wIvxBadoZyoJwWdTt8MbFhzQMUvDMDKNxzN9z4T9LVCcV8O2bovaO
	 DCObAyLjk/YkBAxGf1uMpvgdm+HiFHOTD5h9VRwRMiFRnkY3lLGbRMQNeSGCd+Y2OMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812279;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=Ss4bpNmXNCLirVZbZYOhFJ5+bVxp0S9ubqgZ0iMJl9ZHd+R8HUVpbvkSZodK7E8tLnu4
	 S+KcZ0baGcWeRJnt9ejcJExJZo0qyKJ0nx985PIAZKNVs4obY7oAd9R1xC50rFkmq2Gje
	 OgTD7PscS7ie86TZoau/9/QiDomVdowm2CBq/pK1odJpxey3eRCexvx3xcKrXe9ejJdhK
	 CwhSj47N2eZUvHX00gITtEZlWBJBd3ZhYE1F+EtzqzMTU67xWYZypZg8HU5JvvtdI4Lz/
	 XDbQGRspTHXptV1NWfQffJsRrvwnCF8efDlV4XvY2fBT+Vev6S0tV6op2kwZ6N4PQ+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpYwqk0m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8622606A335;
	Wed,  9 Dec 2026 10:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpYwqk0m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796812279;
	b=IfKYb0puzOJp8yYld6Ce7CetGJ9YbRFjkzHyDnd7cR6+urEXsNbLZeJuLXxHW5DtFJGv
	 Hwz45ZVasGHGoKHnQq/pGHwmuc+O2LbL+kkSKRSJrS3X1mBhKggIfoBkiVNYqHkJU49ee
	 /UFrqyL+Cauc6rbge4jPdacAAkhgBY+KH/R03OYTuRmxllZf1605J5I9LgfEhOtjvpLj9
	 pir6eXQ5ceUF0SCrKp3OMIEKbvDPsn8NYMGyEls5IJEqAVTlq30IBkxHlliVD6x4gmxYp
	 2CEDphWMHPafnnC4S0cuJGGg2WCO69uJ31AUaEvsY/fMo0oTEHJlfbii+rjBMe6LeQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812279;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=rxub1eCPpAzWP1nm2DfP1sUwU0ySzmvztSVq8nePOKeNfdLruERhe/CaUhNHwZTDM1Yc
	 +rFZTOjX1tgyOqQSx0ym2wnbW1rv3wyXBpn+hZzEMCvXvMUYEjxUMPtAZoYz+9vuDiDoS
	 6Des0TWyQ4biZ+pP8AEFA4Yt2d3n9bzuOJ89O0ym5MhXO8ElkTBoOWFDJeBLSXsOkVTer
	 /+mLhG7MZD9PJOPfKQhl7XpNZ2EYWyhu4Os/HTc8GGHBieJoE7pnwC+xf4zNakt/uaBkN
	 0vEYprh7SpQnMSqhdBFm7Sx1jFD3KT+5NKz9MPUxm6nOaIATo8RokcY2Ec9pFSLLh5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD9521F00A07;
	Wed,  9 Dec 2026 10:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812279;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lpYwqk0mvgWkVizZkdrFUCa10b4gJFBSD7TAw9TDz/okyyHuKLYCPopx/cnr5aknt
	 0OdVc47SyeClCebNCcLH8WYrNcTrWL7TrMzSHewSROvWWpJD5wQB3HMoXjjZUZ0fY8
	 4s44Rg+Oz3IRCLDtW2riwyr5A+GXDDsX8sIXAqOwYtFLY0jx02b75lX7uH+MnhVBNL
	 hkjxu8oPA1aryJvgAp9sR3Ujut6Krgod7qzBdhtr3v/Sk9/q0k7KoPPcylZshXwJNd
	 S59NlWiKIRwbbyZaKQ9Okl4l9IH0OHP5lGqh6tbNcu5lVhRR4ED8epfXbz3mXl9vUe
	 sH+fbrlNSKMog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6BF4651861;
	Wed,  9 Dec 2026 10:31:18 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:31:20 +0300
Subject: [PATCH v14 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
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
Message-Id: <20261209-b4-cs7542-nand-v14-4-4f422ea36109@gmail.com>
References: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
In-Reply-To: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=850;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=EyojFntfnoxwVR5BME5tIS8SPb72GlyivxOBp0XHe0E=;
 b=1ti+2V6ztTtZDmI2R8Ndm4gywv5nV3ygKhEKpXSR7F5Z0pPfkhpI/R196nAS6H0lr5MJtkmAr
 Y8YgRPUZmyMAcQ44+rm7pz8z94TnnEFFTrXQBam5kw61/GXBsSJZNnV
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
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb..ae3e2137e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
+F:	drivers/mtd/nand/raw/cs752x_nand.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


