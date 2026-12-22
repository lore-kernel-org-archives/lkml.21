Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904972;
	b=NrWp4bp9vT7h3XHoPVi9CaOcZ/nu5Y6mP3x+xV/KDdY0XfwKosYxONUDs95N/Ab5UQ4x
	 M+IAAcdeyoYgbSQaQ2uyB+bCs+8SyEDjue700PqdHmP3B41tkyBCR3bEHkSI6nbpUKlRn
	 FzPzkPJl7wm3ONJsmIWaQ8YVIjAE2vPk4g/ypSrGVX+DG/oXUTZmnMBm4qrUPaaQbfllV
	 jhWbnn7gPUS+FEgDMkiTAILdKZUf7kn52I8oirTIz+nUXJQUlHzFkowjrfHDF+3I6dCk2
	 9vdzbA6WxPH5F5jFidUgJuAlnJUCiNdQiOkfizQR4PKLkueVASgCmZnQ4Siym22Ydag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GAgNuo8ny3s/3WgZ08v0U/mZxzvlPwt3wMdmlRbckkQ=;
	b=zJNN28jNkey00aLdCu2gw/a3F74MgMQHhjWmiM3eJdKNVFrfJoTbEFxP89AgTKZnMzn4
	 JqTSdb12TCCIc+auCVjJPoY8lgtaoKRVO5xQlmyUcseGkz+KLRcm6XIav2EN+q4qnM7tD
	 POnesqqXDrZ6SPZBQs3Uiu8FARQpiGhg+XirYCAwi1iZxHh+Jdo2HXCJiFIx/BHExoGE/
	 PU/i+rVLJzoQQwuH9Q3LvhpF62KnVClUc/HXy+z2M4E0Y/w4DA00ByFXRysyvRuTp0DjH
	 aIUCUSmQiIaJidDs84QkhHR7g8y5P9KifLjlx0Wf2vPCmMMzU2auNG3u9JTNfegHTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=g1M0AXkP;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327EE606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327EE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=g1M0AXkP
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1aefd1bf74aso312091c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797904971; x=1798509771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAgNuo8ny3s/3WgZ08v0U/mZxzvlPwt3wMdmlRbckkQ=;
        b=g1M0AXkP0GX3e0YNTtXL9vfD06pXNrfuycoeh2qbB/1ZDRJw5tV3pBazGuiugegvZ3
         N+4x+5g7Rcq8KyG8di/SZbC4mZa20fwZqQUFx1DuwDC4Gg7r2sZcK63rAPRpoKHAsL/q
         hfL1tWBVC6/eXz3SiKA+h0BOmmUjQ/F4SWG0IO3BvQn3LQZWcuTUHZXuXds8ooSsNzbv
         g0pZiCFp1AGOrZW1s8LQKhqcXcE/p6Q5E3IGNcz4AAWYJH8mCxzvzBbFEoZbE9zl03Wq
         /ornghE9Bwrw2KpkOiYkRbDvdzSMD+y9d8+B/7eGsSv/UupERlUXS5Snh6bCQF4QInuK
         etKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904971; x=1798509771;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAgNuo8ny3s/3WgZ08v0U/mZxzvlPwt3wMdmlRbckkQ=;
        b=W/8j531Juos4O+/S27/o/oTTmyKpDgX9R4cU6e5pMkwuFd5Dxaby6F01cK+2YWwjlW
         KQ6cR5NL6X0GwXbE8w0Q45Rf9vFW3u95rYQBShdNGLVamZMWJX733+sZX+r5L3MMp4bg
         P63Nqf087DFxiHRbKcu4YjYCbH+++ZXJyRrfJn4fq0BzKGVybuvRHE5LPCKbEUOPGZ3o
         xgS3ID0CtitwKdssUjbyrTibe9IhPenruN/OP6M0ZF1+ZnZSLyQmz8iqYNvH/zR6V5sH
         yoxYPGEzQ37jrgy73Zel0J9Eu5+tGzcooGltbCnmbk6jeK4te99LqQv4ZK37BtEqsixH
         7+5Q==
X-Forwarded-Encrypted: i=1; AL+hErGD8xrEGzZA1ik1fx5L5zfd+pBl6eQYa0O8Vi2YORSVcbYbF6r31xAKtufCEag0HPO+K1rBGVYBlcs4qrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE37uykaYMlETiAcB6ieYIYwGFUbR0Ycex1Wr6cbEKGanq3nv0
	n/DQzYVqzJ7HBwtuLQkE909VHjbzzyQ0UeGdsRFMQzPK8y5e9d61loPxKM5diIZ0nhHu2LsTCsD
	/FhraopE=
X-Gm-Gg: AZFdTZcM4fhK1cBWyXQ8i8zKeF3TqVT+uBD3VvKI1x3sbFBztD16Q0h5imuhhaZBzBV
	qY35/Tosq6QY6BaRGLSbsrtxGKyH79JPT62g1jeJOzttF7F2dyWKLKwzvtk/J0iQsuV22jD/zkF
	H5S/Q8nQOmNyQxykLg/qzxUF33yWvoMfnhNArD8xL8eAGlR047ZUvX8TNtYSssb+3YndxvUPNz6
	zMvolS0ZL6VJhWiVuUxyYJJ13RN9RlQBkaFn9P8B6YrQHXFluE8aJ7fwXn5kaQFWO1nc+l7kLOz
	5ag/hkjvbufsOicHZy0W+Pe/MrwI5xrbF85EOe2G9F3o4tIXA6XGZB/CdhLC+cLK6S7MedTdgaQ
	voRFNUgwI2UFt4RFfhbuStP+6PRIbOwDEB9CxGFfNO7YtGjV0l60AcZetX1hCwVIzVB47TRJaWM
	aWHOaWpmNUzIwvO8GyVdF3IncllHzc6tyVZpg/g/AXWzKb9HvyFsocRZQEPVlXTbDS3Q31QtARS
	sUdqiRFogeBfxBFcp1vzekP8FQCR6hvBFld9mO80IWJ8vPImhzlPhyxwUDwV2lnJGFWyvbeA+VG
	XhaMaC70NVUQaITtXvKmQsQeT8M7IaLP+oH0FId2t551EGXZUtK+aUr/taMeXu8=
X-Received: by 2002:a05:7022:28b:10b0:1b2:6b17:28e6 with SMTP id a92af1059eb24-1c9bb0c06d6mr541739c88.9.1797904970737;
        Mon, 21 Dec 2026 18:02:50 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm28502979c88.6.2026.12.21.18.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:02:50 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>
Subject: [PATCH v18 0/2] RISC-V IOMMU HPM support
Date: Mon, 21 Dec 2026 18:02:45 -0800
Message-ID: <20261222020248.80240-1-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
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

This series implements support for the RISC-V IOMMU hardware performance
monitor.

The RISC-V IOMMU PMU driver is implemented as an auxiliary device driver
created by the parent RISC-V IOMMU driver. Therefore, the child driver
can obtain resources and information from the parent device, such as
the MMIO base address and IRQ number.

Changed in v17:
- Rebased onto v7.4
- Request the PMU interrupt with IRQF_NO_THREAD
- Select AUXILIARY_BUS from RISCV_IOMMU_PMU
- Defer the overflow update to the CPU the event was added on rather than
  on_cpu
- Fall back to the closest online CPU when irq_set_affinity() fails
  (e.g. !CONFIG_SMP), and avoid rescanning CPUs on every online callback
- Inhibit the counter while reprogramming it on overflow
- Fix counts lost by ->stop() without PERF_EF_UPDATE
- Skip ->read() when no counter is assigned or the count is up to date
- Clear stale overflow pending bits in ->start() and ->del()
- Reset counters, OF bits and ipsr.pmip on probe and on teardown
- Reject config bit 63, and hardware without IOCOUNTINH.CY
- Initialise on_cpu before requesting the irq and read it with READ_ONCE()
- Fix IDA id leak when the HPM auxiliary device cannot be created
- Quiesce the HPM counters and clear ipsr.pmip in riscv_iommu_disable()
All of the above reported by sashiko-bot unless stated otherwise.

Changed in v16:
- Rebased onto v7.4-rc7
- Add irq_work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v15:
- Rebasd onto v7.3-rc6
- Use devm_add_action() instead of devm_add_action_or_reset() for pmu
  unregister. Reported by sashiko-bot
- Move local64_set() before riscv_iommu_pmu_set_counter() in
  set_period(). Reported by sashiko-bot

Changed in v14:
- Rebased onto v7.3-rc5
- Support sparse counters and the different width of each counter
- Accecpt custom event ranges
- Verify IDT supported in event
- Add warning message if riscv_iommu_hpm_enable is failure
- Remove raw_spin_lock for ->read() flow

Changed in v13:
- Reorder the registration of cpuhp action

Changed in v12:
- Rebased onto v7.3-rc4
- Add raw_spin_trylock_irqsave for ->read() flow

Changed in v11:
- Rebased onto v7.3-rc3
- Add riscv_iommu_hpm_disaable to destroy aux dev before MSI is freed
- Fix CPU hotplug race risks reported by sashiko-bot as follows
- Re-validate pre_count after reading hw counter
- Move hwc-state into atomic critical section (pmu->lock)

Changed in v10:
- Optimize hi-lo-hi by do while for hypervisor case
- Add raw spinlock for cpu hotplug race and IRQCHIP_MOVE_DEFERRED
- Remove irq work mechanism for IRQCHIP_MOVE_DEFERRED

Changed in v9:
- Clear PMIP in irq handler on wrong CPU for re-triggering IRQ
- Add a lock in offline_cpu to avoid cpu hotplug race condition

Changed in v8:
- Rebased onto v7.3-rc2
- Add irq work mechanism for IRQCHIP_MOVE_DEFERRED case
- Filter multiple cycle event case

Changed in v7:
- Rebased onto the v7.3-rc1
- Remove raw spinlock
- Check CPU matching at the beginning of irq handler
- Add PERF_HES_STOPPED check before overflow handling

Changed in v6:
- Rebased onto the latest v7.3-rc
- Use sysfs_emit instead of cpumap_print_to_pagebuf
- Set up on_cpu and irq affinity by cpuhp callbacks
- Change type of on_cpu from unsigned int to int
- Reject filter operands of cycle event in event_init
- Check return value of counter number and  masks in probe
- Add raw spinlock for race condition (third commit)

Changed in v5:
- Pick up suggestions from sashiko-bot as follows
- Fix event group validation for sw event
- Bind IRQ to aux PMU dev instead of parent IOMMU dev
- Clear OF bit when event is NULL
- Improve hi-lo-hi patten
- Add back IRQF_SHARED flag due to mismatch
- Manage cpuhp and pmu register by devre

Changed in v4:
- Rebased onto v7.3-rc
- Use is_sampling_event() instead of accessing vairable directly
- Rename the matching name from "iommu.pmu" to "riscv-iommu.pmu"
- Change the naming of PMU device for avoid ":" in PCIe case
- Add suppress_bind_attrs attribute
- Remove IRQF_SHARED flag
- Set irq affinity to local CPU of IOMMU
- Allocate ID by IDA for auxiliary device
- Pick up suggestions from sashiko-bot

Changed in v3:
- Rebased onto v7.2-rc3
- Use hi_lo_writeq/readq to access register
- Pick comments from sashiko-bot as follows
- Set IRQ CPU affinity
- Remove IRQF_ONESHOT flag when request irq
- Adjust cycle event check by checking event_id field only
- Fix bug for group events verificaiton
- Fix KASAN issue about casting 32-bit variable to unsigned long pointer
- Clear IPSR pending bit before starting counter
- Clear OF bit in event selector register in irq handler
- Release irq by devm instead of explicit free_irq

Changed in v2:
- Rebased onto v7.2-rc1
- Use hi-lo-hi mechanism to read counter.
  Suggested by Guo Ren and David Laight

Changed in v1:
- Rebased onto v6.19-rc8
- Pick all suggestions and feedbacks from v1 series
- Add cpu hotplug implementation to avoid race enablement
- Move PMU-related definition from header to c file
- Change PMU driver to auxiliary device driver

Changed in RFC:
- Rebase onto v6.13-rc7
- Clear interrupt pending before handling interrupt
- Fix the counter value issue caused by OF bit in the cycle counter.
- Invoke riscv_iommu_hpm_disable() instead of riscv_iommu_pmu_uninit()
  in riscv_iommu_remove()

Zong Li (2):
  drivers/perf: riscv-iommu: add risc-v iommu pmu driver
  iommu/riscv: create a auxiliary device for HPM

 drivers/iommu/riscv/Kconfig      |    1 +
 drivers/iommu/riscv/iommu-bits.h |   63 +-
 drivers/iommu/riscv/iommu.c      |   67 ++
 drivers/iommu/riscv/iommu.h      |    4 +
 drivers/perf/Kconfig             |   13 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1296 ++++++++++++++++++++++++++++++
 7 files changed, 1387 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

-- 
2.43.7

