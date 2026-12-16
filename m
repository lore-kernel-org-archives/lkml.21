Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415990;
	b=uXPf7rC82UOn0YN6Q9XMW4MT5GK6PswNqUYBzJnQlFovu0Lhf/DL1GVSI7V8hqIc0xHr
	 RpEQaJ80X6kYKstXdAsCXAVuSH2bwrZ12EKXYv7n9WWYF9fLJFB1uhUygcfkKD3XOtBXT
	 EE0B9PV4QcwCKWd1FxeHyVzSi+3/Sht1bkiZqCVA6Q1jdITV/VePvxIjcNHgyYcjKO69Y
	 UAzLERPpVBgOLJlsCmRPnO120A6c9kJqF8w/tFZKjY4m8cRgWTSZ5hjWtGL3WFwa0jwg+
	 QQ4U47qZeFEkd13cr3MB/RQ/FP+itGIHachxouMmM/H0X8UGDYf2aiezBNcQzIIKh3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=BNGVvCox7gv81XmrzVvqqk3qdTnUkwfWnFgrxaIsQms=;
	b=aClYC8g8JnfPF+WsvnoFkyfOJ0nu4uDjsP7d+TsCqvD/57Q7FeIuDdknTBOCSDbPtoCb
	 kSecSgXn7A8kNJaBhv/OOjCHT6u5rAI3xwrTwdMsblv7fQ5gasRPRi9m7gpGQjmYMe3Ts
	 ahTesJ7z0VScjfKH6Vy10+zNgVONimwralP5O6YzM18JEK5O/Wt2hkyWohd7tiW+uLPq9
	 17fQMRGwhHkjqLYFRO+dF4ifYJ4uTAjGva4GbMBN9jaYouLtYmKG9UzM+wCSlotBaxV4a
	 FXhcOEdWsgimeRye45stPeNlp6m20yYbnYK2wh1Z9TH4g7gmDDrZZue0hVEecbMUdRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="wzdQ/sc/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bOCourfH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA47606A327;
	Wed, 16 Dec 2026 10:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA47606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wzdQ/sc/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bOCourfH
Date: Wed, 16 Dec 2026 10:13:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BNGVvCox7gv81XmrzVvqqk3qdTnUkwfWnFgrxaIsQms=;
	b=wzdQ/sc/LiplRP/4PZ7s+sPMjGaJO4BjeFyjVseZ1z6rMkQcb5CtGa25X4w7cuDPnEfkt8
	zwHL9i4npg2KAOAie3Y1odrWxdQya2OF3xpPY/kDmC/iVgCs8GZc3vd3XBOOxifg7lqZT7
	VB9fFlrun9tgQrNy6o7e0fkrbEyPY3U/xlnG/wAfseeKn6jEkskBU9qWlRL9BqIlOBUQlF
	p9fIdCK0jnqC7miDuAjMyRNMgYyPBhyBEslJogcEqAgYZuieN5Oi/wBQefxU/B1S3m1+fi
	4PVdcb3tfUCfpOf/xfEkfRCnrPyjhO2h/6jzv4B1gQWDPt95eOH7Tn4wpJB0gw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415987;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BNGVvCox7gv81XmrzVvqqk3qdTnUkwfWnFgrxaIsQms=;
	b=bOCourfHqEsdYHOgAOoFEGE+W569sIfzEi1omOOEnQh11vXKwb5Y6qFZZvFgb+mulQHa7c
	+PKBiOZJUjQNgKAw==
From: "tip-bot2 for Zide Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: perf/core] perf/x86/intel/uncore: Fix DMR MMIO counter control stride
Cc: Zide Chen <zide.chen@intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215193523.985078-6-zide.chen@intel.com>
References: <20261215193523.985078-6-zide.chen@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598715.3929465.5183120265898392137.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     ca691072f9d2b4f8a3c7dd53d3c02250ffe32a01
Gitweb:        https://git.kernel.org/tip/ca691072f9d2b4f8a3c7dd53d3c02250ffe=
32a01
Author:        Zide Chen <zide.chen@intel.com>
AuthorDate:    Tue, 15 Dec 2026 12:35:14 -07:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:36 +01:00

perf/x86/intel/uncore: Fix DMR MMIO counter control stride

Unlike Sapphire Rapids and Granite Rapids, where MMIO counter control
registers are a mix of 32-bit (4-byte stride, e.g. IMC) and 64-bit
(8-byte stride, e.g. CXL) layouts, all Diamond Rapids MMIO uncore units
use 64-bit counter control registers spaced 8 bytes apart.

Because DMR MMIO types do not set ctl_offs8, uncore_pci_event_ctl()
addresses counter control registers with a 4-byte stride instead of 8.
As a result, counter 1's configuration is written to the upper 32 bits
of counter 0's control register, leaving counter 1 unprogrammed and
corrupting counter 0.

Rather than defining dozens of static intel_uncore_type structures
solely to set .ctl_offs8 =3D 1, introduce uncore_types_set_ctl_offs8()
to set the flag across an uncore type array.

Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond=
 Rapids")
Fixes: 66e2075426f3 ("perf/x86/intel/uncore: Add CBB PMON support for Diamond=
 Rapids")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Link: https://patch.msgid.link/20261215193523.985078-6-zide.chen@intel.com
---
 arch/x86/events/intel/uncore_snbep.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/unc=
ore_snbep.c
index 755876b..c543228 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -7071,6 +7071,15 @@ int dmr_uncore_pci_init(void)
 	return 0;
 }
=20
+static void uncore_types_set_ctl_offs8(struct intel_uncore_type **types)
+{
+	if (!types)
+		return;
+
+	for (; *types; types++)
+		(*types)->ctl_offs8 =3D 1;
+}
+
 void dmr_uncore_mmio_init(void)
 {
 	uncore_mmio_uncores =3D uncore_get_uncores(UNCORE_ACCESS_MMIO,
@@ -7079,6 +7088,8 @@ void dmr_uncore_mmio_init(void)
 						UNCORE_DMR_NUM_UNCORE_TYPES,
 						dmr_uncores);
=20
+	uncore_types_set_ctl_offs8(uncore_mmio_uncores);
+
 	dmr_uncore_iio_free_running.num_boxes =3D
 		uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC);
 }
