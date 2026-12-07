Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660955;
	b=CWH2BI5xD6CbMFQ/+8Oo6kLea/XUIOX/KWI6HqvnapviF0FWfq/e1MFo96CsI2Vd2oDh
	 1AgDqeFACWM5/moDF37xzISiB6W4wmOc79BH8kf3bp0KqI34MEjpTTFezLvxAYBE67a8v
	 adykDeTnuNRbAzppkq8VenPqujMig1O7IuCHjengmchRlwLxNtjqXxWlwx9XyhMxZDGnQ
	 C2/bdpxqfxefM5f6iOfoxbxFi13u5SC3BOcAg66HSlTUHinPSd6RE835lmAF1jPRtPK0r
	 5JfhdAQBkw+aOjTLOJBFm0tblmHkVQgqjhEBn6TTnnUOzSNe01nxhzMzUWgKAG1VKMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660955;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=WeaBZARwE5eZg5vKl7frnQZr08kyU2GjmBKsyOwH9pM=;
	b=gwzk9A7RgfjNH7wO2PHKtVbWC8v1IF8XZ5E5Hl+WOIDZW/vbH2JT5Pbk9ryhyeNPNS/c
	 O+X8S+haAohqeOITXoySYnewCCxM0AnTl3+J/UrySxaDe4LLOzhCQjW9Lj+DrXNAOs7Nj
	 vH3ZPPuwYUwyg6wgyvmvGSpCAQmp9Fs6M1ZQ2jy5liS0SzOh121lEqUHXViaQYv0gM0Hb
	 w8CkkqHFvmepxrmfzacYKXWYvxjKELbNpdkoqJ/KSN8P6SFEgFsi7LJEq/fJ1U19CGMkc
	 plEVj1aR3lSfv3eBvj0rSZDICLRgyhQIp8PclXTxHS2gjjw98wHa6exOU1m7YZYqH8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kguS8NAc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KqdNaF6S;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32586606A322;
	Mon,  7 Dec 2026 16:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32586606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kguS8NAc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KqdNaF6S
Date: Mon, 07 Dec 2026 16:29:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796660952;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WeaBZARwE5eZg5vKl7frnQZr08kyU2GjmBKsyOwH9pM=;
	b=kguS8NAc6gB6n8SCitW5TUWG+jlrSBuFZP1TgX8PTDSUbFPI3NHEWTHx9R8RpSxR93NqE0
	AWZdWFZGXi7q4NoRvkPvKbkfn190pAhsSZEygtTn3ztLbSSyQyzhBRsdvxJoLEhsYyFBPF
	zlnh7ZxG8hfwGcXIeBHTiYzngCv1cu+UvB0CPwbNWKzoLhf6aNbBC78TOzs/D17FOrpzEd
	z39wKwjnnTU3Kwrhlaf2Mh7exFIaeTZdwjIppZyV4s6rdB0mP1hACXhnKG1BG4+fCf7GD0
	r+PXhRv9sWXVJISgz8iyXitRlgZfmCwpth5elAUFtOi2GjC54Nig3hDk37h8+A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796660952;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WeaBZARwE5eZg5vKl7frnQZr08kyU2GjmBKsyOwH9pM=;
	b=KqdNaF6SIeyEchym0yiLl2sYsLaxWzOc7Zj9UGYlNhyaiOty2Noq6h1b4WQxSHuiBGlZ6V
	Kn8gAZPHDrldBUAw==
From: "tip-bot2 for Narayana Murty N" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/msi] powerpc/pseries/msi: Release RTAS MSI state with
 unused device domains
Cc: Narayana Murty N <nnmlinux@linux.ibm.com>,
 Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207104518.55726-6-nnmlinux@linux.ibm.com>
References: <20261207104518.55726-6-nnmlinux@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179666095071.2286038.9745329757928265162.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/msi branch of tip:

Commit-ID:     fd2c105d0347f2f06959123106160d25929a9289
Gitweb:        https://git.kernel.org/tip/fd2c105d0347f2f06959123106160d25929=
a9289
Author:        Narayana Murty N <nnmlinux@linux.ibm.com>
AuthorDate:    Mon, 07 Dec 2026 16:15:21 +05:30
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 17:21:49 +01:00

powerpc/pseries/msi: Release RTAS MSI state with unused device domains

Before commit daaa574aba6f ("powerpc/pseries/msi: Switch to
msi_create_parent_irq_domain()"), pSeries released RTAS MSI resources
from the MSI post-free callback when all vectors were freed.

The conversion moved RTAS cleanup to the per-device domain's
msi_teardown() callback. As PCI/MSI normally retains the device domain
after MSI/MSI-X vectors are disabled, the firmware configuration can
remain in place and later allocations can reuse the domain without
running msi_prepare() again.

Require removal of unused MSI device domains on pSeries. The PCI/MSI
core then invokes the existing domain teardown on complete vector
disable or terminal allocation failure, allowing the next allocation
to prepare RTAS MSI state afresh.

This restores the intended firmware resource lifecycle without changing
other MSI providers. The issue was investigated with a physical NVMe
controller assigned to a pSeries guest through VFIO; missing guest
interrupts and subsequent timeouts were observed in the failing setup.

Fixes: daaa574aba6f ("powerpc/pseries/msi: Switch to msi_create_parent_irq_do=
main()")
Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261207104518.55726-6-nnmlinux@linux.ibm.com
---
 arch/powerpc/platforms/pseries/msi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/platforms/pseries/msi.c b/arch/powerpc/platforms/ps=
eries/msi.c
index 8285b9a..736050f 100644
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
