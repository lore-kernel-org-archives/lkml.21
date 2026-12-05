Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796500307;
	b=EkIT2s2Sre/wX/T6lr3kMV5Itg3BJtKcqnKtngD0t0c4YodK8UzcuDeBzhVrBF6e46KN
	 ku4gVUXGfnoQlYPYdATfVm7sbFLbTCAL9tUQquCYKNNrb1mcnJ3EhjVMd4lUnTzTUwOQZ
	 Anv/lTrKb49WbL+WTWEUL6i6+sqPyj6/zY/Ps/ZOOsR2q5BeWWxvLhnpVjKFsrKGeTWZ/
	 MwcA0IWhIq3sDIBcya57vD8Wqt/hsNZ+aaA/l9Vr8FY+cG8uJbI6bSRW5B6q5djgR5+ua
	 yujraY7L3X3h7MTKLYjk/eqCHzaE1emFDOGEAwAV6FojBIw/AdKCy16Tj8AIpgPCGFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500307;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bs/Fh7oCKP8sh5SQTBnON+61pPlxJkgKobmb94FRxMM=;
	b=x4BK0IYB/qVrnCBGXjM+1qHf6Wm8v9kHe1eftRXvIok0t6mMDnuf7hYI1SI0KWvnNbUH
	 JOAO1PiwCCLNL1dcqGegA6rg3R54SDz3AxhNiCGSt/q3t7a5hbgXyZUBAkOAC1dKMrHjA
	 0SIq5szpFQdGZWY+/ZDXOohcJqIZ34BXLs0Z+XwEq3OiW9u8nWSTJFJcmIyt625YPGa8B
	 qK6x6LqKyzUNrerqHl3+hz6+4XRJh2mvNJNW7Ahhe0Iil0PC0Fryaawh5/rGFx+Hg4ZSy
	 TKdYwD6xhwh1O7ioIrUImoiOhVFSeIIH+PhpJ7+B3SBwmohm8xxEkvqTZj1rMZiE/tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Iu7j0Y5/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544F0606A332;
	Sat,  5 Dec 2026 19:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iu7j0Y5/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796500307;
	b=K6IV9rSjb4v65Xnx6/DZjGL2V+ToSnlC0+Y6GaRUkZzyPtl9Ec3wNxdnJVmfXdRg56JD
	 lESCbQuGiYQh7iPcrWsnwHDPz1SaWWTx+Ahjgoev7npHCmMhMD03shyzk+KmGITbKY3U9
	 +pY9Nsf3RrN3MEcNmCHyhQFoaMLSYkYT15tJCfzgjXfQi4lgAilowHmNratsYt1R4aPo0
	 9nj2bjCsD0MWH6/ZBjs2hunAsmsG/hJ9xFwp4YmGGDj1MQJW3dF+xTtHXaVoLsD6Jo1s4
	 aSkVzb5OoyQA/Bcf5c6cOsBk6lw9LFYNce3U5mhIkAmSJA+dBpcKLPxQhfhJGcG+mrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796500307;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bs/Fh7oCKP8sh5SQTBnON+61pPlxJkgKobmb94FRxMM=;
	b=HRhiIqoAxSLB1sHM3DIZRnvAQhQUBsKrQv+tIY9CxTE732fvcNOJ1IFKnVaETeft6kjd
	 HB2FS1EjOJPs8zr35v8J0MDbywhShN/4Gye5GEUlUClsiT/4IKDWfumWNKX1L+w0p0jap
	 HuQupro9CnnFUY1unj3/qlzjp6vAYugIaCAsloIwadKxQo4bnaWVK/mjnQd1XpiO3yGqb
	 07h4fKfw4I/GJ9HWCPv3/o94wzny+M09PeF2ivi3pZrOj5lFAq1KDfwCe/Q6rURztmzr2
	 OgzYGrYkLMhnm2aJ//uN6kmrZu1Vv7MXZvmYN0CWcfWf2g+0OAdzqzhI9saXfzxSBwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 171C21F00A14;
	Sat,  5 Dec 2026 19:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796500307;
	bh=bs/Fh7oCKP8sh5SQTBnON+61pPlxJkgKobmb94FRxMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Iu7j0Y5/F0lK83NELyVDHvWLhnGn2OyEMhi6aGDnJ0B0OmcLYUcBMlIP2oKQVqt5h
	 XdsY/3IGtUrnfLgdM7qmACd21AaPNM0EhMdDACSJQSh/vNKT6l9mv47iB50hWiXlOS
	 8sWuILJTLg7bRcgNUb9OxjP3E+yndDkaN7AVEve+PmwrZ3cqE2EzQeiNXOLSUjtsuk
	 X+cQ9sODe1t0LB7VCj8uBQSF9ChdHU+nTYRSyoQqnr25Hg0IFSzs/CPYG/ZzOtOonT
	 oi39/IBxQYtxl1SVffPaTo3LsTlifcaBhMpWAHJHYgrmewQusGY4S6aJec/i2WCbHI
	 0wz7uCiq2Fquw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97A9650474;
	Sat,  5 Dec 2026 19:51:45 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 22:51:46 +0300
Subject: [PATCH v4 3/3] ARM: multi_v7_defconfig: Enable CS7542 board
 peripherals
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
Message-Id: <20261205-b4-cs7542-peripherals-dts-v4-3-f4e93d42533a@gmail.com>
References: <20261205-b4-cs7542-peripherals-dts-v4-0-f4e93d42533a@gmail.com>
In-Reply-To: <20261205-b4-cs7542-peripherals-dts-v4-0-f4e93d42533a@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fil Dunsky <filipp.dunsky@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796500303; l=3976;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=mxj9muRIP4Lga/taMpqB9MgK240wXLSu0FeElG/4A4o=;
 b=Es2ZNzb68wF+uCvI7dIt9L2+4kJbjZZULSfpLpepY2qD5l/FtNP2BlcZnNxHvF0cHKFEkWtCD
 EtQ2ngSvDdwCR4f3kSHFnWpAxkJVAtyez6OSIVmw0cuMqX9GM1+bJ7B
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Build the shared providers and boot-critical storage, watchdog and
network support for Almond+. Enable the QCA8337 switch driver and U-Boot
environment NVMEM layout needed for its factory MAC addresses. Existing
generic ath9k/ath10k and xHCI support supplies the PCIe endpoint
drivers.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 23f1443599..dde9393bad 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -177,6 +177,7 @@ CONFIG_NFC_S3FWRN5_I2C=m
 CONFIG_PCIEPORTBUS=y
 CONFIG_PCI_MVEBU=y
 CONFIG_PCI_TEGRA=y
+CONFIG_PCIE_CS7542=y
 CONFIG_PCIE_RCAR_HOST=y
 CONFIG_PCI_RCAR_GEN2=y
 CONFIG_PCI_LAYERSCAPE=y
@@ -203,6 +204,7 @@ CONFIG_MTD_CFI_INTELEXT=y
 CONFIG_MTD_PHYSMAP=y
 CONFIG_MTD_PHYSMAP_OF=y
 CONFIG_MTD_RAW_NAND=y
+CONFIG_MTD_NAND_CS752X=y
 CONFIG_MTD_NAND_DENALI_DT=y
 CONFIG_MTD_NAND_OMAP2=y
 CONFIG_MTD_NAND_OMAP_BCH=y
@@ -252,12 +254,14 @@ CONFIG_B53_SPI_DRIVER=m
 CONFIG_B53_MDIO_DRIVER=m
 CONFIG_B53_MMAP_DRIVER=m
 CONFIG_NET_DSA_BCM_SF2=m
+CONFIG_NET_DSA_QCA8K=m
 CONFIG_NET_DSA_RZN1_A5PSW=m
 CONFIG_SUN4I_EMAC=y
 CONFIG_SPI_AX88796C=m
 CONFIG_BCMGENET=m
 CONFIG_BGMAC_BCMA=y
 CONFIG_SYSTEMPORT=m
+CONFIG_CS7542_ETHERNET=y
 CONFIG_MACB=y
 CONFIG_NET_CALXEDA_XGMAC=y
 CONFIG_FTGMAC100=m
@@ -300,6 +304,7 @@ CONFIG_CAN_C_CAN=m
 CONFIG_CAN_C_CAN_PLATFORM=m
 CONFIG_CAN_RCAR=m
 CONFIG_CAN_MCP251X=y
+CONFIG_MDIO_CS75XX=y
 CONFIG_MDIO_MSCC_MIIM=m
 CONFIG_USB_PEGASUS=y
 CONFIG_USB_RTL8152=m
@@ -409,6 +414,7 @@ CONFIG_VIRTIO_CONSOLE=y
 CONFIG_ASPEED_KCS_IPMI_BMC=m
 CONFIG_ASPEED_BT_IPMI_BMC=m
 CONFIG_HW_RANDOM=y
+CONFIG_HW_RANDOM_CS75XX=y
 CONFIG_HW_RANDOM_ST=y
 CONFIG_HW_RANDOM_QCOM=m
 CONFIG_TCG_TPM=m
@@ -423,6 +429,7 @@ CONFIG_I2C_ASPEED=m
 CONFIG_I2C_AT91=m
 CONFIG_I2C_BCM2835=y
 CONFIG_I2C_CADENCE=y
+CONFIG_I2C_CS75XX=y
 CONFIG_I2C_DAVINCI=y
 CONFIG_I2C_DESIGNWARE_CORE=y
 CONFIG_I2C_DIGICOLOR=m
@@ -480,6 +487,7 @@ CONFIG_SPI_XILINX=y
 CONFIG_SPI_SPIDEV=y
 CONFIG_SPMI=y
 CONFIG_PINCTRL_AS3722=y
+CONFIG_PINCTRL_CS7542=y
 CONFIG_PINCTRL_MCP23S08=m
 CONFIG_PINCTRL_MICROCHIP_SGPIO=y
 CONFIG_PINCTRL_OCELOT=y
@@ -492,6 +500,7 @@ CONFIG_PINCTRL_QCOM_SSBI_PMIC=y
 CONFIG_PINCTRL_RZA2=y
 CONFIG_PINCTRL_RZN1=y
 CONFIG_GPIO_ASPEED_SGPIO=y
+CONFIG_GPIO_CS75XX=y
 CONFIG_GPIO_DAVINCI=y
 CONFIG_GPIO_DWAPB=y
 CONFIG_GPIO_EM=y
@@ -568,6 +577,7 @@ CONFIG_UNIPHIER_THERMAL=y
 CONFIG_DA9063_WATCHDOG=m
 CONFIG_XILINX_WATCHDOG=y
 CONFIG_ARM_SP805_WATCHDOG=y
+CONFIG_ARM_TWD_WATCHDOG=y
 CONFIG_AT91SAM9X_WATCHDOG=y
 CONFIG_SAMA5D4_WATCHDOG=y
 CONFIG_S3C2410_WATCHDOG=m
@@ -1018,6 +1028,7 @@ CONFIG_EDAC_HIGHBANK_L2=y
 CONFIG_RTC_CLASS=y
 CONFIG_RTC_DRV_AC100=y
 CONFIG_RTC_DRV_AS3722=y
+CONFIG_RTC_DRV_CS75XX=y
 CONFIG_RTC_DRV_DS1307=y
 CONFIG_RTC_DRV_HYM8563=m
 CONFIG_RTC_DRV_MAX8907=y
@@ -1097,6 +1108,7 @@ CONFIG_CHROME_PLATFORMS=y
 CONFIG_CROS_EC=m
 CONFIG_CROS_EC_I2C=m
 CONFIG_CROS_EC_SPI=m
+CONFIG_COMMON_CLK_CS7542=y
 CONFIG_COMMON_CLK_MAX77686=y
 CONFIG_COMMON_CLK_RK808=m
 CONFIG_COMMON_CLK_SCMI=y
@@ -1223,14 +1235,17 @@ CONFIG_PWM_TIECAP=m
 CONFIG_PWM_TWL=m
 CONFIG_PWM_TWL_LED=m
 CONFIG_PWM_VT8500=y
+CONFIG_CS75XX_INTC=y
 CONFIG_KEYSTONE_IRQ=y
 CONFIG_RESET_MCHP_SPARX5=y
 CONFIG_RESET_SCMI=y
+CONFIG_RESET_CS7542=y
 CONFIG_RESET_TI_SCI=m
 CONFIG_RESET_TI_SYSCON=m
 CONFIG_PHY_SUN4I_USB=y
 CONFIG_PHY_SUN9I_USB=y
 CONFIG_PHY_BRCM_USB=m
+CONFIG_PHY_CS7542_PCIE=y
 CONFIG_PHY_HIX5HD2_SATA=y
 CONFIG_PHY_BERLIN_SATA=y
 CONFIG_PHY_BERLIN_USB=y
@@ -1264,6 +1279,7 @@ CONFIG_NVMEM_RMEM=m
 CONFIG_NVMEM_ROCKCHIP_EFUSE=m
 CONFIG_NVMEM_STM32_ROMEM=m
 CONFIG_NVMEM_SUNXI_SID=y
+CONFIG_NVMEM_U_BOOT_ENV=y
 CONFIG_NVMEM_VF610_OCOTP=y
 CONFIG_FSI=m
 CONFIG_FSI_MASTER_GPIO=m

-- 
2.53.0


