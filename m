Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242348;
	b=Pv25nOE6TTRlYu57wGsAUO0FbSw/qxl3wUjsTgZnsb/Y/XTm9K8i98BUnVfz3SpQMUUO
	 5TL2vlOxfLhPog9AVyW6grBWEbu0ATetVtNwe4u3yv63y09DjbpqfMZUePuocdgoKwsOa
	 kjYBH/HNnZM/M6oBteZ6Z0UEAM7eggv6zGkgdDdC6MvRKh23qcfH6lX9mDtgjnk2r/OzW
	 PVu5tTj2m8fd24tV/24/FwxNx2EeO4aQZpnUsIQ4doWFG1Slnr3TNDqikxv0C18o8D7h3
	 WyaoWD+0AHCEWRxcFjEgGTlmBBnKzrVkknFbseKdqSpcc50LDUUnoFktKWPBf8kCk8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242348;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y4qh+ZSLBd+zQ1AzXmqIqJJjF9H06ESyK16XKoy4Nt4=;
	b=XmiCNCpln+cvrHTpr2WGM1CAB4uQ1IXdmeVqAqpqtqkXhKn5Dc1u+q2A/vcAxLACqKPh
	 uxxSxeHZ70bo/wBoft3kS+HduG80SsOEZHp5ro0wbi1Tc20FezkHBtPALZtZDVigFUmO5
	 SXjY+qCWk++HzJA29lGXCecxFh5c7SFYv7eTG2kHLbGyP6Xnyy9crH++kv/vBF5UL1S29
	 kPYoEoAHItFyop1DRMBiF1GmEfnAdKnjafFUp7hHBCx5aCCpOZAW8oABtj+SwAIZE1TwW
	 rxKghh7s6F7iA1R1J746Jg6PCHNtmcavCveOhhg5GFDuJltLde+m23hoFZRUydzVIkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0z18AZS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C587E606A695;
	Mon, 14 Dec 2026 09:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0z18AZS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242348;
	b=K0y6SAvAhQh9pqUYPn13hFaUeNPYUB7SnW6Z0YLTOakbtil+qcOhOHyW33bJokl5oAuG
	 zlxbsMUYE3KqQqMfBL4si958PrG7LxtYZbS+Mrkn538bj9bZXTV0xthRSwrZ08fISyaQO
	 mBrnFfzzE00DFJkk3TDgail3oBwu/HWlqjBqpmOc22GW1tzhSDJOiqTzhj8wXT7LDKjqw
	 OaIbN8ysFoLduIZsUcUlUJ0PNg9iR9GdcY3wLocOqi1+IzEvEE1TRPOoQx1uNlTFzvYhC
	 DjSb6P6s8Hm1hv/a/suoOAUYxpfpCwl7w7D2Dw4rHjdvh1ZujjOosfzTeog3kG9PFNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y4qh+ZSLBd+zQ1AzXmqIqJJjF9H06ESyK16XKoy4Nt4=;
	b=XOtnWIPmc4X0BjiSYZfyHjayzK0D4U7ZJ0jNAdIdh8N+Mb2yU6C2YErxoF7r4ZwgXe/f
	 Rk43WoRBCqTvJLQ5OXYLCFYCGlX+0VhSdLyWNFdqujFDzlQjfA2dFHGR5mM9ALzAfQQiD
	 SSqfeH/RuOhnKXKLgm8zbnPsz0IOL5DityBALxLFHu23Q5mZRM4s8nOsG9ozrnMb4w8cr
	 7h+l9wqyq8Kxsy6Wt9iYon2IlkkAcGXO2zel2Spua6zWIQHoZkFGDRvcF7IevPt5NBWyT
	 V94iHJsGGevSj5zgDVDCEtU34HtNhbrd1kxGSihF8unleNcaTLjJMGzvfF1K/MR2Xyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A907C1F01568;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242348;
	bh=y4qh+ZSLBd+zQ1AzXmqIqJJjF9H06ESyK16XKoy4Nt4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I0z18AZST5SiMNOqJrwl96l/Fiuglk/6c2P0XAk1AeXeeOpEJVdcCM9PdqRuLrafa
	 uBcmM5I0Fpd8LQpq/CIItcvXnpyf8ofHBkxWLY81jQvBXN0+e3q21Jbmmtlm/evYpu
	 w56v6yafoXCzrO3t4eKHe99pojNjW5W4ueI+ijK1U7NI1X5+C/su8zXwfNv2/A+EFR
	 g3bHcMVn43nHKIQAOQox8H5Ag2J+Och33SiPx1U3DIod0kPSoNO9b1kh60h/RRSdKu
	 w61xy1A1U0ygPUlORs81pKNqNGSEkjtALjr7PlOsY4rITaenDCRjBqzsnTFaVeqZUP
	 EWHsjiZMtGnsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3668453ADC;
	Mon, 14 Dec 2026 09:59:07 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 17:59:01 +0800
Subject: [PATCH 4/6] clocksource/drivers/timer-riscv: Let another driver
 handle the timer interrupt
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
Message-Id: <20261214-b4-sg2042-stimer-v1-4-1b6fd4be939c@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242344; l=2900;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=B+1ZVbEAf9MavMIEjHjryWT63v64is3o1Hkij/2NhOY=;
 b=M5CIZ814/p5hYT8BssiBFTMWBxYWyw4TaakpPSqfaoDG7o/Hv5Gaz93rhMQI0KIbhVVmhjOhT
 1RGiCcm18CVDqctCGUL4M+bYP1PUrnwlfs/wPCQDvszy6sK59Qr/i04
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

This driver requests the per-CPU supervisor timer interrupt. Add
riscv_timer_set_interrupt_handler() so that a driver with its own clock
event device can handle that interrupt.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clocksource/timer-riscv.c | 33 ++++++++++++++++++++++++++++++++-
 include/clocksource/timer-riscv.h |  1 +
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-riscv.c b/drivers/clocksource/timer-riscv.c
index c1e1b38f67c24f16b731d15b569e4b392e65c9ec..1867776c2dd335ea40531f5358adae71f9e942be 100644
--- a/drivers/clocksource/timer-riscv.c
+++ b/drivers/clocksource/timer-riscv.c
@@ -32,6 +32,9 @@
 static DEFINE_STATIC_KEY_FALSE(riscv_sstc_available);
 static bool riscv_timer_cannot_wake_cpu;
 
+typedef void (*riscv_timer_handler_t)(void);
+static DEFINE_PER_CPU(riscv_timer_handler_t, riscv_timer_handler);
+
 static void riscv_clock_event_stop(void)
 {
 	if (static_branch_likely(&riscv_sstc_available)) {
@@ -140,11 +143,39 @@ void riscv_cs_get_mult_shift(u32 *mult, u32 *shift)
 }
 EXPORT_SYMBOL_GPL(riscv_cs_get_mult_shift);
 
+/**
+ * riscv_timer_set_interrupt_handler() - Set the supervisor timer interrupt handler
+ * @handler: function that handles the supervisor timer interrupt of this CPU,
+ *	     or NULL to use the clock event device of this driver
+ *
+ * Another driver can provide timer hardware that raises the supervisor timer
+ * interrupt. Call this function on the CPU with interrupts disabled. Set
+ * @handler when the clock event device of the other driver starts to use the
+ * interrupt, and set NULL when that device stops.
+ *
+ * Return: 0 on success, or -ENODEV if this driver has no timer interrupt.
+ */
+int riscv_timer_set_interrupt_handler(void (*handler)(void))
+{
+	if (!riscv_clock_event_irq)
+		return -ENODEV;
+
+	__this_cpu_write(riscv_timer_handler, handler);
+	return 0;
+}
+
 /* called directly from the low-level interrupt handler */
 static irqreturn_t riscv_timer_interrupt(int irq, void *dev_id)
 {
-	struct clock_event_device *evdev = this_cpu_ptr(&riscv_clock_event);
+	riscv_timer_handler_t handler = __this_cpu_read(riscv_timer_handler);
+	struct clock_event_device *evdev;
+
+	if (handler) {
+		handler();
+		return IRQ_HANDLED;
+	}
 
+	evdev = this_cpu_ptr(&riscv_clock_event);
 	riscv_clock_event_stop();
 	evdev->event_handler(evdev);
 
diff --git a/include/clocksource/timer-riscv.h b/include/clocksource/timer-riscv.h
index d7f455754e604f46abf006d40fc352cef952c4c5..c73e9d3e3b2c1903a320d18078c4c5c91e95c52b 100644
--- a/include/clocksource/timer-riscv.h
+++ b/include/clocksource/timer-riscv.h
@@ -12,5 +12,6 @@
 #include <linux/types.h>
 
 extern void riscv_cs_get_mult_shift(u32 *mult, u32 *shift);
+int riscv_timer_set_interrupt_handler(void (*handler)(void));
 
 #endif

-- 
2.47.3


