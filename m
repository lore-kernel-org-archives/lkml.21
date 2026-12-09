Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842603;
	b=FD+3Asi6V9k59oSxtTZ04DChhGoedyAsGRPoe+6Y4w1QABZt0SpP5oJ6yizfECgt4fea
	 1S5HbljwrSlw4W7j0uL7G2G4Tq6Agzz8EvMeXdeNMWKm9+mk2VZT+KgUFO9MRVOBbOrIE
	 jBAdhQqLDYj5UXE2nmmcP9WdtMxo1xXgSUnAus0qKY12PDzxS9k8FfkSB9x4QcrLBiRdD
	 mBCqlZHG76hM9U6I93oSjwdDGit5KN8FRCtIJbRXp6aunVRKGnGmxrPlr4wKzF4B+LK86
	 514EwWCagqEINDid1nYdjHkGvuQ+Erw0aaj+HPJqin4jEvLeHFzQLoU6jca73tOo04g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842603;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YovYtpIplOfj0EN8WdV2DzrNcKlTe294T852RePS3j0=;
	b=AJ31lGPTfuahRPHZQmxdzzgTeYK0LvJbRb0zdDuU9XN/iRu8GrYccGzd2M/RRgjaOwCm
	 vYpGmYxCzBMhPYVjTPoU1ibIO2D58mbguGIkWCUnlHTpZrLeNTFn/yhndxF9eeSt98ETE
	 fIAdqcj8y9RTOcuinnsYKfkvaVuSg7ZZ6IANRTdvi0D5lwT3QXDAGKuayXEM0vUCOc9+t
	 /7NldSgOHutVpyhN+JuSFZpiYTzRRMxbk8HpcXTulAxS64BNHnt8MKpJrDU/c6rR4zgye
	 YhPrXTPnLW+Xc0Qj0oUJap4zKZm6uDqqbTAQRex1fnhVRZFoyq7ik4xK6pvslev9oIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpm1d9Tb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6533606A6AE;
	Wed,  9 Dec 2026 18:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dpm1d9Tb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796842602;
	b=G1aF48jv+CT1od+7bojur7d1+CC0RwZkkZQIDw97bKlA6GrbqDd13wi+SzjPaAZwyykJ
	 4DvQGrcjnpbUeb8gIlqg4D1iQaTnpWh992bkM670xrOUrCZ7Otec2ohIsENB9CV6/HiRB
	 0CwxlAmXEoVYG1l/ILL3tGHRxIBwQHcTvAo06fAmEECjoMO52WM/hlZDnNQdtHjaXg9Ad
	 1vJHssjlM5IMuJZgOAT6yuWnhD63SHm82iPEEq2xeY0veiVei9FWrSOnvQI0a1PJcccwC
	 XGsoh0xWqG+stXZjCSIoCDlmL19S0jsXiGmN0wtSkqDRDg/bvpO1OiOmRyPr9J38vfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842602;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YovYtpIplOfj0EN8WdV2DzrNcKlTe294T852RePS3j0=;
	b=kQ4NXlv/7R9qxsdPjSlNo3HU9ONSgoirwW0P9blbfFfUujha4wPymKrjhV1prIQzdZcs
	 1RE7amolkFBBLESe5UjcsEfcREEri6GcPR/WGsHdgDXeXsD4laQP3n235I3iTol29yDTf
	 BbqA8b7VhLgLMI8xr4VnrjyjgKW3altYGFOoNa7flPNY03cQzsmZh6J1nOpUlHsx8nPrX
	 LYHwDGd8ZwT05lGUHKN65WHafUTfM89CAzal4AN06xHLtIXDtnipSTm/nAM7C4KvHdvVH
	 qs+bLVcoEAPp0vtiB8Sja93I6BTfdpxIPrUH2Ww2VSxFQQu0gwKfdrReVIv9EKJLgbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 276141F00ACC;
	Wed,  9 Dec 2026 18:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842602;
	bh=YovYtpIplOfj0EN8WdV2DzrNcKlTe294T852RePS3j0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dpm1d9Tbw9DmfZH+xa3MDKL/WDH8xtykfRtOkWHP47FNOyYBH2FM5ChS+ul110tpv
	 pwmLEZiXG4XQDZgnGhs4kfy4DUkaE8D7OXyYii4xVnMqo8jrjo0LffCYgSZgQ8JqnZ
	 sp2njlnJN4WLrzej/NHPnoou5dBBXqVDjzbxIZLCUA3t/5zPjLg2UsNzkJSDXZYDq3
	 gWHUlQgKbWwBQ1AL4FzwPB95hYwl7DW1pjjU4aQVoqNMEt/lb+OoHuFr0kyJ37F+oP
	 rsuKW1zYSHfvCjuMWmRFgKW+sOfNsNmxX6Q5lX7AGjMMVE9Cq7GetPHbZ0rtzO/B1n
	 /Y6zbN1LxPmYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 88A3051B21;
	Wed,  9 Dec 2026 18:56:41 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 21:56:42 +0300
Subject: [PATCH net-next v8 3/3] MAINTAINERS: Add Cortina CS7542 MDIO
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
Message-Id: <20261209-b4-cs7542-mdio-v8-3-d94db449281a@gmail.com>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
In-Reply-To: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796842599; l=887;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=nLwQJP/UhelgqN64URv+w+zJr/kjQGWkSCaIM/mIwhg=;
 b=X20MzQB2q/EU12l1VSx+EeWtgnrHTVCg1+agTgamCOCLHtU+XPMWf2ts8DaEva4OltPUbftJK
 DnnHZ+uzP2kAgmsnryDWT7ovTefdYKcjo7hAItMIPUtQUppWN5vODSG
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


