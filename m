Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151382;
	b=XmOdiA5k1G9aulAdgEQqgI9dEolpvn7Y1V+TmFwoBPoC8zTVUbOxb0tpEwAjuHox87Ef
	 D10L87M6nWtUVwboTIVRsUGci1SxhDm37z8TqoH4q4LdYsQwNSSvTmosBDBVMqsbOfDuq
	 19J3CUYig+hLmU6PVBfaLHpje3HcOzGTy0EIiPxAqhRcwPSmBd3ieiYQhYqs0yIIjF3st
	 XuEqr6BO4x1atrGrwUqFj1vxvJWal0BpA2OFf3iYNf/epjgG9x4YXXnoTNRGSTOl7fDab
	 4hpetIPL6JwL4UzgG4SZ0v305IyNMC2Tm6IVRkJkwS8jq7DbWoa3hhBmwtLbzkup/zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w/i/9A2irz54QTpH8zGLFSyYZ7qlUz4dvzCI/zMdDoI=;
	b=0uQGit4CBHuEZqetsmB46Xtb5cXvB7vwhTVJL4buJncjIya0GD1sBc1pxedoJTHdXnpc
	 3z5qVA9SWhWrjih8vTFNvzMsnFll5jUaI9NKJxFges2iOOi4pwW6ReR096BUgWh+tzTME
	 qwaUBaRBBt2qjYbzSlsjj72Ls5vNTrxngRPEg3B5ZOa3wb0Zo1lt1josQ7v5m+JYT+Qqi
	 LSqeVI8/6pYYoksbJyMTwnuI8mCp5brs9YVl72mEGCk44ks/ZKWe6IkUSlzLlHcn3NR7A
	 yAQngVRqMgiC72o6wtOiEOLCDujAwEBtESO4bjeZ9qh9L8XOrR718wNVslolXofBf+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVqko0Ye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B0E606A327;
	Thu, 24 Dec 2026 22:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVqko0Ye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B941F000D9;
	Thu, 24 Dec 2026 22:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151382;
	bh=w/i/9A2irz54QTpH8zGLFSyYZ7qlUz4dvzCI/zMdDoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CVqko0YeKUXBjykFQ1i25HgXXOPhR4793SrqH2wr/a7bY7bo09qvtTzq36kG1ro5f
	 fyAcZQPDxx+i4x1308a8tHMKY5BOhO9bRVEi3UA07haWC4ny5yR3oqTEvJtCQWSnPy
	 3n2O0cfE4YJo55sbfsRzc5WuzouWHilKPAFLj9XXG84UV/5uLkBGXcWQAN7DTetWeP
	 GXmxUJyJlShILjKsd1usTHGECV95PG8sh4VJqUrr55Ne8IukwT3yUCRHiqMxsI+GjL
	 fxgkZkl2+m0YbkVeag7Db3B4Q8NeRZKr3JgAQxWaR8tmnvbDjez72xACKcwhcgCXgz
	 iUmEZ1bMrg+6w==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v1 1/3] kho: read 64-bit subtree properties with get_unaligned()
Date: Thu, 24 Dec 2026 17:29:36 -0500
Message-ID: <20261224222938.811248-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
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

The FDT guarantees only four-byte alignment for property values. The
preserved-data and blob-size properties each have a 12-byte header
and an eight-byte value. Their values are 20 bytes apart, so one is
always misaligned for a u64 load.

A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
load in kho_retrieve_subtree(). The same access can fault on machines
that require naturally aligned loads.

Use get_unaligned() to read both properties and to compare the saved
address in kho_remove_subtree().

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/kho_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..0c7dd2e9dbb9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
 		if (!val || len != sizeof(phys_addr_t))
 			continue;
 
-		if ((phys_addr_t)*val == target_phys) {
+		if ((phys_addr_t)get_unaligned(val) == target_phys) {
 			fdt_del_node(root_fdt, off);
 			kho_debugfs_blob_remove(&kho_out.dbg, blob);
 			break;
@@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 	if (!val || len != sizeof(*val))
 		return -EINVAL;
 
-	*phys = (phys_addr_t)*val;
+	*phys = (phys_addr_t)get_unaligned(val);
 
 	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
 	if (!val || len != sizeof(*val)) {
@@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 	}
 
 	if (size)
-		*size = (size_t)*val;
+		*size = (size_t)get_unaligned(val);
 
 	return 0;
 }
