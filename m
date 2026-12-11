Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002761;
	b=lrPTNgeABrAXPODJUj6wLfbGFrZ4+WZVENMz95QHHoBnrfjQT3nUEniZP2Q94s0aJhMn
	 BRSv/SHJkQ4JXFlv25hdwq5bx71JTRX6e2DrIoPySzhLpXJ/UqVRkUyF4ET/BlBesgamY
	 SwruPb3DZEATnbCuQXYpdzeVCWXpd2CVL2iYvoR1xYVdCQaPSR6peO+eLpDoB8RIrHjlz
	 tg3sUWH57YC3xImttbC4cvwOD6ukdJnzSSaJy4gqEj+O9+jRfV5W3OLN/zluquZBrUI80
	 M2OinofyzTQ84WlHk1LMTR1eF6WDoRI/MhJgX58JiLc9CoRJH2JzpKdVNTP0K84lJpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002761;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=HcBtbgWpjantgw5R9rUjdaHDZmzGrYc86lAZgCET0kc=;
	b=qOJiFDkXtUXRGri6gn0ZJidKp8b0GaJtIuomL8N9EPwNSSl/OqFZmOGrFm4zCYqtZd5d
	 h9RpRJT1Qi24HO8mJuL6kiTjQ1GuqDkA0c+D2MzNIAs4MUgT/rtDe2spCp2lsQK4XfgDz
	 mTmde+LfypZjvIC4oIsU5ZC653BAdR2kXkWdNyEh7eU/kyZCrFnjzMETDMjnSYv0K/z+w
	 3edS/O8x7AvDKLUm7+mkMF8QDU3jRfANVtBqftexvlDYzMejVzarsTuxgdAXAOLplalmf
	 IZPuHZ0kynmZDmoML8SHrtFoLr6iOWR1Qvq0dIYkq+R8be+N3QgwagogUKosrMS10/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MZnNx9ec;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PKunQSwO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77402606A338;
	Fri, 11 Dec 2026 15:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77402606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MZnNx9ec;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PKunQSwO
Date: Fri, 11 Dec 2026 15:25:58 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002758;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HcBtbgWpjantgw5R9rUjdaHDZmzGrYc86lAZgCET0kc=;
	b=MZnNx9ecLJGgPfoK+UrR+h2yj+soetUcuR/E2dKUOHJH8Mdo48ZKMhttpmBvELUW8dqgQf
	jrvXT3MkL5sEegbRCGRlasPtkeKOWciGYrAQfebh0o/ZneDPm4UrHe5be+ZvBdCxDW+4oa
	z6nt1zTnVVqSvahUxPAVpBFZ7Wzbunnx73Loou4Nt2Kjs7P0GKK9z65RjGizvZznyjU8Ro
	K5KjMBVU9OD0tNFzpeKg+/H10cyNvkgPCl4l11Pv0+PhMnwQ/iG1gJOi6omvvE6rJGrLcH
	tM8oM8q5yACj7e4j6F6/R3jEqnzuHB4AFF33gpHARz8H7NuhVUyy/uasVvoz/g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002758;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HcBtbgWpjantgw5R9rUjdaHDZmzGrYc86lAZgCET0kc=;
	b=PKunQSwOm1snWXhqPMvvxC6Cs6rII6WB5zyS1yOEnmxIAHMB8M91SkrBiNtvc+iWJtUJ7j
	6IJN8D5gfM98jPBg==
From: "tip-bot2 for Chao Gao" <tip-bot2@linutronix.de>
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
Message-ID: <179700275807.3159326.9304831310898349157.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     f80a0ae14bea3ceeaa670333154f57004a9b4873
Gitweb:        https://git.kernel.org/tip/f80a0ae14bea3ceeaa670333154f57004a9=
b4873
Author:        Chao Gao <chao.gao@intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:48 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:07 -08:00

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
