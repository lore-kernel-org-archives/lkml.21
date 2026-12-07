Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660956;
	b=g9g73YH7ilcPebHNi7C5Y+AbsaaYHTtAhU4rNNrqzyi0PoUN250sYWjmhD7q4+Nv6INQ
	 6qFG5OilPAy3C6fqdEMvQWBoFxvVKAPvQ+HtWyD4byPkGzzO8yC+tHim6QmNAaqYXQFSj
	 vsOu/gf/+7Uw4ZzM8anEyLEIhf5tSELOSAn3XKUzHDkCdmM8uoakdyB4R34R3xi3TNACq
	 r51JAlBeDjXAmuiE3bQzF5yXPopHeccUEIQEoKXG8NunjgA+tWgK+mbyWLWK7nU3nVBpv
	 0mJNpta7mL6VQqYhUkeTJAVqlTfKuYtQ+DosdWIb+mC3G9W0CIHhNlAUd8g009bIUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660956;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=WiHyaS4+mAV6hFE3TwqdJAqXwiJMwHFtKtDtH66vQRQ=;
	b=uUhXHRE1Cu2ZMYp+wzRX1mVPQpWT+M2YnkXhfCIBMqsNjACsfCsDNd3GAP/hHnrdgvsv
	 D077WyeKtaJgQvT4brfWJZWlqtrsX8njLGok9uzbP0otDxODO/PpOUtPSBZilaJiI3tAK
	 Qca9drmD+bZPuvzSOM+ADBu7e/tLyLzE59XsJBKt7/SG7f0JuEWHBhy1CGydLUuc7pzoh
	 981areU8wmq3GQrBh36woRKHP/bvO7vBD54EZ7bQwGSwPxZXmvMAzqoi1Hu0RNW9SxI+F
	 k1xWyKYXA4ftXIVa/fovA4tKxnW3JT4CIDN6YGX/Bd96YD+xFrB9NLhVbqtUx8ucXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Z9Ma+Po0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=F09512AR;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8B6606A332;
	Mon,  7 Dec 2026 16:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8B6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Z9Ma+Po0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=F09512AR
Date: Mon, 07 Dec 2026 16:29:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660954;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WiHyaS4+mAV6hFE3TwqdJAqXwiJMwHFtKtDtH66vQRQ=;
	b=Z9Ma+Po0X972zOSMh5GwceY8XDNKn2+1ti7gj6OKYYuESe+cExZUy5Fwhi+GDLZLsoh0M1
	iVclDv0BbR5URwpH9hAC6cTOGTMWoJxaNSSBzNGzoHcCm3Xku/JFoIwNVJVh3TN11qKKaL
	D5T36gBjKYTOdzM+DrL4i9jKEUwvdfG8PW/xmeWcbv6wpaekgAiEztyeDD52hQrmSSd2mP
	KG7XT0CdpM/7oecFYjjfT/gQirpWpCDrnsgpTae7CDVmucgEvbgfXMG0gY1h3ZsQvqliuk
	XgNxGMqdsIjWdEud89SVmheTIwxydNZLVxT/HUHU4ERh6hB0cO0KaRZk0PCVmQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660954;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WiHyaS4+mAV6hFE3TwqdJAqXwiJMwHFtKtDtH66vQRQ=;
	b=F09512ARVvW1x/ILc3UXSYZxXdiwfRXx5u6J8ESvq/+WQojYP0e25s3AmzlGDvbkd9AntF
	seGYdWf846V8IMBQ==
From: "tip-bot2 for Narayana Murty N" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/msi] PCI/MSI: Allow opt-in removal of unused device MSI domains
Cc: Narayana Murty N <nnmlinux@linux.ibm.com>,
 Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207104518.55726-5-nnmlinux@linux.ibm.com>
References: <20261207104518.55726-5-nnmlinux@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179666095223.2286038.10040419328073697408.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/msi branch of tip:

Commit-ID:     8366eb6b68f475a77b0f8d05fa39d45812146235
Gitweb:        https://git.kernel.org/tip/8366eb6b68f475a77b0f8d05fa39d458121=
46235
Author:        Narayana Murty N <nnmlinux@linux.ibm.com>
AuthorDate:    Mon, 07 Dec 2026 16:15:20 +05:30
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:21:49 +01:00

PCI/MSI: Allow opt-in removal of unused device MSI domains

PCI per-device MSI domains normally remain instantiated after vector
release. This allows subsequent allocations to reuse the domain, but does
not suit parent MSI providers which must release and reprepare firmware
resources across full MSI/MSI-X vector lifecycles.

Introduce MSI_FLAG_REMOVE_UNUSED_DOMAIN as a provider requirement, rather
than a PCI-specific feature flag. PCI/MSI checks the parent's required
flags and removes unused per-device domains with the existing
msi_remove_device_irq_domain() API.

Perform removal after interrupt shutdown and vector cleanup, outside the
MSI descriptor lock, and after terminal allocation failures. Keep the
domain intact during intermediate allocation failures because the MSI and
MSI-X paths can retry with fewer vectors.

Separate the retry loops from the PCI MSI/MSI-X prechecks so the
successful and terminal-failure paths are explicit. No behavior changes
for MSI providers which do not request removal.

This follows Thomas Gleixner's review and suggested implementation.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261207104518.55726-5-nnmlinux@linux.ibm.com
---
 drivers/pci/msi/api.c       | 16 ++++---
 drivers/pci/msi/irqdomain.c | 13 +++++-
 drivers/pci/msi/msi.c       | 87 ++++++++++++++++++++----------------
 drivers/pci/msi/msi.h       |  1 +-
 include/linux/msi.h         |  6 ++-
 5 files changed, 79 insertions(+), 44 deletions(-)

diff --git a/drivers/pci/msi/api.c b/drivers/pci/msi/api.c
index c18559b..2c4e4e1 100644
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
index 2b9a5a0..40278b4 100644
--- a/drivers/pci/msi/irqdomain.c
+++ b/drivers/pci/msi/irqdomain.c
@@ -241,6 +241,7 @@ static bool pci_create_device_domain(struct pci_dev *pdev=
, const struct msi_doma
  * The created MSI domain is preserved until:
  *	- The device is removed
  *	- MSI is disabled and a MSI-X domain is created
+ *	- Vectors are disabled or allocation fails and the parent requires removal
  */
 bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize)
 {
@@ -274,6 +275,7 @@ bool pci_setup_msi_device_domain(struct pci_dev *pdev, un=
signed int hwsize)
  * The created MSI-X domain is preserved until:
  *	- The device is removed
  *	- MSI-X is disabled and a MSI domain is created
+ *	- Vectors are disabled or allocation fails and the parent requires removal
  */
 bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize)
 {
@@ -288,6 +290,17 @@ bool pci_setup_msix_device_domain(struct pci_dev *pdev, =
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
index 4e8ec8d..9c006ae 100644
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
@@ -799,6 +804,26 @@ static bool pci_msix_validate_entries(struct pci_dev *de=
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
@@ -847,24 +872,10 @@ int __pci_enable_msix_range(struct pci_dev *dev, struct=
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
index 5dd9db2..b8f86c7 100644
--- a/drivers/pci/msi/msi.h
+++ b/drivers/pci/msi/msi.h
@@ -127,6 +127,7 @@ enum support_mode {
 bool pci_msi_domain_supports(struct pci_dev *dev, unsigned int feature_mask,=
 enum support_mode mode);
 bool pci_setup_msi_device_domain(struct pci_dev *pdev, unsigned int hwsize);
 bool pci_setup_msix_device_domain(struct pci_dev *pdev, unsigned int hwsize);
+void pci_cond_remove_msi_device_domain(struct pci_dev *dev);
=20
 /* Legacy (!IRQDOMAIN) fallbacks */
=20
diff --git a/include/linux/msi.h b/include/linux/msi.h
index a4613de..d040d9b 100644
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
