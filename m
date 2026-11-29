Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963426;
	b=tnPhW0U/v8rvoren8/yfpat0+FFgOXEyuC5BrMzfluvVXBL85Ef0uNElvt54GZMnF92l
	 kDSpSK8TH4KFbDXrVyY1eUXxk4iLGu3Jl6+5BeFtRmnYCsbO4DvFOza6RJpzYIp/uVreC
	 eKWY1mMJ+ZnsE8uGlwCsztueOX7A9so6v9SdyAjImy4ZAlg1T9646vPkLyENPksl5qPoX
	 xU8XcAmRrpr8Q2m4WSucyacYfsQYDupoem5/CdhT5jT6a5e9rFJW5ZUE2qbjMPECil2In
	 +yWe4wVTE/a9iZG2CmDQr2kDXyBBnJGEse0NZXEta/u1Z7XSKR1h0hOikFybjzXYEhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gz8P9t2wMtlRDaNxgs3ClL+qskvpxIpREufp3Sh18Fk=;
	b=zTgo4wD0ISfZTiVhNaM1F9aKpV19vHCKgEfIs2YS1Q+RGTG4wPVbL2lWpbQqMJc6NXP8
	 KLFP+i1DziOmQLNG9F6OzgntNtpTsWfUfS0XToBu0CVrhSIiOu6rHZhNfenUqcK+YGfB/
	 0Bx+JIlbCRVQGGEOpKFSX3FCy+HVaAG3gl3UcwpprYZ/hcuuPR9r+MLU2wx3ye/cJjcZS
	 F6N3Dcf1FHjLoBgHO5hgoce9lGB5NT6sVtaWrW4whBlS/EXHX17ZSqeCqqJSUGN/gyDaF
	 /AiFGRFiaEUnizu9JrHaDdvlXKxAE8b9/adhE//hpwVJPGM01RzayE4xeE91/tZYfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QQ62zJ/Y";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE2C606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE2C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQ62zJ/Y
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so11798076eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963424; x=1796568224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gz8P9t2wMtlRDaNxgs3ClL+qskvpxIpREufp3Sh18Fk=;
        b=QQ62zJ/YkxPjsSTKvhvq0OxJGkd1fRda11vFRk4GGoepEMG4+x1w37rcBlUj59EQDb
         1t0rsof3oGW7nRmiJdId//ONK8tnjEJccgoVoLN6uGfJi57eCslzrsNtP3t1duHe9Bzy
         r7p7TVfOBQOhzT0i4SPuFjKzwdw+yzw4Tp0qL+Ws5hxz7kkAJjaPX8dglwNjYK+ugc96
         lAAmkOkYPDgatrgpeDVGPUgPAwEORLhUuChtlfxVqyk51/M1/4IXgK/bjlMB788uPVBM
         CVVj5ddDCwaclX8t3NS8MyK83kUG+OV3fkxwBUjmtBWIHviuDH9wZKmWZ8lCt65HLsED
         J+lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963424; x=1796568224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gz8P9t2wMtlRDaNxgs3ClL+qskvpxIpREufp3Sh18Fk=;
        b=kp8j1A6JM6DuklGv5xhR9HUD02mM14amLk6g1fh0cwVwaY4q93mNJh7BWYhbXaQlTH
         Q8mlc+1vw5sUQzp9HQNBCpdZ1LK75zMNV6L8eD/UiVcHOJiCLPf+h0ci1URDoKMWlYTW
         Pl7i6KYt+rk9oFcqj2H1saFfuiVVZe4wxrfno/o6Nnk5DmWb8mxXPqGxvNqK2vgX+yUp
         1/NmjMHoVytO855vWWTNOnW2qESZU0X/K63me4syHyuovjchIYsBf+SOmNAvkAlzqzUu
         z9p2fHzGZd4zOaXBX/Nukg3esEKoOnfPDPpmbO+AwDED8PNAOr/AKUx4UXB1JYP7of9a
         W0xA==
X-Forwarded-Encrypted: i=1; AL+hErHyXqz+al2IJlraOv+7NJas5vR56lwsJClfNkrlg0zXVa6VWsY+he68aoiREUXl0y0NE517N0y16TiggVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gTZTVr7TduN76biQD5nWHj+p9gXU2v0ZX+HH2lUyXKxCLZMU5
	sQIIL611z+vA7utVVX9ZYiwfQGX0CB/xt6CRCqa6WML6cF/sVcphrysB
X-Gm-Gg: AZFdTZc1BAetVxtoqL+9eiOKf2IEfSWs1+aegqgcCiqr+QXla6CxFIO3eFaEEU+LGsX
	p6otFgo+OCoQU8F2EnvPdtn2NivTrzvnIwn3KqlKUEj8LC6PuXL9g4nyF3BOADO4oZsgEdNIDxU
	eYol3lxP8ZZSqxTqLpI85QPzdynccaePN5+WP3KkMlaqKkiA51dSllQBNrvUW3h/w81ctKx73xc
	i8GhgEqxEnLVtP527qqIzGpHS/mrALbv2ju+Ywm51eGn01I8kZkXgJ5Grh2IaDzGX9Uxi5VKktB
	19PBECTL3z/x5HIQDdo2MjIQS5NUN7768tZZPryH2F5L802L9i0mELoCFiG8GyevlPAATlPSwAB
	VmWNMAOalmVpk32FR3ketoF61yiNPEgiT66EhoSUTcFcYKcP8tE0l+0tV7KvrF4I2Jx7eXaciHP
	j1HobSq6850AVN8rFQ+K6l9sK5yVDPXCwJPu795udosgYrKSXj/tAbtgv1QYrJkrU25gfENXVau
	HkVOeUQxjKFPwCKtwrJJsFq+HFny+sIcF9QoQApgIB/PSGD5KZNi/kdksR8uMD4x9ukq4XV401Z
	xipTj3PYhf9HlI1AaY/SHvcSJium6z8=
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr33851906eec.5.1795963424248;
        Sun, 29 Nov 2026 06:43:44 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:43 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
Date: Sun, 29 Nov 2026 22:42:49 +0800
Message-ID: <20261129144250.3212056-3-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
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

Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
controller. These banks contain temperature calibration parameters and
other configuration data.

Banks 1 and 2 contain the root key and SSK. Keep them outside the
readable NVMEM ranges.

Reload the shadows during probe and cache the data for subsequent reads.
Use a 512-byte NVMEM space with bank-based offsets and keepouts for the
other banks.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
Tested-by: Aurelien Jarno <aurelien@aurel32.net>
---
 MAINTAINERS                       |   1 +
 drivers/nvmem/Kconfig             |  11 ++
 drivers/nvmem/Makefile            |   1 +
 drivers/nvmem/spacemit-k3-efuse.c | 206 ++++++++++++++++++++++++++++++
 4 files changed, 219 insertions(+)
 create mode 100644 drivers/nvmem/spacemit-k3-efuse.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0a9eb764ffee..e0af83ecee37 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26529,6 +26529,7 @@ SPACEMIT K3 EFUSE DRIVER
 M:	Jiayu Du <duge1256@gmail.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
+F:	drivers/nvmem/spacemit-k3-efuse.c
 
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
diff --git a/drivers/nvmem/Kconfig b/drivers/nvmem/Kconfig
index d2f5bb236663..4a8f975b35c7 100644
--- a/drivers/nvmem/Kconfig
+++ b/drivers/nvmem/Kconfig
@@ -476,6 +476,17 @@ config NVMEM_SNVS_LPGPR
 	  This driver can also be built as a module. If so, the module
 	  will be called nvmem-snvs-lpgpr.
 
+config NVMEM_SPACEMIT_K3_EFUSE
+	tristate "SpacemiT K3 eFuse support"
+	depends on ARCH_SPACEMIT || COMPILE_TEST
+	depends on OF && HAS_IOMEM
+	help
+	  Say Y here to read configuration and calibration data from the
+	  SpacemiT K3 eFuse shadow banks. Programming the fuses is not supported.
+
+	  This driver can also be built as a module. If so, the module will
+	  be called spacemit-k3-efuse.
+
 config NVMEM_SPMI_SDAM
 	tristate "SPMI SDAM Support"
 	depends on SPMI
diff --git a/drivers/nvmem/Makefile b/drivers/nvmem/Makefile
index 5e70bad9f0f9..d29716957faf 100644
--- a/drivers/nvmem/Makefile
+++ b/drivers/nvmem/Makefile
@@ -81,6 +81,7 @@ obj-$(CONFIG_NVMEM_SC27XX_EFUSE)	+= nvmem-sc27xx-efuse.o
 nvmem-sc27xx-efuse-y			:= sc27xx-efuse.o
 obj-$(CONFIG_NVMEM_SNVS_LPGPR)		+= nvmem_snvs_lpgpr.o
 nvmem_snvs_lpgpr-y			:= snvs_lpgpr.o
+obj-$(CONFIG_NVMEM_SPACEMIT_K3_EFUSE)	+= spacemit-k3-efuse.o
 obj-$(CONFIG_NVMEM_SPMI_SDAM)		+= nvmem_qcom-spmi-sdam.o
 nvmem_qcom-spmi-sdam-y			+= qcom-spmi-sdam.o
 obj-$(CONFIG_NVMEM_SPRD_EFUSE)		+= nvmem_sprd_efuse.o
diff --git a/drivers/nvmem/spacemit-k3-efuse.c b/drivers/nvmem/spacemit-k3-efuse.c
new file mode 100644
index 000000000000..f75b8d6486fb
--- /dev/null
+++ b/drivers/nvmem/spacemit-k3-efuse.c
@@ -0,0 +1,206 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SpacemiT K3 read-only eFuse driver
+ *
+ * Copyright (c) 2026 Spacemit Co. Ltd.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include <asm/byteorder.h>
+
+#define K3_EFUSE_NR_BANKS		16
+#define K3_EFUSE_BANK_SIZE		0x20
+#define K3_EFUSE_NVMEM_SIZE		(K3_EFUSE_NR_BANKS * K3_EFUSE_BANK_SIZE)
+#define K3_EFUSE_BANK7_OFFSET		(7 * K3_EFUSE_BANK_SIZE)
+#define K3_EFUSE_CONFIG			0x004
+#define K3_EFUSE_SOFTWARE_RESET		BIT(22)
+#define K3_EFUSE_BANK0_REG		0x104
+#define K3_EFUSE_STATUS			0x184
+#define K3_EFUSE_READY			BIT(1)
+#define K3_EFUSE_BANK7_REG		0x190
+#define K3_EFUSE_RELOAD_PULSE_US	1
+#define K3_EFUSE_POLL_INTERVAL_US	1
+#define K3_EFUSE_POLL_TIMEOUT_US	10000
+
+static const struct {
+	unsigned int reg;
+	unsigned int offset;
+} k3_efuse_banks[] = {
+	{
+		.reg = K3_EFUSE_BANK0_REG,
+		.offset = 0,
+	}, {
+		.reg = K3_EFUSE_BANK7_REG,
+		.offset = K3_EFUSE_BANK7_OFFSET,
+	},
+};
+
+/* Only expose banks 0 and 7. Banks 1 and 2 contain the root key and SSK. */
+static const struct nvmem_keepout k3_efuse_keepouts[] = {
+	{
+		.start = K3_EFUSE_BANK_SIZE,
+		.end = K3_EFUSE_BANK7_OFFSET,
+	}, {
+		.start = K3_EFUSE_BANK7_OFFSET + K3_EFUSE_BANK_SIZE,
+		.end = K3_EFUSE_NVMEM_SIZE,
+	},
+};
+
+struct k3_efuse {
+	__le32 data[ARRAY_SIZE(k3_efuse_banks)][K3_EFUSE_BANK_SIZE / sizeof(u32)];
+};
+
+static int k3_efuse_read(void *context, unsigned int offset, void *val,
+			 size_t bytes)
+{
+	struct k3_efuse *efuse = context;
+	unsigned int bank, index;
+
+	for (bank = 0; bank < ARRAY_SIZE(k3_efuse_banks); bank++) {
+		if (offset < k3_efuse_banks[bank].offset)
+			continue;
+
+		index = offset - k3_efuse_banks[bank].offset;
+		if (index >= K3_EFUSE_BANK_SIZE ||
+		    bytes > K3_EFUSE_BANK_SIZE - index)
+			continue;
+
+		memcpy(val, (u8 *)efuse->data[bank] + index, bytes);
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
+static int k3_efuse_reload_shadows(void __iomem *base)
+{
+	u32 val;
+
+	val = readl(base + K3_EFUSE_CONFIG);
+	writel(val | K3_EFUSE_SOFTWARE_RESET, base + K3_EFUSE_CONFIG);
+	readl(base + K3_EFUSE_CONFIG);
+	udelay(K3_EFUSE_RELOAD_PULSE_US);
+	val = readl(base + K3_EFUSE_CONFIG);
+	writel(val & ~K3_EFUSE_SOFTWARE_RESET, base + K3_EFUSE_CONFIG);
+
+	return readl_poll_timeout(base + K3_EFUSE_STATUS, val,
+				  val & K3_EFUSE_READY,
+				  K3_EFUSE_POLL_INTERVAL_US,
+				  K3_EFUSE_POLL_TIMEOUT_US);
+}
+
+static int k3_efuse_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct nvmem_config config = {
+		.dev = dev,
+		.name = dev_name(dev),
+		.id = NVMEM_DEVID_NONE,
+		.owner = THIS_MODULE,
+		.type = NVMEM_TYPE_OTP,
+		.read_only = true,
+		.root_only = true,
+		.reg_read = k3_efuse_read,
+		.word_size = 1,
+		.stride = 1,
+		.size = K3_EFUSE_NVMEM_SIZE,
+		.keepout = k3_efuse_keepouts,
+		.nkeepout = ARRAY_SIZE(k3_efuse_keepouts),
+	};
+	struct reset_control *reset;
+	struct nvmem_device *nvmem;
+	struct k3_efuse *efuse;
+	void __iomem *base;
+	struct clk *clk;
+	unsigned int bank, i;
+	int ret;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	efuse = devm_kzalloc(dev, sizeof(*efuse), GFP_KERNEL);
+	if (!efuse)
+		return -ENOMEM;
+
+	clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "Failed to get clock\n");
+
+	ret = clk_prepare_enable(clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable clock\n");
+
+	reset = devm_reset_control_get_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(reset)) {
+		ret = dev_err_probe(dev, PTR_ERR(reset),
+				    "Failed to get and deassert reset\n");
+		goto disable_clk;
+	}
+
+	ret = k3_efuse_reload_shadows(base);
+	if (ret) {
+		dev_err_probe(dev, ret, "Timed out waiting for shadow reload\n");
+		goto disable_clk;
+	}
+
+	for (bank = 0; bank < ARRAY_SIZE(k3_efuse_banks); bank++) {
+		for (i = 0; i < ARRAY_SIZE(efuse->data[bank]); i++) {
+			u32 val = readl(base + k3_efuse_banks[bank].reg +
+					i * sizeof(u32));
+
+			efuse->data[bank][i] = cpu_to_le32(val);
+		}
+	}
+
+	clk_disable_unprepare(clk);
+
+	config.priv = efuse;
+
+	nvmem = devm_nvmem_register(dev, &config);
+	if (IS_ERR(nvmem))
+		return dev_err_probe(dev, PTR_ERR(nvmem),
+				     "Failed to register NVMEM\n");
+
+	return 0;
+
+disable_clk:
+	clk_disable_unprepare(clk);
+	return ret;
+}
+
+static const struct of_device_id k3_efuse_of_match[] = {
+	{ .compatible = "spacemit,k3-efuse" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, k3_efuse_of_match);
+
+static struct platform_driver k3_efuse_driver = {
+	.probe = k3_efuse_probe,
+	.driver = {
+		.name = "spacemit-k3-efuse",
+		.of_match_table = k3_efuse_of_match,
+	},
+};
+module_platform_driver(k3_efuse_driver);
+
+MODULE_AUTHOR("Jiayu Du <duge1256@gmail.com>");
+MODULE_DESCRIPTION("SpacemiT K3 read-only eFuse driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

