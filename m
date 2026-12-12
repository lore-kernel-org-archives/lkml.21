Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045210;
	b=Iux05+bd1ISP4sMhRR3O6K9smk27UE5zC2jnDXiN0e1rWQ97FWl9UdkxEQ5bDUkPFxPI
	 H5eSkpfHGgb0fNLEnvGKFgCNk2Ard2xgPx/rvCLTTkNCnDKhqO5mPbvbUwyobrvnLH5+u
	 Vr4VVQrSrk0+gqfjPtOcui+ShHlYKx/TyczNCz2Q1clOZaGN82hAsYTsmx3vYLNEWZRH6
	 mInysKXb2KM/1m+53cTfjcr/v7O42KXxVZb9iYZ+Im9rBjD9pE8txbSNdqz8A2EHI6YyK
	 GdGIilJCpP8YUFc4PVncSQlcEq60/ZitMl0liPq467ACs2BvRZW/TjCWFUTdIKTRq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045210;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=thqWQ39oV9QdTz2mk/lxxjFIbURLvYgILiIZiYesiIE=;
	b=CBBkE1QByoiBDvylT+Y1G9WwVYaFkFId+G3VkV+sASTlqFOy5Zj2jhu6sG+baEmEwuYB
	 klvC6PrGiPSJ/4WIeUim+TSQhIxA7U3KvdYauQ/USbu6L0YGL8TFK7s6jV90mnjqAMZiH
	 cpz69ikz6j0Jf3rEQgFvGAsb62uQd+td12+y+4l7+juAgQNYjj0cdhKZWZnKwlAcNvuui
	 O0Zrj7LgjaI9D7iT6owzugHGaD0olhoLXZvw2ujZplDBQ1lKBl4FoCWqOG751quDYCBzZ
	 y985s+Uw0D6fp1JT8K1jYKoADYGQOuCaxrdAOcmbmDRIKXH5H7y2Hd+s59bI3rKTYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jyiwj/zG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9FF606A6BA;
	Sat, 12 Dec 2026 03:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyiwj/zG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DACF71F0157F;
	Sat, 12 Dec 2026 03:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045210;
	bh=thqWQ39oV9QdTz2mk/lxxjFIbURLvYgILiIZiYesiIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jyiwj/zG1lHkRtMcSrPFJYZP8A2duNiJq+UVsmLz1lvvNWrbihjYlGVSMbcaIR2yB
	 TGitkeuQmRqTsuaMNb7Nzq6qCZbSYjcMQDP2SnHqzp83HUpuoxp7hVww+Gff7cqNHL
	 260AviZKPA2cU8R9mQZJz5a0ve4n+AHKksSSegy9ljnOZtd5JPujhvEtuweDjgEb6Z
	 htMA3S0uLvgGIH1EDFlb1n4s2PEIKT6gHO54SEfryGh16mXW/x35E0a18vvdDtQtxH
	 NmkbSco4g2iTptd3/3BRqNtgIvL1YwHrtejZ/CELA2F8nmN2byRrNHnKrnHdtz87U/
	 jwqfwHtNIPFJA==
From: "Drew Fustini (Tenstorrent)" <fustini@kernel.org>
Date: Fri, 11 Dec 2026 19:13:20 -0800
Subject: [PATCH v14 5/5] riscv_cbqri: Add CBQRI capacity allocation
 platform driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dfustini-atl-sc-cbqri-dt-v14-5-bd3fd85c9eff@kernel.org>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
To: Adrien Ricciardi <aricciardi@baylibre.com>, 
 Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>, 
 Atish Patra <atish.patra@linux.dev>, Babu Moger <babu.moger@amd.com>, 
 Ben Horgan <ben.horgan@arm.com>, Borislav Petkov <bp@alien8.de>, 
 Chen Pei <cp0613@linux.alibaba.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Dave Martin <Dave.Martin@arm.com>, Fenghua Yu <fenghuay@nvidia.com>, 
 Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, 
 guo.wenjia23@zte.com.cn, James Morse <james.morse@arm.com>, 
 =?utf-8?q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, liu.qingtao2@zte.com.cn, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Peter Newman <peternewman@google.com>, 
 =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?= <radim.krcmar@oss.qualcomm.com>, 
 Reinette Chatre <reinette.chatre@intel.com>, Rob Herring <robh@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Sunil V L <sunilvl@oss.qualcomm.com>, Tony Luck <tony.luck@intel.com>, 
 Weiwei Li <liwei1518@gmail.com>, yunhui cui <cuiyunhui@bytedance.com>, 
 Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
 Drew Fustini <fustini@kernel.org>, Conor Dooley <conor@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
 Zeng Heng <zengheng@picoheart.com>, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, x86@kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7745; i=fustini@kernel.org;
 h=from:subject:message-id; bh=Sf71imAZdGcMIob24kEsuNn8oXCzW7S9SZjLwEatMCU=;
 b=owGbwMvMwCV2+43O4ZsaG3kYT6slMWTL7L72x6lSy+HqAmeGaSUihmkTL0jfZjDLzVzc8WCmW
 KjuRhOtjlIWBjEuBlkxRZZNH/IuLPEK/bpg/ottMHNYmUCGMHBxCsBEtCwZGXast5vgtc6J0eTD
 7f/V3p/7LpRKs/5YtOmm3sXuF/vVd7sxMnQHOVlLFZyYK8QdtugL3xbDG4Izbkf9cVOp3RQtHy6
 qzgcA
X-Developer-Key: i=fustini@kernel.org; a=openpgp;
 fpr=1B6F948213EA489734F3997035D5CD577C1E6010

Add a platform driver for CBQRI capacity controllers that are part of an
L2 or L3 cache. It maps the register block named cbqri, looks that cache
up in cacheinfo, and uses its cache id as the resctrl domain id. The
controller is then handed to the CBQRI core, which probes its
capabilities and decides whether to expose it through resctrl.

A controller that reports version 1.x works with the generic fallback
riscv,cbqri-capacity-controller compatible. Otherwise a vendor specific
compatible can enable the CBQRI_QUIRK_VER_0_X flag for controllers that
implement the v1.0 register layout but incorrectly report v0.x.

Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
---
Dropped the Tested-by tags from Chen Pei and Zeng Heng and the
Reviewed-by tag from Zeng Heng in v14, since the probe was reworked due
to the binding changes.
---
 MAINTAINERS                      |   1 +
 drivers/resctrl/Kconfig          |  16 +++++
 drivers/resctrl/Makefile         |   1 +
 drivers/resctrl/cbqri_capacity.c | 144 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 162 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f1f65bf15f57..7d56e3442b39 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24142,6 +24142,7 @@ F:	Documentation/devicetree/bindings/riscv/riscv,cbqri.yaml
 F:	arch/riscv/include/asm/qos.h
 F:	arch/riscv/include/asm/resctrl.h
 F:	arch/riscv/kernel/qos.c
+F:	drivers/resctrl/cbqri_capacity.c
 F:	drivers/resctrl/cbqri_devices.c
 F:	drivers/resctrl/cbqri_internal.h
 F:	drivers/resctrl/cbqri_resctrl.c
diff --git a/drivers/resctrl/Kconfig b/drivers/resctrl/Kconfig
index ed2e4bedb21b..6d607815504c 100644
--- a/drivers/resctrl/Kconfig
+++ b/drivers/resctrl/Kconfig
@@ -43,6 +43,22 @@ menuconfig RISCV_CBQRI
 	  allocation through the resctrl filesystem at /sys/fs/resctrl when
 	  RESCTRL_FS is also enabled.
 
+if RISCV_CBQRI
+
+config RISCV_CBQRI_CAPACITY
+	bool "RISC-V CBQRI cache capacity-allocation controller"
+	depends on OF
+	help
+	  Enable driver for a RISC-V CBQRI capacity controller that
+	  governs a CPU cache, matching the "riscv,cbqri-capacity-controller"
+	  compatible. The controller is part of the cache node, which gives the
+	  cache level and id that the driver registers as a resctrl
+	  cache-allocation resource.
+
+	  Say N unless your device tree describes a CBQRI capacity controller.
+
+endif
+
 config RISCV_CBQRI_RESCTRL_FS
 	bool
 	default y if RISCV_CBQRI && RESCTRL_FS
diff --git a/drivers/resctrl/Makefile b/drivers/resctrl/Makefile
index 9473b47c93d5..6ce2c8fe8cdf 100644
--- a/drivers/resctrl/Makefile
+++ b/drivers/resctrl/Makefile
@@ -7,3 +7,4 @@ ccflags-$(CONFIG_ARM64_MPAM_DRIVER_DEBUG)	+= -DDEBUG
 obj-$(CONFIG_RISCV_CBQRI)			+= cbqri.o
 cbqri-y						+= cbqri_devices.o
 cbqri-$(CONFIG_RISCV_CBQRI_RESCTRL_FS)		+= cbqri_resctrl.o
+cbqri-$(CONFIG_RISCV_CBQRI_CAPACITY)		+= cbqri_capacity.o
diff --git a/drivers/resctrl/cbqri_capacity.c b/drivers/resctrl/cbqri_capacity.c
new file mode 100644
index 000000000000..4eb79e4da93f
--- /dev/null
+++ b/drivers/resctrl/cbqri_capacity.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Platform driver for a RISC-V CBQRI capacity controller that backs a CPU
+ * cache. The controller is part of the cache node it governs. That node
+ * carries the generic "riscv,cbqri-capacity-controller" compatible and names
+ * the CBQRI register block "cbqri". The driver hands it to the CBQRI core,
+ * which probes the capabilities register and exposes a controller that
+ * supports allocation as the resctrl cache allocation resource for that cache.
+ */
+
+#include <linux/cacheinfo.h>
+#include <linux/cpu.h>
+#include <linux/device-id/of.h>
+#include <linux/err.h>
+#include <linux/ioport.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/riscv_cbqri.h>
+#include <linux/types.h>
+
+static int cbqri_capacity_of_cache(struct device *dev, u32 *cache_level,
+				   u32 *cache_id)
+{
+	struct device_node *cache_np = dev->of_node;
+	bool found = false;
+	int cpu, ret;
+
+	ret = of_property_read_u32(cache_np, "cache-level", cache_level);
+	if (ret)
+		return dev_err_probe(dev, ret, "missing cache-level\n");
+
+	if (*cache_level != 2 && *cache_level != 3)
+		return dev_err_probe(dev, -EINVAL,
+				     "unsupported cache-level %u\n",
+				     *cache_level);
+
+	/*
+	 * Associate the controller with its cache instance via cacheinfo.
+	 * The matching cache provides the cache id used as the resctrl
+	 * domain id.
+	 *
+	 * Taking the first leaf at the level is sufficient because a
+	 * unified cache node yields one cacheinfo leaf and
+	 * cache_setup_of_node() walks one cache node per leaf past L1, so
+	 * the first leaf at the level has that level's node as fw_token.
+	 *
+	 * get_cpu_cacheinfo_level() returns the leaf only when cacheinfo
+	 * assigned it an id (CACHE_ID), which the resctrl domain id needs.
+	 */
+	cpus_read_lock();
+	for_each_online_cpu(cpu) {
+		struct cacheinfo *ci = get_cpu_cacheinfo_level(cpu, *cache_level);
+
+		if (ci && ci->fw_token == cache_np) {
+			*cache_id = ci->id;
+			found = true;
+			break;
+		}
+	}
+	cpus_read_unlock();
+
+	if (!found)
+		return dev_err_probe(dev, -ENODEV,
+				     "no online hart reports an L%u cache with a cache id for this node\n",
+				     *cache_level);
+
+	return 0;
+}
+
+static int cbqri_capacity_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cbqri_controller_info info;
+	struct resource *res;
+	void __iomem *base;
+	u32 rcid_count, cache_level, cache_id;
+	int ret;
+
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "cbqri");
+	base = devm_ioremap_resource(dev, res);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	ret = of_property_read_u32(dev->of_node, "riscv,cbqri-rcid", &rcid_count);
+	if (ret)
+		return dev_err_probe(dev, ret, "missing riscv,cbqri-rcid\n");
+
+	ret = cbqri_capacity_of_cache(dev, &cache_level, &cache_id);
+	if (ret)
+		return ret;
+
+	info = (struct cbqri_controller_info) {
+		.type = CBQRI_CONTROLLER_TYPE_CAPACITY,
+		.base = base,
+		.addr = res->start,
+		.size = resource_size(res),
+		.rcid_count = rcid_count,
+		.cache_id = cache_id,
+		.cache_level = cache_level,
+		.quirks = (uintptr_t)device_get_match_data(dev),
+	};
+
+	ret = riscv_cbqri_register_cc(&info);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to register capacity controller\n");
+
+	dev_info(dev, "registered L%u capacity controller at %pa (cache_id=%u, rcid=%u)\n",
+		 cache_level, &info.addr, cache_id, rcid_count);
+
+	return 0;
+}
+
+static const struct of_device_id cbqri_capacity_of_match[] = {
+	{
+		.compatible = "tenstorrent,ascalon-shared-cache",
+		.data = (void *)CBQRI_QUIRK_VER_0_X,
+	},
+	{ .compatible = "riscv,cbqri-capacity-controller" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, cbqri_capacity_of_match);
+
+static struct platform_driver cbqri_capacity_driver = {
+	.probe	= cbqri_capacity_probe,
+	.driver = {
+		.name		= "cbqri-capacity",
+		.of_match_table	= cbqri_capacity_of_match,
+		.probe_type	= PROBE_FORCE_SYNCHRONOUS,
+		/*
+		 * The controller is registered permanently into the
+		 * CBQRI core for the life of the system. Block unbind
+		 * so userspace cannot leave a dangling controller.
+		 */
+		.suppress_bind_attrs = true,
+	},
+};
+
+/*
+ * Register at device_initcall so probe runs before the resctrl glue's
+ * late_initcall, which copies the cbqri_controllers list.
+ */
+builtin_platform_driver(cbqri_capacity_driver);

-- 
2.43.0

