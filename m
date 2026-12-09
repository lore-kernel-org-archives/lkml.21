Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849740;
	b=zo+ScIY6LSWvKVxG33/rfRTPvOUDmnIkGxbh0LeRi2dMK2wobwqe6Dli/TOwILcBsf67
	 QCSU+x5KMLtszZwHdLZ6vf5nze8OwLQTF5Fck0wbZad8+PtyYQRuk6Sk4VJjE8X/vrdAK
	 gMsor4pLOOKS0aGD7DtVQbPpJ8E2jTjEakj1KlgMi47kmFhy9kr9x7RDYw7kMwnSiyLnP
	 v1VIBD9cAEzGb79Ab8wFaGKXy/l90SWK3mRp7EHVKcBR+XDxjgBEIZi45Caey/CfIrI3J
	 5LERk/OS2+cUoF5ok/8ZB8zO8UcUnfp4cZuJR7wHz1aGu5/Mc+3T5zulHkTYWnq9Lig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849740;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lL8AdZQ8vxa1OP4VYR1twg8UWKACI3LPDuJqz9DDMF4=;
	b=04R+9/WUksEKUvOTgbHEfEXMZzF7M0trnRt9BceODURiemFssxWrHNXL/kxZcaL2HiKv
	 eG4roH1dG26zABwrr8+Zm70cw11wjcVkrsg8kAQs/ygzN6ZDtAsmGnqAEQ5aU6u9TRqpX
	 0IiW8MllWCT7lfjWoMGHljzV7h890eKNEs+asJfzbVAo47MKgFfYXfTgO2E8wefI/Nuzk
	 ysqFBa2z1jUgP3YEnYICWJk8OmH9kwimkniXsWr8VkalOMZ14KH/KZUs3Y9070N5ZhEhF
	 DqoGKO/8wbpyNv8xWzVFVr0oQhDN7HV+I+XKJ41mwLVpKCY59Qp1+mZ3tw9iZWNUQ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=NEkP9h7B;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E406606A32E;
	Wed,  9 Dec 2026 20:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E406606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=NEkP9h7B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=lL8AdZQ8vxa1OP4VYR1twg8UWKACI3LPDuJqz9DDMF4=; t=1796849740; x=1798059340; 
	b=NEkP9h7B+8nu1DlXdlVC/69gXk8e+ru6P8qGXTWDwhBEIpaEwrcKhWrB0PUbxAv54zLolJ8Yu4V
	lmGOHihpHnyexD0bsmZK+Xj1SfMdiaBV27H27lECcxeGjKjQwcQebBr/FRjzQqvrSgNgnSbB9eh0W
	bzUDYYDJLVXVVz5Y/UhtAnm1LXuJ082PXAqX6qOk5EmltWmHJdj433PzIwqfb7JgoGrf2iYtIphZT
	0/QB1IeCZs1YJdP0+MMRHB29y53DWfj5aOlL9Al/zd96gcoNZ3gpqZKB5mRYZA0b+apYVYFUUHhAh
	3w19srzLUUDSA3oEPtLvxUP6uemih0sUjFhQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH v3 0/5] ARM: imx: Add a more agressive idle mode on
 i.MX6SLL
Date: Wed, 09 Dec 2026 21:53:46 +0100
Message-Id: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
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
X-B4-Tracking: v=1; b=H4sIAN6/GWsC/3XNTQ6CMBAF4KuQrq2hPxZx5T2MiwJTGZVCWmwwh
 Lvb4saQuHyT976ZiQeH4Mkpm4mDgB57G4PYZaRutb0BxSZmwnOuGOOCYjepeHuCH/uBVkzKg9Q
 lA1WQuBkcGJxW73L9Zv+q7lCPCUmNFuPQvdeHgaXePzswmlMQ3DAjJUhlzg/orG5gj9b0JPGB/
 wJqC/AI1Ko8FlBoUfItsCzLB1v6aY0AAQAA
X-Change-ID: 20261123-imx6-idlestop-b14454a91e67
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=4123; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=b9qY/DD0J/GMPZ0W7oCnAvSaZBERYsFVVd4i1kFQWvM=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGb/uEtOsw27JO4UABd/LzUg4Kc1ARVVD8oizP
 uxOZNK4FJSJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxm/7gAKCRCEYUX6QCjc
 8SSWD/sGFVD+LAyd3Ddy7HXnMQcw5VGbfrQkygiWPby8ljAj/x+H+iXSNychCmZcbOTfltyxlEE
 8ESZ8PFGLmdAclC2HcP7eqi2b2xQQsUvZYb5olO8eFK6xJlrXt7od4jmWLqyVKCqRZ2VP6g1bJ1
 VFqLaiyaF51zVakVMDqutrzOPp+toNBArLUdrh6GedDAbAVPXvuinpB+MeFnwP7V7iKhoqo86DH
 PyMmdzL4JVJVGfWwMtfNKMsc1LScjqxb6yDyPsA1t+SWmRhY8OAspZwpHLs+6yniCXPjnACI1jX
 5Gr1us4Xu8pcjyvaJQzXgXY5Rt6aUCfYnN5PtVYxDMmRE/X4r3vCdGk3e93F3jZIjXb35q9mBi2
 2nXMv/wINwDwF8aUviVb/JZJH7sCfMiz+YvK+8Su+fBZr3Q/kju+UuKFpohauSIzfF7PwWrV1TQ
 uyTRj+dRS0bzKNt930ZGA4Iqv1NgFfnwndy1ZSMO8GJkODhDh6rAETW28e5YXvu5+E3wm2Jl5j9
 YdGbrS8BVUK8OAOBt3YqrYt3O6W8fz/z97uGIH0ZaLd9dcm/zA8py7Cnz8BT+5mtxiQ/PJ/bZPz
 iNz4kKaYDfEkUOcx/wpgJFNftF7owcxSzE9RVg3jRw7LVsZAGWiICDGAPPUY4aSp68zE2cH5mQn
 EY8LIUllImw5o7g==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

On Ebook readers there are often situations in which the system waits
only for some GPIO IRQs and no module is active, all the clock system
is using most of the power, not every clock gets disabled via RPM,
esp. those are marked as CLK_IS_CRITICAL.
A usual he situation might be mainly wating for touchscreen input.
Since nothing needs to be sent to the display continously, clocks
are not in use. Maybe some frontlight is consuming power, but if it
is not used in maximum brightness mode, the clock system is still
using a significant portion of power.

In contrast to suspend state, that is not forcefully turning things of
and wake up only on selected important things when the device is not used.
E.g. you might still want to have frontlight enabled.
Vendor kernel work around this by adding an extended suspend mode in
which more things are disabled, e.g. the touchscreen.

So rather add another idle state, which is only conditionally used
depending on clock usage.

System timekeeping is currently using a high speed clock, which is a
major blocker for this idle state.
Use 32K clock for the timer and the clock source to avoid that
dependency and allow the timer to be used in stop mode if that low
power clock source is used.

Other things preventing entering that idle state:
- imx-thermal driver: probaly needs some notifier block called by 
  cpu_cluster_pm_enter to avoid false alarms like ti-bandgap does
- PXP and DCP drivers are missing RPM, so they keep clocks enabled.
- serial console: needs to be unbound

With these patches are applied (and the not-yet-upstreamed EPDC driver)
I can run a loop displaying the current consumption in every 20 seconds
for about one week. Power saving is around 70% in such
situations.

Patch 1 is a fix which is included in this series because it touches
the same code.
Patch 5 should be delayed until 2-4 are in.
since it will break things if the timer driver is not prepared.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Changes in v3:
- add separate timer fix for a critical issue found by Sashiko
- add ct_cpuidle_enter/exit() for fallback states without 
  CPUIDLE_FLAG_RCU_IDLE
- fix fallback state 0 handling by calling the state callback (Sashiko)
- fix comments about clocks (Sashiko)
- disable new state intially to have it opt in to avoid regressions
- identify 32K clocksource not by frequency but by clock name (Frank)
  including binding change
- Link to v2: https://patch.msgid.link/20261126-imx6-idlestop-v2-0-c6987e7a392f@kemnade.info

Changes in v2:
- honor disabled idle states when rejecting the new state
- remove redundant imx6_set_int_mem_clk_lpm
- more comments
- do not show new idle state on other cpus and when thermal driver is
  enabled. The latter to avoid misreadings until things are fixed
- block new idle state on dcp activity
- adapt min_delta for clocksource if 32K clock is used
- Link to v1: https://patch.msgid.link/20261123-imx6-idlestop-v1-0-e32f1f44e46f@kemnade.info

---
Andreas Kemnade (5):
      timer-imx-gpt: avoid UAF if requesting IRQ fails
      ARM: imx: enable STOP-ON mode in idle if wakeup requirements permit
      dt-bindings: timer: fsl,imxgpt: allow to use 32K clock input
      timer-imx-gpt: Allow 32K clock to be used as a clock source
      ARM: dts: imx: kobo-clarahd: Use 32K clock for the timer

 .../devicetree/bindings/timer/fsl,imxgpt.yaml      |  6 ++-
 arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts |  6 +++
 arch/arm/mach-imx/common.h                         |  1 +
 arch/arm/mach-imx/cpuidle-imx6sx.c                 | 48 +++++++++++++++++++++-
 arch/arm/mach-imx/pm-imx6.c                        | 31 ++++++++++++++
 drivers/clocksource/timer-imx-gpt.c                | 41 ++++++++++++++----
 6 files changed, 122 insertions(+), 11 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261123-imx6-idlestop-b14454a91e67

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

