Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242349;
	b=dgUpxvhzh7zCCWSLWmE7F4Aa8FT5ADDO06a6syvlXg2Ivn4FUOn2d8Y8UBg886Nb17re
	 yfb7ugMdl+kRJyEnYJeacOEWL1xTHgPxaRF7WQyKgrd18x9tfpJX7tar5y1C9y6X1ex9S
	 uJsVkZOWxwm6o/oen06ZqflWYXdFrZH2oqwWGMfrQkSJGX2kknXuuClZTbH0woQGN3hPj
	 1+y2Cb2lRB+KX6SiS+KN7Qx8NUWRseB4wzWfMeBzq4d88ymIHg/PH+5C9kXbVQAMQhmRD
	 C++GS1JiqlAPYw0+azHRx+WsXCPiGKf6Nf8SBeEcr0y4vZw9X5u1FkmAfrKnPyAt7QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242349;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YuOj+XF/msFIrWeHpbSvBjXHnLiGCM0DB+ZtzuloP2E=;
	b=EAeoq39m7aaZgB7OEhmxC15XgANPoqzh4s/X3CeOmzRbMTNsYL/qUswA0i/kmboVm1cW
	 uMtF/afFggWQtNlLdJ9vUVvIhBubupegOmX43oKtOv2yq5iHOWml6QrF+JsZPMDACVCHS
	 Hz8PMYAfwSF6lXhD0QLoFzDvU/QtgLVFl8X5u3js5KYL/DmdzyIW7yzr2s1uAVGi+0irW
	 TNguCicU37v/c0pezFPu4WrMdbnYOt+w3kgfOkVqfPiVbHyrC5roblWCD/DiYyIb/3Grd
	 zDR+6hf07HOrwAXIbZsRBf0ZWCpgE1J3m12CovC9rETrDjqJKzZaGF7loDBp1S1uG3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azeM2unq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE46606A6AB;
	Mon, 14 Dec 2026 09:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azeM2unq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242349;
	b=UOyvexsXhsNmaM7rVr4KJCqn4KwQl0T202K5efcPmRyx68Hx4JX2COtaJjf/yfNeGy0z
	 Apv7m3SNupsZkH67oQsHpx0X666eBpDpy7ccpzYV8Srf0jMXmNpAmTGSje1Nz0QPFvKXz
	 VYQuruf/U+bCumczCUblVJbP810WRhWmMnvP10JEqp2HCUMn8AyWNt62233yYmybFz+nZ
	 bxTjEOru/4+tH8rEh0PapwI7AwaXyGHYNzvl9yEf1wbm1Cb7U4kGbzopJ6fNw2hFJTbw1
	 rK3naz9uUFUeO6VKtCdBhdCiiUdyWPjwmMK1SOvwKqscoU1mbLAdJPeq3nlucflAUMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242349;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YuOj+XF/msFIrWeHpbSvBjXHnLiGCM0DB+ZtzuloP2E=;
	b=iOcAubk/QsIcumbh+crVd+LlnWstixSMJrGXAz3kJ6nBUdwo2P8AMcAw5W4wLUA7PN7T
	 QvT3i3a5hkYuTTDKh+X4uVKqmwTgiFRKLP2+6PJGLrNvsZtxlb8ssHZIXEQkvcLKtNIE0
	 BcReuFdvBVsn5LG8Y/UVFprtv1BsYryl7s1/s54gwgPe1ldJqsxJsmvE83X1ymnOitqSK
	 EnrkSjsEV1fUHUEKLQeZQQKDw1PLWGBih4V2P8Hs9eNtw7okpWKyGutt0rUAY7XwMsdp1
	 ZJsE3blu5W8Bhue9la0jUUETpYvI6fRDg6fmU5ECHjQAza0SYjJyEFQcrW37y1VtqYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F2C4C1F01564;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242349;
	bh=YuOj+XF/msFIrWeHpbSvBjXHnLiGCM0DB+ZtzuloP2E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=azeM2unqr8P0Mbw7mevR6AiRj6E269SM78A7QFGt3escPSsDFN28nxzXxeJ/+E0H3
	 ahspybXT+1Zr7lAtVbxqxydYdZwRSVgv9QG+L3RcJQVyka/l7wmnSm3x1AmbGA7vx+
	 5ysRc8oNLW26FEtOsicEG3G+5uI0ch/SFBa6kGCo6oPUHC37mNuBU5A6iIuYun5m21
	 bFJiTt8/f86YzSi6dh5MxMcAGsEjOrHZwBLRnyaE3YqLqsn9UQB1LGxoiAEP/YqrbZ
	 GwrP9GAyKCAhn8+/6irSVmGKq6ygH1kMOoFfLWdYEDk61TITrbaAKjKKRGqJRsjHk1
	 5lpia7wc8fnBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6414553AE0;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 17:59:02 +0800
Subject: [PATCH 5/6] clocksource/drivers/thead-c900-stimer: Add the
 supervisor timer compare driver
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
Message-Id: <20261214-b4-sg2042-stimer-v1-5-1b6fd4be939c@iscas.ac.cn>
References: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
In-Reply-To: <20261214-b4-sg2042-stimer-v1-0-1b6fd4be939c@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Arnd Bergmann <arnd@arndb.de>, 
 Guo Ren <guoren@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, 
 Peter Zijlstra <peterz@infradead.org>
Cc: Chen Wang <unicorn_wang@outlook.com>, 
 Inochi Amaoto <inochiama@outlook.com>, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>, 
 Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=8982;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=BfDRmUazCu4UZxRJfqqj9vDKX+0JMMUgrffXwxPqKro=;
 b=yHBDnaYKLELz+ygCkJlKfdIeNpUyQME4kzgF2MDsLaaCpyIw57NRr8YdS7VjHmjq5js3ZOXSg
 MAjpsPOJI0hBLrVwvsPudT7BO4twO24a7d/EwnFG/skfZ3RjMNbEYSL
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The T-HEAD C900 CLINT has a memory-mapped supervisor timer compare
register for each hart. Add a clock event driver for it, so that
systems without Sstc can program timer events without an SBI call.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clocksource/Kconfig                   |  10 ++
 drivers/clocksource/Makefile                  |   1 +
 drivers/clocksource/timer-thead-c900-stimer.c | 221 ++++++++++++++++++++++++++
 include/linux/cpuhotplug.h                    |   1 +
 4 files changed, 233 insertions(+)

diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index da83483296d5a0aacb9b857b0cb02626f0e1bd0b..a4cb69acf6e6439bb181b73ca0530dd55a96e5f7 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -674,6 +674,16 @@ config RISCV_TIMER
 	  is accessed via both the SBI and the rdcycle instruction.  This is
 	  required for all RISC-V systems.
 
+config THEAD_C900_ACLINT_STIMER
+	bool "T-HEAD C900 ACLINT supervisor timer compare registers" if COMPILE_TEST
+	depends on RISCV_TIMER
+	default ARCH_SOPHGO || ARCH_THEAD
+	help
+	  This enables the memory-mapped supervisor timer compare registers
+	  of the T-HEAD C900 CLINT. When firmware enables them, the kernel
+	  programs timer events without an SBI call. If firmware does not
+	  enable them, the kernel keeps using the SBI timer.
+
 config CLINT_TIMER
 	bool "CLINT Timer for the RISC-V platform" if COMPILE_TEST
 	depends on GENERIC_SCHED_CLOCK && RISCV
diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
index 464ec6690ab6630437656495b4928f6e050c36d9..3ea5da2d189784c192feccbecb95d6ead13ccf4a 100644
--- a/drivers/clocksource/Makefile
+++ b/drivers/clocksource/Makefile
@@ -83,6 +83,7 @@ obj-$(CONFIG_INGENIC_TIMER)		+= ingenic-timer.o
 obj-$(CONFIG_CLKSRC_ST_LPC)		+= clksrc_st_lpc.o
 obj-$(CONFIG_X86_NUMACHIP)		+= numachip.o
 obj-$(CONFIG_RISCV_TIMER)		+= timer-riscv.o
+obj-$(CONFIG_THEAD_C900_ACLINT_STIMER)	+= timer-thead-c900-stimer.o
 obj-$(CONFIG_CLINT_TIMER)		+= timer-clint.o
 obj-$(CONFIG_CSKY_MP_TIMER)		+= timer-mp-csky.o
 obj-$(CONFIG_GX6605S_TIMER)		+= timer-gx6605s.o
diff --git a/drivers/clocksource/timer-thead-c900-stimer.c b/drivers/clocksource/timer-thead-c900-stimer.c
new file mode 100644
index 0000000000000000000000000000000000000000..b89a323bf1ff43a9dfa23e09723ed32dabb647d9
--- /dev/null
+++ b/drivers/clocksource/timer-thead-c900-stimer.c
@@ -0,0 +1,221 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * T-HEAD C900 ACLINT supervisor timer compare register driver
+ *
+ * The T-HEAD C900 CLINT has a memory-mapped supervisor timer compare
+ * register for each hart. The register raises the supervisor timer
+ * interrupt, so the kernel can program timer events without an SBI call.
+ */
+
+#define pr_fmt(fmt) "thead-c900-stimer: " fmt
+
+#include <linux/clockchips.h>
+#include <linux/cpufeature.h>
+#include <linux/cpuhotplug.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
+#include <linux/percpu.h>
+#include <clocksource/timer-riscv.h>
+#include <asm/csr.h>
+#include <asm/irq.h>
+#include <asm/sbi.h>
+#include <asm/timex.h>
+#include <asm/vendorid_list.h>
+
+#define THEAD_C900_CSR_SXSTATUS		0x5c0
+#define THEAD_C900_SXSTATUS_CLINTEE	BIT(17)
+
+static DEFINE_PER_CPU(void __iomem *, stimer_cmp);
+static DEFINE_PER_CPU(struct clock_event_device, stimer_clockevent);
+static bool stimer_cannot_wake_cpu __ro_after_init;
+
+static void stimer_write(u64 val)
+{
+	void __iomem *reg = __this_cpu_read(stimer_cmp);
+
+	/*
+	 * Set the low word to all ones first. Each intermediate value is then
+	 * at least the smaller of the old and the new value, so the update
+	 * cannot raise an early interrupt.
+	 */
+	writel(U32_MAX, reg);
+	writel(upper_32_bits(val), reg + 4);
+	writel(lower_32_bits(val), reg);
+
+	/* Read back so that the writes complete before the function returns. */
+	readl(reg);
+}
+
+static int stimer_set_next_event(unsigned long delta,
+				 struct clock_event_device *ce)
+{
+	stimer_write(get_cycles64() + delta);
+	return 0;
+}
+
+static void stimer_interrupt(void)
+{
+	struct clock_event_device *ce = this_cpu_ptr(&stimer_clockevent);
+
+	stimer_write(U64_MAX);
+	ce->event_handler(ce);
+}
+
+/* The device takes the supervisor timer interrupt while it is in use. */
+static int stimer_set_oneshot(struct clock_event_device *ce)
+{
+	return riscv_timer_set_interrupt_handler(stimer_interrupt);
+}
+
+static int stimer_oneshot_stopped(struct clock_event_device *ce)
+{
+	stimer_write(U64_MAX);
+	return 0;
+}
+
+static int stimer_shutdown(struct clock_event_device *ce)
+{
+	stimer_write(U64_MAX);
+	return riscv_timer_set_interrupt_handler(NULL);
+}
+
+static int stimer_starting_cpu(unsigned int cpu)
+{
+	struct clock_event_device *ce = per_cpu_ptr(&stimer_clockevent, cpu);
+
+	if (!per_cpu(stimer_cmp, cpu))
+		return 0;
+
+	/* The compare registers raise interrupts only when CLINTEE is set. */
+	if (!(csr_read(THEAD_C900_CSR_SXSTATUS) & THEAD_C900_SXSTATUS_CLINTEE)) {
+		pr_warn("CPU%u: CLINTEE is clear, keeping the SBI timer\n", cpu);
+		return 0;
+	}
+
+	ce->name = "thead_c900_stimer";
+	ce->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_PERCPU;
+	if (stimer_cannot_wake_cpu)
+		ce->features |= CLOCK_EVT_FEAT_C3STOP;
+	ce->rating = 300;
+	ce->cpumask = cpumask_of(cpu);
+	ce->set_next_event = stimer_set_next_event;
+	ce->set_state_oneshot = stimer_set_oneshot;
+	ce->set_state_oneshot_stopped = stimer_oneshot_stopped;
+	ce->set_state_shutdown = stimer_shutdown;
+
+	stimer_write(U64_MAX);
+	clockevents_config_and_register(ce, riscv_timebase, 100, ULONG_MAX);
+
+	return 0;
+}
+
+static int __init stimer_map(struct device_node *np)
+{
+	struct of_phandle_args parent;
+	unsigned long hartid;
+	struct resource res;
+	void __iomem *base;
+	unsigned int cpu;
+	u32 i, nr;
+	int rc;
+
+	nr = of_irq_count(np);
+	rc = of_address_to_resource(np, 0, &res);
+	if (rc)
+		return rc;
+	if (!nr || nr > resource_size(&res) / sizeof(u64))
+		return -EINVAL;
+
+	base = of_iomap(np, 0);
+	if (!base)
+		return -ENOMEM;
+
+	for (i = 0; i < nr; i++) {
+		rc = of_irq_parse_one(np, i, &parent);
+		if (rc)
+			goto err_unmap;
+
+		rc = riscv_of_parent_hartid(parent.np, &hartid);
+		of_node_put(parent.np);
+		if (rc || parent.args_count != 1 ||
+		    parent.args[0] != RV_IRQ_TIMER) {
+			rc = -EINVAL;
+			goto err_unmap;
+		}
+
+		rc = riscv_hartid_to_cpuid(hartid);
+		if (rc < 0)
+			continue;
+
+		cpu = rc;
+		if (per_cpu(stimer_cmp, cpu)) {
+			rc = -EEXIST;
+			goto err_unmap;
+		}
+		per_cpu(stimer_cmp, cpu) = base + i * sizeof(u64);
+	}
+
+	return 0;
+
+err_unmap:
+	for_each_possible_cpu(cpu) {
+		void __iomem *reg = per_cpu(stimer_cmp, cpu);
+
+		if (reg >= base && reg < base + resource_size(&res))
+			per_cpu(stimer_cmp, cpu) = NULL;
+	}
+	iounmap(base);
+	return rc;
+}
+
+static int __init stimer_init(struct device_node *unused)
+{
+	struct device_node *np;
+	static bool done;
+	int rc;
+
+	/*
+	 * TIMER_OF_DECLARE calls this function once for each available node.
+	 * The first call maps the registers of all available nodes, so that
+	 * the boot CPU can use its register. Later calls do nothing.
+	 */
+	if (done)
+		return 0;
+	done = true;
+
+	if (riscv_isa_extension_available(NULL, SSTC) ||
+	    sbi_get_mvendorid() != THEAD_VENDOR_ID) {
+		pr_info("not used on this system\n");
+		return 0;
+	}
+
+	np = of_find_compatible_node(NULL, NULL, "riscv,timer");
+	if (np) {
+		stimer_cannot_wake_cpu =
+			of_property_read_bool(np, "riscv,timer-cannot-wake-cpu");
+		of_node_put(np);
+	}
+
+	for_each_compatible_node(np, NULL, "thead,c900-aclint-stimer") {
+		if (!of_device_is_available(np))
+			continue;
+
+		rc = stimer_map(np);
+		if (rc)
+			pr_warn("%pOF: cannot use the compare registers: %d\n",
+				np, rc);
+	}
+
+	rc = cpuhp_setup_state(CPUHP_AP_THEAD_C900_STIMER_STARTING,
+			       "clockevents/thead/c900-stimer:starting",
+			       stimer_starting_cpu, NULL);
+	if (rc)
+		pr_err("cannot set up the CPU hotplug state: %d\n", rc);
+
+	return rc;
+}
+
+TIMER_OF_DECLARE(thead_c900_stimer, "thead,c900-aclint-stimer", stimer_init);
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb23cf5e6ba312d1e44c7665edadc88..75447067198c28f714895519fa2271f470527c5c 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -172,6 +172,7 @@ enum cpuhp_state {
 	CPUHP_AP_ARC_TIMER_STARTING,
 	CPUHP_AP_REALTEK_TIMER_STARTING,
 	CPUHP_AP_RISCV_TIMER_STARTING,
+	CPUHP_AP_THEAD_C900_STIMER_STARTING,
 	CPUHP_AP_CLINT_TIMER_STARTING,
 	CPUHP_AP_CSKY_TIMER_STARTING,
 	CPUHP_AP_TI_GP_TIMER_STARTING,

-- 
2.47.3


