Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415990;
	b=Htqii1gARRwrcntHutgxHvliLNZBDtxbCJpD/mAhDB3XK8fS8A420tt2jPGaRGhJ9wDR
	 IMkzUGgFJBKEv5ZioX3DSlAkEo8GAZYygKXb/pZ5Ri5okMHWO4W7Oyiy8YX7Jb2MmVlYb
	 cfSnkzBEOTB9V2/iuHhKlw3AfDvPdO8RoUBiiK+84NaHfTA5IiQpnTAh7ZiLjiU08C8/r
	 lSe927Qp4MaxGiqNoU7XbbnlhZttVh8I317lPXZUBFMxLVVFbGkF3aSxt5RgTcqGJv0xq
	 yI+AJuTsfQMjdMGOOZ+qRcbHg56GaDyDei6Rc5hDXNZVIrFIoqW1M8sU+iZP3zffKxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=PJOIm5g/Qu6AAERB4aGMTKTPXDXEVfLiko1RgSjN6K0=;
	b=tIVtxq9LfHUON30cUgNQCE8IvPowc2Qw58yBGjN1Cfkvgoeyd56F4/n9V8znp7QLCe9V
	 ySSQ2snm9eEudBTrKCx3IxAjwiqi7Kw/2Ufv9nYDIacke1QQZAxBxV4m58MTfBKact5Fv
	 iK1D2yRKrpaxx3Sw+k7OhxWyNx8DsFiLxbLcJ98ht32S2kkXIwfIzJGIeyZnF/XTjKn30
	 lyi3SGMmXDe691q1XkNnwScE4VhZ7Ot3WKqe7/HxFn7uyqyixUNA2xtCX17c7fbXeiWv8
	 I5owkiOM0FjnCIEMrnAWII7Egh6dk43Ytz2/QJw9oEzlCmgsA1Xt0Ou8qJQPI1I4VSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aU7MQC3M;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0IWDnRQw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FB4606A322;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aU7MQC3M;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=0IWDnRQw
Date: Wed, 16 Dec 2026 10:13:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PJOIm5g/Qu6AAERB4aGMTKTPXDXEVfLiko1RgSjN6K0=;
	b=aU7MQC3MdwOLVU6+m4c9Ou2lsExvG7haWNiaLt0B/dMoialRsiSbkE9RvIDCQ6obn0LRbd
	As8Mw7RJ5451yTwIWfKVxSduUU9vZkfQoTdSClQBQAoJ7XX+UZf4Zqdxa3mue6BkvBQ5AK
	Azzp4SkBfPEPZ7U7D7ExSrxZY5iCEC/UFmOztp0WkyxECCy2xbMosi+I5Z3oZpJMrAbvUJ
	MznQuaiYvqiF/G7Vp41Lxs4hivW5N1m+ISoSArwL4Zs5sKM6XpU1r3NlN+n55PRvRafaUc
	NdKP2YEeGBkW/1GTWwzKWO1GsRmp7Ymw5b8YCwzYz/aBLIEKeVxztK/+f7VDPw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PJOIm5g/Qu6AAERB4aGMTKTPXDXEVfLiko1RgSjN6K0=;
	b=0IWDnRQwnzqu9fCO2PjcUzxOm5ozCGovXX7utZJ9YhKuSXCmNltUHaw1oIgK+xMnMnmf73
	YXCPerN/zWzDOXDA==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86/intel/uncore: Fix DMR IMC threshold field
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-15-zide.chen@intel.com>
References: <20261215193523.985078-15-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598499.3929465.11376912943050491057.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     a4427c6ac25a13b53c150d57c2320a916281fe1b
Gitweb:        https://git.kernel.org/tip/a4427c6ac25a13b53c150d57c2320a91628=
1fe1b
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:23 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:38 +01:00

perf/x86/intel/uncore: Fix DMR IMC threshold field

The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
erroneously overlapping bit 23 (inv).

Fix this by defining thresh9_3 (config:24-32) and setting
event_mask_ext so that bit 32 is not masked off by perf.

This is a user-visible change to the sysfs format ABI: the "thresh"
attribute changes from "config:23-32" to "config:24-32".

Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond=
 Rapids")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-15-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index aab7abf..26bac8b 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -480,6 +480,7 @@
 #define DMR_CXLCM_EVENT_MASK_EXT		0xf
 #define DMR_HAMVF_EVENT_MASK_EXT		0xffffffff
 #define DMR_PCIE4_EVENT_MASK_EXT		0xffffff
+#define DMR_IMC_EVENT_MASK_EXT			0x1
=20
 #define UNCORE_DMR_ITC				0x30
=20
@@ -503,7 +504,7 @@ DEFINE_UNCORE_FORMAT_ATTR(tid_en2, tid_en, "config:16");
 DEFINE_UNCORE_FORMAT_ATTR(inv, inv, "config:23");
 DEFINE_UNCORE_FORMAT_ATTR(inv2, inv, "config:21");
 DEFINE_UNCORE_FORMAT_ATTR(thresh_ext, thresh_ext, "config:32-35");
-DEFINE_UNCORE_FORMAT_ATTR(thresh10, thresh, "config:23-32");
+DEFINE_UNCORE_FORMAT_ATTR(thresh9_3, thresh, "config:24-32");
 DEFINE_UNCORE_FORMAT_ATTR(thresh9_2, thresh, "config:23-31");
 DEFINE_UNCORE_FORMAT_ATTR(thresh9, thresh, "config:24-35");
 DEFINE_UNCORE_FORMAT_ATTR(thresh8, thresh, "config:24-31");
@@ -6584,7 +6585,7 @@ static struct attribute *dmr_imc_uncore_formats_attr[] =
=3D {
 	&format_attr_umask.attr,
 	&format_attr_edge.attr,
 	&format_attr_inv.attr,
-	&format_attr_thresh10.attr,
+	&format_attr_thresh9_3.attr,
 	NULL,
 };
=20
@@ -6598,6 +6599,7 @@ static struct intel_uncore_type dmr_uncore_imc =3D {
 	.fixed_ctr_bits		=3D 48,
 	.fixed_ctr		=3D DMR_IMC_PMON_FIXED_CTR,
 	.fixed_ctl		=3D DMR_IMC_PMON_FIXED_CTL,
+	.event_mask_ext		=3D DMR_IMC_EVENT_MASK_EXT,
 	.format_group		=3D &dmr_imc_uncore_format_group,
 	.attr_update		=3D uncore_alias_groups,
 };
