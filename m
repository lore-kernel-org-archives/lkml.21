Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415989;
	b=TiYA+lylHi6XO9zKxNOeV/lFXBWroo6o+5KG3jXzrQx4FIM8YaSTNoArwbMLbC8YPdyF
	 HJJxczzyCX/q7HsrjoVja8ehQlwUYTIResLh3aGjhZmIpwQKC4z66yh7/wvlMjmZBNz8H
	 Vowhb1CgpHbC6PQVZjwGIuK+khbIHaLlGAMbCtPMq7oAXvoq6283Be+h3Nr9e1xHaNVw8
	 faKLusY0kb1IDrD3dPw23ODr3c22D4n9JY2vDt5GeXS2mY+sNDmPtybn9hRGv7kCAgxgd
	 NLho3ELAMHdrR75UiYLmFbQZPAMU4JUSV2GYFBPorw3Ve2a7hVXjO9qnNy+cL8kCsLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415989;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=FNXgiAsMbcEk0uZLt1FNsP2onlOscxZNKlnTFdoPkkE=;
	b=U6TnKMtuk3yOTn1AkPT07h+kbbc6Qb6hRcsQRT8MloGXINfhbyy+89PeAEmwWwqnSLYE
	 bcutzfuWuyn4U3lLQwGDFtZV0lglzYyZxypDDgLnq/vIEIZLKtwv8IFIT+CgdpxURkbTu
	 hsNL0zv6z5rsNLX0IYMBWjTv2MCli052uLsmGfotJ3v361CSVF+FYsWTWzrDBPsGDnJpW
	 76aqSzUkhDF2i7Wt4sXhQ7DFYhtWWHfZaNSOHtzwK1ZtSgxnzy/4a3z3CJl9gaHsD6GAO
	 QjkR1/WCOI+7naim9Z8NEr9uqTslgwNSlcr7YCqwHClPIId1huQa/EruwLpxJqwkqzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AQxg8p73;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HCgXPOFS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E6060A2601;
	Wed, 16 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E6060A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AQxg8p73;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HCgXPOFS
Date: Wed, 16 Dec 2026 10:13:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FNXgiAsMbcEk0uZLt1FNsP2onlOscxZNKlnTFdoPkkE=;
	b=AQxg8p73yumUNjN/Nh0mEqfp/D9mIVDVClVmHbZmYhc5H3IAeJPRMDV8TZZeDhS1Vhxk3H
	ljTROrbErnRkcns1gx8mB1Kf3wmjEjYCIs4i31Cd8d64IDkN92I9HNTsps3E2k/0yfKvP5
	A5SB0wSLIHHV8pMP/Wwm6tNwITAVxXlgPeONAy6SutfZz3vhYC9xOqYePLkxifMh03IGsw
	b0Rt0pjAmggVWCrf5MrlsZcdQYPwM0qxWrLI9/3Wmc+e/UlCof5ar7xk878YsPyMTQTQcK
	rNQBt44GydMb68/VEGzwfJTdxs6gmjvowoJtsjXygJdnu1ocIvvZe4aULZgiIg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FNXgiAsMbcEk0uZLt1FNsP2onlOscxZNKlnTFdoPkkE=;
	b=HCgXPOFS/YURtGJYq0y6Jv4pGXq1Nqt7G2KlQTIxZi/AVWdCVXEsmlYfQ3RBh4jo3iJ+Qi
	5h7UENEepRiPjSDQ==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/x86: Disable LBR if x86_pmu.lbr_nr exceeds
 MAX_LBR_ENTRIES
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-2-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-2-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741598478.3929465.5874148561658001054.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     61917e96cb3127828a9c8c2a455fbae5af8c0a5d
Gitweb:        https://git.kernel.org/tip/61917e96cb3127828a9c8c2a455fbae5af8=
c0a5d
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:30 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:38 +01:00

perf/x86: Disable LBR if x86_pmu.lbr_nr exceeds MAX_LBR_ENTRIES

Disable LBR if x86_pmu.lbr_nr is larger than MAX_LBR_ENTRIES, preventing
out-of-bounds access in the cached LBR stack handling path.

Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-2-dapeng1.mi@linux.inte=
l.com
---
 arch/x86/events/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index c3d6b1c..a9d243d 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -2645,6 +2645,12 @@ static int __init init_hw_perf_events(void)
 	if (!x86_pmu.config_mask)
 		x86_pmu.config_mask =3D X86_RAW_EVENT_MASK;
=20
+	if (x86_pmu.lbr_nr > MAX_LBR_ENTRIES) {
+		pr_warn("LBR depth %d exceeds max %d, disabling LBR\n",
+			x86_pmu.lbr_nr, MAX_LBR_ENTRIES);
+		x86_pmu.lbr_nr =3D 0;
+	}
+
 	perf_events_lapic_init();
 	register_nmi_handler(NMI_LOCAL, perf_event_nmi_handler, 0, "PMI");
=20
