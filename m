Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002760;
	b=rRQvhFci3zbx/6+RPptB/GLJW7DzXr4mjyV2alDplman7NOVwSvLbXs9tikOO8doL1B8
	 dLXBd6nEL4uTfpYvZgvYmjFvKVY+0wmB4W4ggCiCSW67ICgjPGElqpJLE++JDfNk80HZV
	 Qiyb/4wRyr1Xli4rjxo1xw30Hvj3xHdgrb2uEfByvQ6VrjxR186j3TpqSkiuVvzz46of/
	 o4WHXXJ8b6IbqRVAnW2LA7ezbTeNUIxwPeIb/x8dnXg76bbfICWq/snll8YL+lvH8Pc5l
	 7CMqhYqxnNPF+ukTZ0ghrnjmMoQT5tB9rg3RDXXdA2zOOQCnKn0KCY9S+gba8DVfkTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002760;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=EUOgEh7jUTW6J+zkdd0fQEXGOyWS+QPr0YDhu4TMXXw=;
	b=2rT8EKsQzyh+0ZP2IvHywozNtXrLUU2Kk8dGzyXAyeoCcOkptZFOwu9ScGm6HcAumvDo
	 3E5YukpP+NYLjK8i5oQhhpDYPbTvUSy6CbNWjw4yHctTSkCjSXWMZ1Wn6Ox/cJdEF+YAb
	 5FxgiRh/BcfdcLKHFBvPelBAuSo8vjffwLdRMpZ8egXm82pHiPWKQ/pzFXeC+H6VREhyR
	 uQPw9NbLXypszveNXAnBLUDQyx1ZQKdEkTwfztSOqXLvq+Am6q8RkZu3TYdOuqSMupBrA
	 Dq5BC00FZj5c9nZ0kWy9/qkBadxeDE2tW6tyQS3UfvY06amZfCtdW5agqjjeELuHgJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PC2akq7+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RwnvCXGu;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C3B606A33C;
	Fri, 11 Dec 2026 15:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C3B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PC2akq7+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RwnvCXGu
Date: Fri, 11 Dec 2026 15:25:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002757;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EUOgEh7jUTW6J+zkdd0fQEXGOyWS+QPr0YDhu4TMXXw=;
	b=PC2akq7+Tjp5YceRxl0ooafvVpfPqpmg3CMLS0P4Af/xeTgRxmqJXtqCxcQtYLzE5CIe8M
	if6M4ibemERdkfBEL/eGkak8LTJVJA2YbxCpJjJOQ1LBnjsnOxTobnSUOEu3RLOqovuF7d
	NSlvRMk86vXENHAbeBNKabt6ayzOFhEDxp+ZH514EtDc0zST9DnM2DjcuDPLiPdTvBua5p
	Wwtnu79+ic1J3mI36+NJMlZUIGDthkFvVNppwkOB2e+E9J8yZBRy2J2ZSodlrxPHwqM3qM
	WCYY7pY8OduiIT6bhY1T5tQkQKMJ3EZ6Hn49ghQ5QmBbGOL5Ux5JiEkHdGVWtA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002757;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EUOgEh7jUTW6J+zkdd0fQEXGOyWS+QPr0YDhu4TMXXw=;
	b=RwnvCXGuOLmS5iQURjAJQmQW/sfMyoXUttxf6dlbs/DYgnDHjJpeQhmNHD3DB1v5d09tS8
	t4Bx70ZwxkKmsbAQ==
From: "tip-bot2 for Chao Gao" <tip-bot2@linutronix.de>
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
Message-ID: <179700275718.3159326.7979295027758347059.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     553603c601c47a5ddfe6c9f6d7d518f28ef961f5
Gitweb:        https://git.kernel.org/tip/553603c601c47a5ddfe6c9f6d7d518f28ef=
961f5
Author:        Chao Gao <chao.gao@intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:52 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:14 -08:00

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
