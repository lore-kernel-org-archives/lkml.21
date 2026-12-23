Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067634;
	b=zeNkKpLN1C8mct5Eo+zIDHdmBZX1K6/+/NvSd+ftB4wQNXAt7qaykEushXQ35akp5V9E
	 DYr47Xex7VY78MTbqoVVA0sAMM5nDadc976lD4qBv3wZVgI/+tq2B71kUkGE5FwiuSzL0
	 nbsJumnmqEopvtFksLIon7jy2IHLI7FAj36rS9vPsPNWTczIBQzciZ0wGmeL0xBQJRAyJ
	 PmQG0mxyuaOEd/yh+woq32w0gEy6v337a3gnxhk+nID4Yz176hU+1mCAAy7sZVx48mfAM
	 oUitOCgWgbV/dGihaxOUXxIFQuI4IiywTimO2XOXxAgfamLszwsH/uhCNE/ro6BzDXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067634;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=LIWWZ5vnZoTbzMJ3FPu67RBfYpm7wksnGavUP3TfY/g=;
	b=vTmZMxr1m60c7QO/7vgoAbPSUlfsahRPrU6b7IVSBWUi6jIJDvTivVJdXECoOlpgxhZg
	 jXmrY7BC8zT2oe6w1ItMy8l7xei5AZU93/sVNiGMT2VEJVr207mya0Nri5rPcwayMkF52
	 RtQTslnxKkDttuZQvob6kj+ncNZc228UUJJgNpAmkitjNbVEwrtL+WT4sb4Ky/jJCaskH
	 mQ2q+CoHcfN2/c6d61yuX+m5Ufdb5K/VimPCljakGikpFvHt/d4bcWYxVPr9fdJ7ZNrN7
	 MiOhB9T3KgBkNdGRoZVMuwA76bE8zkAUjmPbSvA8ap+uSipqcv1GaGfHJrY262+yMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eP7qzZXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9CA606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eP7qzZXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07A41F000DB;
	Wed, 23 Dec 2026 23:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067633;
	bh=LIWWZ5vnZoTbzMJ3FPu67RBfYpm7wksnGavUP3TfY/g=;
	h=Date:From:To:Cc:Subject:References;
	b=eP7qzZXef61aGhwOycx89YPoh1yDmaAysicNJhld5MykaBbxZLozABx7xbqnugnFN
	 48/rux4iFfPFgbdBQsMCQ6XOsuwdgI+9fA5QzCFCP/8uX8vy3aKtd+lyo3rWvHgAdt
	 dJe9GT7uV9mMBG9oBYq94SwpVgWg1oExarnDeFGxQ9SOZYtWNafpBw8HJp7NlXi7V8
	 kwyplQUbwi870mG21KfDX6Vz8iXBznyaaEoJEIXrKESCY3htLrvHJGMaIaF5iWIN+g
	 3O06b3EBDVrrrw2QQzVqSPPQrjR8Rw2AWVFjbWjZR/BSXansrAdQgHXlvvPZxOu34l
	 4EJ3QPXI+8Zog==
Date: Thu, 24 Dec 2026 00:13:50 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] irq/msi for v7.5-rc1
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
Message-ID: <179806758454.2122741.3428223930406340557.tglx@fw13>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Linus,

please pull the latest irq/msi branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-msi-2026-12-=
23

up to:  fd2c105d0347: powerpc/pseries/msi: Release RTAS MSI state with unused=
 device domains


Updates for the [PCI] MSI subsystem:

  - Prevent stale setup data for MSI-X descriptors

    The on stack MSI descriptor which is used to instantiate all requested
    MSI-X entries is fully initializes before the loop and only partially
    updated inside of the loop. This can cause stale data during the
    iteration so that virtual descriptors end up with a wrong configuration.

    Move the initialization inside the loop to prevent this.

  - Add disable_irq_noflush() and provide support for it in the MSI layer.

    disable_irq() marks an interrupt disabled, but does not mask it
    immediately. That's suboptimal for drivers which swith between
    interrupt and polled completions as they always have to handle one
    extra interrupt before the mask happens.

    OTOH masking a MSI-X interrupt immediately results in a write and flush
    operation, which is expensive.

    disable_irq_noflush() provides a cheaper variant if the underlying
    interrupt chip, i.e. PCI/MSI-X supports it. The interrupt is masked,
    but without flushing the write, which is cheap as the write is posted.

    This still can lead to an unwanted interrupt but the probability is
    rather low as experimentation showed.

    Provide the infrastructure and the optional callback for the PCI-MSI-X
    interrupt chip.

    If the interrupt chip does not provide the optional callback the core
    falls back to the regular mask operation.

  - Allow opt-in removal of unused PCI/MSI[-X] device domains

    PCI/MSI[-X] are set up once and torn down when the PCI device is
    removed. This works in general, but PowerPC P-series requires to fully
    release the underlying firmware resources which is only done when the
    domain is torn down.

    Provide an opt-in mechanism which releases the domain after all vectors
    have been freed and MSI[-X] has been disabled and mark the P-series MSI
    chip to request that feature.

    All other underlying MSI parent domains keep their current behaviour.

Thanks,

	tglx

------------------>
Keith Busch (3):
      genirq: Add disable_irq_noflush()
      PCI/MSI: Add pci_msix_write_vector_ctrl_and_flush()
      PCI/MSI: Implement irq_mask_noflush() for MSI-X

Li RongQing (1):
      PCI/MSI: Initialize MSI-X descriptors in the setup loop

Narayana Murty N (2):
      PCI/MSI: Allow opt-in removal of unused device MSI domains
      powerpc/pseries/msi: Release RTAS MSI state with unused device domains


 arch/powerpc/platforms/pseries/msi.c |  3 +-
 drivers/irqchip/irq-msi-lib.c        |  1 +
 drivers/pci/msi/api.c                | 16 ++++---
 drivers/pci/msi/irqdomain.c          | 19 ++++++++
 drivers/pci/msi/msi.c                | 92 ++++++++++++++++++++--------------=
--
 drivers/pci/msi/msi.h                | 21 ++++++--
 include/linux/interrupt.h            |  1 +
 include/linux/irq.h                  |  3 ++
 include/linux/msi.h                  |  6 +++
 kernel/irq/chip.c                    | 31 ++++++++++++
 kernel/irq/internals.h               |  1 +
 kernel/irq/manage.c                  | 21 ++++++++
 12 files changed, 162 insertions(+), 53 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/msi.c b/arch/powerpc/platforms/ps=
eries/msi.c
index 8285b9a29fbf..736050fed2d0 100644
--- a/arch/powerpc/platforms/pseries/msi.c
+++ b/arch/powerpc/platforms/pseries/msi.c
@@ -517,7 +517,8 @@ static bool pseries_init_dev_msi_info(struct device *dev,=
 struct irq_domain *dom
=20
 #define PSERIES_PCI_MSI_FLAGS_REQUIRED (MSI_FLAG_USE_DEF_DOM_OPS	| \
 					MSI_FLAG_USE_DEF_CHIP_OPS	| \
-					MSI_FLAG_PCI_MSI_MASK_PARENT)
+					MSI_FLAG_PCI_MSI_MASK_PARENT	| \
+					MSI_FLAG_REMOVE_UNUSED_DOMAIN)
 #define PSERIES_PCI_MSI_FLAGS_SUPPORTED (MSI_GENERIC_FLAGS_MASK		| \
 					 MSI_FLAG_PCI_MSIX		| \
 					 MSI_FLAG_MSIX_CONTIGUOUS	| \
diff --git a/drivers/irqchip/irq-msi-lib.c b/drivers/irqchip/irq-msi-lib.c
index a1e12aa820e7..852f79b9d4b0 100644
--- a/drivers/irqchip/irq-msi-lib.c
+++ b/drivers/irqchip/irq-msi-lib.c
@@ -127,6 +127,7 @@ bool msi_lib_init_dev_msi_info(struct device *dev, struct=
 irq_domain *domain,
 	 */
 	if (info->flags & MSI_FLAG_PCI_MSI_MASK_PARENT) {
 		chip->irq_mask		=3D irq_chip_mask_parent;
+		chip->irq_mask_noflush	=3D NULL;
 		chip->irq_unmask	=3D irq_chip_unmask_parent;
 	}
=20
diff --git a/drivers/pci/msi/api.c b/drivers/pci/msi/api.c
index c18559b6272c..2c4e4e1182df 100644
--- a/drivers/pci/msi/api.c
+++ b/drivers/pci/msi/api.c
@@ -53,9 +53,11 @@ void pci_disable_msi(struct pci_dev *dev)
 	if (!pci_msi_enabled() || !dev || !dev->msi_enabled)
 		return;
=20
-	guard(msi_descs_lock)(&dev->dev);
-	pci_msi_shutdown(dev);
-	pci_free_msi_irqs(dev);
+	scoped_guard(msi_descs_lock, &dev->dev) {
+		pci_msi_shutdown(dev);
+		pci_free_msi_irqs(dev);
+	}
+	pci_cond_remove_msi_device_domain(dev);
 }
 EXPORT_SYMBOL(pci_disable_msi);
=20
@@ -195,9 +197,11 @@ void pci_disable_msix(struct pci_dev *dev)
 	if (!pci_msi_enabled() || !dev || !dev->msix_enabled)
 		return;
=20
-	guard(msi_descs_lock)(&dev->dev);
-	pci_msix_shutdown(dev);
-	pci_free_msi_irqs(dev);
+	scoped_guard(msi_descs_lock, &dev->dev) {
+		pci_msix_shutdown(dev);
+		pci_free_msi_irqs(dev);
+	}
+	pci_cond_remove_msi_device_domain(dev);
 }
 EXPORT_SYMBOL(pci_disable_msix);
=20
diff --git a/drivers/pci/msi/irqdomain.c b/drivers/pci/msi/irqdomain.c
index 6e65f0f44112..40278b4e3d39 100644
--- a/drivers/pci/msi/irqdomain.c
+++ b/drivers/pci/msi/irqdomain.c
@@ -162,6 +162,11 @@ static void pci_irq_mask_msix(struct irq_data *data)
 	pci_msix_mask(irq_data_get_msi_desc(data));
 }
=20
+static void pci_irq_mask_noflush_msix(struct irq_data *data)
+{
+	pci_msix_mask_noflush(irq_data_get_msi_desc(data));
+}
+
 static void pci_irq_unmask_msix(struct irq_data *data)
 {
 	pci_msix_unmask(irq_data_get_msi_desc(data));
@@ -182,6 +187,7 @@ static const struct msi_domain_template pci_msix_template=
 =3D {
 		.irq_startup		=3D pci_irq_startup_msix,
 		.irq_shutdown		=3D pci_irq_shutdown_msix,
 		.irq_mask		=3D pci_irq_mask_msix,
+		.irq_mask_noflush	=3D pci_irq_mask_noflush_msix,
 		.irq_unmask		=3D pci_irq_unmask_msix,
 		.irq_write_msi_msg	=3D pci_msi_domain_write_msg,
 		.flags			=3D IRQCHIP_ONESHOT_SAFE,
@@ -235,6 +241,7 @@ static bool pci_create_device_domain(struct pci_dev *pdev=
, const struct msi_doma
  * The created MSI domain is preserved until:
  *	- The device is removed
  *	- MSI is disabled and a MSI-X domain is created
+ *	- Vectors are disabled or allocation fails and the parent requires removal
  */
 bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize)
 {
@@ -268,6 +275,7 @@ bool pci_setup_msi_device_domain(struct pci_dev *pdev, un=
signed int hwsize)
  * The created MSI-X domain is preserved until:
  *	- The device is removed
  *	- MSI-X is disabled and a MSI domain is created
+ *	- Vectors are disabled or allocation fails and the parent requires removal
  */
 bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize)
 {
@@ -282,6 +290,17 @@ bool pci_setup_msix_device_domain(struct pci_dev *pdev, =
unsigned int hwsize)
 	return pci_create_device_domain(pdev, &pci_msix_template, hwsize);
 }
=20
+void pci_cond_remove_msi_device_domain(struct pci_dev *pdev)
+{
+	struct irq_domain *domain =3D dev_get_msi_domain(&pdev->dev);
+
+	if (!domain || !irq_domain_is_msi_parent(domain))
+		return;
+
+	if (domain->msi_parent_ops->required_flags & MSI_FLAG_REMOVE_UNUSED_DOMAIN)
+		msi_remove_device_irq_domain(&pdev->dev, MSI_DEFAULT_DOMAIN);
+}
+
 /**
  * pci_msi_domain_supports - Check for support of a particular feature flag
  * @pdev:		The PCI device to operate on
diff --git a/drivers/pci/msi/msi.c b/drivers/pci/msi/msi.c
index 8a0133a6a286..9c006aefeb11 100644
--- a/drivers/pci/msi/msi.c
+++ b/drivers/pci/msi/msi.c
@@ -421,11 +421,30 @@ static int msi_capability_init(struct pci_dev *dev, int=
 nvec,
 	return __msi_capability_init(dev, nvec, masks);
 }
=20
+static int pci_do_enable_msi_range(struct pci_dev *dev, int minvec, int nvec,
+				   struct irq_affinity *affd)
+{
+	for (int rc; ; nvec =3D rc) {
+		if (affd) {
+			nvec =3D irq_calc_affinity_vectors(minvec, nvec, affd);
+			if (nvec < minvec)
+				return -ENOSPC;
+		}
+
+		rc =3D msi_capability_init(dev, nvec, affd);
+		if (rc =3D=3D 0)
+			return nvec;
+		if (rc < 0)
+			return rc;
+		if (rc < minvec)
+			return -ENOSPC;
+	}
+}
+
 int __pci_enable_msi_range(struct pci_dev *dev, int minvec, int maxvec,
 			   struct irq_affinity *affd)
 {
-	int nvec;
-	int rc;
+	int nvec, rc;
=20
 	if (!pci_msi_supported(dev, minvec) || dev->current_state !=3D PCI_D0)
 		return -EINVAL;
@@ -462,24 +481,10 @@ int __pci_enable_msi_range(struct pci_dev *dev, int min=
vec, int maxvec,
 	if (nvec > maxvec)
 		nvec =3D maxvec;
=20
-	for (;;) {
-		if (affd) {
-			nvec =3D irq_calc_affinity_vectors(minvec, nvec, affd);
-			if (nvec < minvec)
-				return -ENOSPC;
-		}
-
-		rc =3D msi_capability_init(dev, nvec, affd);
-		if (rc =3D=3D 0)
-			return nvec;
-
-		if (rc < 0)
-			return rc;
-		if (rc < minvec)
-			return -ENOSPC;
-
-		nvec =3D rc;
-	}
+	rc =3D pci_do_enable_msi_range(dev, minvec, nvec, affd);
+	if (rc < 0)
+		pci_cond_remove_msi_device_domain(dev);
+	return rc;
 }
=20
 /**
@@ -636,11 +641,10 @@ static int msix_setup_msi_descs(struct pci_dev *dev, st=
ruct msix_entry *entries,
 {
 	int ret =3D 0, i, vec_count =3D pci_msix_vec_count(dev);
 	struct irq_affinity_desc *curmsk;
-	struct msi_desc desc;
-
-	memset(&desc, 0, sizeof(desc));
=20
 	for (i =3D 0, curmsk =3D masks; i < nvec; i++, curmsk++) {
+		struct msi_desc desc =3D { };
+
 		desc.msi_index =3D entries ? entries[i].entry : i;
 		desc.affinity =3D masks ? curmsk : NULL;
 		desc.pci.msi_attrib.is_virtual =3D desc.msi_index >=3D vec_count;
@@ -800,6 +804,26 @@ static bool pci_msix_validate_entries(struct pci_dev *de=
v, struct msix_entry *en
 	return true;
 }
=20
+static int pci_do_enable_msix_range(struct pci_dev *dev, struct msix_entry *=
entries, int minvec,
+				    int nvec, struct irq_affinity *affd)
+{
+	for (int rc; ; nvec =3D rc) {
+		if (affd) {
+			nvec =3D irq_calc_affinity_vectors(minvec, nvec, affd);
+			if (nvec < minvec)
+				return -ENOSPC;
+		}
+
+		rc =3D msix_capability_init(dev, entries, nvec, affd);
+		if (rc =3D=3D 0)
+			return nvec;
+		if (rc < 0)
+			return rc;
+		if (rc < minvec)
+			return -ENOSPC;
+	}
+}
+
 int __pci_enable_msix_range(struct pci_dev *dev, struct msix_entry *entries,=
 int minvec,
 			    int maxvec, struct irq_affinity *affd, int flags)
 {
@@ -848,24 +872,10 @@ int __pci_enable_msix_range(struct pci_dev *dev, struct=
 msix_entry *entries, int
 	if (!pci_setup_msix_device_domain(dev, hwsize))
 		return -ENODEV;
=20
-	for (;;) {
-		if (affd) {
-			nvec =3D irq_calc_affinity_vectors(minvec, nvec, affd);
-			if (nvec < minvec)
-				return -ENOSPC;
-		}
-
-		rc =3D msix_capability_init(dev, entries, nvec, affd);
-		if (rc =3D=3D 0)
-			return nvec;
-
-		if (rc < 0)
-			return rc;
-		if (rc < minvec)
-			return -ENOSPC;
-
-		nvec =3D rc;
-	}
+	rc =3D pci_do_enable_msix_range(dev, entries, minvec, nvec, affd);
+	if (rc < 0)
+		pci_cond_remove_msi_device_domain(dev);
+	return rc;
 }
=20
 void __pci_restore_msix_state(struct pci_dev *dev)
diff --git a/drivers/pci/msi/msi.h b/drivers/pci/msi/msi.h
index f987cf897264..b8f86c7de914 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -44,18 +44,28 @@ static inline void pci_msix_write_vector_ctrl(struct msi_=
desc *desc, u32 ctrl)
 		writel(ctrl, desc_addr + PCI_MSIX_ENTRY_VECTOR_CTRL);
 }
=20
-static inline void pci_msix_mask(struct msi_desc *desc)
+static inline void pci_msix_write_vector_ctrl_and_flush(struct msi_desc *des=
c, u32 ctrl)
 {
-	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
-
 	if (pci_channel_offline(msi_desc_to_pci_dev(desc)))
 		return;
=20
-	pci_msix_write_vector_ctrl(desc, desc->pci.msix_ctrl);
-	/* Flush write to device */
+	pci_msix_write_vector_ctrl(desc, ctrl);
 	readl(desc->pci.mask_base);
 }
=20
+static inline void pci_msix_mask(struct msi_desc *desc)
+{
+	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
+	pci_msix_write_vector_ctrl_and_flush(desc, desc->pci.msix_ctrl);
+}
+
+/* The device may still send an interrupt after this returns */
+static inline void pci_msix_mask_noflush(struct msi_desc *desc)
+{
+	desc->pci.msix_ctrl |=3D PCI_MSIX_ENTRY_CTRL_MASKBIT;
+	pci_msix_write_vector_ctrl(desc, desc->pci.msix_ctrl);
+}
+
 static inline void pci_msix_unmask(struct msi_desc *desc)
 {
 	desc->pci.msix_ctrl &=3D ~PCI_MSIX_ENTRY_CTRL_MASKBIT;
@@ -117,6 +127,7 @@ enum support_mode {
 bool pci_msi_domain_supports(struct pci_dev *dev, unsigned int feature_mask,=
 enum support_mode mode);
 bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize);
 bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize);
+void pci_cond_remove_msi_device_domain(struct pci_dev *dev);
=20
 /* Legacy (!IRQDOMAIN) fallbacks */
=20
diff --git a/include/linux/interrupt.h b/include/linux/interrupt.h
index ee2dd5349697..6cfa1f8f3d40 100644
--- a/include/linux/interrupt.h
+++ b/include/linux/interrupt.h
@@ -233,6 +233,7 @@ extern void devm_free_irq(struct device *dev, unsigned in=
t irq, void *dev_id);
=20
 bool irq_has_action(unsigned int irq);
 extern void disable_irq_nosync(unsigned int irq);
+extern void disable_irq_noflush(unsigned int irq);
 extern bool disable_hardirq(unsigned int irq);
 extern void disable_irq(unsigned int irq);
 extern void disable_percpu_irq(unsigned int irq);
diff --git a/include/linux/irq.h b/include/linux/irq.h
index f485369b1b4f..3a428dad6666 100644
--- a/include/linux/irq.h
+++ b/include/linux/irq.h
@@ -455,6 +455,8 @@ static inline irq_hw_number_t irqd_to_hwirq(struct irq_da=
ta *d)
  * @irq_disable:	disable the interrupt
  * @irq_ack:		start of a new interrupt
  * @irq_mask:		mask an interrupt source
+ * @irq_mask_noflush:	mask an interrupt source without flushing the write
+ *			to the hardware (optional, falls back to @irq_mask)
  * @irq_mask_ack:	ack and mask an interrupt source
  * @irq_unmask:		unmask an interrupt source
  * @irq_eoi:		end of interrupt
@@ -505,6 +507,7 @@ struct irq_chip {
=20
 	void		(*irq_ack)(struct irq_data *data);
 	void		(*irq_mask)(struct irq_data *data);
+	void		(*irq_mask_noflush)(struct irq_data *data);
 	void		(*irq_mask_ack)(struct irq_data *data);
 	void		(*irq_unmask)(struct irq_data *data);
 	void		(*irq_eoi)(struct irq_data *data);
diff --git a/include/linux/msi.h b/include/linux/msi.h
index a4613de11960..d040d9b03439 100644
--- a/include/linux/msi.h
+++ b/include/linux/msi.h
@@ -567,6 +567,12 @@ enum {
 	MSI_FLAG_PCI_MSI_MASK_PARENT	=3D (1 << 9),
 	/* Support for parent startup/shutdown */
 	MSI_FLAG_PCI_MSI_STARTUP_PARENT	=3D (1 << 10),
+	/*
+	 * Flag to signal that unused device domains should be removed. Not used
+	 * in the core code. The flag is set for code which manages device
+	 * domains, e.g. the PCI/MSI core.
+	 */
+	MSI_FLAG_REMOVE_UNUSED_DOMAIN	=3D (1 << 11),
=20
 	/* Mask for the generic functionality */
 	MSI_GENERIC_FLAGS_MASK		=3D GENMASK(15, 0),
diff --git a/kernel/irq/chip.c b/kernel/irq/chip.c
index de754db414d1..28285d7274e6 100644
--- a/kernel/irq/chip.c
+++ b/kernel/irq/chip.c
@@ -399,6 +399,37 @@ void irq_disable(struct irq_desc *desc)
 	__irq_disable(desc, irq_settings_disable_unlazy(desc));
 }
=20
+static void mask_irq_noflush(struct irq_desc *desc)
+{
+	if (irqd_irq_masked(&desc->irq_data))
+		return;
+
+	if (desc->irq_data.chip->irq_mask_noflush) {
+		desc->irq_data.chip->irq_mask_noflush(&desc->irq_data);
+		irq_state_set_masked(desc);
+	} else {
+		mask_irq(desc);
+	}
+}
+
+/**
+ * irq_disable_noflush - Mark interrupt disabled and mask it without flushing
+ * @desc:	irq descriptor which should be disabled
+ *
+ * Like irq_disable() with lazy disable turned off, but the hardware may
+ * still deliver an interrupt after this returns. The flow handler deals
+ * with that the same way it does for a lazily disabled interrupt.
+ */
+void irq_disable_noflush(struct irq_desc *desc)
+{
+	if (desc->irq_data.chip->irq_disable) {
+		__irq_disable(desc, true);
+		return;
+	}
+	irq_state_set_disabled(desc);
+	mask_irq_noflush(desc);
+}
+
 void irq_percpu_enable(struct irq_desc *desc, unsigned int cpu)
 {
 	if (desc->irq_data.chip->irq_enable)
diff --git a/kernel/irq/internals.h b/kernel/irq/internals.h
index 703a062be878..7995970babb7 100644
--- a/kernel/irq/internals.h
+++ b/kernel/irq/internals.h
@@ -101,6 +101,7 @@ extern void irq_startup_managed(struct irq_desc *desc);
 extern void irq_shutdown(struct irq_desc *desc);
 extern void irq_shutdown_and_deactivate(struct irq_desc *desc);
 extern void irq_disable(struct irq_desc *desc);
+extern void irq_disable_noflush(struct irq_desc *desc);
 extern void irq_percpu_enable(struct irq_desc *desc, unsigned int cpu);
 extern void irq_percpu_disable(struct irq_desc *desc, unsigned int cpu);
 extern void mask_irq(struct irq_desc *desc);
diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index ec3ecb0e48ce..ae7cb11c377b 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -706,6 +706,27 @@ void disable_irq_nosync(unsigned int irq)
 }
 EXPORT_SYMBOL(disable_irq_nosync);
=20
+/**
+ * disable_irq_noflush - Mask an interrupt without flushing the mask to the =
hardware
+ * @irq:	Interrupt to disable
+ *
+ * Like disable_irq_nosync(), but masks the interrupt at the chip right away
+ * instead of lazily, and does not flush the mask write to the hardware. An
+ * interrupt that still arrives is held pending and replayed by enable_irq().
+ * Use this when an extra interrupt is cheaper than flushing the mask, e.g.
+ * switching from interrupts to polling.
+ *
+ * This function may be called from interrupt context.
+ */
+void disable_irq_noflush(unsigned int irq)
+{
+	scoped_irqdesc_get_and_buslock(irq, IRQ_GET_DESC_CHECK_GLOBAL) {
+		if (!scoped_irqdesc->depth++)
+			irq_disable_noflush(scoped_irqdesc);
+	}
+}
+EXPORT_SYMBOL_GPL(disable_irq_noflush);
+
 /**
  * disable_irq - disable an irq and wait for completion
  * @irq: Interrupt to disable

