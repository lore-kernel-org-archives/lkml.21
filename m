Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948228;
	b=bHUOgBdbO7Rt1BJYBCz4fsWQZkgj26fmKGvMWN1LHKsM1dLeO28yHqPWJSUr6c8DEAjv
	 D+zKJf32sJe2lH6ALHXhrvmDU0HAm65TbbyXf7OZfr0QnqT/Azos6keJJ7GCqTGZ+gX7Z
	 SibNzc0lDNOqSSOjXHHzOeyQupJo6Sf3ZBiNoI3P4FqTCfpoclDIDf+BLDBOmou0DqQ8q
	 wGR/AFJsoI6unRKBobDQp2NDsXxDMIjGNVrMWkM7MqZ3R/PZrqiatGvab+Lxu5NLA0pVB
	 JWz2sd09NtFm6GwP3MgFJnVVr6JLWq8AnScJV4yRLLotscXy3rnHO67UhKj7o/9QFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948228;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=LxMpOZeJTe9c/HSycrSuTTZMJsEJ7sKPb5yQJRiqZ7k=;
	b=DKNAQLDG3VxKL5jz2IiOc9MU6qSpoqzHaa9cd9E4hi4YkQiuooWRPYlnaRsN1aXoS4aR
	 wYC6iHq8gQq0GEGfQATst0M5LSpqC9QOBSL6Z2ADqHqkRrOV0usW8k/bM25Nfklz8Eyjs
	 d3xM28xP7GIBJ+kdB2C+68hqo4IZzLPC2BIFd8T/41oO9HDo+lrs0KlsIZLeMtv0U+Yhr
	 ot9oGpb+tPxWZF/6CMrT2PBWIaFvKku9xFuDksX9EiWu1Q6DG6PDRXfzNxKBZpbccqK6z
	 Ii2irpJ+TZuaPzr3zpU/Kfg4UyTNC7GpWLXI5dZ5QXfKg1o+LYPuwxUYfluZ5aG0yVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UKFqjvfl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aYUVYUm4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D146606A31D;
	Fri, 11 Dec 2026 00:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D146606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UKFqjvfl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aYUVYUm4
Date: Fri, 11 Dec 2026 00:17:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LxMpOZeJTe9c/HSycrSuTTZMJsEJ7sKPb5yQJRiqZ7k=;
	b=UKFqjvflPFeds4tBVIazVyPdU5JfizZDvuzKOSvnVkGli/K2882mHOXRS4q04H587QVZPv
	UdO1riANR+Nl3zFgOJ3k6jzYBPJhd0HipRKWLIVLXBnE3mgiZRK0C2bAiEpE+Ht+ytm1Nb
	GIJ4FI3VL/70hK0H7chibYsJPCPT48fGP0gVKccMu/SDvWTrh4mkB6ZGTlkMud8PX5pVmz
	FBsdF4XWQ2fqdqzYYhKgHxzA5TOIlpWFC10OLvJ4YA4GKtUWnnDOZyvvuW8yX/FX/KwdRU
	lvnyDhaHoNi+H5kY4MaCL6KepHDnMoJtgZyVAF7+taNLWYohFyxO5XugSUAxJQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LxMpOZeJTe9c/HSycrSuTTZMJsEJ7sKPb5yQJRiqZ7k=;
	b=aYUVYUm4BJ6DT+vs7upIxRlKSt6Ic9WDGagCGIrpkcwHbxlQN4F1/Cr5yqTHCjw/99vq2E
	uukBBNxo8WYFD5Cw==
From: "tip-bot2 for Dave Hansen" <tip-bot2@linutronix.de>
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
Message-ID: <179694822579.3159326.15584772940537873927.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     bb9bf1b7714178aafc78ef90f5e69deae0946baa
Gitweb:        https://git.kernel.org/tip/bb9bf1b7714178aafc78ef90f5e69deae09=
46baa
Author:        Dave Hansen <dave.hansen@linux.intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:51 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:04:02 -08:00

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
