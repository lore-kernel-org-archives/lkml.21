Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415990;
	b=4J1vLCHmB6OBypSRQY5fsgQQEiK9QTy7Tko7h2wQ8J05xZaXTt7VWtNgaMDPDWbo4AHC
	 q12Sa6mcT4J+BrnzYgNmb79oTs+ZWIBgtIxlOBPSDcJGzuUnw0yo4Egp+eB24R20JKWMU
	 zEfmFeVxC+5rkf+aIyAUCfPSPHBsNb/Dw1GLoEGM5MOU61QsEpGWcErSXL1bPCwOd1r81
	 2rtGCG1CUUrqpFwL7XtCKUJ8ePkQbueK6stlzLJX7a9Z/3Z5L7hOYsxJnDlLi4/PA9qzk
	 FwRzF3jQG3xVeNtPVd3QeXA8ylZYDGVzPrHKbF/tIGer8z8l51a2Z6SO5F3QooBloyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=dfsplvzbXKMb0E960Eh5vkUB+JAYFEuacFlC9dwe6Pc=;
	b=NnXqfOLIn3njtlsXCVaKTxSovzybTPxMzQNZ9imr0jw94Wc+Hm73f+2fx4XQGw4msnaU
	 +0ulkJ9MkwnEo47r+oCaSqhjcUcrZTUtT6bZ7SxES1Ep93CoIQOHjA19/d/KUWbCPpmqb
	 mVSEA5fSHxupONfQiNweoQ8NRqAZgjewY8bNQREG0aWNU5CMRr5STYcoICFDGatYrFVs7
	 25hCHeZnubFUJIL+gpkwAs15CLzqXjIIxYoRE4cbI11L++juktIDIjQJ4RaCZAo7g48D4
	 LarqlCKY3/OdyU47vzw4RDedUyv2sm/yyM+SyVxD3VFU3ZUB8eCIFN/332JGJvJovAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Nk0g/58H";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V37fqxIa;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EB160A2617;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EB160A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Nk0g/58H;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V37fqxIa
Date: Wed, 16 Dec 2026 10:13:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dfsplvzbXKMb0E960Eh5vkUB+JAYFEuacFlC9dwe6Pc=;
	b=Nk0g/58Hetc1qoVwJWxSO1vrhwCtaWI5jpQ0M9+RU3vs27narjyeWGWFzoHa/wgEcJ/1y+
	vxBkxnQTyEeMVZqXoafXo7KgnXyS0MNKtBdQA1WDfkltveGGg4o7YbUYuwiuk66oFa3wk5
	mB972aSNAt801i1r8ANm8aj3n0fLJaTTIDSRMvb1FHNRMCRLJHISPaJEAP0ZkUa32uhBnZ
	UOmXH7XcUgk362+m190ihfN5/vJnxz87/qiXx8Wy6CIXLcgu6uxYO0cj1hFIInLWrqCnzO
	8MnVfJKhVLwyHeG2CVG0iYBb41mTEAosFq9r9zVyZ2tP0IYom2aPqP/Cy3V/uQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dfsplvzbXKMb0E960Eh5vkUB+JAYFEuacFlC9dwe6Pc=;
	b=V37fqxIaZaqx0e9DMC9VZt7kTibW9OzHIZ+3xQ6uyCUAP9vO/cKZrcoEEEsyxjSTzCTODF
	eZiG335voW3ZS2Bw==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Program SNR PCIe3 upper
 filter before enable
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-13-zide.chen@intel.com>
References: <20261215193523.985078-13-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598546.3929465.1521770439540981116.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     5b9237817461a0c7f31e3842e9674f6c57f88ae8
Gitweb:        https://git.kernel.org/tip/5b9237817461a0c7f31e3842e9674f6c57f=
88ae8
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:21 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:38 +01:00

perf/x86/intel/uncore: Program SNR PCIe3 upper filter before enable

snr_uncore_pci_enable_event() writes the enable bit before programming
the upper filter dword, risking stale filtering. Switch snr_uncore_pcie3
to ivbep_uncore_pci_ops, which safely writes the upper dword first, and
drop the redundant custom ops.

This switch also replaces snr_m2m_uncore_pci_init_box() with
ivbep_uncore_pci_init_box(); the two are equivalent as both use
uncore_pci_box_ctl() to write IVBEP_PMON_BOX_CTL_INT.

Fixes: a3b1e8451d3f ("perf/x86/intel/uncore: Support PCIe3 unit on Snow Ridge=
")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-13-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index 9dda34d..cacc36a 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4890,24 +4890,6 @@ static struct intel_uncore_type snr_uncore_m2m =3D {
 	.format_group	=3D &snr_m2m_uncore_format_group,
 };
=20
-static void snr_uncore_pci_enable_event(struct intel_uncore_box *box, struct=
 perf_event *event)
-{
-	struct pci_dev *pdev =3D box->pci_dev;
-	struct hw_perf_event *hwc =3D &event->hw;
-
-	pci_write_config_dword(pdev, hwc->config_base, (u32)(hwc->config | SNBEP_PM=
ON_CTL_EN));
-	pci_write_config_dword(pdev, hwc->config_base + 4, (u32)(hwc->config >> 32)=
);
-}
-
-static struct intel_uncore_ops snr_pcie3_uncore_pci_ops =3D {
-	.init_box	=3D snr_m2m_uncore_pci_init_box,
-	.disable_box	=3D snbep_uncore_pci_disable_box,
-	.enable_box	=3D snbep_uncore_pci_enable_box,
-	.disable_event	=3D snbep_uncore_pci_disable_event,
-	.enable_event	=3D snr_uncore_pci_enable_event,
-	.read_counter	=3D snbep_uncore_pci_read_counter,
-};
-
 static struct intel_uncore_type snr_uncore_pcie3 =3D {
 	.name		=3D "pcie3",
 	.num_counters	=3D 4,
@@ -4919,7 +4901,7 @@ static struct intel_uncore_type snr_uncore_pcie3 =3D {
 	.event_mask_ext	=3D SKX_IIO_PMON_RAW_EVENT_MASK_EXT,
 	.box_ctl	=3D SNR_PCIE3_PCI_PMON_BOX_CTL,
 	.ctl_offs8	=3D 1,
-	.ops		=3D &snr_pcie3_uncore_pci_ops,
+	.ops		=3D &ivbep_uncore_pci_ops,
 	.format_group	=3D &skx_uncore_iio_format_group,
 };
=20
