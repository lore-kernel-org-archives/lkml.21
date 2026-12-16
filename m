Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=sLdPwJKvR5jnqXfvWEEEOV6x8eVpXMZiePKULItfll0PhUIlQu3DKdEtO06pp2AzjaDG
	 QZqTGPdyPMfPWEIq4pdjGhxwNoaOoWQNxzb7qotR6RsFXRw++148Ij9hVnPM1r/fbSwG+
	 MkLT7aimL/L2P2UNHbJJR2S8nbmv34eIb6H6pf9zHT14avhvoeOezGrUCMfr07dzTq9Cf
	 XVFcd7HqfA9fWgyoVta5VLq1fmq7WX57K0VuU8eDfEMRzBDa+UVR+Ogyvv3BiUc+2mLZM
	 0wmVfhVIA1nlsVu7vDMPubV8xxEMZ/3V7r31H0fox6SxFdOWxyFKY1vjhpgcbKSDp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=JP9dNRb/+aJFClJsq5qjQ488z5e14zd+85F029mqshs=;
	b=VXggk8MFTyxPMc8SmeBxlkb7I7Ms8z5p5CS7jDPh7qCPMzZb5mTOrn7P4u+OddercYz/
	 Rd5fPyGLpGjZqzZ7wgZ4x9IriJxKAs+s6aCJpjqnXs9jUQJoejFeuEjctp/ptVBmTT/Rg
	 0p40L/PNwyjFkb5r+p1YkGo/OPEWip4OBDkgvCzAU3fo2eJb+7jEidudJv6ebfT3pFe44
	 Dg3dt67Zsa4ocvqrCkDqqRgr5HKQuGGsgR+83bzSIFuRFz/ATDZz145gsDvvMRBe7FJtK
	 mzWlzgaWTdUIgeCpdBIU3M3RUKPvvnCtrA6xFO1Q8lRNF1HNDOIIBTTTxfqCOXroV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=e34+Ol4o;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1KvWlJqh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFFD60A260D;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFFD60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=e34+Ol4o;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1KvWlJqh
Date: Wed, 16 Dec 2026 10:13:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JP9dNRb/+aJFClJsq5qjQ488z5e14zd+85F029mqshs=;
	b=e34+Ol4o93rgaBLV6J7MW9x8LIf+kM9lNTJqv+bvDDoO0Oee1465nL6lckeQl9a3i5bco6
	O/IzDq2vR8mtJR1Rp7cgI46f/KXOPOCKCL5vDF4BZAgNiiRx2EBE3iFSFq3Ccu+WxCbFEZ
	iPzhlB4BQ6eo0jfz+SfpbXlVprtgjIlwpnxzspCgsjDQLFKQeL0oiFUf1DkHAiQuCBqTYu
	3v9CpbZQu0AM2263MUe6HoRo5AibBJgGOMsNT4cWidxB6ThFMeBh10xXVFsyhUybjQrhKs
	/jBGv5XPnYaxp4RDuBjvRLxFrY8Og+ezDvsHo/wky9IwsoCaomlpCad1uGGDug==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JP9dNRb/+aJFClJsq5qjQ488z5e14zd+85F029mqshs=;
	b=1KvWlJqhMIbITihP6lsHEg5GzhawF2c5k/1zHHd/mmK3jjHujHx26AMNx6T5SfCEg6QfHm
	ADFINA7oDZyDKsDw==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Consolidate SKX, SNR and ICX
 PCI uncore ops
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-14-zide.chen@intel.com>
References: <20261215193523.985078-14-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598521.3929465.10231929785324643384.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     1da31e390ff7a679247c4fe2cae9f87793fd93c5
Gitweb:        https://git.kernel.org/tip/1da31e390ff7a679247c4fe2cae9f87793f=
d93c5
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:22 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:38 +01:00

perf/x86/intel/uncore: Consolidate SKX, SNR and ICX PCI uncore ops

Now that ivbep_uncore_pci_init_box() uses uncore_pci_box_ctl() and
the counter control stride is tracked via ctl_offs8 in struct
intel_uncore_type, customized PCI ops for SKX, SNR and ICX become
redundant with ivbep_uncore_pci_ops.

Switch the SKX UPI/M2M, SNR M2M and ICX UPI/M2M types to
ivbep_uncore_pci_ops and drop their custom init_box and ops.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-14-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c | 61 ++-------------------------
 1 file changed, 5 insertions(+), 56 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index cacc36a..aab7abf 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4172,23 +4172,6 @@ static const struct attribute_group skx_upi_uncore_for=
mat_group =3D {
 	.attrs =3D skx_upi_uncore_formats_attr,
 };
=20
-static int skx_upi_uncore_pci_init_box(struct intel_uncore_box *box)
-{
-	struct pci_dev *pdev =3D box->pci_dev;
-
-	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
-				      IVBEP_PMON_BOX_CTL_INT);
-}
-
-static struct intel_uncore_ops skx_upi_uncore_pci_ops =3D {
-	.init_box	=3D skx_upi_uncore_pci_init_box,
-	.disable_box	=3D snbep_uncore_pci_disable_box,
-	.enable_box	=3D snbep_uncore_pci_enable_box,
-	.disable_event	=3D snbep_uncore_pci_disable_event,
-	.enable_event	=3D snbep_uncore_pci_enable_event,
-	.read_counter	=3D snbep_uncore_pci_read_counter,
-};
-
 static umode_t
 skx_upi_mapping_visible(struct kobject *kobj, struct attribute *attr, int di=
e)
 {
@@ -4326,7 +4309,7 @@ static struct intel_uncore_type skx_uncore_upi =3D {
 	.event_mask_ext =3D SKX_UPI_CTL_UMASK_EXT,
 	.box_ctl	=3D SKX_UPI_PCI_PMON_BOX_CTL,
 	.ctl_offs8	=3D 1,
-	.ops		=3D &skx_upi_uncore_pci_ops,
+	.ops		=3D &ivbep_uncore_pci_ops,
 	.format_group	=3D &skx_upi_uncore_format_group,
 	.attr_update	=3D skx_upi_attr_update,
 	.get_topology	=3D skx_upi_get_topology,
@@ -4334,23 +4317,6 @@ static struct intel_uncore_type skx_uncore_upi =3D {
 	.cleanup_mapping =3D skx_upi_cleanup_mapping,
 };
=20
-static int skx_m2m_uncore_pci_init_box(struct intel_uncore_box *box)
-{
-	struct pci_dev *pdev =3D box->pci_dev;
-
-	return pci_write_config_dword(pdev, SKX_M2M_PCI_PMON_BOX_CTL,
-				      IVBEP_PMON_BOX_CTL_INT);
-}
-
-static struct intel_uncore_ops skx_m2m_uncore_pci_ops =3D {
-	.init_box	=3D skx_m2m_uncore_pci_init_box,
-	.disable_box	=3D snbep_uncore_pci_disable_box,
-	.enable_box	=3D snbep_uncore_pci_enable_box,
-	.disable_event	=3D snbep_uncore_pci_disable_event,
-	.enable_event	=3D snbep_uncore_pci_enable_event,
-	.read_counter	=3D snbep_uncore_pci_read_counter,
-};
-
 static struct intel_uncore_type skx_uncore_m2m =3D {
 	.name		=3D "m2m",
 	.num_counters   =3D 4,
@@ -4361,7 +4327,7 @@ static struct intel_uncore_type skx_uncore_m2m =3D {
 	.event_mask	=3D SNBEP_PMON_RAW_EVENT_MASK,
 	.box_ctl	=3D SKX_M2M_PCI_PMON_BOX_CTL,
 	.ctl_offs8	=3D 1,
-	.ops		=3D &skx_m2m_uncore_pci_ops,
+	.ops		=3D &ivbep_uncore_pci_ops,
 	.format_group	=3D &skx_uncore_format_group,
 };
=20
@@ -4844,23 +4810,6 @@ void snr_uncore_cpu_init(void)
 	uncore_msr_uncores =3D snr_msr_uncores;
 }
=20
-static int snr_m2m_uncore_pci_init_box(struct intel_uncore_box *box)
-{
-	struct pci_dev *pdev =3D box->pci_dev;
-	int box_ctl =3D uncore_pci_box_ctl(box);
-
-	return pci_write_config_dword(pdev, box_ctl, IVBEP_PMON_BOX_CTL_INT);
-}
-
-static struct intel_uncore_ops snr_m2m_uncore_pci_ops =3D {
-	.init_box	=3D snr_m2m_uncore_pci_init_box,
-	.disable_box	=3D snbep_uncore_pci_disable_box,
-	.enable_box	=3D snbep_uncore_pci_enable_box,
-	.disable_event	=3D snbep_uncore_pci_disable_event,
-	.enable_event	=3D snbep_uncore_pci_enable_event,
-	.read_counter	=3D snbep_uncore_pci_read_counter,
-};
-
 static struct attribute *snr_m2m_uncore_formats_attr[] =3D {
 	&format_attr_event.attr,
 	&format_attr_umask_ext3.attr,
@@ -4886,7 +4835,7 @@ static struct intel_uncore_type snr_uncore_m2m =3D {
 	.event_mask_ext	=3D SNR_M2M_PCI_PMON_UMASK_EXT,
 	.box_ctl	=3D SNR_M2M_PCI_PMON_BOX_CTL,
 	.ctl_offs8	=3D 1,
-	.ops		=3D &snr_m2m_uncore_pci_ops,
+	.ops		=3D &ivbep_uncore_pci_ops,
 	.format_group	=3D &snr_m2m_uncore_format_group,
 };
=20
@@ -5435,7 +5384,7 @@ static struct intel_uncore_type icx_uncore_m2m =3D {
 	.event_mask_ext	=3D SNR_M2M_PCI_PMON_UMASK_EXT,
 	.box_ctl	=3D SNR_M2M_PCI_PMON_BOX_CTL,
 	.ctl_offs8	=3D 1,
-	.ops		=3D &snr_m2m_uncore_pci_ops,
+	.ops		=3D &ivbep_uncore_pci_ops,
 	.format_group	=3D &snr_m2m_uncore_format_group,
 };
=20
@@ -5535,7 +5484,7 @@ static struct intel_uncore_type icx_uncore_upi =3D {
 	.event_mask_ext =3D ICX_UPI_CTL_UMASK_EXT,
 	.box_ctl	=3D ICX_UPI_PCI_PMON_BOX_CTL,
 	.ctl_offs8	=3D 1,
-	.ops		=3D &skx_upi_uncore_pci_ops,
+	.ops		=3D &ivbep_uncore_pci_ops,
 	.format_group	=3D &icx_upi_uncore_format_group,
 	.attr_update	=3D icx_upi_attr_update,
 	.get_topology	=3D icx_upi_get_topology,
