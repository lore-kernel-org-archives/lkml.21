Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796481424;
	b=ptsUr3QaRGZM2LibNOjUpFB3LcRXYLxY4MpAqf9z9ThupyB3y4eYVDBNMkyRkBG9dHEC
	 6+21sPLIE6Sgogowa9Y7/7u54W4KZWuVEFJggUY+R2ooO1G9Ic4uDQn0FKLpxWZpdVvp4
	 R60AsBy+9k63q0vXmqTRs/raBXeWPX0Q3PTzUkZ0NuBFB2QSF+YWdmvt3hb8jZLe04kEV
	 H4noEP/aG/ZS1ewPaKs+yWfZFjeu1o1XGbLrsp5I3uLBHKJgmWNRDJtmpvkNqkooykj5X
	 qus/d5zf7hpsWopVftcOyjllZ+p+pIcjEtLM4/ewcUSLUY9o2bvKDknu6n0dhyuHTgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481424;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jxfc+nVgxzx2SYCj3NHKv5rGfO8/CL/WrMrlVEv14FE=;
	b=dA+Mj02NGdGzA1UU7wuehq+BGuXZh0QyKTQpGFxTmK1/1NRxOv8z5not+6fSWDdLbqgk
	 fgb0JXjRUEDnVpHKRWBrHADIdPxE0bHlHG+QBlmi2skp6FrKMkn01Mv4/c9VI0DaesVhP
	 IZCiAPlLe9AyH6aZC5nC3dpmDhlGvKAsrWzOcSlNuFopmpU3uMEH7lUnUzdfYcsmxfe4b
	 a2++scKBBfKjwMREWKU2zTCvWeHHrq8dZqO3473Ab+3XiLJIIhjySoq86YVnjU4bsg7rK
	 BBlqmZek7cJHR/HGnF/Y0BWZUO0dCLdNt9qshCYugHgrdbJT6qHCq5VPS8VieBXdDDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dipkiec0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5028606A334;
	Sat,  5 Dec 2026 14:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dipkiec0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796481424;
	b=lMwzV2TIYvt2luVckuzgExIzIhKGSICCVMK28aJM0mU9d9OAnyB6HWjBf6kUraSLFWCA
	 XVIPrPO2fcFSl97frZrHo09kUryk2Sbiy59xj0IfBvx51SGRQb8+UNmeuLqUVeMzK87lY
	 kssLWdNs94BnMx5loH0PdgCF4SNJayp/C7557qYz8WqyGd4sdNm9fz1g/UdWb7tkvlO5Z
	 5zuIwB1Jlk2V+vSIX0dVIK9iW3RnvywgWVnO7anVMigfnXuBadqcthBxnjn0frMS2fwHj
	 WIsMVmvPwYqD4uyVn9JvTTATKnpKVAOtSDzOr2kfgHYkqZGQ/uhiDZ51YQAmZ9rM0lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796481424;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jxfc+nVgxzx2SYCj3NHKv5rGfO8/CL/WrMrlVEv14FE=;
	b=0Aeq/wtRxDcDKUBpe6A5pxEkErWcvI2MA6vo5bNzU2ZVZAeFhrrZYU7DjA4x41oi2mmL
	 Tl6vYabb1t1gjWbKllaZ5KqS780XdZQFFznXj2Not7W7QfgSep268TnDvfpkAlBKpjSxp
	 IERZSS+14qPN/b8pCdETS20m0irFF0kgvtlH+w+YwHKoRsuHaf5sFpuF8pmqI8wEvQKcI
	 lYKFup/ITNmTAgpuUjebItamecf56GSkdtg6QqbpbC0lGrqM05nQxTY4EpGmhJXtTOn3e
	 gd9gNefZfPoYyo0kxtcRXGTYXFaTPkB+ys3NT6Ynyshu60yzPAo8gfWMWhvOyvggJcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF0A81F00A12;
	Sat,  5 Dec 2026 14:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796481424;
	bh=jxfc+nVgxzx2SYCj3NHKv5rGfO8/CL/WrMrlVEv14FE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dipkiec0rl2UXvluTUWtlcyzA0/XOBKvTub9hgAAFcKcoYXc8KkNUVmv7PAGi2KQH
	 H7y/MahOCllBygEPAAYuVhGoijTlosEU+/7YcZotu5iagI4Wdb4Etnerobcf4K+uNP
	 a0nm0ujp1BPkWpuTDt2Lo8VP38idCiNypnNXioe6ATZVIhQai9LGlLaLw38Y9YOIi4
	 6FlpE1yXNmG7osSTiDizkGZwrxGQ6Sj1wAGTRZ9UIeHa/IO1Z3LzlE0EWGI0ecvGRH
	 aIDAil+JPcpjQ0GQzI3I3ha3SKFXIkq+EqH/U4EpLI+7QW/nsjnJQnHtAM6rpDvpTd
	 3DxFaJiSkDbZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B5EE50379;
	Sat,  5 Dec 2026 14:37:03 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 17:37:02 +0300
Subject: [PATCH net-next v6 3/3] MAINTAINERS: Add Cortina CS7542 MDIO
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
Message-Id: <20261205-b4-cs7542-mdio-v6-3-228e312ff14b@gmail.com>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
In-Reply-To: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481420; l=881;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=cT1PU2a9ea3QAV0MvAPaIO56aHuFVWC73uNrGpyFj18=;
 b=ZB4tHmXiSMiq6YkB2beDVy5CxvzsMsuFkiq+eHsas741era8D4/9MyZ0kkh7+h8IXPDjqgD0F
 e5oHjVde/dqCQSXNoPBmYh7FaFKn9pWEy0xL2PiGL2Q4a28HTXzXSyw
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
index 9336fa93c..ec5053dc5 100644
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


