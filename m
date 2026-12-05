Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796478865;
	b=X59as+5n4GmuAtbHBr+eyA9cdIagT3ngcNnusLlS/kZktvYPHSzz4gFkHUN4Q2mUj5hX
	 irQE1heFW7KpntPOOK370gOUElcRAHbRh9eU5cmr2LsMGK0f7UPiwlHFHA8rSktQDf/Ye
	 TE9siUIoPCS2ksmWUNx3e9y6YaNLWupa8QIHVqywL6b3VD+Lpzi6qZ1Q0g++bYhFpYJ/P
	 GRxJOYjLL3bpppdTH+KEyMjT3awVfapqx81MlDrvYwS0t4GAf2X2d4r27uvEi4VJBRFcL
	 ujzrfzC0kdckBLY0lSxCeOmoQSfrw5a3Z55Aj6CAGRUb22lq9eJXsb+A4EItZILZ7kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=23rhuCvKuMUJMdcj11nw7GdBV1ocjX7RQ0QUSQx8DyI=;
	b=LiP6sVPobLLAbQCEPhoF5dhz5yaNYmYFJ+He2MPrxwF36Gaa54Risn10LPX35GiAohbu
	 K/p3zO7c2afJvvbQNFxhOvjUjQd4SXNN/Fag0pdZl8DyxKaqmVj8GIcvdd0y/GVByoNGg
	 /JnldTDwAH6TKF6cuLEY80SMCtDSQz3Ku8YfEA6u3LCWL3U2ysFfZeEffffdZ0x9BH2SU
	 N7mK3ctaLS8KOkzD+bl2gVwWwf97X0qykcs+GFSEN6zs3Gmb7VnqGeDLoQMlLZxG7LQDl
	 vFlaGS5e90VD2v0NE2pkrL2AIoD/HKJB+XsuPK4EN3GcCEkDJqnzPty9sB+alq8Q4ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0+JMquV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ACD606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53ACD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0+JMquV
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67be1e468a8so1304049d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:54:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796478864; cv=none;
        d=google.com; s=arc-20260327;
        b=rwEkgmytVh17GLwNo1rYSqDVJ1QUrhLZrW+52yw/XzE/6p8V45P5NM4g1PxafqHiu/
         93kXOW2Q855JpO5K3uGXww9RUyqnLjaiyHF2DneWVfh0E/oxy7tmuxOVhlayiGun0WF2
         Oi0TwTSBUFg+VgHQ8ze1WcIprN6zZsqztBSfxw+P/9ONaEISTS6L3xrkootQgI5EoFzt
         OmP8PDhWubrI1hFvCf04RBfmNk0MjRJML48QZHB8/eOqASKJlxuzBxT7KkDNEvNpHKEv
         ns6zYk6nipJzxO7L23B9Gh21JVvxpIQgQ23mEvV6VTzBzeQdwYCWXOEfoNlbYdqTK/P+
         v9Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=23rhuCvKuMUJMdcj11nw7GdBV1ocjX7RQ0QUSQx8DyI=;
        fh=EeGHadD/jMpyoYJq8Fx3DlCA4eplW/F+0z7v93Sp1BQ=;
        b=EIXRCyz4etzjUPdBnwVPq2Zg3thFKDIA6XJKuY+4wEfd4+eTB8/ASY0YBulQR3S/Wq
         HzFz0V8QYUx2xs9EizybPe8RRLiOg9a3ZzjD5dsgHtE8jwVnfz8w1b8FoGb9R11/7Zix
         1IyyR6ozWq3Kny2WlvfWKPywKNSzdpTNUp0TGaVxBMdjUK0Eu7xpsrs7D6oC1bYx4aG8
         4MGorG2wqztrjmHQTNGRAEbC3vVnMtO8jLZobeTpBTMW2EoJ9+IPDdk1Xg6Jo0CiM1/N
         MhYs+Tg/eg/tIP8es4nrHa3bTFhan9LRG4usj2Tz7V9zXU/ib22mYidJXpo//gZyJZO6
         1CQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796478864; x=1797083664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=23rhuCvKuMUJMdcj11nw7GdBV1ocjX7RQ0QUSQx8DyI=;
        b=Z0+JMquVbMx2x0p2iIYdsEH3md2PNnlkIDTeKkSTvW9eRHZZtz/Mdsu8v6ZM7JG3tr
         sdSC8KhX1TIbFl1YW+V9Mje52MiVd/3luLzFsUtQ0NjfI1YB1eNMfkhelqx+lo9PKS8x
         z4kL6+Qgyroph/K9r4AYXPhriGOUobt/Ytk6q1ZpSgrsUTcxkF0suD20qZJYGMjQUCv9
         WzUpifMwnQqyrOaUdZSHbe7L4EsdDOEOSCNJ/ez0Yy2HyDi74xnMNpQwQyR0/sdPtmAL
         NMMQHnr1Ex55vaMVdY6+JmvJz0qvVKTQrzmaSSbdCC/7MaM5Hx/+vhGP5cbn2YdPqZYl
         CMAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796478864; x=1797083664;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=23rhuCvKuMUJMdcj11nw7GdBV1ocjX7RQ0QUSQx8DyI=;
        b=bvRtGFgOlQxDapgQxvdtK7LYq3YspUgtFQNJAbRYdvQDVdcwRczeUd2RaW6GVEmAe1
         yKjLZCbtdqbXJIp4Hq7YBCpXtl4swfvmHK9zMSe4VK/TNy+imjCzVYVCMlit4vCOFNpR
         G3siVEnL9Th5a0/iyX7fo6ggIaI9cICJWLavTJm71uuQTuH/P4NXfGRiHyOHvdSyLyYj
         rVa753bObEP48OdG47qIHKXr5OFGXZZ8Li52Z52M4yeqwSzKSw2Lcf1KKS0dbfKtEn+A
         bQmueRJKxwtW1FVa/gEvKco6v+qJIgqk+WNkxo/c7QdekFsqFWD18DDnQrkV3uljs8Er
         4PBg==
X-Forwarded-Encrypted: i=1; AL+hErEDd0/Cp1O2ctYeIjlcKmErf7GkrGOYxrCgqs9OnLWfIEClvjOFLzZRa4cq7YZJL8jYF4tSfhrTFZLfMgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrMXmirAFkmQ+APgBMXAnQ+VPuXkpfUBeEKEe4+Hv649xJ6/o5
	olMkzVJAFnk8uihV3p72u3A7UKsfC6RBoMPl1sftFabqYK6DS+QyQvWxRrRMec++zLWTm211Y9O
	hJITXI+dhTNGJ6nj12h+Fsb4JxZd0WA==
X-Gm-Gg: AZFdTZd9b3Qe4zFtlkXcQi8gJ0+Y+nKRC/EjT5bw2Qi6D+BHS8JSSZiOzNV5FSPOqWu
	JH2yBcsio/6yuUC+DKVGhZOTXMHJFQ6m6tAYUN788kWfPwK9dP/b1GAPGffnZ1VQlDU0JjJweNV
	z3HHqDkkvxaxTDJzevrF0/xkf2hTzGt/q4KZxWbiMuTnZXrSSgwhH3mPVQLjp50dUF84y+rnHJF
	1/ZsLkOa+YOcHSpcGW90A721+2XP+FcVKDdTP1coNBRnZ1rYXvjOWfCdcaNWeFLNHGo+J5/jLzV
	9V2csXUG49kG/iPENSozfpQsq05WC+rHaJTxoE3g1XvLkJVZXCQZypIKbitBraOuGetClyIe8uo
	B481raB7hHUkWFiGwFcpA7JzSbYX9j8Iv5M+G+acTs64yPbN62jgNkHeoWg09jdyhme7c0OIiWp
	uabrP1+W33YHlx+YTXVrhY/CDGBJ9EvucoNMMm+Ez7f6pfYfSbc696K3mREuyqDppRS9v7kxr12
	obdYJZPf1XJ02/q6lC7pLYDZ805JaZDM9scKn6euw==
X-Received: by 2002:a05:690e:1919:b0:679:c0f6:2c59 with SMTP id
 956f58d0204a3-67f72427e92mr2553637d50.79.1796478864271; Sat, 05 Dec 2026
 05:54:24 -0800 (PST)
Received: from 281898902764 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 05:54:22 -0800
Received: from 281898902764 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 05:37:57 -0800
From: Daniel Betz <dnlbtz@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 05:54:22 -0800
X-Gm-Features: Aa3M54oqQ2-oeiIJSX3K8jBrDMyr-bS4dk8XomVSajLVRiYppUY7JJhhlZ6-iJo
Message-ID: <CAH5ZuK96PB4dwHxHLKGA8xxL9tT_0Jr3=LuVfjWpVXK+Y_gV2Q@mail.gmail.com>
Subject: [PATCH] platform/x86/intel/pmc: Fix the register map on 100 and 200
 series PCHs
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, Xi Pardee <xi.pardee@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

spt_core_init() tells Kaby Lake from Coffee Lake, which has the same
CPU model but a Cannon Lake PCH, by looking for the Sunrise Point PMC.
It looks only for the Sunrise Point-LP PMC (0x9d21), so systems with a
Sunrise Point-H PCH (PMC 0xa121, the 100 series and C230 chipsets) or
a Union Point PCH (PMC 0xa2a1, the 200 series chipsets, which the
Z370, H310C and B365 boards also use with Coffee Lake CPUs) get the
Cannon Lake register map. The Sunrise Point PMC reads all-ones at the
Cannon Lake offsets: pch_ip_power_gating_status shows every IP as
"Off", ltr_show shows 0xffffffff for every IP, and
slp_s0_residency_usec shows all-ones times the counter step. On
suspend the driver writes its LTR ignore mask to 0x1b0c, which this
PMC does not decode, and not to LTR_IGNORE at 0x30c.

Add both PMCs to the IDs that select the Sunrise Point map. The 200
series datasheet (335193-006) lists the same PMC memory mapped
registers as the 100 series one (332691-003EN), with the same offsets
and defaults, and the same fields in PM_CFG, MTPMC, SLP_S0_RES,
CIR31C, PPFEAR0 and PPFEAR1. Neither documents the LTR registers. The
Cannon Lake PCHs of the other Coffee Lake systems carry other PMC IDs,
so they keep the Cannon Lake map.

Tested on a MacBookPro14,3 (Kaby Lake-H, 100 series PCH, PMC 0xa121):
with the patch, pch_ip_power_gating_status, ltr_show and
slp_s0_residency_usec show what the PWRMBASE registers hold when read
through /dev/mem; ltr_ignore and ltr_restore set and clear the IP's
bit in LTR_IGNORE at 0x30c; after a hibernation LTR_IGNORE reads as
before it. Not tested on a Union Point system.

Fixes: 661405bd817b ("platform/x86: intel_pmc_core: Special case for
Coffeelake")
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
 drivers/platform/x86/intel/pmc/core.h | 4 +++-
 drivers/platform/x86/intel/pmc/spt.c  | 5 ++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/intel/pmc/core.h
b/drivers/platform/x86/intel/pmc/core.h
index e55164e58..2981d1491 100644
--- a/drivers/platform/x86/intel/pmc/core.h
+++ b/drivers/platform/x86/intel/pmc/core.h
@@ -34,8 +34,10 @@ DEFINE_FREE(pmc_acpi_free, void *, if (_T) ACPI_FREE(_T))
 #define LPM_REG_COUNT		28
 #define LPM_MODE_OFFSET		1

-/* Sunrise Point Power Management Controller PCI Device ID */
+/* Sunrise Point and Union Point Power Management Controller PCI Device IDs */
 #define SPT_PMC_PCI_DEVICE_ID			0x9d21
+#define SPT_H_PMC_PCI_DEVICE_ID			0xa121
+#define UPT_PMC_PCI_DEVICE_ID			0xa2a1
 #define SPT_PMC_BASE_ADDR_OFFSET		0x48
 #define SPT_PMC_SLP_S0_RES_COUNTER_OFFSET	0x13c
 #define SPT_PMC_PM_CFG_OFFSET			0x18
diff --git a/drivers/platform/x86/intel/pmc/spt.c
b/drivers/platform/x86/intel/pmc/spt.c
index b50534aa2..feeaa99f7 100644
--- a/drivers/platform/x86/intel/pmc/spt.c
+++ b/drivers/platform/x86/intel/pmc/spt.c
@@ -138,6 +138,8 @@ static const struct pmc_reg_map spt_reg_map = {

 static const struct pci_device_id spt_pmc_pci_id[] = {
 	{ PCI_VDEVICE(INTEL, SPT_PMC_PCI_DEVICE_ID) },
+	{ PCI_VDEVICE(INTEL, SPT_H_PMC_PCI_DEVICE_ID) },
+	{ PCI_VDEVICE(INTEL, UPT_PMC_PCI_DEVICE_ID) },
 	{ }
 };

@@ -146,7 +148,8 @@ static int spt_core_init(struct pmc_dev *pmcdev,
struct pmc_dev_info *pmc_dev_in
 	/*
 	 * Coffee Lake has CPU ID of Kaby Lake and Cannon Lake PCH. So here
 	 * Sunrisepoint PCH regmap can't be used. Use Cannon Lake PCH regmap
-	 * in this case.
+	 * in this case. Union Point PCHs, also used with Coffee Lake, have
+	 * the Sunrise Point regmap.
 	 */
 	if (!pci_dev_present(spt_pmc_pci_id))
 		return generic_core_init(pmcdev, &cnp_pmc_dev);
-- 
2.43.0
