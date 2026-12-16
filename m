Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415990;
	b=KLrb/BirfcAMSUiX4K5nU5bw4KXoqlGL1d+bsTX5fIS6Zj1TH5DysF0reaSRR175HBuX
	 YP7AH28IPG2TE9qgviDkAjlRs1/2XjDDT10ly8pRyQnqOteXV0K8mOa0IQtglye2uBySC
	 wmCa6T8UM4uvhW55NpVygf+cES502OkpBCTd0J9Xuvzf6alKx1iaDBHuLwjXJXYJ/lfgj
	 9pGfrxWUatEdZLzhn2oyMjNSYJywMBsgWqirYhQXHddJ7EavAj04weVNuMadzDSL3WFKl
	 exJ0wUcKNcOF0XjIIQhLQ59gGVCGVJV6YQiqOQVLcxoh7L3dEOAhwIvx2YcDTJD7/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=AnExaeLROazbS5vePQI0FQhFLqTiRNYZthPG12qJtLk=;
	b=VyInIEaq7ltS+s4ZmBR9Zx+zESKWlmtUlIpC9PPBVyJiTqxI615n672gQq5d+lx4ABPM
	 YskJ6yBFWPiQX0nBvJvhfN1Z5saoXH8z/FduASrfkQcHQYXM7vsXr9lI2sY+NyTesQ/9D
	 qtoMullGxesqoTdJmGWC0V03b5SWkJTBfzv2rQnXmO01Er0lqkqvwfNscYjl29z2V4FAN
	 nnMfc6OwzHX937c82l/3Wo2QBuE8vY49AQEQbgB7hod9aMxeQ1lWmqgfw9TwYI5RoIbdl
	 ymeq2OpKhpH6ftNDlmY4sNyyQjLkdEM/XJwEmgiupHp8ew7yErCenGEjD3nMi+DtLJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2iNcGcFD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9EJKZIQ1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAA660A2620;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAA660A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2iNcGcFD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9EJKZIQ1
Date: Wed, 16 Dec 2026 10:13:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AnExaeLROazbS5vePQI0FQhFLqTiRNYZthPG12qJtLk=;
	b=2iNcGcFD92gpTt7JQXXtFWI1boWQeie4y60OBWlbbct3mBKk20Ate/WXVR2UEFaOSjGZ/g
	TBQygV8V2fk+39Zj0MJOkF4Ar+Q3HzXKIOrTGQyuSzISiQET4bjAQCXoWM/b5Cdle5sCin
	HjmuBCi40eyUt3Z3vovO0BZs5T/vq9rhkPZc1Sdp6VK6LFelTbiFrge0x3WyJwo5Qhxw/r
	2i3HtwoeeiUmW+8FxdMJJZsXMSHnANp8GNyIoBnav6ko9revKC2xE2VufBlnuwZMPh3Tkc
	McY/fnRmpeS+IIeSyN6jegRgDSWvIO98IR7sD0gz8o58nt6XL/UZ1/GihV2uVg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AnExaeLROazbS5vePQI0FQhFLqTiRNYZthPG12qJtLk=;
	b=9EJKZIQ1k+QZDNSG3reoHDx0V21pIkmAuxtsKpOf1DHdAWd6tJOFk8VkXxy8E+mGeu+XNE
	0d3j8+3M5UpSIZCA==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Replace CTL_OFFS8 box flag
 with type flag
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-5-zide.chen@intel.com>
References: <20261215193523.985078-5-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598731.3929465.15326641460458712423.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     defc244911252a07f4eefbdaefba4def3134ed33
Gitweb:        https://git.kernel.org/tip/defc244911252a07f4eefbdaefba4def313=
4ed33
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:13 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:35 +01:00

perf/x86/intel/uncore: Replace CTL_OFFS8 box flag with type flag

Setting UNCORE_BOX_FLAG_CTL_OFFS8 during runtime box initialization
requires custom init_box callbacks, leading to unnecessary custom ops.

Counter control register stride is a static architectural property of
the PMU type, not dynamic runtime state of a box instance. Replacing
UNCORE_BOX_FLAG_CTL_OFFS8 with a 1-bit ctl_offs8 field in struct
intel_uncore_type is not only more accurate, but also allows the stride
to be handled in a more generic way.

Since all discovered PCI types have an 8-byte stride, set ctl_offs8 =3D 1
in uncore_update_uncore_type(), and set it in all other types whose
boxes currently carry the UNCORE_BOX_FLAG_CTL_OFFS8 flag.

This allows spr_uncore_mmio_offs8_init_box() and the associated ops
to be dropped, paving the way for more generic handling of 8-byte
stride MMIO boxes in DMR and other future platforms.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-5-zide.chen@intel.com
---
 arch/x86/events/intel/uncore.h           |  7 ++---
 arch/x86/events/intel/uncore_discovery.c |  2 +-
 arch/x86/events/intel/uncore_snbep.c     | 31 ++++++++---------------
 3 files changed, 15 insertions(+), 25 deletions(-)

diff --git a/arch/x86/events/intel/uncore.h b/arch/x86/events/intel/uncore.h
index c8dfa2d..c889493 100644
--- a/arch/x86/events/intel/uncore.h
+++ b/arch/x86/events/intel/uncore.h
@@ -91,6 +91,7 @@ struct intel_uncore_type {
 	unsigned num_shared_regs:8;
 	unsigned single_fixed:1;
 	unsigned pair_ctr_ctl:1;
+	unsigned ctl_offs8:1;	/* counter control registers are 8 bytes apart */
 	union {
 		u64 *msr_offsets;
 		u64 *pci_offsets;
@@ -197,10 +198,8 @@ struct intel_uncore_box {
 #define CFL_UNC_CBO_7_PER_CTR0			0xf76
=20
 #define UNCORE_BOX_FLAG_INITIALIZED		0
-/* event config registers are 8-byte apart */
-#define UNCORE_BOX_FLAG_CTL_OFFS8		1
 /* CFL 8th CBOX has different MSR space */
-#define UNCORE_BOX_FLAG_CFL8_CBOX_MSR_OFFS	2
+#define UNCORE_BOX_FLAG_CFL8_CBOX_MSR_OFFS	1
=20
 struct uncore_event_desc {
 	struct device_attribute attr;
@@ -327,7 +326,7 @@ static inline unsigned uncore_pci_fixed_ctr(struct intel_=
uncore_box *box)
 static inline
 unsigned uncore_pci_event_ctl(struct intel_uncore_box *box, int idx)
 {
-	if (test_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags))
+	if (box->pmu->type->ctl_offs8)
 		return idx * 8 + box->pmu->type->event_ctl;
=20
 	return idx * 4 + box->pmu->type->event_ctl;
diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel=
/uncore_discovery.c
index 94012d8..93f5519 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -585,7 +585,6 @@ int intel_generic_uncore_pci_init_box(struct intel_uncore=
_box *box)
 	if (!box_ctl)
 		return -ENODEV;
=20
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
 	return pci_write_config_dword(box->pci_dev, box_ctl,
 				      GENERIC_PMON_BOX_CTL_INT);
 }
@@ -746,6 +745,7 @@ static bool uncore_update_uncore_type(enum uncore_access_=
type type_id,
 		break;
 	case UNCORE_ACCESS_PCI:
 		uncore->ops =3D &generic_uncore_pci_ops;
+		uncore->ctl_offs8 =3D 1;
 		break;
 	case UNCORE_ACCESS_MMIO:
 		uncore->ops =3D &generic_uncore_mmio_ops;
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index 583082e..755876b 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4178,7 +4178,6 @@ static int skx_upi_uncore_pci_init_box(struct intel_unc=
ore_box *box)
 {
 	struct pci_dev *pdev =3D box->pci_dev;
=20
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
 	return pci_write_config_dword(pdev, uncore_pci_box_ctl(box),
 				      IVBEP_PMON_BOX_CTL_INT);
 }
@@ -4328,6 +4327,7 @@ static struct intel_uncore_type skx_uncore_upi =3D {
 	.event_mask	=3D SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext =3D SKX_UPI_CTL_UMASK_EXT,
 	.box_ctl	=3D SKX_UPI_PCI_PMON_BOX_CTL,
+	.ctl_offs8	=3D 1,
 	.ops		=3D &skx_upi_uncore_pci_ops,
 	.format_group	=3D &skx_upi_uncore_format_group,
 	.attr_update	=3D skx_upi_attr_update,
@@ -4340,7 +4340,6 @@ static int skx_m2m_uncore_pci_init_box(struct intel_unc=
ore_box *box)
 {
 	struct pci_dev *pdev =3D box->pci_dev;
=20
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
 	return pci_write_config_dword(pdev, SKX_M2M_PCI_PMON_BOX_CTL,
 				      IVBEP_PMON_BOX_CTL_INT);
 }
@@ -4363,6 +4362,7 @@ static struct intel_uncore_type skx_uncore_m2m =3D {
 	.event_ctl	=3D SKX_M2M_PCI_PMON_CTL0,
 	.event_mask	=3D SNBEP_PMON_RAW_EVENT_MASK,
 	.box_ctl	=3D SKX_M2M_PCI_PMON_BOX_CTL,
+	.ctl_offs8	=3D 1,
 	.ops		=3D &skx_m2m_uncore_pci_ops,
 	.format_group	=3D &skx_uncore_format_group,
 };
@@ -4851,7 +4851,6 @@ static int snr_m2m_uncore_pci_init_box(struct intel_unc=
ore_box *box)
 	struct pci_dev *pdev =3D box->pci_dev;
 	int box_ctl =3D uncore_pci_box_ctl(box);
=20
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
 	return pci_write_config_dword(pdev, box_ctl, IVBEP_PMON_BOX_CTL_INT);
 }
=20
@@ -4888,6 +4887,7 @@ static struct intel_uncore_type snr_uncore_m2m =3D {
 	.event_mask	=3D SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext	=3D SNR_M2M_PCI_PMON_UMASK_EXT,
 	.box_ctl	=3D SNR_M2M_PCI_PMON_BOX_CTL,
+	.ctl_offs8	=3D 1,
 	.ops		=3D &snr_m2m_uncore_pci_ops,
 	.format_group	=3D &snr_m2m_uncore_format_group,
 };
@@ -4920,6 +4920,7 @@ static struct intel_uncore_type snr_uncore_pcie3 =3D {
 	.event_mask	=3D SKX_IIO_PMON_RAW_EVENT_MASK,
 	.event_mask_ext	=3D SKX_IIO_PMON_RAW_EVENT_MASK_EXT,
 	.box_ctl	=3D SNR_PCIE3_PCI_PMON_BOX_CTL,
+	.ctl_offs8	=3D 1,
 	.ops		=3D &snr_pcie3_uncore_pci_ops,
 	.format_group	=3D &skx_uncore_iio_format_group,
 };
@@ -5453,6 +5454,7 @@ static struct intel_uncore_type icx_uncore_m2m =3D {
 	.event_mask	=3D SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext	=3D SNR_M2M_PCI_PMON_UMASK_EXT,
 	.box_ctl	=3D SNR_M2M_PCI_PMON_BOX_CTL,
+	.ctl_offs8	=3D 1,
 	.ops		=3D &snr_m2m_uncore_pci_ops,
 	.format_group	=3D &snr_m2m_uncore_format_group,
 };
@@ -5552,6 +5554,7 @@ static struct intel_uncore_type icx_uncore_upi =3D {
 	.event_mask	=3D SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext =3D ICX_UPI_CTL_UMASK_EXT,
 	.box_ctl	=3D ICX_UPI_PCI_PMON_BOX_CTL,
+	.ctl_offs8	=3D 1,
 	.ops		=3D &skx_upi_uncore_pci_ops,
 	.format_group	=3D &icx_upi_uncore_format_group,
 	.attr_update	=3D icx_upi_attr_update,
@@ -5984,6 +5987,7 @@ static struct intel_uncore_ops spr_uncore_pci_ops =3D {
=20
 #define SPR_UNCORE_PCI_COMMON_FORMAT()			\
 	SPR_UNCORE_COMMON_FORMAT(),			\
+	.ctl_offs8		=3D 1,			\
 	.ops			=3D &spr_uncore_pci_ops
=20
 static struct intel_uncore_type spr_uncore_m2m =3D {
@@ -6023,25 +6027,9 @@ static struct intel_uncore_type spr_uncore_mdf =3D {
 	.name			=3D "mdf",
 };
=20
-static int spr_uncore_mmio_offs8_init_box(struct intel_uncore_box *box)
-{
-	__set_bit(UNCORE_BOX_FLAG_CTL_OFFS8, &box->flags);
-	return intel_generic_uncore_mmio_init_box(box);
-}
-
-static struct intel_uncore_ops spr_uncore_mmio_offs8_ops =3D {
-	.init_box		=3D spr_uncore_mmio_offs8_init_box,
-	.exit_box		=3D uncore_mmio_exit_box,
-	.disable_box		=3D intel_generic_uncore_mmio_disable_box,
-	.enable_box		=3D intel_generic_uncore_mmio_enable_box,
-	.disable_event		=3D intel_generic_uncore_mmio_disable_event,
-	.enable_event		=3D spr_uncore_mmio_enable_event,
-	.read_counter		=3D uncore_mmio_read_counter,
-};
-
 #define SPR_UNCORE_MMIO_OFFS8_COMMON_FORMAT()			\
 	SPR_UNCORE_COMMON_FORMAT(),				\
-	.ops			=3D &spr_uncore_mmio_offs8_ops
+	.ctl_offs8		=3D 1
=20
 static struct event_constraint spr_uncore_cxlcm_constraints[] =3D {
 	UNCORE_EVENT_CONSTRAINT(0x02, 0x0f),
@@ -6129,6 +6117,7 @@ static struct intel_uncore_type spr_uncore_upi =3D {
 	.event_mask		=3D SNBEP_PMON_RAW_EVENT_MASK,
 	.event_mask_ext		=3D SPR_RAW_EVENT_MASK_EXT,
 	.format_group		=3D &spr_uncore_raw_format_group,
+	.ctl_offs8		=3D 1,
 	.ops			=3D &spr_uncore_pci_ops,
 	.name			=3D "upi",
 	.attr_update		=3D spr_upi_attr_update,
@@ -6279,6 +6268,8 @@ static void uncore_type_customized_copy(struct intel_un=
core_type *to_type,
 		to_type->num_shared_regs =3D from_type->num_shared_regs;
 	if (from_type->constraints)
 		to_type->constraints =3D from_type->constraints;
+	if (from_type->ctl_offs8)
+		to_type->ctl_offs8 =3D from_type->ctl_offs8;
 	if (from_type->ops)
 		to_type->ops =3D from_type->ops;
 	if (from_type->event_descs)
