Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415991;
	b=vYBDzgnrCKbEDKrKuKy77+cNeWmt2N+7p0d7AgBWeNVKyAIYa4zgNN7aK8+iQ08siM3v
	 u5g7Ul+p0rOY1FrjCpzHGh2wpH3BikHaDEjf4uHGLL/B6HTWLrYZMw1VfFGsqGeVoW4DN
	 Ox+ll4CMvBkZtrZVXnQC3PSO17FKELi8au6rPRc088ZUjsie1WlR8ltddvSTS39poDc1m
	 YW26CcoMZtpHqZE29E34/3ytJkFZESzLM3nxaGUwkUlR3FcWjXSO6mAwnGTErMc1f95BM
	 QBUQW+dVj2+Wvwit3UlNC6GOgRlGdcOLxA75QOif1Tb8RP1juhkdbYsGA0z4asOpiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415991;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3SPYzlbP8JqNWs0p/lgRUaQPULyxJGpLfMTnbAoIUP4=;
	b=iVcG8Fs6stNR5H/4JDBEEHW6+xvu4Ue7ERMnJiFKDuVNtCPh+wO8qLcMZXQBxItvYadl
	 YNbjdG3WukGlSaNsTmCByQR38EyVWyvZJ9C6KJkFMEYCtB5thaJWRAk9I9TQbQR01KvVF
	 zOQAvfCTCrsYHoRAZOm6LHlqzzY4wzfDFJTPnwn3ehusdCMkTklOVXdHrwPzC9aguhzws
	 b/ERe9GbPkE6ffvQkjFHNL9ACakZF6ziAANkd5RlbHwWnu9KHZkO9nNIIIyEWyfEb1fJa
	 eavv+JNAA6Mly6jB8GCZX46ZErHS2BfXNOav7XzC0Z94yVmd9VflfFncE2dX9V6KA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rEZTmWB1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=65XoXP5N;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD642606A333;
	Wed, 16 Dec 2026 10:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD642606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rEZTmWB1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=65XoXP5N
Date: Wed, 16 Dec 2026 10:13:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415988;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3SPYzlbP8JqNWs0p/lgRUaQPULyxJGpLfMTnbAoIUP4=;
	b=rEZTmWB1rZkfxEyF61yXynicgXsTVc462Bb05aJI9R5PBruPuDh18A9EIvLK4bjnFQvBrH
	ISmiUjkpEPzpfY+IYnHwBNaOf/oCHJuNb1Vsvqd0JMFQKKXETjBNVNvxzqdBari5WMAMOF
	i6M4XhPj1sOorqDUMUGhND0J1LlF36JsbW8eLnr1XafpW0TKpD/l2X0aUp6hkIpcO/Ly4J
	dpOSwPU756EQTw0tV98dkP7YitBfdJS4Ex96oNDI5wBLUhQb8Y18bQCK7CeVvftX2hfe9Y
	+FX2TIrFj+eyniVRcq0uqc0bod2QvG4u0Clm8Nfw7HhP3A8J282lfEZPHS+GFw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415988;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3SPYzlbP8JqNWs0p/lgRUaQPULyxJGpLfMTnbAoIUP4=;
	b=65XoXP5NPzvToqTll2eqsw7ElEDSC6g5w+WHqbjSAms2bvFv0rFz3jiBUr8fR3wMa+XMKP
	eo6d2be21YwyUJDA==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/intel/uncore: Fix PCU filter band mask calculation
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-3-zide.chen@intel.com>
References: <20261215193523.985078-3-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598773.3929465.4526213480886304870.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     bdcfc2dfe8af3cdf6233b3b060b6e5441834c7f1
Gitweb:        https://git.kernel.org/tip/bdcfc2dfe8af3cdf6233b3b060b6e544183=
4c7f1
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:11 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:35 +01:00

perf/x86/intel/uncore: Fix PCU filter band mask calculation

In hswep_pcu_hw_config() and snr_pcu_hw_config(), the filter band mask
is calculated as (0xff << reg1->idx) instead of
(0xff << (reg1->idx * 8)). Consequently, bits 9-15 of filter band 1 are
dropped, and filter bands 2 and 3 are completely cleared to zero.

Turn the unused SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK constant into a
per-band mask macro to correct the shift calculation across the PCU
callbacks, and use 0xffULL to avoid signed integer overflow on band 3.

Fixes: e735b9db12d7 ("perf/x86/intel/uncore: Add Haswell-EP uncore support")
Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridg=
e server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-3-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index a921b54..e1c0982 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -113,7 +113,7 @@
 #define SNBEP_PCU_MSR_PMON_CTL0			0xc30
 #define SNBEP_PCU_MSR_PMON_BOX_CTL		0xc24
 #define SNBEP_PCU_MSR_PMON_BOX_FILTER		0xc34
-#define SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK	0xffffffff
+#define SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(idx)	(0xffULL << ((idx) * 8))
 #define SNBEP_PCU_MSR_CORE_C3_CTR		0x3fc
 #define SNBEP_PCU_MSR_CORE_C6_CTR		0x3fd
=20
@@ -1130,7 +1130,8 @@ static int snbep_pcu_hw_config(struct intel_uncore_box =
*box, struct perf_event *
 	if (ev_sel >=3D 0xb && ev_sel <=3D 0xe) {
 		reg1->reg =3D SNBEP_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx =3D ev_sel - 0xb;
-		reg1->config =3D event->attr.config1 & (0xff << (reg1->idx * 8));
+		reg1->config =3D event->attr.config1 &
+			       SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(reg1->idx);
 	}
 	return 0;
 }
@@ -2853,7 +2854,8 @@ static int hswep_pcu_hw_config(struct intel_uncore_box =
*box, struct perf_event *
 	if (ev_sel >=3D 0xb && ev_sel <=3D 0xe) {
 		reg1->reg =3D HSWEP_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx =3D ev_sel - 0xb;
-		reg1->config =3D event->attr.config1 & (0xff << reg1->idx);
+		reg1->config =3D event->attr.config1 &
+			       SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(reg1->idx);
 	}
 	return 0;
 }
@@ -4763,7 +4765,8 @@ static int snr_pcu_hw_config(struct intel_uncore_box *b=
ox, struct perf_event *ev
 	if (ev_sel >=3D 0xb && ev_sel <=3D 0xe) {
 		reg1->reg =3D SNR_PCU_MSR_PMON_BOX_FILTER;
 		reg1->idx =3D ev_sel - 0xb;
-		reg1->config =3D event->attr.config1 & (0xff << reg1->idx);
+		reg1->config =3D event->attr.config1 &
+			       SNBEP_PCU_MSR_PMON_BOX_FILTER_MASK(reg1->idx);
 	}
 	return 0;
 }
