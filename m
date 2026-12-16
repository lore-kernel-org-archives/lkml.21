Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392253;
	b=2ZhbR2EzOjF8hnu4GSdPYydn2VrraGqPM3YGlSGhnJTQM6kYfXFn+qEPPBM5wqoU1VJj
	 VaFLVJUqfrSbpNjIFDq0l1/Vbg9oGxnliL3qX3ETwK1dIic7FsYqwCm6Vemu2R+0nHUb1
	 1M+w0LvTklgj9z29XX2jXVCjRG0omp1e//JAw7Jl4G8Js1w4ssh2mRZwWDg3ms6Mnepag
	 gADUujeI+NmewGpbse/6HMLMGrTUqJynzDSoiWfTP3HJDZrhv2mkRnTH3pnu4IE0WubH8
	 hjZuZtlI+rNlSWV+iRS04ffmKM5kSZw+51MFTPSfAicf2doAxza2YK0Goq1Q5nWKJdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
	b=tTQ5APdaq1iwA+dAymzgk5spsDGBesWuIxuvdkQmSpYEKaxuSXfSsN6ogTNfxIjbiDk8
	 ZA8IZD32cVcpKc1m2oK651K1PhMExZBzc7rs5eUoYoxp/ElQ1nKPhuEdH7lLBzn49GuBg
	 WgS2/FYL/mLhS7Sbqc+MqpUQvQhk1PhTp1nujzHZjOnWzFBMKvhQ2SmjM4AKUEVrPS3co
	 osCi2HAQCOQ2nHfUfdQd0GMdp5Ri5kxFgQbWHRTsPkb8di0Ky8RKXG+0+zO9vXrkMKrSs
	 +ds3K7Cg1pM6t1D0o9fgt7q7q3y7pLkFi1reDwO/OQ/STorwRy6az3VM8r2t/P1u03g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUXx3V5t;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A106606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A106606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUXx3V5t
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so702355b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392251; x=1797997051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
        b=dUXx3V5t3DgRldrlmtIMwtC3IVHKOOTzGjP+ivjCcnziGCUoGp2UbkTXfCAvQZ/cBA
         Ttf8zTYcwsL1touW6KHSlxo92UpT9DaFGU8wWBLx07j3PD03KSMbwRMW01do/43etANQ
         NCSEPdToTGbJPvU0xqRQ6K+WwIt7Nztw1wI8RL+acIsIAJspQlO/CafRjlKKBCRK96WL
         iKOrpw/tRZI7PJ8+4BizvZwU12H8KaJzAVaVmk47WbBjUmyS0FNFhuTuG8TqiXhtDtkk
         NgDZdjXptK9bwqT8fHxeAWAV2Glq1J2Mob+bK9A2apqB59jsi59dbUWT26MW0mSKExQU
         o30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392251; x=1797997051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
        b=oscw9r/XOxlZXTcE09uLWAErNnCojVG1Bg8VSDg5Mt4sItusn+/OZzKUl0KU1LwPTu
         FbTm/aeeCFizCnc1qYO7TcCLh9mN+M8eWCzEKKPAQdgF2SqP16Bb3I+yS0CQ4ss8+hmz
         lZTzWpJk5b4ddOlPYSxVAcFeQ35VfmbfqRlLE7+olU+LRPpLi4X4zDzTmBJlhfiNaDGH
         0r6dOABYpctmn7pjqmIEco5+qyfc+8HJeu+WJ/nOmmV8mXSYilRsWjq2IaznkwEMQ3rf
         fqamsnraobrwV6Tpn82ItbngusKdihgjZeKqe5iRrdunA6tlH4Sy8UI1GfIfFIxXZfvO
         QseQ==
X-Forwarded-Encrypted: i=1; AL+hErGkDkhy6o/IgxRq3zd2+a7rZ8O3PFNIdCW4ylzmUa+q/rILVgpS4IP8iVo1jZyJ7fd4/k9Pa2m9qhY9bPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmFvK6dP769XNPtOxQn9KuFL5EW8ZzRqmvFOUZ1XHYlFveQFGM
	j9wIRVIDeJV9oVdEt33GSIx8O1xo5SAhQ0g5eGO7vWEW+kEo/wkiVDM2
X-Gm-Gg: AZFdTZfQhCBuPIr836hnGTR+STjrBlZqoByc5g3sW0DgRlSjPo0tXWA+KUkw528MhFn
	hhyPRtITL9zCq/fo3zgume+a9/PBDDAG+cySpImKsIQYvJcr9yZ+N0wLxhdWd5X2gH6QEBkqQet
	k28iaJLUIOU24bNTNTK4J2RMUOM71WV2WyZ4TmxG9hBQeOIFTz4JTXOSq48p0uuJwbDcwgYE77/
	Tdbl0yIjwvCANknZ7JyH5mJ9SpInm+GVYofz8+/iPFkJVIWEaBE0terZhu32aou49ZTb4sblsfF
	77bqt07jRJwfQNZ747c/tUe6HN6dQ/14Fkf07Xk00KInDiitFQMbqGFFUEtwBQwUcUMbJa6y56Y
	U9vknhctIFF2TfIrhVlYLJ9ojEg0GfcVeEcjyYaKqt4+kdNOsauyxSVuGtzVJBTzghEaxgKgqTs
	Y6N2Mjdhn+AO49K0Q72dd2QdXlrYt8Hr2Qsyk/9p4GgjSP/2ikfPexFI2ugHr0pVt2k2PVDZbL+
	7+Rav/AGki/GldKXDSdmhHG5xjbpgjxQYZAHN5DzB/7dXy9u1rgMlNgK0YLQQcg6keS3oI5jdfW
	W6VeRUtt30uLaIEjgU06rlpSd/D0YGqtFvvKrkWZsJNKe4WxIFcBUrPlmfK+cU9bNSuc
X-Received: by 2002:a05:6a00:1390:b0:8e2:80ca:532f with SMTP id d2e1a72fcca58-8f08c54769amr984408b3a.32.1797392251380;
        Tue, 15 Dec 2026 19:37:31 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:31 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 2/3] remoteproc: Add ASPEED AST2600 SSP driver
Date: Wed, 16 Dec 2026 09:06:58 +0530
Message-ID: <20261216033659.46486-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The AST2600 SSP shares DDR with the application processor. Its firmware
window maps device address zero to a base selected by the SCU, which
also owns the CM3 enable and reset controls. An existing configuration
may belong to an earlier boot stage, so Linux must establish ownership
before replacing firmware.

An asserted reset does not establish from the available specification
that previously issued DDR transactions have drained. Register the
processor for bring-up, with firmware writes and start gated until
that prerequisite can be established.

Link: https://github.com/AspeedTech-BMC/linux/commit/e2eb082ff25be4e8f0728ff06f9c7fe78953a7c9
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/remoteproc/Kconfig              |  14 +++
 drivers/remoteproc/Makefile             |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c | 146 ++++++++++++++++++++++++
 3 files changed, 161 insertions(+)
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c

diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
index 70dec8c3fe4e..d739094da58b 100644
--- a/drivers/remoteproc/Kconfig
+++ b/drivers/remoteproc/Kconfig
@@ -32,6 +32,20 @@ config AMD_MBV_BRAM_REMOTEPROC
 
 	  If unsure, say N.
 
+config ASPEED_AST2600_SSP_REMOTEPROC
+	tristate "ASPEED AST2600 SSP remoteproc support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on OF && HAS_IOMEM && !CPU_BIG_ENDIAN
+	select MFD_SYSCON
+	help
+	  Expose the AST2600 Cortex-M3 Secondary Service Processor through
+	  remoteproc. Starting the processor is gated until its DDR stop
+	  and reset requirements are established.
+
+	  This driver can also be built as a module, called aspeed_ast2600_ssp.
+
+	  If unsure, say N.
+
 config IMX_REMOTEPROC
 	tristate "i.MX remoteproc support"
 	depends on ARCH_MXC
diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
index 689686de0d41..019e3d068fc1 100644
--- a/drivers/remoteproc/Makefile
+++ b/drivers/remoteproc/Makefile
@@ -12,6 +12,7 @@ remoteproc-y				+= remoteproc_virtio.o
 remoteproc-y				+= remoteproc_elf_loader.o
 obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
 obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
+obj-$(CONFIG_ASPEED_AST2600_SSP_REMOTEPROC) += aspeed_ast2600_ssp.o
 obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
 obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
 obj-$(CONFIG_INGENIC_VPU_RPROC)		+= ingenic_rproc.o
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp.c b/drivers/remoteproc/aspeed_ast2600_ssp.c
new file mode 100644
index 000000000000..ba879b0ead97
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp.c
@@ -0,0 +1,146 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/align.h>
+#include <linux/bits.h>
+#include <linux/err.h>
+#include <linux/ioport.h>
+#include <linux/limits.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/remoteproc.h>
+#include <linux/sizes.h>
+
+#include "remoteproc_internal.h"
+
+#define SSP_CTRL_REG		0xa00
+#define  SSP_CTRL_EN		BIT(0)
+#define SSP_MEM_BASE_REG	0xa04
+
+struct ast2600_ssp {
+	struct regmap *scu;
+};
+
+static int ast2600_ssp_prepare(struct rproc *rproc)
+{
+	struct ast2600_ssp *ssp = rproc->priv;
+	unsigned int ctrl, base;
+	int ret;
+
+	ret = regmap_read(ssp->scu, SSP_CTRL_REG, &ctrl);
+	if (ret) {
+		dev_err(&rproc->dev, "could not read SSP control: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	ret = regmap_read(ssp->scu, SSP_MEM_BASE_REG, &base);
+	if (ret) {
+		dev_err(&rproc->dev, "could not read SSP DDR base: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	if ((ctrl & SSP_CTRL_EN) || base)
+		return -EBUSY;
+
+	/*
+	 * The SCU reset state does not establish completion or cancellation
+	 * of outstanding DDR transactions. Refuse to overwrite the window
+	 * while that condition remains unknown.
+	 */
+	dev_err(&rproc->dev, "SSP DDR quiescence is unverified\n");
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_load(struct rproc *rproc, const struct firmware *fw)
+{
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_start(struct rproc *rproc)
+{
+	return -EOPNOTSUPP;
+}
+
+static const struct rproc_ops ast2600_ssp_ops = {
+	.prepare = ast2600_ssp_prepare,
+	.sanity_check = rproc_elf_sanity_check,
+	.get_boot_addr = rproc_elf_get_boot_addr,
+	.load = ast2600_ssp_load,
+	.start = ast2600_ssp_start,
+};
+
+static int ast2600_ssp_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	const char *firmware = "aspeed-ast2600-ssp.elf";
+	struct ast2600_ssp *ssp;
+	struct resource memory;
+	struct rproc *rproc;
+	int ret;
+	struct device_node *scu __free(device_node) =
+		of_parse_phandle(dev->of_node, "aspeed,scu", 0);
+	struct device_node *region __free(device_node) =
+		of_parse_phandle(dev->of_node, "memory-region", 0);
+
+	if (!scu || !of_device_is_available(scu) ||
+	    !of_device_is_compatible(scu, "aspeed,ast2600-scu"))
+		return dev_err_probe(dev, -EINVAL, "expected an AST2600 SCU phandle\n");
+
+	if (!region || !of_property_read_bool(region, "no-map") ||
+	    of_property_read_bool(region, "reusable"))
+		return dev_err_probe(dev, -EINVAL, "expected a dedicated no-map memory region\n");
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &memory);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not resolve SSP memory region\n");
+
+	/* The exclusive DDR limit must fit in a 32-bit SCU register. */
+	if (memory.end < memory.start || memory.end >= U32_MAX ||
+	    !IS_ALIGNED(memory.start, SZ_1M) || !IS_ALIGNED(memory.end + 1, SZ_1M) ||
+	    resource_size(&memory) > SZ_512M)
+		return dev_err_probe(dev, -EINVAL, "invalid SSP DDR window %pR\n", &memory);
+
+	if (of_property_present(dev->of_node, "firmware-name")) {
+		ret = rproc_of_parse_firmware(dev, 0, &firmware);
+		if (ret)
+			return dev_err_probe(dev, ret, "invalid firmware-name\n");
+	}
+
+	rproc = devm_rproc_alloc(dev, dev_name(dev), &ast2600_ssp_ops,
+				 firmware, sizeof(*ssp));
+	if (!rproc)
+		return -ENOMEM;
+
+	ssp = rproc->priv;
+	ssp->scu = syscon_regmap_lookup_by_phandle(dev->of_node, "aspeed,scu");
+	if (IS_ERR(ssp->scu))
+		return dev_err_probe(dev, PTR_ERR(ssp->scu), "could not resolve SSP SCU\n");
+
+	rproc->auto_boot = false;
+	rproc->recovery_disabled = true;
+	ret = devm_rproc_add(dev, rproc);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not register SSP remoteproc\n");
+
+	return 0;
+}
+
+static const struct of_device_id ast2600_ssp_of_match[] = {
+	{ .compatible = "aspeed,ast2600-ssp" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, ast2600_ssp_of_match);
+
+static struct platform_driver ast2600_ssp_driver = {
+	.probe = ast2600_ssp_probe,
+	.driver = {
+		.name = "aspeed-ast2600-ssp",
+		.of_match_table = ast2600_ssp_of_match,
+	},
+};
+module_platform_driver(ast2600_ssp_driver);
+
+MODULE_DESCRIPTION("ASPEED AST2600 SSP remoteproc driver");
+MODULE_LICENSE("GPL");
-- 
2.47.3

