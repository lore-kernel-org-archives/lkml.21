Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981939;
	b=CFJpMPVGMKGku4oIraLkC6JHu8lH13pCG3QoGA7Oyzu1xwgJlF5R07ySj6DOhuUDoQgN
	 iRgRq36HagdHVsGNDJXMUlQafTDzHWQu9esSRWTqx+Xf/Rgdla1N/T1YmnxN/bWe1PKu/
	 oP6VrifhMfCO4QyMgiw9OYV25VB4YumjfWF3v4FIQj23vCS7atlzj/vIZpWj2rBb2XNuX
	 XpzdQxKHvfULkNGMBa2Fwy6GUwWZ8MzI0uhRaAUw5hKEU6m4y7iASzW4IK+jNSV17VI9K
	 ExQfpNY1JVKo2GnIG2IItfKwAy1TCxkOLJk+s5W6gLGbhem4PlvT9X1ENaCWqmwiK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981939;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Last-TLS-Session-Version;
	bh=rm7qJBHVR9TTjcqTDetxrINnjE1dcZ/n9O70nxrryb8=;
	b=i1C66T04U5jyykL+rJSpKkgNqi1gk712dgr5IZ24yNfZ/R/PD3B4LF0HdddGObGOL4E/
	 AG0aiA0jhDMEd1ePQjcdugz9VE8AE+QW24vQP/5/eflvL3800iCifXX62lZZ1Y7bLQLVe
	 R3emNIV3pkQPvaZRW049/lJT6x5ctyFzImd1NyrZ0hP8GvxR9ZQTiIvZkD33+0IQ9uH5Z
	 vBz679XsM+Hepd3Kz+BQsc6ATSwS3/xyLIrbhiHPxEVdBmXwvbCIYOvpCC48YFjLpqHww
	 qE6+drg0ylV4wr+QgO8wB4FfMIcOclPcrvKgzrcdHqqCTGx0dqzN3IIcOL+8gt7OTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nRPW7EY1;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD65606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nRPW7EY1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9F1E6C000A4;
	Fri, 11 Dec 2026 09:39:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9715E60495;
	Fri, 11 Dec 2026 09:38:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2B76B11ED0761;
	Fri, 11 Dec 2026 10:38:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796981935; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=rm7qJBHVR9TTjcqTDetxrINnjE1dcZ/n9O70nxrryb8=;
	b=nRPW7EY1yQmZAqHfzLPJ39QwCHpJl8LZWsaJu2gMBAbMTXDUun9gYgVhZF/2hX813Y8PtQ
	iFce1MSoQ/GO7Y0HY5gV9NKxZMpb0Q/D+5OhBFbRQG/E4r6d+hbgzOcqBafHMYbohICmdh
	QrVYMkEdu7Z73MhFhBc7XgBWRwLuO1PSSIYbNrRlXEDVlKKj6LGwHJCMnVktbAg0B4R1EF
	NO27AbtLNczaWp5URXAusln6RHVqjMbF3rw7MpK1fDC/aQZzgIB4Om1bHWN4BhTozkS4ho
	41YyiOrLpuRhvGU0usyoRwQ2GsIDD+sy7UMIb6GR2s80DvBLld+i69dOunw7Cg==
From: Paul Louvel <paul.louvel@bootlin.com>
Subject: [PATCH v10 0/3] Add Renesas RZ/N1x EDAC driver
Date: Fri, 11 Dec 2026 10:38:37 +0100
Message-Id: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XQzUoDMRQF4FcpszZyb/7jyvcQF8lNYkdqR2bqo
 JS+u0kLOmWi0GVCzpfDOXZTGvs0dQ+bYzemuZ/6YV8OCHebjrZ+/5JYH8tFx4FrcKjZu//Ysdk
 wwUZClqInhlkal53OpExXgu9jyv3nWX16vpynj/Ca6FCl+mLbT4dh/Dp/O2N99+8HMzJgEYS2l
 lvBg38Mw3DY9ft7Gt6qdwlz+WfYQEjCkESP9ipc+8182cA0EV6QrJRFEBghp5sa1HAglKBRYyJ
 aNxCLBlw0EVEQZQVa8kIGL25qUMMhWlDSq4AW1g3ksoFtIrIgUktdCEOe3BpRPwgCqCaiClKW8
 JCRy0CNJnqBYHsLXRCeMerMs5ExrBGzRFwTMQWxkowmHY1yao3YXwSxvYktSIrGIRSKsLGJWyA
 cmoirwxrIPOmyPcVr5HQ6fQNgCcsyqAMAAA==
X-Change-ID: 20260916-paul-v7-3-rc1-edac-1f479f96fc57
To: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-edac@vger.kernel.org, devicetree@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Herve Codina <herve.codina@bootlin.com>, 
 "Paul Louvel (Schneider Electric)" <paul.louvel@bootlin.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796981931; l=6493;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=EHmUHmnP/qJ66jZUnUnbJRDziw3dGecCIlK/172yx8A=;
 b=p+ht/qMfA60UPsQykIg5ionATOnLOm0dpoyXllRZG3BRrgqy64cZBj7oGgP9JE2J+TZ80RkX8
 oAbZr28BYohB0jAMlJ11ZL1wzgIfNKvSNQw8h/8mqRLLjCrPKCAKvN7
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The Cadence memory controller found on Renesas RZ/N1x SoCs supports ECC
with SECDED.

The memory controller found on the r9a06g032 supports at most a single
DIMM of DDR2/3, up to 2GB.

Add the EDAC driver for this memory controller, and the relevant
device-tree binding. Also add the EDAC node to the existing r9a06g032
SoC base device-tree.

Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
Changes in v10:
- Patch 2:
    - Use str_enabled_disabled() for the ECC status message, as suggested
      by Geert Uytterhoeven. Add linux/string_choices.h include.
    - Use field_prep() for the register read-modify-write instead of
      using __bf_shf().
    - Rename the Kconfig entry to "Cadence Memory Controller".
    - Drop the unnecessary linux/mm.h and linux/string.h includes.
    - Drop unused macros.
    - Drop the remaining cdns_ prefix from static functions and the CDNS_
      prefix from register macros.
- Link to v9: https://patch.msgid.link/20261120-paul-v7-3-rc1-edac-v9-0-470f2e6928cd@bootlin.com

Changes in v9:
- Software scrubbing was failing because the pfn returned by the driver
  was wrong. Instead, use the pfn of the start memory address where DRAM
  is mapped as a base, and add the pfn of the address that the DDR
  controller is reporting.
- Do not report EDAC_SECDEC capability on the DIMM if ECC is disabled,
  also do not expose debugfs attributes.
- Remove 'edac' label on RZN1D DTSI.
- Link to v8: https://patch.msgid.link/20261118-paul-v7-3-rc1-edac-v8-0-ed791084cc19@bootlin.com

Changes in v8:
- After discussion with Wolfram and Geert, the driver have no reason to
  be disabled by default. Remove the status property in patch #3.
- Added Reviewed-By trailer.
- Reparent on next-20261116.
- Link to v7: https://patch.msgid.link/20261019-paul-v7-3-rc1-edac-v7-0-84c76c6d7595@bootlin.com

Changes in v7:
- Patch 2: fixed weird formatting of cdns_ddr_ctrl_of_match.
- Patch 3: did not sync trailers added in v5. Added Reviewed-By of Rob Herring.
- Link to v6: https://patch.msgid.link/20261013-paul-v7-3-rc1-edac-v6-0-2f1d6f2f74db@bootlin.com

Changes in v6:

- Patch 2:

  - Sorted the includes alphabetically. I have also ran a check with
    IWYU and, after careful checking, there is no superfluous header.

  - cdns_get_mem_sz() helper inlined into cnds_setup_mc().

  - Debugfs helpers built unconditionally with no-op stubs if debugfs is
    not selected.

  - Port command channel error reporting removed since it does not
    belong to an EDAC driver.

  - Removed useless comments.

  - Renamed macro prefix to CDNS_* instead of CDNS_DDR_*. Also indented
    all the macros definition at the same level.

  - Dropped cnds_ prefix to the private structure.

  - Shortened interrupt unmasking into a single macro to shorten line
    column length.

  - OR'ing flags to detect type of errors in irq handler.

- Link to v5: https://patch.msgid.link/20261005-paul-v7-3-rc1-edac-v5-0-140a0f124bc0@bootlin.com

Changes in v5:

- Patch 1:

    - Reworded commit title.

    - Dropped unused label.

    - Switch to plain flow scalar for description.

    Note: keeping cdns,ddr-edac compatible after Krzysztof's comment.

- Patch 2:

    - Setup IRQ after allocating and registering the device to EDAC
      core.

    - Explicitly free the interrupt line with devm_free_irq() to avoid
      any UAF before releasing MC.

- Link to v4: https://patch.msgid.link/20260928-paul-v7-3-rc1-edac-v4-0-4646a5b7cac9@bootlin.com

Changes in v4:
- Patch 1 and 3: drop the RZN1 family compatible, as requested by Geert.
- Patch 2:

    - Instead of using FIELD_MODIFY macro that expect a compile-time
      constant mask, use binary operators instead. Note that the new
      code is doing exactly what FIELD_MODIFY do, minus the error if
      cdns_rmw() is not inlined.

    - Use a spinlock instead of mutex since the locked region will be
      really fast to execute. Only lock it once for two register rmw.

    - Use edac_debugfs_* facility instead of sysfs attributes. Use a
      separate "bits" and "inject" file instead of just a single file.
      This is better since clients can read the previously set syndrome.

    - Cleaned up the probe function in separate functions. Use a remove
      function instead of registering custom devm action. Use a goto for
      resources cleaning.

    - Mask all interrupts before un-registering the memory controller.

- Link to v3: https://patch.msgid.link/20260924-paul-v7-3-rc1-edac-v3-0-bd8054a5b180@bootlin.com

Changes in v3:
- Patch 2:

    - Added trailing newline to end message.

    - Forgot mutex_init() in probe...

    - Registering the MC at the end of the probe.

- Link to v2: https://patch.msgid.link/20260924-paul-v7-3-rc1-edac-v2-0-bc1406161ecc@bootlin.com

Changes in v2:
- Patch 2:

    - FIELD_MODIFY() is always called with a compile-time constant mask
      in this driver. I see no problem here.

    - Use devm_clk_get_enabled() so the driver does not need to store
      struct clk_bulk_data outside the stack space.
      Clocks are not manipulated outside of probe.

    - Introduced a mutex for rmw operations in inject_ctrl_store() sysfs
      callback. Rename drv to priv in cdns_rmw().

    - Return IRQ_NONE if the stat int register is empty.

    - I see no reason to follow Sashiko last remark on this patch.
      Is an unhandled interrupt a big deal in this case ?

- Link to v1: https://patch.msgid.link/20260924-paul-v7-3-rc1-edac-v1-0-70be37c41a18@bootlin.com

---
Paul Louvel (3):
      dt-bindings: edac: cdns,ddr-edac: add Cadence DDR EDAC
      EDAC/cadence: Add Cadence DDR EDAC driver
      ARM: dts: renesas: r9a06g032: add EDAC node

 .../devicetree/bindings/edac/cdns,ddr-edac.yaml    |  61 ++++
 MAINTAINERS                                        |   7 +
 arch/arm/boot/dts/renesas/r9a06g032.dtsi           |   8 +
 drivers/edac/Kconfig                               |  10 +
 drivers/edac/Makefile                              |   1 +
 drivers/edac/cadence_edac.c                        | 380 +++++++++++++++++++++
 6 files changed, 467 insertions(+)
---
base-commit: 749a4de370409464cf8501ec5b2451df45c84eb4
change-id: 20260916-paul-v7-3-rc1-edac-1f479f96fc57

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

