Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415991;
	b=tcS2FHExNQxMoiEztUKF7IDzgFVYYmOEN4l+830mMMN1GXwh4dHckKmZjw6yEcAO1VpJ
	 wy2KsU4gPjIl4+FWzf6OEhpeB7oTxc0VfejoGY/Qmi6OWUPGmig96SdYFM0B7uV5gKAbG
	 g+ZEfodsGJ4Y+WE6U+0/hKrpZ2dudOkTa7dQKX+nPyEV8L6qK50V0YNCsemDNFS+ktn+t
	 nHu4auyjT7gTV7edcQOngQHZsbIuF2QAFw4YkyIzAMJUJQRc8zovjW9n8px7aQ/lqnaCG
	 T6gydcLdLx2CEsuBHMWD5peoykcyODRP7YzvR/1nPlYPKiWQmhS6eQN2e+8lOSn8wyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415991;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qoJXF37HUV+xVH+B/U03LcmQHblKgEAyglPLpWi4HPs=;
	b=UM3Evp/8lra1dhF1G7cwG3zIS0dNkX+UeWKXjdqhIi4/jPj19VdOgPRsCLQglBbK+AsL
	 UiyCEq54NUrzl9nVZOvr6RI/r2iCXiwH8JB+bB7pTOEVPn9PumBZmngKhhd4n7bgIvGtu
	 9Ef1uW6RLDyRsXuMWiYpX4pay5RX0aCpPfudIRqUXtqdDL8RdlTAsZgQJcDK6U+y4x7/G
	 tSVJE1XE+uQLQdkVnRtfbGRS2fWhGaGz4VPT4sQ1h4SK0j1Dz2Vf2v8DxzfYY4bHXR44/
	 LqWy33J8Z6iXB0GwQ2CUJSxlsCjMl1EHtYaGajqLyN0IJrx/GpD0bm0Z5QSZjKRgOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YZOsGleK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BsGam+Eb;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8796360A2615;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8796360A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YZOsGleK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BsGam+Eb
Date: Wed, 16 Dec 2026 10:13:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qoJXF37HUV+xVH+B/U03LcmQHblKgEAyglPLpWi4HPs=;
	b=YZOsGleKSy/EHOWA74NE32dI9gKL2Faqna3wieRHo2kZ++7BFA+E82HmCwpIV1FyKgaskF
	aA1O3tJpueX1wnoyQWnquUZ29cDEmv1v8t8nSSCRuAjww9VlVGXkyRh1vZ/GGQIEBj21pW
	6a1iiXhxUjpDvvxxn0f3qjUR2VWwVk0WHuFUeZwQ35UbrhXhi/kZ1MgRrlel00a+kRg2c9
	XU82JxYgj+oaF9FqhDz58hw+hAFd5OnIpmJa8OOYLkDP15qnGZLZVbXecFt1pySY7KKA0d
	1b3YiAhc7vlZ+NMZY6zyTlo7jpXWclwFWO+dYahtx9CXenLtlfzaVjHsyJ4eUA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qoJXF37HUV+xVH+B/U03LcmQHblKgEAyglPLpWi4HPs=;
	b=BsGam+EbWBau2hAFOYyiqwHVoKrG7q+s6r7SZvSewcasYzvVw+elaesvSqBUnOHJ1L7Mow
	yEkeWmOjiULZqOBg==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Drop spr_uncore_pci_ops for
 generic PCI
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-10-zide.chen@intel.com>
References: <20261215193523.985078-10-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598607.3929465.13026367941899544528.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     ea4b77e88001c3a7863c58615771e0b8a5650177
Gitweb:        https://git.kernel.org/tip/ea4b77e88001c3a7863c58615771e0b8a56=
50177
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:18 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:37 +01:00

perf/x86/intel/uncore: Drop spr_uncore_pci_ops for generic PCI

Now that generic discovery PCI ops support 64-bit control registers,
spr_uncore_pci_ops is redundant and can be replaced with the generic
PCI ops.

Because SPR UPI and M3UPI bypass uncore_update_uncore_type() and do
not inherit default ops automatically, make generic_uncore_pci_ops
global and assign it explicitly to spr_uncore_upi and spr_uncore_m3upi.

Opportunistically, rename it to intel_generic_uncore_pci_ops to match
the generic discovery naming convention.

All other PCI types using SPR_UNCORE_PCI_COMMON_FORMAT() are discovered
and already inherit intel_generic_uncore_pci_ops from discovery, so
drop .ops from SPR_UNCORE_PCI_COMMON_FORMAT().

With spr_uncore_pci_ops removed, the individual PCI callbacks in
uncore_discovery.c no longer have any external callers. Make them
static and drop their declarations from uncore_discovery.h.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-10-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_discovery.c | 18 ++++++++---------
 arch/x86/events/intel/uncore_discovery.h |  8 +-------
 arch/x86/events/intel/uncore_snbep.c     | 25 ++---------------------
 3 files changed, 13 insertions(+), 38 deletions(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel=
/uncore_discovery.c
index 31b65d2..7790901 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -578,7 +578,7 @@ static inline int intel_pci_uncore_box_ctl(struct intel_u=
ncore_box *box)
 	return UNCORE_DISCOVERY_PCI_BOX_CTRL(intel_generic_uncore_box_ctl(box));
 }
=20
-int intel_generic_uncore_pci_init_box(struct intel_uncore_box *box)
+static int intel_generic_uncore_pci_init_box(struct intel_uncore_box *box)
 {
 	int box_ctl =3D intel_pci_uncore_box_ctl(box);
=20
@@ -589,7 +589,7 @@ int intel_generic_uncore_pci_init_box(struct intel_uncore=
_box *box)
 				      GENERIC_PMON_BOX_CTL_INT);
 }
=20
-void intel_generic_uncore_pci_disable_box(struct intel_uncore_box *box)
+static void intel_generic_uncore_pci_disable_box(struct intel_uncore_box *bo=
x)
 {
 	int box_ctl =3D intel_pci_uncore_box_ctl(box);
=20
@@ -598,7 +598,7 @@ void intel_generic_uncore_pci_disable_box(struct intel_un=
core_box *box)
 				       GENERIC_PMON_BOX_CTL_FRZ);
 }
=20
-void intel_generic_uncore_pci_enable_box(struct intel_uncore_box *box)
+static void intel_generic_uncore_pci_enable_box(struct intel_uncore_box *box)
 {
 	int box_ctl =3D intel_pci_uncore_box_ctl(box);
=20
@@ -614,16 +614,16 @@ static void intel_generic_uncore_pci_enable_event(struc=
t intel_uncore_box *box,
 	uncore_pci_write_event_ctl(box, hwc, hwc->config);
 }
=20
-void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
-					    struct perf_event *event)
+static void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *=
box,
+						   struct perf_event *event)
 {
 	struct hw_perf_event *hwc =3D &event->hw;
=20
 	uncore_pci_clear_event_ctl(box, hwc);
 }
=20
-u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
-					  struct perf_event *event)
+static u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *bo=
x,
+						 struct perf_event *event)
 {
 	struct pci_dev *pdev =3D box->pci_dev;
 	struct hw_perf_event *hwc =3D &event->hw;
@@ -635,7 +635,7 @@ u64 intel_generic_uncore_pci_read_counter(struct intel_un=
core_box *box,
 	return count;
 }
=20
-static struct intel_uncore_ops generic_uncore_pci_ops =3D {
+struct intel_uncore_ops intel_generic_uncore_pci_ops =3D {
 	.init_box	=3D intel_generic_uncore_pci_init_box,
 	.disable_box	=3D intel_generic_uncore_pci_disable_box,
 	.enable_box	=3D intel_generic_uncore_pci_enable_box,
@@ -752,7 +752,7 @@ static bool uncore_update_uncore_type(enum uncore_access_=
type type_id,
 		uncore->ops =3D &intel_generic_uncore_msr_ops;
 		break;
 	case UNCORE_ACCESS_PCI:
-		uncore->ops =3D &generic_uncore_pci_ops;
+		uncore->ops =3D &intel_generic_uncore_pci_ops;
 		uncore->ctl_offs8 =3D 1;
 		break;
 	case UNCORE_ACCESS_MMIO:
diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel=
/uncore_discovery.h
index b5d5539..e588694 100644
--- a/arch/x86/events/intel/uncore_discovery.h
+++ b/arch/x86/events/intel/uncore_discovery.h
@@ -162,13 +162,7 @@ void intel_generic_uncore_mmio_disable_event(struct inte=
l_uncore_box *box,
 void intel_generic_uncore_mmio_enable_event(struct intel_uncore_box *box,
 					    struct perf_event *event);
=20
-int intel_generic_uncore_pci_init_box(struct intel_uncore_box *box);
-void intel_generic_uncore_pci_disable_box(struct intel_uncore_box *box);
-void intel_generic_uncore_pci_enable_box(struct intel_uncore_box *box);
-void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
-					    struct perf_event *event);
-u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
-					  struct perf_event *event);
+extern struct intel_uncore_ops intel_generic_uncore_pci_ops;
=20
 struct intel_uncore_type **
 intel_uncore_generic_init_uncores(enum uncore_access_type type_id, int num_e=
xtra);
diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index 6f02bed..0c4aa7d 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5938,29 +5938,9 @@ static struct intel_uncore_type spr_uncore_imc =3D {
 	.event_descs		=3D spr_uncore_imc_events,
 };
=20
-static void spr_uncore_pci_enable_event(struct intel_uncore_box *box,
-					struct perf_event *event)
-{
-	struct pci_dev *pdev =3D box->pci_dev;
-	struct hw_perf_event *hwc =3D &event->hw;
-
-	pci_write_config_dword(pdev, hwc->config_base + 4, (u32)(hwc->config >> 32)=
);
-	pci_write_config_dword(pdev, hwc->config_base, (u32)hwc->config);
-}
-
-static struct intel_uncore_ops spr_uncore_pci_ops =3D {
-	.init_box		=3D intel_generic_uncore_pci_init_box,
-	.disable_box		=3D intel_generic_uncore_pci_disable_box,
-	.enable_box		=3D intel_generic_uncore_pci_enable_box,
-	.disable_event		=3D intel_generic_uncore_pci_disable_event,
-	.enable_event		=3D spr_uncore_pci_enable_event,
-	.read_counter		=3D intel_generic_uncore_pci_read_counter,
-};
-
 #define SPR_UNCORE_PCI_COMMON_FORMAT()			\
 	SPR_UNCORE_COMMON_FORMAT(),			\
-	.ctl_offs8		=3D 1,			\
-	.ops			=3D &spr_uncore_pci_ops
+	.ctl_offs8		=3D 1
=20
 static struct intel_uncore_type spr_uncore_m2m =3D {
 	SPR_UNCORE_PCI_COMMON_FORMAT(),
@@ -6090,7 +6070,7 @@ static struct intel_uncore_type spr_uncore_upi =3D {
 	.event_mask_ext		=3D SPR_RAW_EVENT_MASK_EXT,
 	.format_group		=3D &spr_uncore_raw_format_group,
 	.ctl_offs8		=3D 1,
-	.ops			=3D &spr_uncore_pci_ops,
+	.ops			=3D &intel_generic_uncore_pci_ops,
 	.name			=3D "upi",
 	.attr_update		=3D spr_upi_attr_update,
 	.get_topology		=3D spr_upi_get_topology,
@@ -6109,6 +6089,7 @@ static struct intel_uncore_type spr_uncore_upi =3D {
=20
 static struct intel_uncore_type spr_uncore_m3upi =3D {
 	SPR_UNCORE_PCI_COMMON_FORMAT(),
+	.ops			=3D &intel_generic_uncore_pci_ops,
 	.name			=3D "m3upi",
 	.type_id		=3D UNCORE_SPR_M3UPI,
 	.num_counters		=3D 4,
