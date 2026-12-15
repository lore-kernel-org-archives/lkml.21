Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344395;
	b=RSqFvBHX6l8cdDUfhK9nozBKPYx4gSaRE5svECCa/Qp5NssFtsntNOIZGQAkmVBPL+4p
	 r4h6Z7/YL4BO66NBVXwRgQFtqIypeu00aRG/dl25S1U7Bgi9qARVRo9NT5EKlGzi5DeSH
	 3mpMzhhEeCk9vWw/4cYjR5CV/hNXKk8oZxlVnIZnQeTem3P3mB/aP3qAdCr1OC7IwJgzo
	 qJJBH/DzyYnb1vc2n+7wzSDviJT3TRg6aeUtrFCdmqSdgW9p5hkK1EnmQVvbB7iaHnzqR
	 AWTkFm0xVOD96KjG8KckpZ+K/dwwpt1f062w/shAM9G6U55dh7poaBiiztvimMWBPGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344395;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OeDifnI8DHf9PO25ktLVD3/sIdyRQIFkljdmNumalYw=;
	b=toYO+FOIiKRkrzBt6ZnQ7czFZeZ1+XKSot35EYwMCDd3bX0Skfk/w3YnGmcE/Rnh7/vS
	 H8gklE33bpvrpdZSF4jlyi3E+pA6MaX/3tB5vYCPPflCDOPPzQ3TVZw5w1efYD00vu+0D
	 wKxvHxXWN4FHtH2u1oHJR18+IuGIMq+hKAMbWkQNF+mD5b1Hsg0bNo3BcLRb8C2wwp7eq
	 gL0QrHqQ4/HXTaEkeizH41PVMaqtkaoRG4k2fzqEwS2cfkHhaGbn/M+qezyRbcMB5VpOk
	 oEgPdJZZH1WbUvuxAPSkAT85bN/Xt2Q+jP4Ndt5r+ud113M8Xv4z4YOnHibbisNuhGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hNQBHtW1;
	arc=none smtp.remote-ip=95.215.58.4
Received: from mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544C6606A682
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544C6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hNQBHtW1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6VQ2E8IAa8bngC6WLTXxIVZ3zfhZTVRbgaFZgavFz0I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344392; v=1; x=1797949192;
 b=hNQBHtW1k2Q1X70kHbHDx0Sldag255o1iXOx9uh2O2csukWCiuOUPS0d0pYAsp8hDTSXd5RW
 CLz5DqQzCFXVdqZhMOw2pAox/ZrMRZrraxRqltJjb6D0tDKMw83aQ31JgYqF1t2i0liV4AC2exh
 XhY5ANw1EM3eyLaEpsS5wqxU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5c345f5407403312;
	Tue, 15 Dec 2026 14:19:52 +0000
X-Mizu-Trace-ID: 5c345f5407403312
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 02/19] objtool/klp: Fix ANNOTATE_DATA_SPECIAL parsing for local label references
Date: Tue, 15 Dec 2026 06:18:59 -0800
Message-ID: <20261215141916.16384-3-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215141916.16384-1-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: George Guo <guodongtai@kylinos.cn>

create_fake_symbols() takes each annotated entry's offset, and the
offset of the next annotation, from the annotation relocation's addend
alone.  That works only when the relocation points at the special
section's section symbol.  GCC/GAS on LoongArch points it at the
entry's local label instead, with a zero addend, so every entry gets
offset 0:

  - an entry followed by another annotation gets size 0 - 0 = 0, an
    empty fake symbol that is never kept;
  - the last entry in the section has no next annotation, so the
    fallback sizes it to the rest of the section, i.e. the whole
    section.

If any entry in the section belongs to a patched function,
should_keep_special_sym() keeps that whole-section symbol, and the
output module gets the entire section (e.g. the entire __bug_table,
thousands of entries and klp relocations) instead of just the patched
function's entries.

Compute both offsets as sym->offset + addend.  With a section symbol,
sym->offset is 0 and the addend carries the position; with a local
label, the addend is 0 and sym->offset carries it.

Reported-by: Joe Lawrence <joe.lawrence@redhat.com>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 8334d45f0d63..c8efe4128fd5 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1997,7 +1997,14 @@ static int create_fake_symbols(struct elf *elf)
 		if (annotype(elf, sec, reloc) != ANNOTYPE_DATA_SPECIAL)
 			continue;
 
-		offset = reloc_addend(reloc);
+		/*
+		 * The annotated location may be referenced via the section
+		 * symbol plus addend, or via a local label (GCC/GAS on
+		 * LoongArch).  For a section symbol the addend carries the
+		 * position; for a local label sym->offset does.
+		 * sym->offset + addend covers both forms.
+		 */
+		offset = reloc->sym->offset + reloc_addend(reloc);
 
 		/*
 		 * Find the start of the next entry so the fake symbol size can
@@ -2012,7 +2019,7 @@ static int create_fake_symbols(struct elf *elf)
 			    next_reloc->sym->sec != reloc->sym->sec)
 				continue;
 
-			size = reloc_addend(next_reloc) - offset;
+			size = (next_reloc->sym->offset + reloc_addend(next_reloc)) - offset;
 			last = false;
 			break;
 		}
-- 
2.53.0

