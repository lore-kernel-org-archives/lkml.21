Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206333;
	b=Sy/ugV/SGLzGeHRyKqIpq5zO8V5x3KgP+j4dRUpqsSiTzhcMccTzCV8oEIobw4WOXwa1
	 EaBcN3OLY+ItCOwCsRiTkgMvF4nE8dFsr4Vra18aVKYQfPnou6vx3QGLsYpmD8NT3yv1y
	 cBl/7az+b2/46ujOAnvqoK4kPicMVeoCAqBfgGdMqBul1ZFQ4MpiSiqCMLQYyyMvWNIZx
	 TmoD09eSzYLzT2eo0aIqqN9zGn7jRD+V6aKvKtrfhHelsxJjdTgWnkynGizz+I66d5OPJ
	 jziTMdo/DKwmtjzYrpK19hfYK26WsCmgzX2qGdnIb3MHZAV0N2C9A9/4B9IKrml1XaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206333;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=ff0uyjgywuYxJRkv2G3+lj//vJB80DoueaPjIEdmeJo=;
	b=lhgus7F66uJnbGXF6qp16PVFWQMSD0lHxo7n4t4yA+MbTpJPC2Wu3wpGb8MbQAEzi6NJ
	 Hs6KDrGM8M/VnQtrH4OWK+8KKL2zyXqi97Fw2Eg59//H2G7Ziq3AjJLDRaBnsNrdW5s40
	 ZOozNz42BZm7IuMelMc6gMmll0N8Cowqqi16banCKrVHza3Dou9DxwGDYB63oMVvX5JHi
	 c5UOhQE5iGQ13NgdnYkwYPamdgLHN/WCiGWGKEbVs7QtoxvfHaHAkveS2U5nuy0LD8/yA
	 KUTIKdSCgSTlWs6U90gHYyPca/yPs3m+EdjI2455EQGjHLhiViaQkSRubhSODKzrvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=vhe0pbxc;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EA8606A682;
	Wed,  2 Dec 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EA8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=vhe0pbxc
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D6206A50D1;
	Wed, 02 Dec 2026 11:12:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796206329; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ff0uyjgywuYxJRkv2G3+lj//vJB80DoueaPjIEdmeJo=;
	b=vhe0pbxcgkn8AEdgkranvkPzT3dkko04USMP9pcR61BREZnXHCFy3oFLFS+Yet8aeKnWN8
	zqhAyGK3hIulsonNym0RCJ/q4ySQ+z7bwp8JfSYSBPmlgf2J98kCnaedcaAoYfiXvMuCtV
	L4O6fLnLbLwVKwm82ftEiwE2RiYttCurf3F/deCi39u7RJCoTxy4QBMDJXSnD1HbC74ALR
	M4RSIBYJQxb8v654L08DisoQ8pXpQe+6XsMPIbaq/k5WeEE16L85ruYhkrpvumFjEVpeu6
	PzV92NOEzcmPViVy6oJ3NL8BaIZmC+cyAqkQqxylT5xQRJyT1q/Q+EFymcAIlg==
From: Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH 0/3] irqchip/bcm2712-mip: Expose all 20 MIP1 outputs
Date: Wed, 02 Dec 2026 11:12:03 +0100
Message-Id: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqEMBAEvyJzdsAEMeJXZA8mjjpComR0WQj+3
 bheGgq6KoFQZBLoigSRviy8hQyqLMAtQ5gJecwMutKNyoPBonVeG6XR845eGOPzEzQ11a5ph9Z
 QBdnfI038+7f7z8ty2pXc8QThum6mMKKyfQAAAA==
X-Change-ID: 20261202-nb-bcm2712-mip-msi-ranges-74e4c68a87e0
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

This series makes all 20 outputs of MIP1 (the MSI controller of BCM2712's
pcie1) usable. Previously it was limited to only 8 of them.

The remaining outputs are routed to GIC SPIs which are not contiguous, so
a single msi-ranges entry can't describe them. Jonathan from Raspberry Pi
checked the mapping against the Broadcom documentation they have and
confirmed my measurements [1]. The mapping applies to all revisions of
BCM2712, as every rpi-eeprom release for Pi 5 sets the enable bit on C1
and D0 has it hardwired [1].

Patch 1 extends the binding to allow multiple msi-ranges entries, patch 2
adds support for them to the driver and patch 3 adds the missing outputs
to bcm2712.dtsi. DTs with a single range keep working as before. The
series is based on tip irq/drivers, as it depends on e5cd48011ba4
("irqchip/bcm2712-mip: Fix multi-MSI allocation for non-power-of-two
counts").

Please let me know how the patches should ideally be routed. I guess
Florian will take the DTS patch through the Broadcom tree and the other
two will go through the irq tree?

An earlier version of this patchset has already been merged in the
Raspberry Pi downstream kernel [2] and was also tested there. Additionally
I've tested the series on a Revolution Pi Connect 5 (CM5), which has three
LAN7430 (6 MSI-X vectors each) behind a Diodes PCIe switch. With DPC
enabled the switch ports take another 6 outputs. Vectors per NIC:

                  8 outputs         20 outputs
  --------------------------------------------
  without DPC     6, 2, INTx        6, 6, 6
  with DPC        2, INTx, INTx     6, 6, 2

As the RC MSI interrupt can't be pinned to a certain core, more MIP outputs
are beneficial for our industrial Ethernet applications. Multiple NVMe
drives or custom FPGA designs [3] would benefit from these changes as well.

[1] https://github.com/raspberrypi/linux/pull/7729#issuecomment-6581536952
    https://github.com/raspberrypi/linux/pull/7729#issuecomment-6581999696
[2] https://github.com/raspberrypi/linux/pull/7729
[3] https://forums.raspberrypi.com/viewtopic.php?t=398134

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
Nicolai Buchwitz (3):
      dt-bindings: interrupt-controller: brcm,bcm2712-msix: Allow multiple ranges
      irqchip/bcm2712-mip: Support multiple MSI ranges
      arm64: dts: broadcom: bcm2712: Expose all 20 MIP1 outputs

 .../interrupt-controller/brcm,bcm2712-msix.yaml    |  16 +++-
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi          |  13 ++-
 drivers/irqchip/irq-bcm2712-mip.c                  | 105 ++++++++++++++-------
 3 files changed, 95 insertions(+), 39 deletions(-)
---
base-commit: 21f3995610426ef9c930b49b1e8e21eb771d8568
change-id: 20261202-nb-bcm2712-mip-msi-ranges-74e4c68a87e0

Best regards,
--  
Nicolai Buchwitz <nb@tipi-net.de>

