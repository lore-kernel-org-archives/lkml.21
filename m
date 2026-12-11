Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002759;
	b=OEHZlAv1U68JJj5quhABcCosZSUZvWfKqek1K9Gpjb2e/LesQil4Dz1BWXVMvxQ+HB9s
	 DsHwhttnMIxoygfF0wOVXm81KGbIsJZ89mBoD901gRtLbLlFvDapIJMQqXmKCoAHeYQwz
	 Ot5yQLKt5qS/xZ9rpCF4MhLl7+RAcC9AEwxkVrfAnXaLqqLYBSqqhwvVJzdmH7tO/0qNn
	 2uwzfyVX7mfp8x9ID3wtDYIsHldPMH84wy7+BY7854I8uKXS/n6coyvAdEndKAz1kSUSl
	 xCZZO+OPBd8K5SZqBNWf48X40uEKsaudF7ustTvPkZ9uBXxlPYsBC9KORCSJQOsM7GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002759;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=dSy/CSk7LpB/faMeUq3aIt6ZfEwnjnNgCmCTvkSiNYY=;
	b=ogYvx5yAfYtu4C3d0nwE8/90027iXybLmL8gOEVz1aXb9pezu9VPPs33MqA3mIZ2T2dh
	 W7uMQhbIErhP4+s1xhc+5A8EWJ9upWr2xSuX2YSxNN/XS3QZ+pYtHj79E2Nv73h8yded+
	 I/soVLCuXnoiZFl4pYy16NeRJOh2m6jZYUDYYi93WrwAfsHDbECE7UO720DHnwTykxUUf
	 1hfKaezbLm6AqKoDOowECLP91+IPvotcYkOMv4Wc1vP7otgozqybItu6PlahBOxkkNfAv
	 sdHfRyZDNUtir+KWV2PSrnEsqXW5JS5Bw22POqLqFxFIonhIPE2nW4Jf+tGTZemNzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=sjRiiv4c;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="w/6t0pUO";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763C8606A330;
	Fri, 11 Dec 2026 15:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763C8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=sjRiiv4c;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=w/6t0pUO
Date: Fri, 11 Dec 2026 15:25:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002757;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dSy/CSk7LpB/faMeUq3aIt6ZfEwnjnNgCmCTvkSiNYY=;
	b=sjRiiv4cEMZ54wCGI8B/AmIcQxp4IRfOU/ZNSIQ5SJlH3uW0xurfut/34wooslwWW6Uuxp
	Blg4iTBANNUGJ+omn5j9ESRzFJDxZ+1erV2p6RcYSkV/93jsuT+KiIkdKWnfkE3aarRH3c
	RB5nGgaBHFyFjZn0LAxTM1A3wPH4q6fnXPKuxsfAHSh58xOZAxqAVyaJb7MML2GFMvlAm4
	P+xRgvrXXP9NET3wDi4fq4lSwAeW5QTYx7ywdWQWCFjAFlgMQ2VxJOOb16Aj6YN+MRN3mF
	kLrVAn9uh1FthOHq6xdDR3PONZLzCQgDO4TADSwnfBgUENlpK9lhdR/Wl2xRgA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002757;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dSy/CSk7LpB/faMeUq3aIt6ZfEwnjnNgCmCTvkSiNYY=;
	b=w/6t0pUOby3V4DkoYPCB9kgBqA7/ClV1xohx0xYGOgHknNI8b4ZFKTLY9cM5kqJJPbUvf6
	qMOE/Uzm0A8fULDQ==
From: "tip-bot2 for Chao Gao" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx/seamldr: Support multiple sigstruct pages
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-10-chao.gao@intel.com>
References: <20261210135704.43196-10-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179700275678.3159326.7409095551134132450.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     155637470419b8c5f8cee1561c34c3b3bd6a0de3
Gitweb:        https://git.kernel.org/tip/155637470419b8c5f8cee1561c34c3b3bd6=
a0de3
Author:        Chao Gao <chao.gao@intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:54 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:20 -08:00

x86/tdx/seamldr: Support multiple sigstruct pages

TDX module sigstructs are limited to 4KB. Each update image carries a
sigstruct, which is handed to P-SEAMLDR in 'struct seamldr_params' along
with the module binary. The structure has room for the physical address of
only one sigstruct page.

TDX modules are moving to a post-quantum signature algorithm. Its
signatures are far larger than the ones in use today, so the sigstruct no
longer fits in 4KB.

The P-SEAMLDR ABI was extended to take up to four sigstruct pages. The
physical addresses of the three added pages go in new fields that follow
the existing one, in space that was reserved. P-SEAMLDR allows these fields
to be non-zero only if the 'version' field of the structure is set to 1.

Grow sigstruct_pages_pa_list[] to four entries to match. In anticipation of
this change, the list is already filled in a loop, so filling the new
entries needs no new code.

Use version 1 only when the sigstruct spans more than one page. Old
P-SEAMLDRs reject version 1, so this keeps today's modules working on them.
P-SEAMLDR enumerates its support for version 1 with a feature bit. Do not
query it. Userspace selects the update image and is responsible for
ensuring the module is compatible with P-SEAMLDR.

Note that in Linux kernel uABI design, reusing a field that was reserved
and had to be zero normally needs no flag or other opt-in. The P-SEAMLDR
ABI is a bit odd in bumping the version for this.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Link: https://patch.msgid.link/20261210135704.43196-10-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index 7994c1d..1d87663 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -27,7 +27,7 @@
 #define SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE	495
 #define SEAMLDR_NR_PA_ENTRIES_TAIL_PAGE	511
=20
-#define SEAMLDR_MAX_NR_SIG_PAGES	1
+#define SEAMLDR_MAX_NR_SIG_PAGES	4
=20
 #define SEAMLDR_ALLOC_TAIL_PAGES	15
=20
@@ -50,7 +50,7 @@ struct seamldr_params {
 	u32	version;
 	u32	scenario;
 	u64	sigstruct_pages_pa_list[SEAMLDR_MAX_NR_SIG_PAGES];
-	u8	reserved[104];
+	u8	reserved[80];
 	u64	module_nr_pages;
 	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE];
 	u64	next_pa; /* Points to the first tail page. */
@@ -240,6 +240,12 @@ static void populate_seamldr_params(struct seamldr_alloc=
 *sl_alloc,
 	struct seamldr_params *head =3D &sl_alloc->root;
=20
 	head->version		=3D 0;
+	/*
+	 * Use version 1 only for multi-page sigstructs, to stay
+	 * compatible with old P-SEAMLDRs that lack version 1 support.
+	 */
+	if (sig_nr_pages > 1)
+		head->version	=3D 1;
 	head->scenario		=3D SEAMLDR_SCENARIO_UPDATE;
 	head->module_nr_pages	=3D mod_nr_pages;
=20
