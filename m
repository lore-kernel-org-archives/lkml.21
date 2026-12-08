Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765908;
	b=p2l+V1LVaXwGVL0m5iAz6KQFmJ6RjxUpNcZLaH3CkYfmfuLfoX9RdhREoM0I91kAAF5m
	 ko1ML+bDqFfNqCjmBnGhiVz4mWZFBvq0RE0zvY4o/wXUeLJGNeBXWoAQSTmJl1jdWM2Fu
	 NeoypwaKoN9EzIMp25eovtQlX28XlRDv51fv1zdDZh66DhfkMVhPvtFlRxegVhoUBdh+C
	 IVv5QhQ0ymDI90wsqfaB5bMPuQ91fwUuD7Nm7sLmJafLk74JMGKTpwphShbIZhDrDaAy+
	 L9Q+zQls8pF4T9Hc2lIhkhtYeaa46y7jpu2nXfP6Q3bJYTtTNh6pBrPYfDcx1EFbU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IBJ6n+SW7ocDLEUYC7GdLzhQE+cQuNx7gvjXxKwk0ZI=;
	b=o21gw5tzTumlDC0ja6bvVNXxUnstRptaIupfv/vroaVkx5FRkT5zmbEIL0HsHpI4knsF
	 i67RehTYuIhBz1J4bbbryPJd2rmDtIG8Pcu0y6uaxWG8KJuwTK6PekZmfd/lVGX9Vcdg6
	 d5z8P9dKB61tP/W849dy0EJ1h+5Y8MShwzPotMwtdKZUq3irASEoVWKbZ5k0T3PwOBPwb
	 VCDX6U0+eJ1L8dF9yFyMzJuPH/gPpwTqsjggoQlboTbIY+m/Ut2V/C/GELf95WXvZ6lti
	 z0BLMPWaAVzHcD/CDKoNPOmEP/iWmEFrZI7ANoDsrpZlH0tUx8TqY5fs94XgUmBFMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f1Okez/s";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89C0606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89C0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1Okez/s
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so1809545e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765906; x=1797370706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IBJ6n+SW7ocDLEUYC7GdLzhQE+cQuNx7gvjXxKwk0ZI=;
        b=f1Okez/sHd+RxYDaWQaDZHcwJisr6Zfok0dVMIKvps5E7CC1VOwG2i3QV3AjVXsI0y
         5qAFm7XDpwm96f13vMa0Wdd60cG4VcE5Q1QzOkQbfkf2VIhmXWZQS51ZAiihxrYyc3RV
         VnLxWg+HKv3yhlG9Fh0EMswpei/qLABb4B3zd6LqjYHhER8djQbO0lf1/iV3nWOLLWva
         UZzqmDVAgoL1y/KL3JIoBPK2PnVNtmfibWcP0KLT4etd/6vR3AOOJyi/wAoHYdbtjDhU
         pe4GGrB05ScgtL9FqU7NWJTmykE9O5f2i3dcLrm8cGvAZbjZ4JHxyfL4fEAhF2mJxQy2
         avKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765906; x=1797370706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IBJ6n+SW7ocDLEUYC7GdLzhQE+cQuNx7gvjXxKwk0ZI=;
        b=OZ1o39QgHQ1KZmrAxK5qssC2aqaFl6tNfvo+h4bqRnxv9ZQUw0aFZo7S1h68BT5Dv1
         Cq+n8z5bKVaPkI8NHq8mSZcNGqJKArLBajuVRpBDgqfhaD0Scgsk1//o68tgwMtjpoRT
         VY8W2RPswgdkyPuHb8RTPENANigLqT+UtayIY50HIZowpZ0NrUMvhv5OJZHZdcSPWKuI
         DvX6JkgqoZKwmagm1V148BHAOINFUo6t1ROsBKzZAsmMk5qXLwIfmwNy1NpQ1KP0WavC
         LA/OO7jdm7nnZuKcT/hmdAxZh7NFxFn69/rqycFP/R2dS+K7bwb2+ylMBwRhqOPqA37X
         7ecA==
X-Forwarded-Encrypted: i=1; AL+hErHJYndkI0xjzXJ+V4zkMVTptVTpgf/b/DcM9K2/gGFtH2QDGII4FKcKGPuqBj+i5nn/UwBk8A2o24bmROw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MmW/mJIZAtNlA8jrYqKxDxZB1/S373nj/ShGE6gFEDdkCu34B
	AjRWWpbvD+WlPAvYjBfJsSbOy3WMVGK700qVzCZJ0W6rGNu+9G9oYv4=
X-Gm-Gg: AZFdTZfUoKKaKvxqovOBsBAV4dDTEcgz6e85+rOOUFIGW2ZwtMt3kzQ+uELNceXVxao
	n9sr3fvxyzOif6+mOA5gPklIyvLFHW6U6GoKBQjCRRANOyoDxkenx1vgik/Fwy3nnUaL/up5nFa
	F5pka1D0ZQm5HNiOsswzDKuMsVQdU5jqfI+7M+CD2y40iP7Cn3bMJ1DOPAasNV1/Z2OqqsIzPoE
	JAbovLsKfOxjvsGOycOzFFj8BanUEPQ0TXTFOe/UYMySrNn0gsUU/GxmSyrnIhi2golpbOifMQp
	BP9KKHIipZFgeQrJcxVu5uVHICGDq+NZ3C0Xp2e7YzzNsEmD49PurHPkXCzOOHebVyQOjNg3gnA
	PnozkivLBt/aPg1I0pZTYlB10YsqijhfH959DGhJgrmZj8AhSXRh6MeB9FAUCPJ9iOjL6vzOuis
	eXfkb2u+n6KJ+Y9XF0ggjzt4Kzcqtr+n8tZ6DyUedmNyAyRclgvZDzarihotgNWSdGrjwDQqK1Z
	UBpYTyS9WWv3ychiUUPGxyBIoU/jHviFRhI59jyPFKISFxj/Z3fXkSuJH+NgG0rxnXqv7GgVmrv
	3QWYUU/DzPBo8e3t4zI/lG9GyeZjtmbjY0v028uCcREALRYKEJ4rVS8ivax2T1SgIMWFXjNnmJF
	i84TYTx3brIDO2n1zeA3TF2StHYaYDB/vVfHBNPCrxa9WRaAUsn6PA8r7Ad5ylH2A7uPK/3U1yQ
	==
X-Received: by 2002:a05:600c:3acb:b0:4bc:ae4:81fd with SMTP id 5b1f17b1804b1-4bc0ed53516mr11369835e9.33.1796765905842;
        Tue, 08 Dec 2026 13:38:25 -0800 (PST)
Received: from sulf.fritz.box ([2a02:2455:84af:fb00:bb6f:1759:b2a0:d17a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c7csm1490645f8f.50.2026.12.08.13.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:24 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	Xi Pardee <xi.pardee@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angel Lindo <angellindo@gmail.com>
Subject: [PATCH v2] platform/x86/intel/pmc: Add Sunrise Point-H support
Date: Tue,  8 Dec 2026 22:38:10 +0100
Message-ID: <20261208213810.562280-1-dnlbtz@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Angel Lindo <angellindo@gmail.com>

spt_core_init() decides between the Sunrise Point and Cannon Point
register maps by looking for the Sunrise Point PMC PCI device, but only
the SPT-LP ID (0x9d21) is listed. On Skylake-H/Kaby Lake-H systems with
a Sunrise Point-H PCH (PMC 8086:a121), pci_dev_present() fails and the
driver takes the Coffee Lake path, using cnp_pmc_dev. That map does not
describe this PCH, so the debugfs output is wrong.

Seen on a MacBookPro14,3 (i7-7820HQ, PCH-H, PMC 8086:a121). With the
stock driver, ltr_show lists Cannon Point IP names (SOUTHPORT_A, CNV,
EVA, ...) and every entry reads RAW 0xffffffff. I was debugging why
the package never goes deeper than PC3 on this machine, and without a
working PMC map there is no way to see which PCH IP blocks it.

Add the SPT-H PMC ID to spt_pmc_pci_id[] so these systems use the
Sunrise Point map.

The PFEAR map is reused from SPT-LP as is. SPT-H has two more PCIe
controllers (SPD and SPE) which spt_pfear_map does not cover, so
pch_ip_power_gating_status is incomplete for them. Bits 13 and 21 are
RSVD in the SPT map but SPD/SPE in the Cannon Point map; without
documentation for PCH-H the map is left unchanged.

Tested on MacBookPro14,3 (Apple firmware 529.140.2.0.0), kernel 7.2.5,
with the module built with this ID:
- ltr_show lists the Sunrise Point IP names, and the values match a
  direct read of the PWRMBASE registers through /dev/mem bit for bit.
- pch_ip_power_gating_status follows device state: LPSS reads On while
  the Bluetooth UART (00:1e.0) is bound and turns Off once it is
  unbound and the UART enters D3hot.
- No warnings on load.
- slp_s0_residency_usec reads 0 on this machine.

Also tested on a second MacBookPro14,3, kernel 7.3.6: ltr_show,
pch_ip_power_gating_status and slp_s0_residency_usec match the
PWRMBASE registers read through /dev/mem; ltr_ignore and ltr_restore
set and clear the IP's bit in LTR_IGNORE at 0x30c; after a hibernation
the module is still loaded and LTR_IGNORE reads as before it.

Assisted-by: claude-opus-5-5
Signed-off-by: Angel Lindo <angellindo@gmail.com>
[Daniel: dropped the Fixes tag, stated that the PFEAR map does not
 cover SPD and SPE, added the tests on a second machine]
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
Changes in v2 (Daniel Betz):
- Dropped the Fixes tag.
- Stated that the PFEAR map does not cover SPD and SPE.
- Added the tests on a second MacBookPro14,3.

I sent a patch for the same bug on 2026-12-05 without having seen
Angel's v1, and Xi asked us to coordinate. Since Angel's v1 got its
review on 2026-11-16 and no v2 yet, this is his patch with Xi's
comments applied, Angel kept as author. This replaces my patch. Its
Union Point ID (0xa2a1) is left out until someone can test it on a
200 series system. Angel, if you would rather send v2 yourself, say
so and I'll withdraw this one.

v1 (Angel): https://lore.kernel.org/all/20261005-intel-pmc-spt-h-v1-1-78c98e4f4620@gmail.com/
my patch: https://lore.kernel.org/all/CAH5ZuK96PB4dwHxHLKGA8xxL9tT_0Jr3=LuVfjWpVXK+Y_gV2Q@mail.gmail.com/

 drivers/platform/x86/intel/pmc/core.h | 1 +
 drivers/platform/x86/intel/pmc/spt.c  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/platform/x86/intel/pmc/core.h b/drivers/platform/x86/intel/pmc/core.h
index e55164e58..7d3c4318c 100644
--- a/drivers/platform/x86/intel/pmc/core.h
+++ b/drivers/platform/x86/intel/pmc/core.h
@@ -36,6 +36,7 @@ DEFINE_FREE(pmc_acpi_free, void *, if (_T) ACPI_FREE(_T))
 
 /* Sunrise Point Power Management Controller PCI Device ID */
 #define SPT_PMC_PCI_DEVICE_ID			0x9d21
+#define SPT_H_PMC_PCI_DEVICE_ID			0xa121
 #define SPT_PMC_BASE_ADDR_OFFSET		0x48
 #define SPT_PMC_SLP_S0_RES_COUNTER_OFFSET	0x13c
 #define SPT_PMC_PM_CFG_OFFSET			0x18
diff --git a/drivers/platform/x86/intel/pmc/spt.c b/drivers/platform/x86/intel/pmc/spt.c
index b50534aa2..5c4b8d536 100644
--- a/drivers/platform/x86/intel/pmc/spt.c
+++ b/drivers/platform/x86/intel/pmc/spt.c
@@ -138,6 +138,7 @@ static const struct pmc_reg_map spt_reg_map = {
 
 static const struct pci_device_id spt_pmc_pci_id[] = {
 	{ PCI_VDEVICE(INTEL, SPT_PMC_PCI_DEVICE_ID) },
+	{ PCI_VDEVICE(INTEL, SPT_H_PMC_PCI_DEVICE_ID) },
 	{ }
 };
 
-- 
2.43.0

