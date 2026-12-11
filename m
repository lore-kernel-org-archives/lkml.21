Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002760;
	b=x2M/t8LmcDSqr31nzUWkOSIgRMyFvmbsSGII3AhWF4lUo8ASRam+ZA5/wCfjLFlCZZBp
	 mYj3Zrq21J6k5nivV7XaWbgLNfzYSDSiCScBZn3mFkDD/af1lONOInYRhyAM8DaG/84Sm
	 pgQQLPMRDiX5RswI0IV7qrW9hkRstuIdpLxtbytbbdVydDQc2fXSK54M1fevbpT463LK6
	 zHCEWHYPeOdFiaKYlJPH303lfqHrqSNPpSD+raMP/uxev7zvRHx9+59pt5Y+X/jDNhPHR
	 s3n9l21DnFmRvYpRBNtHF52KnszWbWhirS/RUN9J/Mir5BRDS33P7ecGGMMRdxxy4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002760;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Bw9iQkGZMU1EypJkpFpriXMRhZNypRp2nGDKysKzk+Y=;
	b=nsV5Lhu0Kr4Fxt+8fEIxzh+lEqNBX1nHIfm7RZnU7Rzqyi3ugvjDRwgCzHLtd8EljdlJ
	 CCrZUrS8hJg3K/E0ZPjG5YVrHdaLW2I/93nEpC2ug5E87CzEqtsTkk9PR6WI/SB5gUB9d
	 /GEuFXfj1TURbpQMFudA7O9vFPkQu8db7QfDU41HFySLuO05Qjc/eDSnjW/EEwDhcvU63
	 Cl7GNSNbQ/NGez4ey2aUlepTIWXMOOWSYMi7fiGSL+i5VNc7w9nlMVbRViqdY0aYOShX1
	 U+mksEhCdxfpZ0dZJC23lXfigeCBPjGineykgvDUaOjZ/j8YoFMH91iOtfO9cYvlvZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JlpR89BG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+kDZqt9K;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CA3606A6AC;
	Fri, 11 Dec 2026 15:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CA3606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JlpR89BG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+kDZqt9K
Date: Fri, 11 Dec 2026 15:25:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002757;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bw9iQkGZMU1EypJkpFpriXMRhZNypRp2nGDKysKzk+Y=;
	b=JlpR89BGeMGUk7OCqTnnc1o0hjjGp+llFn1ITLZk7m7naSS38LLfzLnPMRMCjN8gNRWc6Q
	zvMRWL+qitNeueQwXKXUOPhMhYj36/ALSKiHzO5F1p47beu6wPqN1tQDINUh9nIEGMzziL
	Hou45gJ5bSxVDy+UDp5fHly3bM9E8TO3HpqzBIudl4i3T3vYP9bO23Yd1tEgIeIu9UPY3T
	1d1pAlpR1vtPBPoJU/XNHEWbvDw+Fc2906LAyDT6VrX8HnxTqhkBsKO6LfpyMzn9PlK86c
	Wz5oCvbLUngt4oV5Mq0S8J+G3W3w2dHGGP/T2yfNbcY5VPrnpwF1x+h+8VaS2A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002757;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bw9iQkGZMU1EypJkpFpriXMRhZNypRp2nGDKysKzk+Y=;
	b=+kDZqt9KtOYN2WK1CiaWBawbBswW8Lv+xRjlqUP/AQMgGk6x32khb9hg2zdT6/LkNBl9gD
	84eIQqpAmLf2nfAw==
From: "tip-bot2 for Chao Gao" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx/seamldr: Comprehend tail pages in module size
 limit calculation
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-7-chao.gao@intel.com>
References: <20261210135704.43196-7-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179700275734.3159326.1666283675740896539.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     393d0e71f817179718872a6322dbc144e351613c
Gitweb:        https://git.kernel.org/tip/393d0e71f817179718872a6322dbc144e35=
1613c
Author:        Chao Gao <chao.gao@intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:51 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:12 -08:00

x86/tdx/seamldr: Comprehend tail pages in module size limit calculation

Now that tail pages exist, larger TDX modules can be loaded. Comprehend
this in the module size limit calculation.

Note that SEAMLDR_ALLOC_TAIL_PAGES/nr_tails is still 0 so this has no
functional effect, yet.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-7-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index f82fbae..b7907e7 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -76,13 +76,18 @@ static_assert(sizeof(struct seamldr_tail_page)	=3D=3D PAG=
E_SIZE);
 static_assert(PAGE_ALIGNED(sizeof(struct seamldr_alloc)));
=20
 /*
- * How many pages can a single 'struct seamldr_alloc' reference?
- * This limits the largest loadable TDX module. It is a hard limit
- * inherent in the P-SEAMLDR ABI.
+ * How many pages can a single 'struct seamldr_alloc' hold? This
+ * software limit constrains the maximum loadable TDX module. It can
+ * be raised by bumping SEAMLDR_ALLOC_TAIL_PAGES.
  */
 static int seamldr_module_pages_limit(void)
 {
-	return SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE;
+	int root_capacity	 =3D SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE;
+	int single_tail_capacity =3D SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE;
+	int nr_tails		 =3D SEAMLDR_ALLOC_TAIL_PAGES;
+	int total_tail_capacity  =3D single_tail_capacity * nr_tails;
+
+	return root_capacity + total_tail_capacity;
 }
=20
 /*
