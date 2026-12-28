Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462265;
	b=DacWlQhS2ZhHngxaW9gh8MBe5pnt3hOABatQ8HNkj5ud+L/t3weqX/6rbmqa73hHEAr/
	 lZRmrR4D533d9jRcJqHftIMef+rY0NzXe7fV6jC2YioO3Q+WqedShiJFVMBYMg3nogjzL
	 e2L7/Ioh3Tqh+OneP0i3sDN8+Do2C8OOq5D4IA/oDjILGHvoGtCVM1lc5krG7IgEyBggk
	 yNfoxMgg+lIYuuyx1DKUSF/qUNoltnp+sqHI4DsBOkkJvqt0ogqqS4ijkP+1tRx/yZ1YX
	 dJwpyzAJ+zyYTkX4PnRvRIlt4B60vH8gbVb2vLGcRwkYJIL2R+fQzhIHvsHg8ljrISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462265;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kO5TI03ktABsHWRANL7CkbbQFo5GfaCutGR44/hvG4c=;
	b=hh7mYpkKuogpIF7BwT0+TTBrDcBBTvStsdaCrTdPi9A1n5xSipmCm1AqBTGQg941IzBA
	 NuKakzli+e4F3D+uY9rcABIoIOJljHccTv4aJJcl/CykKyoO4zlGYvj9HM4tY955fuqFS
	 V4RTjmYG2Gu2MgrAsAke41Ys4g5KEcUAI9CIqhIAb0AZgTyE0Vy8V8pQdlC2ByfUXZ+4f
	 Po9j696SEyhmBlnVcvQj+qns4dvJYA/JOhqabOtgxtzwkgVLsNt+yVE4eobGUL5QvoIHq
	 Z4CNDXla62uYqmHfhEjfrRkwwAyDFwC74fFGGlgOokil/Bl9oRpEaaZIqPtod+Heslg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O5HFcL9H;
	arc=none smtp.remote-ip=91.218.175.94
Received: from out-94.mta0.migadu.com (out-94.mta0.migadu.com [91.218.175.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7096606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7096606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O5HFcL9H
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xxz+QNQgeutJ3hDKkTN8fGIBIfb221o79rLujEGofMY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462263; v=1; x=1799067063;
 b=O5HFcL9Hq0+w8judXEcl6IJtoXtzQcLla2SM/ALGhrebeEuEEDYE9Z07QmDUKusVKwDMF1BJ
 MwYsBMAKUvZfX2ZnfjbE4okE3XDkX1HyyCe+jI4kMrtvk7zKmXLAkVTOjMiAVzoyvvQGHJyVpVh
 esqKuW0eCCpUVPtIv39V5HmU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7b7abb3614841f80;
	Mon, 28 Dec 2026 12:51:02 +0000
X-Mizu-Trace-ID: 7b7abb3614841f80
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org,
	puranjay@kernel.org
Cc: peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/9] objtool/klp: Handle mixed arm64 BTI offsets in PFE relocations
Date: Mon, 28 Dec 2026 04:50:35 -0800
Message-ID: <20261228125043.92863-2-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228125043.92863-1-dongtai.guo@linux.dev>
References: <20261228125043.92863-1-dongtai.guo@linux.dev>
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

On arm64 without CALL_OPS, a patchable function entry (PFE) can be at
the function symbol or four bytes past it, after BTI C.  Both layouts
can occur in the same object.

convert_pfe_reloc() assumes that the offset found by read_pfe_offset()
applies to every function.  For example, when a patch adds a caller with
BTI C and a static helper without it, subtracting four from the helper's
entry misses the function.  klp diff succeeds but silently drops the
helper's PFE relocation from the output object.

Look up the function containing the relocation target.  Only adjust the
target when the entry precedes the function, as it does with CALL_OPS.
Compute the addend relative to each function symbol to preserve the
original relocation target.

Fixes: ce2b335e152b ("objtool/klp: Add arm64 support for prefix/PFE detection")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index ba7b8da8c1d4..49442f65ae9d 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1238,6 +1238,20 @@ static int mark_changed_functions(struct elfs *e)
 	return !changed ? 1 : 0;
 }
 
+/*
+ * With arm64 CALL_OPS the PFE precedes the function by a fixed amount.
+ * Otherwise it lies inside the function, at offset 0 or after BTI C.
+ * Both offsets can occur in the same object.
+ */
+static struct symbol *find_pfe_func(struct section *sec, unsigned long target,
+				    int pfe_offset)
+{
+	if (pfe_offset < 0)
+		return find_func_by_offset(sec, target - pfe_offset);
+
+	return find_func_containing(sec, target);
+}
+
 static void mark_traceable_functions(struct elf *elf)
 {
 	struct section *sec;
@@ -1417,25 +1431,26 @@ static int convert_reloc_sym_to_secsym(struct elf *elf, struct reloc *reloc)
 }
 
 /*
- * __patchable_function_entries relocs point to the patchable entry NOPs,
- * which are at 'pfe_offset' bytes from the function symbol.
+ * On arm64 with BTI, PFE offsets can vary within an object.  Using a
+ * single offset to look up the function can silently drop a valid entry
+ * when cloning special sections.  Derive each addend from the relocation
+ * target and the corresponding function symbol.
  *
  * Some entries (e.g., removed weak functions, syscall -ENOSYS stubs) don't
  * have a corresponding function symbol.  Skip those with a return value of 1.
  */
 static int convert_pfe_reloc(struct elf *elf, struct reloc *reloc)
 {
+	unsigned long target = reloc->sym->offset + reloc_addend(reloc);
 	struct symbol *func;
 
-	func = find_func_by_offset(reloc->sym->sec,
-				   reloc->sym->offset +
-				   reloc_addend(reloc) - elf->pfe_offset);
+	func = find_pfe_func(reloc->sym->sec, target, elf->pfe_offset);
 	if (!func)
 		return 1;
 
 	reloc->sym = func;
 	set_reloc_sym(elf, reloc, func->idx);
-	set_reloc_addend(elf, reloc, elf->pfe_offset);
+	set_reloc_addend(elf, reloc, (long)(target - func->offset));
 	return 0;
 }
 
-- 
2.53.0

