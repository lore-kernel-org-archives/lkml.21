Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415990;
	b=brdl7Njtl0CvPGCVWJahx5oC3BcIA+4qiETwJogcXL0TCQzjWzAvozPEsd3EegLyL4fC
	 Ogc/o/B0NGluZan+88715f3N1YO29wbXfPnvzNhyhAA28k2I8lJvm+qG1v6twdSjublk5
	 4j/iysauvwKl8wx5ERf/w0fu7XvPvJc3t4XWaP0NqW0bhx1LYvui9V9NR1v7qtcGxJPpL
	 s5E1AJGZJaCjJGGJPS+DftEM5aMycHr9cYWMfq7Lq1HEzD8p7xJjaYF3Orwjel+mBFoXQ
	 Raj49oQlS9h87vtj5M1pJNvqe9ufhQqbpJnEsN1FcI06YjoEQcy00BmlW+eSH3Wi9xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VDpoYs1e0iNgquGEYYE7kA+8LVWAzXU84ov3FFqoC8k=;
	b=vgl8caZWPR/3bS0sxCHdUubv4T/OnZupzbXcKcjTF5j/0cxN7RTXaiVM0qERCnlBnkCF
	 7h0Rjs1Qw1IdFsTJ6WEAzhyXpvcIpu8LIruzUviqzMfHuPBbKFhDiJ2mwStuv1ac7WDep
	 yNdV6DUVnQwg51MzpufuEiDEqWh/KDt1dyrgfZ+n25MjcQRC9kBEnY1nwJIczhtcdLYNW
	 QN8eT/cAi/SaWnsd96MOntqeNeMac7l6zvvL5f88E1BKDE7iZ2h/7o273CalG+STHO2A1
	 VFYXrNnackmo7v6NFlpn0CLyC8Jel9KaWacYugkdjcM4OxejT3OmQ9TTjXzyL20BQBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hLorCweq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NN7XcMGR;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828C0606A691;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828C0606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hLorCweq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NN7XcMGR
Date: Wed, 16 Dec 2026 10:13:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VDpoYs1e0iNgquGEYYE7kA+8LVWAzXU84ov3FFqoC8k=;
	b=hLorCweq7WgmP3oKGXsxv+zz6t/+55jLHW8NaiAjy3NGU1C3zIyBrkIOUWBGMyS4lsH5JA
	gBno5rI2fmL1Y5G+XgUUuFYgdMDSMIwcS3kRRYp2nrbeKP58zpZhlEkZTmEkkt8Z4YonV6
	L5ytIacz9sitk00z62QmXbs3bOLU1sOYW45CQGx+DUC5A9FukL8tlBGaMywv5lL0Kcan0r
	VKjm/U4bUsrCi5MeRybGzrEHZI8GNNBuUoPq7qgugCDFs+DEP+SB6d32kg3jmKOIzqqbps
	s09p1qllCjg2cQWoygdo4STIKd6YYX20TQDxdMhPkvGdnf/fGmrAczN4y2IY4A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VDpoYs1e0iNgquGEYYE7kA+8LVWAzXU84ov3FFqoC8k=;
	b=NN7XcMGRFICwQMxzLxHpvRYNnGECcz217VvVLQdddvQBBP2EDCPBqAT3AYTloYtPgVkARx
	Xa8gFzuS65yzlUCQ==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Drop redundant
 SPR_UNCORE_PCI_COMMON_FORMAT()
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-11-zide.chen@intel.com>
References: <20261215193523.985078-11-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598586.3929465.2407159288979558203.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     7314eb3e66b76c78e9cd6c81fffec52bc1684a73
Gitweb:        https://git.kernel.org/tip/7314eb3e66b76c78e9cd6c81fffec52bc16=
84a73
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:19 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:37 +01:00

perf/x86/intel/uncore: Drop redundant SPR_UNCORE_PCI_COMMON_FORMAT()

All discovered PCI types automatically inherit ctl_offs8 =3D 1 from
uncore_update_uncore_type().

Because spr_uncore_m3upi is the only type using
SPR_UNCORE_PCI_COMMON_FORMAT() that bypasses discovery, assign
ctl_offs8 explicitly on spr_uncore_m3upi (matching spr_uncore_upi),
switch discovered types to SPR_UNCORE_COMMON_FORMAT(), and drop
SPR_UNCORE_PCI_COMMON_FORMAT().

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-11-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index 0c4aa7d..b5f8d62 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5938,12 +5938,8 @@ static struct intel_uncore_type spr_uncore_imc =3D {
 	.event_descs		=3D spr_uncore_imc_events,
 };
=20
-#define SPR_UNCORE_PCI_COMMON_FORMAT()			\
-	SPR_UNCORE_COMMON_FORMAT(),			\
-	.ctl_offs8		=3D 1
-
 static struct intel_uncore_type spr_uncore_m2m =3D {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			=3D "m2m",
 };
=20
@@ -6088,7 +6084,8 @@ static struct intel_uncore_type spr_uncore_upi =3D {
 };
=20
 static struct intel_uncore_type spr_uncore_m3upi =3D {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
+	.ctl_offs8		=3D 1,
 	.ops			=3D &intel_generic_uncore_pci_ops,
 	.name			=3D "m3upi",
 	.type_id		=3D UNCORE_SPR_M3UPI,
@@ -6500,22 +6497,22 @@ static struct intel_uncore_type gnr_uncore_imc =3D {
 };
=20
 static struct intel_uncore_type gnr_uncore_pciex8 =3D {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			=3D "pciex8",
 };
=20
 static struct intel_uncore_type gnr_uncore_pciex16 =3D {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			=3D "pciex16",
 };
=20
 static struct intel_uncore_type gnr_uncore_upi =3D {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			=3D "upi",
 };
=20
 static struct intel_uncore_type gnr_uncore_b2upi =3D {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			=3D "b2upi",
 };
=20
@@ -6525,7 +6522,7 @@ static struct intel_uncore_type gnr_uncore_b2hot =3D {
 };
=20
 static struct intel_uncore_type gnr_uncore_b2cmi =3D {
-	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	SPR_UNCORE_COMMON_FORMAT(),
 	.name			=3D "b2cmi",
 };
=20
