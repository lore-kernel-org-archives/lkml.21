Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948229;
	b=Ptvdf7NgVtXj4p4m1Qzp6i17eVwOTyVYU3RE/3Zw96LXt2Y8lJwBkhDAufqSaCfS3bSM
	 nAlH1FsvxPN9OyE/ajLihH3DiMjRbfJtYnnrrKKkaMr64u/DJlszprdx/iMC3oWCmj9nN
	 m/wgMzPOeM/id8itj/WYBKyZYJE5Tur679KzIeTtm7Oefoux1pYCymD4fMXC2kbxH9jIC
	 8fnCsrCsDXdm+axev595a/T6ck5u5i6/47mml55YQmPzyE5/+hq80UxS7hsYSbuPsKTJM
	 G2ceTg/3Au1gxXyp2ZFKW38yy4ZBxgOMtSklBcjaV7PoB0lIFGOTqo6YiVb2M+T6ktA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948229;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QOqGoYzdEPIjmvk/81Zaxk05jxd//1mLsRjkR+X3B+8=;
	b=fdm0I9hc53131d5JpaehDicQIUglp4ojL/s5xODip2p/xLUXHh9nqem6x1aclcUsKVsG
	 yjYfk5827tI/cU++t7afps5Zazuc1vhz9OVoabgV16hqHWT3WuiJ2I0nzxmPmmbdqqsQH
	 lDQb7mAmk5A73qwakaiEXXsQhReFFDBE5KvgVhnbNQ1kHfud8eatcjXWGbdICYFYcGPLf
	 gCQzO2yQL48xMgjTgQW2vurMfdyYJntSWzIzAVBzq2jdYGfs6j9HmQ7ouEzVOcrfMb1JS
	 gjI8gub1HOBOg7Nh0sQrCHk5vep1vRLrqhwwtQZXHW9oBFY8moQ0Sv1JiFZkLiBX4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AKaWQKkC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zLVhE2JT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D19A606A327;
	Fri, 11 Dec 2026 00:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D19A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=AKaWQKkC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zLVhE2JT
Date: Fri, 11 Dec 2026 00:17:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QOqGoYzdEPIjmvk/81Zaxk05jxd//1mLsRjkR+X3B+8=;
	b=AKaWQKkCXPl/TGYuU63PJAYbUVUElmDhrXumW8dNb5pxM2vapUCPA6Lq/fQxuFFYwmtm+j
	0mq18EUJYEqa5u4qcAadD4PODFXZRUZwiWLGu4iXjIgdUYzPEpsrJtPhT4FHEbku9nMO+S
	Yfj9zHNamSXlMXlZw8238wNysXCdfru5YPecDVmKq/NkOixCS1DbLmfu95Uwmh9rKgdXXi
	yZtM20mh3JAXvBMcHTcoFdACf4axJ0gh/vzOB+hVkasrUeWr4royJhs6HRGedAtOH1XG+k
	apFHu+a5G4KAOEN0Ew7d7Qvjey/wKyGqO+NNm4sM8upHHfMjEFqi7wN24rMfRw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QOqGoYzdEPIjmvk/81Zaxk05jxd//1mLsRjkR+X3B+8=;
	b=zLVhE2JTWv5IMgNBt+n6/ysjcnIsrfXfxT0Says0pkQkrB2P9kvuoKhCuNoKBZB/DlD11i
	4MppLJLlPLxg23DQ==
From: "tip-bot2 for Dave Hansen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: x86/tdx] x86/tdx/seamldr: Add tail page population for larger modules
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-8-chao.gao@intel.com>
References: <20261210135704.43196-8-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179694822558.3159326.10533221931639754388.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     5d011e14738d11b0da23d2ea0e7f4476503282b1
Gitweb:        https://git.kernel.org/tip/5d011e14738d11b0da23d2ea0e7f4476503=
282b1
Author:        Dave Hansen <dave.hansen@linux.intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:52 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:04:29 -08:00

x86/tdx/seamldr: Add tail page population for larger modules

Currently, TDX modules are limited to 495 pages. The new tail page ABI
breaks that limit.

Create a helper function to do that. It uses the "old" 495-page space
in the head page and then falls over to the tail page space. This
arrangement will (soon) allow for ~32MB modules, up from ~2MB.

The 'next_pa' variable is a little funky. Normally for a structure
like this, one would keep around a 'prev' structure pointer and use
that to build the forward links: prev->next =3D cur. That doesn't quite
work since the head page and tail page have different types. Instead,
'next_pa' just points to the physical address pointer that needs to be
updated.

The "full" behavior is also a bit weird. populate_module_pa_list(),
does not return errors even when running out of space. It just stops.
It relies on the:

	header->module_nr_pages > seamldr_module_pages_limit()

in init_seamldr_params() to avoid truncating images.

Note that the ->tail_pages[] array is still 0-sized, so this has no
current functional effect.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-8-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 58 ++++++++++++++++++++++++++++++--
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index b7907e7..a7539f0 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -53,7 +53,7 @@ struct seamldr_params {
 	u8	reserved[104];
 	u64	module_nr_pages;
 	u64	module_pages_pa_list[SEAMLDR_NR_PA_ENTRIES_HEAD_PAGE];
-	u64	unused;
+	u64	next_pa; /* Points to the first tail page. */
 } __packed;
=20
 struct seamldr_tail_page {
@@ -180,6 +180,59 @@ static void populate_pa_list(u64 *pa_list, const u8 *vma=
lloc_addr, u32 vmalloc_l
 	}
 }
=20
+/*
+ * Write the physical addresses of all module pages to @head. Use tail
+ * pages if space in @head fills up.
+ * @head: root of P-SEAMLDR ABI, points to all module pages.
+ *	  Links to tail pages if space is required.
+ * @sl_alloc: Used to find the tail page storage.
+ * @mod: Pointer to module image in vmalloc()'d memory.
+ * @mod_nr_pages: Length of the image in pages.
+ *
+ * Caller should guarantee that @sl_alloc has enough space to hold all
+ * module pages. If this runs out of space it will silently truncate
+ * the list rooted in @head.
+ */
+static void populate_module_pa_list(struct seamldr_params *head,
+				    struct seamldr_alloc *sl_alloc,
+				    const u8 *mod, u32 mod_nr_pages)
+{
+	u32 nr_processed, nr;
+	u64 *next_pa;
+	int i;
+
+	/* Fill in the head page list: */
+	nr =3D min(mod_nr_pages, ARRAY_SIZE(head->module_pages_pa_list));
+	populate_pa_list(head->module_pages_pa_list, mod, nr);
+	nr_processed =3D nr;
+
+	/*
+	 * Point at the previous page's 'next_pa' field.
+	 * This is filled in later on if a tail page is used.
+	 */
+	next_pa =3D &head->next_pa;
+
+	/* Fill in tail pages until all module pages are processed: */
+	for (i =3D 0; i < ARRAY_SIZE(sl_alloc->tail_pages); i++) {
+		struct seamldr_tail_page *cur =3D &sl_alloc->tail_pages[i];
+		const u8 *pos =3D mod + nr_processed * PAGE_SIZE;
+
+		nr =3D min(mod_nr_pages - nr_processed,
+			 ARRAY_SIZE(cur->module_pages_pa_list));
+
+		/* All module pages have been processed. */
+		if (nr =3D=3D 0)
+			break;
+
+		/* Point the previous page's 'next_pa' to this one. */
+		*next_pa =3D __pa(cur);
+		next_pa  =3D &cur->next_pa;
+
+		populate_pa_list(cur->module_pages_pa_list, pos, nr);
+		nr_processed +=3D nr;
+	}
+}
+
 static void populate_seamldr_params(struct seamldr_alloc *sl_alloc,
 				    const u8 *sig, u32 sig_nr_pages,
 				    const u8 *mod, u32 mod_nr_pages)
@@ -191,7 +244,8 @@ static void populate_seamldr_params(struct seamldr_alloc =
*sl_alloc,
 	head->module_nr_pages	=3D mod_nr_pages;
=20
 	populate_pa_list(head->sigstruct_pages_pa_list, sig, sig_nr_pages);
-	populate_pa_list(head->module_pages_pa_list,	mod, mod_nr_pages);
+	populate_module_pa_list(head, sl_alloc,
+				mod, mod_nr_pages);
 }
=20
 /*
