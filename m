Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415990;
	b=zAFZ8FmMWfDwMnqS4g6LegmBuajJ2Ai+Ptg/NDMyMOjSXC39b/lWt4BrSwtuC19kClsT
	 hXLgaCPiqmQwZG1BoutZO3PqTyabsuTgazlu3RFu4+nYOOWXIly/yHRo5EKWP2mOa/sRk
	 LEUnF0BXSDUxydmM/c83sjRTymGSa2B9MRe4lZfoOjBmLAcbZWKCIXmEpYk6b6ZCLG/lY
	 SEa4T0thK9VsE84eXVFc+1lgvwEW9nV4GeG4PTxJMur/oAMQCvxTp4Kjsza8kK54iw/I2
	 HoRDgKMlG4ErUTnBVo/rFArUZr0zk2GSg17t/D+dsTQ2PWeMW3K5HCeaor0iI/YMeVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qqSUDz7ZV95iPxsk/LGnXNtzpcboVyRpNlQp/t/VnCw=;
	b=IpMAk7vT2XtO8fv3PMZPCwDYt+VvfCER4UWFH40oz5UbKvXkRrPgBY9Yd4yPVxXO4AFF
	 yM1FSeE8pHQVgWQKkTSbzGuKQG/p7gxzO3gPR0ZJJX3kqRKUNFEYz7b51STelVlNPNN2w
	 MqUqTu2L8WLBxeb7Ynied5bLoag7DTUhAeaNWuzgJOHnWl5YYeGBAVZEWN9nLXsoHQDju
	 lESJ5EVtM40f7lhKhOfYdkCW6qW1WPp45zyZK89n7FqYA3NxH4NNe4rygPlC9DFio2oVN
	 te7Zvobxxf4BUMROwxcxVKgDlySC1J4MXOWITHEN1eShqRwZLzQ50Hf/CHvahmezURw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YRzXQS8G;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lLG5zeRu;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ABB60A2618;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6ABB60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YRzXQS8G;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lLG5zeRu
Date: Wed, 16 Dec 2026 10:13:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qqSUDz7ZV95iPxsk/LGnXNtzpcboVyRpNlQp/t/VnCw=;
	b=YRzXQS8GURas+6G32TyrKxKqPki3qtOMhi/ZU+qkmypm1pYXYjuyv2GQPn/mMH26Stuadb
	2ci59lMq8iNZ/PZ7EkvS8iFPEC0yE4IzJkiHN+mremeVMH+cUj492rS0SjOeEuk8Wsc2rE
	rFIuKfnD8/qsL2MAgHSQ8eLl4bzKBi/BMN6vJk5AdBX/oG8N6XhvIQrRRqgArKLKm4z72O
	DdITlZ3wLC5EfmOpiWwxgaIrvUPv/oGcKNvZ9qj4nFrtASc0VuzVtYg70giueKOXrZegId
	aM2Kor4xZDsFIO1S8aU38kVWxDvdW5X1hPutBQ8qFX33YVDZzKq3x7UVV86eGA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qqSUDz7ZV95iPxsk/LGnXNtzpcboVyRpNlQp/t/VnCw=;
	b=lLG5zeRuQb598g+rp5wglx2B/IK3JFX0cpyb0DmoX0Q3MVDPuxl7DERJ7g+nvWXbzUNSqO
	U2bvi5wagllhQRDg==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and
 HBM event formats
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-8-zide.chen@intel.com>
References: <20261215193523.985078-8-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598650.3929465.9639414366322049087.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     5c895a552469ff2eae177fe70aad41e670dc0b50
Gitweb:        https://git.kernel.org/tip/5c895a552469ff2eae177fe70aad41e670d=
c0b50
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:16 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:36 +01:00

perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and HBM event formats

IMC on SPR/EMR/GNR/SRF and HBM on SPR have only 32-bit counter control
registers. However, their types inherited SPR_UNCORE_COMMON_FORMAT() or
SPR_UNCORE_MMIO_COMMON_FORMAT(), erroneously setting event_mask_ext and
exposing non-existent extended umask bits 32-55 in sysfs.

The generic discovery defaults (event_mask, ops, and format_group) are
already suitable for these uncore types. Let them inherit the defaults
with event_mask_ext left zeroed, assign .attr_update directly and drop
the now-redundant SPR_UNCORE_MMIO_COMMON_FORMAT().

This narrows the sysfs umask attribute from "config:8-15,32-55" to
"config:8-15" to match hardware specs.

Fixes: 85f2e30f987e ("perf/x86/intel/uncore: Add Sapphire Rapids server IMC s=
upport")
Fixes: f8a86a9bb5f7 ("perf/x86/intel/uncore: Support HBM and CXL PMON counter=
s")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-8-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c |  9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index 48ee74b..6f02bed 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -5929,12 +5929,9 @@ static struct uncore_event_desc spr_uncore_imc_events[=
] =3D {
 	{ /* end: all zeroes */ },
 };
=20
-#define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
-	SPR_UNCORE_COMMON_FORMAT()
-
 static struct intel_uncore_type spr_uncore_imc =3D {
-	SPR_UNCORE_MMIO_COMMON_FORMAT(),
 	.name			=3D "imc",
+	.attr_update		=3D uncore_alias_groups,
 	.fixed_ctr_bits		=3D 48,
 	.fixed_ctr		=3D SNR_IMC_MMIO_PMON_FIXED_CTR,
 	.fixed_ctl		=3D SNR_IMC_MMIO_PMON_FIXED_CTL,
@@ -6027,8 +6024,8 @@ static struct intel_uncore_type spr_uncore_cxldp =3D {
 };
=20
 static struct intel_uncore_type spr_uncore_hbm =3D {
-	SPR_UNCORE_COMMON_FORMAT(),
 	.name			=3D "hbm",
+	.attr_update		=3D uncore_alias_groups,
 };
=20
 #define UNCORE_SPR_NUM_UNCORE_TYPES		15
@@ -6513,8 +6510,8 @@ static struct uncore_event_desc gnr_uncore_imc_events[]=
 =3D {
 };
=20
 static struct intel_uncore_type gnr_uncore_imc =3D {
-	SPR_UNCORE_MMIO_COMMON_FORMAT(),
 	.name			=3D "imc",
+	.attr_update		=3D uncore_alias_groups,
 	.fixed_ctr_bits		=3D 48,
 	.fixed_ctr		=3D SNR_IMC_MMIO_PMON_FIXED_CTR,
 	.fixed_ctl		=3D SNR_IMC_MMIO_PMON_FIXED_CTL,
