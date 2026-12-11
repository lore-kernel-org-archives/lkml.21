Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948231;
	b=KlHgp/BXf7cOCcSNt/V0U1FWRtXx5QH7z4cP0quWm64PDdyYBo0Pokp33Jp1hZH9+2Du
	 FY/XIX7N0KnmmjYKarDJvkT2xxpUj5LrJYu4kvh6mx7bwncHGcZrQgEGVAz4D7OM6ge4k
	 CPMqQ6xCPEY41OuA5h/9v12N+yG1BaIwWMlGX25tXZYt7nqfCqNMYCx3oIjD5qm0Js8Ht
	 LAtW0xnMdxlp647LaYebd0lXmJvQVw/8i3qxAlUEbixZPAuGpizfoq72p/YZ7YnsuOnwe
	 bpoKLGKGQyJ98qHxUa5Vc5C0w1vn1NLEyNx9IRTzpOaZyK/UtjmHFtme+89qKoFBtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948231;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=4+fm5Yg2KMZx5rtk2YZNWy2elEO1orNkPGrXsDRUHn8=;
	b=PEi4+9JejX76lPGKBn9LZud2Re6tZb2GeOETkAlvOVv0wecvD3noRn9uUauWI57SkOGD
	 Q8k/7dP3GblaoHjt4yVAr1h9N8hgm1JuoaVEGQaCWdFYGZqTFEWKJpG1UDGUZpavuBvSM
	 Ro9Ywm2fYZ99rH7C7/5wtHdR0zhjp8XRtL26bhHNjTauqgqJhd2GGewJHErfCzOZn7yh5
	 bl+LGkEj1A2/9C4CBujk3ru+cu3/M8i8orNlccYz0SMIGL24CA28u1t4cw1H1zKh41gxR
	 fLrhQ5uz79Ie6PJu7goMg4UI8UKECP5339zzZFaiRbpTBBlxXqCtn3KzXV8d+lrSR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=agG+YTDq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5o2BnnJ1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670FB606A69C;
	Fri, 11 Dec 2026 00:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670FB606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=agG+YTDq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5o2BnnJ1
Date: Fri, 11 Dec 2026 00:17:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4+fm5Yg2KMZx5rtk2YZNWy2elEO1orNkPGrXsDRUHn8=;
	b=agG+YTDqqT/54ONSICsCTKy7VFe0b6WyaFWrkYCA1Nwlp1zXLN6ONofvVRZgwjtL3rUUm6
	p8Kr3FY4KrLh6e3ZBjLrG0pZGu7N195NEB8AbVEQ32YsHUhy3nAjUk62B1Qj/6FVt3z6Q8
	B10fpz2//bTqcbJaT5uczpm2C780zdUn6XSJMzGo75OXK6Q/ixjLCi4yFgUxO7B+WPcq5P
	V1JvQN77QSqmv4ZXaoJJgXpTRbUtQgl6WWa8PuHCqFFplFU6Kaexk7hFMY5qlUTB+JM0ww
	qYOtdGE9cKbKunRuhnOMX2jtpbQ0IWf3QyI+484Pb/uuA7ZBO41hLz89jRm+CQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4+fm5Yg2KMZx5rtk2YZNWy2elEO1orNkPGrXsDRUHn8=;
	b=5o2BnnJ11aaYI2eylZZ5u2ZWirrWYeKJ6caDOq5zxotoNMdWpU9Bibrbti1YY6nWL6b1He
	kAYzcby9tSep8TAA==
From: "tip-bot2 for Dave Hansen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: x86/tdx] x86/tdx/seamldr: Move to new loading ABI on old P-SEAMLDR
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-4-chao.gao@intel.com>
References: <20261210135704.43196-4-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179694822636.3159326.4858743735678457086.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     3d5fe2fd6781a57c669e3c7ce32740ffa8fbbe52
Gitweb:        https://git.kernel.org/tip/3d5fe2fd6781a57c669e3c7ce32740ffa8f=
bbe52
Author:        Dave Hansen <dave.hansen@linux.intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:48 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:01:13 -08:00

x86/tdx/seamldr: Move to new loading ABI on old P-SEAMLDR

The new module loading ABI is identical to the old except for one
field in the head page. The new ABI repurposes the last
module_pages_pa_list[] entry as a link to further page lists. This
reduces the number of module pages that the "root" 'struct
seamldr_params' structure can reference by one.

Prepare for the new TDX module loading ABI by declaring that field
unused and reducing the maximum number of Linux-supported module image
pages by one. This essentially lets the new ABI be used on old
P-SEAMLDRs, with a trade-off.

The trade-off theoretically affects new kernels running on old
P-SEAMLDRs, but only at exactly 496-page TDX module images. In
summary, TDX module images of this size:

<=3D495 pages: Works everywhere, before or after
  496 pages: Breaks on old P-SEAMLDRs when this is applied
 >496 pages: Breaks on all P-SEAMLDRs. Not supported by Linux (yet).

All >=3D496-page cases will work again with new P-SEAMLDRs at the end of
this series.

It would be _possible_ to support both the old and new ABI in the same
kernel, but it would require checking a feature bit and some additional
logic for the "unused" field.

But, no 496-page TDX module image has ever been released. Not even
close. By the time they do get that big, everything will have new
P-SEAMLDRs.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-4-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index a7cfdc8..ad80ce0 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -24,7 +24,7 @@
 #define P_SEAMLDR_INFO			0x8000000000000000
 #define P_SEAMLDR_INSTALL		0x8000000000000001
=20
-#define SEAMLDR_MAX_NR_MODULE_PAGES	496
+#define SEAMLDR_MAX_NR_MODULE_PAGES	495
 #define SEAMLDR_MAX_NR_SIG_PAGES	1
=20
 /*
@@ -49,6 +49,7 @@ struct seamldr_params {
 	u8	reserved[104];
 	u64	module_nr_pages;
 	u64	module_pages_pa_list[SEAMLDR_MAX_NR_MODULE_PAGES];
+	u64	unused;
 } __packed;
=20
 static_assert(sizeof(struct seamldr_params) =3D=3D 4096);
