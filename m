Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415991;
	b=jMAB1IjiL2I+i1PZ7XUNf1P4nQdVngdfiJ09gf8irRf4GR7F5wEPDkOk9/x9DKdHIjME
	 ymsmOi8zGB4ApD3SeVMVevkNjO0fpxYr2uF8V8SHezm2lU1Y+42dZ49Eso/BFGM8a1bkX
	 gmM0Ci4SHqsasZRmtfSHx3019TyDQyymkJvMVyNEhn878Ntohz5jp/ABhXwCYS/TsXjBE
	 m9OhToteR/UF9JBXcnFLD4q630JZPdc5dzxloVJG/3MT4Zir3kY6c4RczAvQszuT89syB
	 /Vh18asT16/PEUm1IaSYo5m2thQARDXfrInUUnH8PdcwarLLppOtv1vXEQTNZH0k1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415991;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=eCpQjyRfmwcwVxomVX5/Zx5STQvIE++ZePuW92v+tSA=;
	b=GY8qn2B32GlgonC2d56bxQW9O5PzI9HLu8YuBpu8g60e1w4VJVRaFsdlWWhf3sA0F8p6
	 TDREf1SkiCY85ekSYyfEY6FhgYnonZnroW6vik3An+TcsA7Lcr9FjN4wJ6pDObgJf2k0E
	 Vt/vmtKjWcFcZ2IUQ27avYzKUQRd1YAjNP95v2q1dKiJUkYtzcApzopviZ2/5SNuweB8n
	 /cyS4qOn7dRbQyGDE8UlG+vUFPeTTZUkonNIe3Zqrrr0LT7/pheZTcNoBz2euzKS0CqXC
	 W394HpM35QYWMZ2GlU+n0+8kXJyVqKArFBb+teUr24nZW6v+FVd3gp0wACF7BsFhq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ou5H9EPs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TEyJwmbS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F42760A262D;
	Wed, 16 Dec 2026 10:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F42760A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ou5H9EPs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TEyJwmbS
Date: Wed, 16 Dec 2026 10:13:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eCpQjyRfmwcwVxomVX5/Zx5STQvIE++ZePuW92v+tSA=;
	b=ou5H9EPsVe6ApOCGj7K8DbDSIFadO35J5YsOErfIPKz1g77jWQWq2J99oDkLEM24jfA28r
	Q4fP18AFseM5qB9kNWGcXTzYhrbmPlYWwkyWOSuWD6B52LQUiKQtZxpYEzn1YB6rdXAapE
	geImgTCuOJ70387fUxeX8tA8OMw03IkgGLFd6gOUHg32RfiU92jdr8/lKKCz6Nx00fiDGn
	Tn4VgfAtrsICod4qwLc6rfSfRMg4gT2YYO/1wXHUN35vYHEai6nyUiPZeTcRmAJvxctAr9
	b/J9Z8uuwuOqW70Y8DF1kRYFtFCksa8rlIR8d/jL2s0OWXX9869FwpVtNhw2eg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eCpQjyRfmwcwVxomVX5/Zx5STQvIE++ZePuW92v+tSA=;
	b=TEyJwmbSAfmXULvMVOkJa8HmKKuWzzu5LXJyyoAPgrXCblfUy1BIEO91LlO/cKUDtM2ZxO
	cjpSnsyqxm3TRoDA==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Fix ICX UPI and M3UPI box
 control offset
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-4-zide.chen@intel.com>
References: <20261215193523.985078-4-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598753.3929465.4607830101525156193.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     71c0c3c751f655a264a74183d2e34271a191c857
Gitweb:        https://git.kernel.org/tip/71c0c3c751f655a264a74183d2e34271a19=
1c857
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:12 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:35 +01:00

perf/x86/intel/uncore: Fix ICX UPI and M3UPI box control offset

skx_upi_uncore_pci_init_box() and ivbep_uncore_pci_init_box() hardcode
SKX_UPI_PCI_PMON_BOX_CTL (0x378) and SNBEP_PCI_PMON_BOX_CTL (0xf4).
When shared with ICX (icx_uncore_upi and icx_uncore_m3upi), these
hardcoded offsets cause init writes to hit unrelated PCI configuration
space instead of the ICX-specific box control registers at 0x318 and
0xa0.

Use uncore_pci_box_ctl() to get the box control offset from the uncore
type. Existing IVB-EP and SKX users of ivbep_uncore_pci_init_box() are
unaffected because their box_ctl already equals
SNBEP_PCI_PMON_BOX_CTL (0xf4). skx_uncore_upi is likewise unaffected
because its box_ctl is SKX_UPI_PCI_PMON_BOX_CTL (0x378).

Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore suppo=
rt")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-4-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index e1c0982..583082e 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -1526,7 +1526,7 @@ static int ivbep_uncore_pci_init_box(struct intel_uncor=
e_box *box)
 {
 	struct pci_dev *pdev =3D box->pci_dev;
=20
-	return pci_write_config_dword(pdev, SNBEP_PCI_PMON_BOX_CTL,
+	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
 				      IVBEP_PMON_BOX_CTL_INT);
 }
=20
@@ -4179,7 +4179,7 @@ static int skx_upi_uncore_pci_init_box(struct intel_unc=
ore_box *box)
 	struct pci_dev *pdev =3D box->pci_dev;
=20
 	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
-	return pci_write_config_dword(pdev, SKX_UPI_PCI_PMON_BOX_CTL,
+	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
 				      IVBEP_PMON_BOX_CTL_INT);
 }
=20
