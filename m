Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973395;
	b=gs6aoakYLY6cI1nYicZl+SZBzLiT0jv8fhB5IJNg4kAG5i08SYjCFEOfVjrruzCT+OzZ
	 Wab6omaGmocHpNJfkft+QQmb5+cAZN7pIyFoL4eddoKxSDi9/1S7YEWfnaxV1ApCFx2rK
	 K509THsKjFnRfK7dJvELMgFzjBS2Fa0SNZK1IMkvJgwyRk+ZGAbxcrTGzkaH2qb2IOpZi
	 aNfeJCf5bRTfTd2uMdnn/p0PoSfL9ldBd39ghpiYMrqgEDEXjGF00ug76GEbGBwTF4HJt
	 A4KZhE/66iKUo/XhkvnIhT0A+5+oF9gBBG3CKuh4J7r6I22sWsxQHADpZtbw4T5jThw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=N6AUvIrs8G95FGxoleDFIxRwVG/xmZ/wUu+jzwQoZHU=;
	b=kEJ59Xfy2Px+P3ho5oBS0CQemR4GzLYimVOjLOAmZI83Sgtyc0i+Ll0HG43msT3ifSUS
	 K3t6/5tqYNHa2CAdm3g7Zyeq8RZDxtyBoVZ9mcPG0tcOOTF/QhDrzPOoPljQXfsvHip4z
	 tW0oB+aoBoIapR0SG1kQ9xjOVjdPsjMj/x4mXX6eyeI4BCL/T8FGPAgSY9AOCHi2FX5MA
	 ddKbFMHU141/iNA8a0nM7EgiC0ujnLd8y7WIeJ2xlS/gl9GtQhQcBIXBkLPA8R4/B2g09
	 sCfiQH2gRaeLIAMFYsKY2Ao//oQfpP44nwllLnT9Sy612TgBGo33JEJWl1jY4tmbhMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsSz4o+3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A54606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A54606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsSz4o+3
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e2fcc300so6081107b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:16:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796973394; cv=none;
        d=google.com; s=arc-20260327;
        b=cwTMSYguce27PqSJCLyRog233f6FaLvsL8t0DIYKNZJNGGnPzUZEfcUfMOy4DApNqA
         9U6jnY/Tg2q+O/O/T6UOiYMZ7C4uxyOnEGljs7kkXVB4UcceqUJzjHGPXrG8mRYhu/Qb
         d0/FDPBoaFj9kDBlGvZRDlFIAHxc09pmU0S2P8EV7eyunFaAQvJgZqst1Xr2VnnRzuKT
         wPTcvSe25Ln4H9TcYjU7oBWZsjVMF7VE+8WrzD1YiGE8U43Wb47UlpfDx0tAou03J/OQ
         Hd/o7dG9kQyQyo7MxhF6u5pqUT9OvhXEMIcy8VNVDPy2miRkTk2Ok1h+MnHlGoUeP96W
         YbcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=N6AUvIrs8G95FGxoleDFIxRwVG/xmZ/wUu+jzwQoZHU=;
        fh=yhrC9h2yfIJd9E4RD6lbUMSNn64rNSTX1lHsBM/ozgw=;
        b=ceucoTYGrA8Bt8Jy78dXg0L0hYKcvPUovZg3o3eYjz+5ihmRDV+maLwgvMjyzaBRS8
         FLoU4amDM+MF470d/0ajD9U9FyscCLf1IdZfZcIfd3Ptqq/86VUzQ4hrcdc5KFBt3mX6
         uuK2lwu5+7PRP0S5zdDNGPL8z4BIyqGSaV4OjSoJXBAuehMXDso/Ii9D8fr1ENri7l/6
         8MaSQoytlHbu2nUkjHV/XJ+Ws6duXbB2wJLn6F+q1NI7hyqclRBLasuWbMZ6kk5Q3fON
         1gZlZ6bU+emjBpov9isYaq+GpB1CPn09xH1qVGXesb/zr1qm3AFvpgFFc2seEgmj2VoN
         XYUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973394; x=1797578194; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N6AUvIrs8G95FGxoleDFIxRwVG/xmZ/wUu+jzwQoZHU=;
        b=FsSz4o+3NtFndy6VOQYmL0hsbgt4tfIkxeW1eYOlcEKD2R6UpA6fC1ubE03HuDdt/a
         s0hndra7q9IVV9z4G6mMv/sz2qJ8S1Ygtb7EtXwTDqUH01Tm1GiPSpbPY59MMd/e5hTF
         uF2gjM1mthba0KoLHZtgA5p4mf8UlBgQitLUUOi2iuem0BKT2SX400ry5lIv0CTBgBgA
         0+lxV9Pk2GBok2lOHaWfAZyVJknC2N7zsw/43NKmbRZGHpvsKUrwCEccToY5+NAfnmI+
         u5lOrrwt22uqe+7InOKecV9JCkxQNeGRf0WVbG2OtPMI2ebtKT2Vn1Uk4XDhHZweG/qY
         HOJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973394; x=1797578194;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N6AUvIrs8G95FGxoleDFIxRwVG/xmZ/wUu+jzwQoZHU=;
        b=VCmOajtfePU3smzJ3FJt6M0X/hOFBwrqEV6Zo6xhmdcPl1cdmSb5ZFJDchkT555kIi
         VWE3lwGcOSSNJQJDu7KcEXRwu4tOW4jO8HGY+vjp39dA/jrsV9Gq4ZfeAivpxPOHZAZr
         AEXrZL+wqUFB2KO5JqEL206hV49BKTeIlhG5R5EVo3yqPrYJnx2tc0WnmrMhmxM2nemj
         RHDZg5zaFL5V5UqfAYfqEji19bKzgyTYJnjg4kHlUsNmC6xUqvOkElOgLwHtGwPjMd+I
         Y4IDXEiaNcxmDTLl1cY1CuTvthJ/zIc9l2txUKLHK2uvsZr5zSiB3nblCJrqpL0o/jJB
         qfmg==
X-Forwarded-Encrypted: i=1; AL+hErHAWe07sc9eHdh/kqZnzPWaDv6c+8Ty5R96RKKjao0egRiRzjWPutPlDky/NqLd+FgPJOUIi68OjT+I31U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KeugEpecJ0c9Hx7ONYTuOPdQibatW2s9GSdPfJxCpT9XFJbuR
	Ghjc6n3LhrY2z+mGoV68PBhgss9WNnrrXHtg+p35sCVO2GqGviVQqjxEZVvAsGqDr20bqB3HSiI
	XPefXWEvqz+xWWaPWFsHaPAxyeSq0qUQ=
X-Gm-Gg: AZFdTZdIxmSX7P2ncFfqKIHlkossyvUug1dM3Barzcmfiir7hGA7bgZggUUayMGPCL8
	nm8+qJfArCdpIJpdfGDTTYLaMO/LuuyNB9WYFh6c5SG5yPNokWfikxTQJqqLjdYHWsBkAg/ux2x
	2T+KYPOuCQe8W9769GByV0tqjAHTbECGwLtm1F+jpplyQuTMaU1u/Z1XCKmBr2Pj/3c/zOgyuZx
	tfXeBicuQ+ofBmU5TxJOB4BeZn52LH0JKyYGFQZoxbDGLOuOFntsl/2kjEMCR0Y0IaWwkdK5wsj
	o6mFY4f7q1FlenKTaLi88RhhfkpuObWbNh83Y3SwBQ/wMtndTq0Cah+NnxW5fgM5ndaG2srV0vZ
	rYF0Ka7sLwuS12DRI8BN4tiLo2ejD4XTBqENe+Q==
X-Received: by 2002:a05:690c:c50e:b0:8b3:5fe3:90a5 with SMTP id
 00721157ae682-8b75eb6aaafmr8324657b3.101.1796973393864; Thu, 10 Dec 2026
 23:16:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Timur Mirzoev <timurholcim@gmail.com>
Date: Fri, 11 Dec 2026 11:16:23 +0400
X-Gm-Features: Aa3M54ozuqc47LKnidFYBAUAkMnijphhzbN8T7HIhHPmBQGKUv5ScgX1gd9H0Ng
Message-ID: <CANRTNrMwu27kejOB=G3XoTKHuD5wbwvjymyEmThWB_zFkBH6Sg@mail.gmail.com>
Subject: pinctrl: intel: IRQ storm / soft lockup at boot: intel_gpio_irq()
 runs before the GPIO irq domain exists
To: mika.westerberg@linux.intel.com, andy@kernel.org
Cc: linusw@kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am seeing an intermittent boot hang on a Meteor Lake-H laptop. The
kernel log, saved to efi-pstore
after softlockup_panic, points to a window in intel_gpio_probe() where
the parent GPIO interrupt is
already requested but the gpiochip (and its irq domain) is not registered yet.

Hardware : ASUS Vivobook Pro 15 N6506MJ (Core Ultra 7 155H, Meteor
Lake-H), BIOS N6506MJ.313 (latest)
GPIO     : INTC1083:00 (pinctrl_meteorlake, loaded as a module),
parent IRQ 14 (IO-APIC, fasteoi)
Kernel   : hangs captured on 7.3.8-1-cachyos (CachyOS build). The
NULL-domain window is confirmed on an
           untainted Arch kernel 7.3.7-arch1-1 (taint 0); see below. I
have not reproduced the full
           hang on the Arch kernel, only the window.
Frequency: about 3 of 4 warm reboots after a period of heavy dGPU use
hang; cold boots almost never.
           Warm reboots without prior load: 0 of 3 hung, although the
NULL-domain dispatch window is present
           there too (see below). My guess is that a hot machine means
more EC/ACPI activity (thermal,
           fan, AML) in the first seconds of boot. The probe then
waits longer before it reaches init_hw,
           so the storm is not quenched in time. This is only an
observation, not verified.

What happens (from two captured hangs, identical numbers in both):
- CPU 12, which serves IRQ 14, ends up at 100% hardirq time;
- IRQ 14 (INTC1083) fires about 220,000 times in 38 s; normally it
fires about 25 times per whole boot;
- the kernel reports "irq 130: nobody cared" and disables IRQ 130. Its
only handler is nvme_irq
  (IRQ 130 is an NVMe MSI-X queue vector), but it is reached *through*
intel_gpio_irq ->
  generic_handle_domain_irq -> handle_edge_irq;
- the soft lockup watchdog then panics. pinctrl_meteorlake is still
shown as "(+)" (loading)
  in the module list at the time of the panic.

GPIO hwirq 130 on this machine is the I2C-HID touchpad interrupt (ACPI
\_SB.PC00.I2C1.TPD0,
ASUP1A04, GpioInt Level ActiveLow, ExclusiveAndWake, pad GPP_E_2). The
same kprobe on
generic_handle_domain_irq confirms that, in normal boots, touchpad
interrupts arrive as hwirq=130.

My reading of drivers/pinctrl/intel/pinctrl-intel.c (current master):

  intel_gpio_probe():
      ret = devm_request_irq(pctrl->dev, irq, intel_gpio_irq,
                             IRQF_SHARED | IRQF_NO_THREAD,
dev_name(pctrl->dev), pctrl);
      ...
      girq->init_hw = intel_gpio_irq_init_hw;      /* masks GPI_IE,
clears GPI_IS */
      ret = devm_gpiochip_add_data(pctrl->dev, &pctrl->chip, pctrl);

  intel_gpio_irq():
      pending = readl(is) & readl(ie);
      for_each_set_bit(...)
          generic_handle_domain_irq(gc->irq.domain, padgrp->gpio_base
+ gpp_offset);

If firmware leaves a pad with GPI_IE set and GPI_IS pending, which
looks plausible after a warm reboot
because the touchpad keeps its level interrupt asserted, then IRQ 14
can fire between devm_request_irq()
and init_hw. In that window gc->irq.domain is still NULL. As far as I
understand,
irq_resolve_mapping(NULL, hwirq) falls back to irq_default_domain,
which on x86 is x86_vector_domain,
where hwirq == virq. So hwirq 130 is dispatched to virq 130, which is
the NVMe queue. nvme_irq returns
IRQ_NONE, the GPIO pad is never acked or masked, and intel_gpio_irq()
keeps returning IRQ_HANDLED
because pending != 0. The parent IRQ therefore re-triggers forever.

Normally init_hw would mask everything a moment later. In both hangs,
however, the task interrupted on
CPU 12 was in the middle of AML execution: _PRT evaluation from
thunderbolt nhi_pci_probe in one case,
acpi_tad_probe -> _GRT/_GWS evaluation in the other. My guess, which I
have not verified, is that the
probe thread then blocks on ACPI (acpi_gpiochip_add / opregion _REG)
before reaching init_hw, so the
storm never stops.

Direct evidence of the window (normal, non-hanging warm reboot,
pinctrl_meteorlake loaded from the
initramfs, kprobe "p:gpioirq generic_handle_domain_irq
domain=$arg1:x64 hwirq=$arg2:u32" plus a
kretprobe on intel_gpio_irq):

  [ 0.552037] systemd-modules-load: Inserted module 'pinctrl_meteorlake'
  <idle>-0 [008] d.h1. 0.579315: gpioirq: domain=0x0 hwirq=130
  <idle>-0 [008] d.h1. 0.579555: gpioret: ret=1      (intel_gpio_irq
returned IRQ_HANDLED)
  ... 19 such NULL-domain dispatches of hwirq 130 between 0.579 s and
0.585 s, then they stop
  (presumably init_hw masked the pad); the first dispatch with a real
domain is at 2.394 s.

Same on the untainted Arch kernel 7.3.7-arch1-1 (warm reboot,
pinctrl_meteorlake inserted at 0.514 s):

  <idle>-0 [008] d.h1. 0.534822: gpioirq:
(generic_handle_domain_irq+0x4/0x60) domain=0x0 hwirq=130
  <idle>-0 [008] d.h1. 0.535063: gpioret:
(__handle_irq_event_percpu+0x69/0x210 <- intel_gpio_irq) ret=1
  ... 19 NULL-domain dispatches of hwirq 130 between 0.535 s and 0.541
s, all returning IRQ_HANDLED;
  first dispatch with a real domain: 2.323568
domain=0xffff8c47c1816000 hwirq=130.
  /proc/interrupts on that kernel: "130: ... PCI-MSIX-0000:02:00.0
5-edge nvme0q5".

So on a warm reboot the touchpad pad is enabled and pending when IRQ
14 is requested, and
intel_gpio_irq() does call generic_handle_domain_irq() with a NULL
domain. Usually init_hw follows
within a few ms; in the hanging boots it apparently never does.

Possible fixes, if my reading is right:
 - mask and clear all GPI_IE/GPI_IS (intel_gpio_irq_init()) *before*
devm_request_irq() in
   intel_gpio_probe(); and/or
 - in intel_gpio_irq(), do not call generic_handle_domain_irq() while
the irq domain is not set up
   (e.g. check gc->irq.initialized / domain), and mask such pads instead.

Workaround that I am testing: put pinctrl_meteorlake into the
initramfs so it probes before most
ACPI-heavy drivers.

Excerpt of the efi-pstore log (round 3; round 5 is identical except
that the victim task was in acpi_tad_probe):

[   16.785832] irq 130: nobody cared (try booting with the "irqpoll" option)
[   16.785949] CPU: 12 UID: 0 PID: 555 Comm: (udev-worker) Tainted: G
         OE       7.3.8-1-cachyos #1 PREEMPT(full)
1e53464e08d533f31dde1a65e3b000586946104a
[   16.785954] Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE
[   16.785954] Hardware name: ASUSTeK COMPUTER INC. ASUS Vivobook Pro
15 N6506MJ_Q533MJ/N6506MJ, BIOS N6506MJ.313 10/13/2025
[   16.785956] Call Trace:
[   16.785958]  <IRQ>
[   16.785960]  dump_stack_lvl+0x61/0x80
[   16.785965]  __report_bad_irq+0x3d/0xd0
[   16.785969]  note_interrupt.cold+0x86/0xd2
[   16.785972]  handle_edge_irq+0x10c/0x1f0
[   16.785975]  generic_handle_domain_irq+0x3c/0x60
[   16.785979]  intel_gpio_irq+0x15d/0x1a0
[   16.785982]  handle_irq_event+0x5f/0x110
[   16.785985]  handle_fasteoi_irq+0xaf/0x1b0
[   16.785988]  __common_interrupt+0x42/0x60
[   16.785991]  common_interrupt+0x8d/0xa0
[   16.785995]  asm_common_interrupt+0x26/0x40
[   16.786011]  sysvec_apic_timer_interrupt+0x74/0x80
[   16.786014]  </IRQ>
[   16.786014]  <TASK>
[   16.786015]  asm_sysvec_apic_timer_interrupt+0x1a/0x20
[   16.786025]  acpi_ds_exec_end_op+0x6e9/0x770
[   16.786028]  acpi_ps_parse_loop+0x563/0x9a0
[   16.786031]  acpi_ps_parse_aml+0x168/0x5a0
[   16.786033]  acpi_ps_execute_method+0x1db/0x310
[   16.786036]  acpi_ns_evaluate+0x3aa/0x510
[   16.786039]  acpi_ut_evaluate_object+0x80/0x270
[   16.786043]  acpi_rs_get_prt_method_data+0x5f/0xd0
[   16.786045]  acpi_get_irq_routing_table+0x6f/0xc0
[   16.786048]  acpi_pci_irq_find_prt_entry+0x8a/0x420
[   16.786056]  acpi_pci_irq_lookup+0x39/0x2c0
[   16.786058]  acpi_pci_irq_enable+0x9e/0x2e0
[   16.786063]  do_pci_enable_device+0xa7/0x170
[   16.786067]  pci_enable_device_flags+0x185/0x1c0
[   16.786069]  pcim_enable_device+0x41/0x80
[   16.786071]  nhi_pci_probe+0x78/0x1f0 [thunderbolt]
[   16.786129]  pci_device_probe+0x228/0x340
[   16.786134]  really_probe+0x1bc/0x510
[   16.786138]  __driver_probe_device+0x92/0x140
[   16.786140]  driver_probe_device+0x1e/0x110
[   16.786141]  __driver_attach+0xae/0x230
[   16.786144]  bus_for_each_dev+0x117/0x160
[   16.786147]  bus_add_driver+0x16a/0x2c0
[   16.786150]  driver_register+0x69/0x110
[   16.786152]  init_module+0x2f/0xff0 [thunderbolt]
[   16.786196]  do_one_initcall+0x12e/0x330
[   16.786230]  do_init_module+0x62/0x340
[   16.786232]  load_module+0x2f4d/0x30b0
[   16.786237]  __se_sys_finit_module+0x273/0x3e0
[   16.786240]  do_syscall_64+0x93/0x390
[   16.786251]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   16.786270]  </TASK>
 ...
 watchdog: BUG: soft lockup - CPU#12 stuck for 38s! [(udev-worker):555]
 CPU#12 Utilization every 4000ms during lockup:
  #1:   2% system,  0% softirq, 100% hardirq,  0% idle   (same for #2..#5)
 CPU#12 Detect HardIRQ Time exceeds 50%. Most frequent HardIRQs:
  #1: 219181     irq#14
  #2: 46316     irq#130
 Kernel panic - not syncing: softlockup: hung tasks

I can test patches, and I can boot with extra tracing: a kprobe on
generic_handle_domain_irq that logs
domain and hwirq already runs in my diagnostic boot entry.

Thanks.
