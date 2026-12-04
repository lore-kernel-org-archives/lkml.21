Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356676;
	b=MhGvahlVOeCINWRg5AAWK5TfifdORCzlXiwS/dV3uQs16VOICmL/rcAYwaUIDJIVvlDa
	 pFvceATxRUqtBi+EOsmeb45HTbJbKeg+Fe+auz4WNcLMb0ObENfPP4aWzuH7f/d1EmAez
	 axFiX5ejGWtWP+MnPdknDLBskQXLo4foOVG464Pbn7C9QDwjixYqLPB3eyKJAnKJjkG8O
	 kUdQUaKUatGjVihGwoOfmQ52E6uttnS/bTKvyE6Wz/uROxlrQewFo4Th/pZsYS2UJIFbr
	 ZKyesH8JmG0HWjLNBIlNKgtXXUmxgBsoE+pIrSap7a0cBjq8+MQkEIW8rM4M91a+Ggg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356676;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jxfc+nVgxzx2SYCj3NHKv5rGfO8/CL/WrMrlVEv14FE=;
	b=pAu9uspIOwFa8RKf1azGawiUrV6tP4CAKkbx2M310VoRZROrNoO8wQ5tRPA/9PYCPLAa
	 7Zy416VDGMbrfqPm/xQQ4ADufzVON9SA77vzUPUfb0Bgv2bKgK/I880KE5rGridr9uTW2
	 3u9hFTnHHfLTp7/zxMHHnjfzQck7tFs3BOQdNmA6hR9RPQHXPKFubCg3sGGUBNaMmhr3g
	 3G+twPNVA9/lZJDgwWIVHa7ixJ1emuGpbzNUVkZ37/xIvlnTZp3559CNn1O6A9ESX2ZXd
	 NMOCw3HGEqmLQA9yTmidhZQy2a6ppwf9WKzPPjLf2dtnq75t8LLAPpdmFF7CO5NbZxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a93r4kmV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789EE606A338;
	Fri,  4 Dec 2026 03:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a93r4kmV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796356676;
	b=i4b/h6/KNp+TPFNC34OWrx48BZosGC2vmr/9ri+9B78Dv6pMiNbvIhARu2D4Ny4s9e1A
	 rE7YdkH2CcWGqIrkdHw8APSHPxYSGCWc0fA3LJryaOx49zXhGItJWMMz7wY+5t878CjOX
	 R6u7eSxjaD4a0Iv4HSRDxNtfOzdvuoR/a955w4vqLfsIpBoN/RDQEExmybjKWCXjGfiFY
	 /O66+xUBmJ0OJBYrVeZ1EvkjrmFvunE1fn04YdQGAv4BxyEemjh6MzvgunaXte2vOQ8gA
	 p7YTWFiR84imYDuAhzDsHG3JETvl81xi9Q+KoPgfxBlRKIcjPDso1UtW8mgtGIBTY3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796356676;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jxfc+nVgxzx2SYCj3NHKv5rGfO8/CL/WrMrlVEv14FE=;
	b=uvLOSU45sxzXT9eOk8m3AylAt57Z/t88iyBUAD4JQK7cU0Wt2txTot491G1XjXXvE65c
	 /RHcGJr/x/XlcJZqFJygPf9R7cWevaeX6Iaw5aQVfj0MTgLTD46G7ogxLO3cSFtUh704G
	 nrdG0LPPuQ8BFbZ7aUzZNL7mTdkQ4V3CCcquKHq1PQng2w9tSNP/3ZUFghNan6tgzrJ61
	 T5iPCy8K2MKlcZMnTqZ9VT3ct5Y5apSMUKHvEF0BiW1fEBqptIRNl3yexbNVRawK6DeGU
	 pZdu/kYMVs/s4bh6vfJC+8Upe5O+NVI1Yr6o7pYlUrtnpBH1NL1WXOBnfR5hY/nowDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F3F61F00931;
	Fri,  4 Dec 2026 03:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356676;
	bh=jxfc+nVgxzx2SYCj3NHKv5rGfO8/CL/WrMrlVEv14FE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a93r4kmVnPxc8lD3CivntzQhWiyvtD18jogrb+FBhLg448rHpE02Is4kQZ+jXHVDv
	 PqkfU9TWE1AM/Qe2qHvNEburaKGM9jd8t5KlcTsk7/A6vvwz9yaCIDBAGyzY1xAF5+
	 WSub4kzoAvbZSprE/3XMXTLWU+7NzBOqKL5O81OM012BVC5SgptCJ4h82rIVXqpbz4
	 mJMAIkqBO1ICdnPBnl+m3wtmFcIOX7SpkwZ+yU/nr30BU8h0ADN8o19BgxpAESbTwH
	 6Xzg+LpR2Ml9Dd468FCwz0xUdLybH2nAIPIEy0q427NQ07VrUwfM+4BkRKQ1nno1X/
	 unsSm7H8NOsrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB4B94D8E0;
	Fri,  4 Dec 2026 03:57:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:57:55 +0300
Subject: [PATCH net-next v5 3/3] MAINTAINERS: Add Cortina CS7542 MDIO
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
Message-Id: <20261204-b4-cs7542-mdio-v5-3-c9b9b51bf58d@gmail.com>
References: <20261204-b4-cs7542-mdio-v5-0-c9b9b51bf58d@gmail.com>
In-Reply-To: <20261204-b4-cs7542-mdio-v5-0-c9b9b51bf58d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796356673; l=881;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=cT1PU2a9ea3QAV0MvAPaIO56aHuFVWC73uNrGpyFj18=;
 b=ayJF4f1RsuEuCnQexynQbmrZib+zfLs7gwmUUlrVBww/lWGXPLNeNY9UkDVdZhyUcuMh+LYye
 F9l7GQFe0N2CHjZeniy2GwdsK+hxpBphGdd50uZAzwdn6eLrL8fnorB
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


