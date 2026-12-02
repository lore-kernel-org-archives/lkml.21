Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233083;
	b=YJMo6tccTppXa0fCdB0cUjDhRItz4HA58GqoanUg79mTgwVFQpKrsZBtO8w3bwPmv+oR
	 Qg/MZJJmOaoLdng0W0hwfpqSEhbFqKNFmby/0dqLaC6TZ4JQrHdNd6GFTU9oUM3hNPPC3
	 vjMKtVPC5BizNZjcxX5JZVGCs4chU0QmSG2UhxxO8Zji5IoZIrKZMHshUTe825K/s1pPH
	 auC4aNBqLvAUKgNFqr7I7aIiiaxHuJfZHGonK+/LsuytjVb8hskkTkkusvMSMTk5gAkIc
	 iiG1dnRcLSayuk++9+kaS2FWYbEsBHY4tGANHsFbtJAHcNBdJdoTWm1Tlk2RTDleJWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233083;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=80QAI7YxrPKN0op+zlfEnr2RYFuKPcKwkkozIM8XW+M=;
	b=U3O9gFDjkYWMKD73alQSrtFquPbjnFR2Fk0xLa+qrJUwAnH1bPOZH/jF8mIk0UqKgIuR
	 R5IAccXWxMhc81KB3eJjrPkvxItKtzj4HfzToLtXcZ9akiovqk+J7nMOSBW9RQQMzeSpQ
	 U2RtndaxcZ/uCslzWtRdhlYwIhOry3x8k1TbCAep7WsSgQks4lXEW8yvIdZjiQFonU0KK
	 efxAI/5cBHelUUWZkrkii8kKDeFbS9qYD1HMX2L7cT7hRnRibUuOFm9jrpOGwXxXSi/CM
	 +e/hgGw3P9XOY4Ba0pQJIz4LwUckoUIlXQsIFQiDhTKXFnixSuZpEhWgRnVHoCYL1oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhkdEttp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E9E606A325;
	Wed,  2 Dec 2026 17:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhkdEttp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796233083;
	b=AssSN/lN1mM/3IsTEWqP02w+hnP94uXk1VqTF+sQVpF7LY7j8rggliwioOlriTsGBUwn
	 BAU/Jk3P8V0ILNd3Tha6ejq2i3j4V3wIxCZt2OpQGcC95N32tJxUkvbahyptAlgp/+7CF
	 pcLfBc8/WTqWV3gcj4yzsIE7VGiq4CuBx18FlsPw1k0AnvrL/d+93OKAMOW/cRKjdG9D/
	 jmnTdLyCBnw5EkDDdPxPUTiSpcvf9kZO+LvWMnv/aZYdGx4/zrDXdvN0F9+vAzH3rw1Qc
	 hoNvGNbogXmFQoOdCjp0FpPcOd6M1062cF6FIFwM0kRxD6qM203YqAMG+8oJzEtFu0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796233083;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=80QAI7YxrPKN0op+zlfEnr2RYFuKPcKwkkozIM8XW+M=;
	b=kU8lv6C36GB8iROja83O+DTlO18nZf63PeT/dmWXLyCKGWjjLTmHNnsWwYcapDEziJAs
	 5nqOU1J66ybDWDR08F9pcWkuUtnOQXYhfr6eVWfRw+WPnoti1iSD001OCgDRyJosGEDdy
	 yAO6c2YcHSpR0BfNcUbYHIzGUnPCnNORU4kvqN/QSi1WtCz969VAkK6QPg4r3J/jNkmYV
	 v+SxKpVqtwd24XEJyZ17C+umNTZ7ZyEKU4EoGf3V5HUj4P8URCyXkVi10tlsso2/E5Y9e
	 2ceQve64RxH0HtEDyzAaTrkh8CthtdyQt4qIzQHTtYl8da4ZPuAarC2fnpSoYJCmk3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FB1D1F00896;
	Wed,  2 Dec 2026 17:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233083;
	bh=80QAI7YxrPKN0op+zlfEnr2RYFuKPcKwkkozIM8XW+M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PhkdEttpn+61n7J9WyiBJrChs2lYJphJeIdHLFRdlz9x5bSh3PBiFN3xMuuX3ulNq
	 mCx4PfKDxVUCBq/S0G9VtErrE3lBveHKwU2+VvAD017Yp0BQ/r9thWa0hOGfTlKu08
	 pTF8B6aBmH1OEBnjXyBAqRMiaLeOQyr2/WgA4yYq9LdB0B23e+D8BTPMXJ3HTy695H
	 4xYP6IpnsCpmnNNiN5PYTadiy23lX+EWeyXX5FGBfaJWCTM7kPCbThjI0/cH5aNo9B
	 K89B1EOYTlYfbnC2MO08fmIs8JEDGUlOawgi0OYECTLAhXXD3bdTfz42RvS6+s2Jer
	 k9Clq7PygRpBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB3C74F591;
	Wed,  2 Dec 2026 17:37:51 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Wed, 02 Dec 2026 09:37:46 -0800
Subject: [PATCH net-next v13 03/15] net: ethernet: oa_tc6: Move oa_tc6.c to
 its own directory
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
Message-Id: <20261202-s2500-mac-phy-support-v13-3-a2908fad2693@onsemi.com>
References: <20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com>
In-Reply-To: <20261202-s2500-mac-phy-support-v13-0-a2908fad2693@onsemi.com>
To: Selva Rajagopal <selvamani.rajagopal@onsemi.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Richard Cochran <richardcochran@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>, 
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>
Cc: Selva Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jerry Ray <jerry.ray@microchip.com>, 
 Ciprian Regus <ciprian.regus@analog.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796233065; l=5342;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=UvLW9OoKkGwPEkq0XWMYdBzJJGHpdMnIHESs//jTKWs=;
 b=/g8bkIJ3gcM1bRhIQcHRSChtBgd9xRcgIJcmsxT/fbeKASV6fYPEXsUyeNrNQpH8t/RTRCmLD
 bn+s2nyL4saAgWTRfdtvKF39eqyA6PtHM9I07uqGQlddtNns6z2JuLN
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Move oa_tc6.c to its own directory, drivers/net/ethernet/oa_tc6.
File oa_tc6.c is renamed to oa_tc6_main.c to maintain the kernel
module's name as oa_tc6.

Having a separate oa_tc6 directory will facilitate adding more
files as subsequent patches will add files for hardware timestamping
and PTP support.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v13
  - No change
changes in v12
  - Changed the commit message to remove the term "patch series".
changes in v11
  - Mentioned the renaming of oa_tc6.c in the commit message
changes in v10
  - Kernel module restored to oa_tc6.ko from oa_tc6_mod.ko
changes in v9
  - Changed MAINTAINERS to add "all files" under oa_tc6
  - Added the missing "if COMPILE_TEST"
  - Added Reviewed by tag
changes in v8
  - No change
changes in v7
  - No change
changes in v6
  - No change
changes in v5
  - No change
changes in v4
  - Removed reference to onsemi in Kconfig files
changes in v3
  - Moved oa_tc6.c to its own, oa_tc6 directory under ethernet.
  - First patch
---
 MAINTAINERS                                             |  2 +-
 drivers/net/ethernet/Kconfig                            | 12 +-----------
 drivers/net/ethernet/Makefile                           |  2 +-
 drivers/net/ethernet/oa_tc6/Kconfig                     | 15 +++++++++++++++
 drivers/net/ethernet/oa_tc6/Makefile                    |  7 +++++++
 drivers/net/ethernet/{oa_tc6.c => oa_tc6/oa_tc6_main.c} |  0
 6 files changed, 25 insertions(+), 13 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1b3698d696ac..a841def286d4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21028,7 +21028,7 @@ M:	Parthiban Veerasooran <parthiban.veerasooran@microchip.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/networking/oa-tc6-framework.rst
-F:	drivers/net/ethernet/oa_tc6.c
+F:	drivers/net/ethernet/oa_tc6/*
 F:	include/linux/oa_tc6.h
 
 OPEN FIRMWARE AND FLATTENED DEVICE TREE
diff --git a/drivers/net/ethernet/Kconfig b/drivers/net/ethernet/Kconfig
index c2b0161d0bec..5758e0fbbca5 100644
--- a/drivers/net/ethernet/Kconfig
+++ b/drivers/net/ethernet/Kconfig
@@ -135,6 +135,7 @@ source "drivers/net/ethernet/netronome/Kconfig"
 source "drivers/net/ethernet/8390/Kconfig"
 source "drivers/net/ethernet/nvidia/Kconfig"
 source "drivers/net/ethernet/nxp/Kconfig"
+source "drivers/net/ethernet/oa_tc6/Kconfig"
 source "drivers/net/ethernet/oki-semi/Kconfig"
 
 config ETHOC
@@ -147,17 +148,6 @@ config ETHOC
 	help
 	  Say Y here if you want to use the OpenCores 10/100 Mbps Ethernet MAC.
 
-config OA_TC6
-	tristate "OPEN Alliance TC6 10BASE-T1x MAC-PHY support" if COMPILE_TEST
-	depends on SPI
-	select PHYLIB
-	help
-	  This library implements OPEN Alliance TC6 10BASE-T1x MAC-PHY
-	  Serial Interface protocol for supporting 10BASE-T1x MAC-PHYs.
-
-	  To know the implementation details, refer documentation in
-	  <file:Documentation/networking/oa-tc6-framework.rst>.
-
 source "drivers/net/ethernet/pasemi/Kconfig"
 source "drivers/net/ethernet/pensando/Kconfig"
 source "drivers/net/ethernet/qlogic/Kconfig"
diff --git a/drivers/net/ethernet/Makefile b/drivers/net/ethernet/Makefile
index a306dae23bcb..e0e86c249e42 100644
--- a/drivers/net/ethernet/Makefile
+++ b/drivers/net/ethernet/Makefile
@@ -72,6 +72,7 @@ obj-$(CONFIG_NET_VENDOR_NETRONOME) += netronome/
 obj-$(CONFIG_NET_VENDOR_NI) += ni/
 obj-$(CONFIG_NET_VENDOR_NVIDIA) += nvidia/
 obj-$(CONFIG_LPC_ENET) += nxp/
+obj-$(CONFIG_OA_TC6) += oa_tc6/
 obj-$(CONFIG_NET_VENDOR_OKI) += oki-semi/
 obj-$(CONFIG_ETHOC) += ethoc.o
 obj-$(CONFIG_NET_VENDOR_PASEMI) += pasemi/
@@ -105,5 +106,4 @@ obj-$(CONFIG_NET_VENDOR_XILINX) += xilinx/
 obj-$(CONFIG_NET_VENDOR_XIRCOM) += xircom/
 obj-$(CONFIG_NET_VENDOR_SYNOPSYS) += synopsys/
 obj-$(CONFIG_NET_VENDOR_PENSANDO) += pensando/
-obj-$(CONFIG_OA_TC6) += oa_tc6.o
 obj-$(CONFIG_NET_VENDOR_ZTE) += zte/
diff --git a/drivers/net/ethernet/oa_tc6/Kconfig b/drivers/net/ethernet/oa_tc6/Kconfig
new file mode 100644
index 000000000000..ec2787eae4b1
--- /dev/null
+++ b/drivers/net/ethernet/oa_tc6/Kconfig
@@ -0,0 +1,15 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# OA TC6 10BASE-T1x MAC-PHY configuration
+#
+
+config OA_TC6
+	tristate "OPEN Alliance TC6 10BASE-T1x MAC-PHY support" if COMPILE_TEST
+	depends on SPI
+	select PHYLIB
+	help
+	  This library implements OPEN Alliance TC6 10BASE-T1x MAC-PHY
+	  Serial Interface protocol for supporting 10BASE-T1x MAC-PHYs.
+
+	  To know the implementation details, refer documentation in
+	  <file:Documentation/networking/oa-tc6-framework.rst>.
diff --git a/drivers/net/ethernet/oa_tc6/Makefile b/drivers/net/ethernet/oa_tc6/Makefile
new file mode 100644
index 000000000000..c51621fae8be
--- /dev/null
+++ b/drivers/net/ethernet/oa_tc6/Makefile
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Makefile for OA TC6 10BASE-T1x MAC-PHY
+#
+
+obj-$(CONFIG_OA_TC6) += oa_tc6.o
+oa_tc6-objs := oa_tc6_main.o
diff --git a/drivers/net/ethernet/oa_tc6.c b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
similarity index 100%
rename from drivers/net/ethernet/oa_tc6.c
rename to drivers/net/ethernet/oa_tc6/oa_tc6_main.c

-- 
2.43.0


