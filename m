Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656809;
	b=CaSwFdfAvk4yqiM+BaM1IBQHLcXVFxSQxpCDYKXn/dACWzd1Z/P9Cobxjh9HnSeKmvsu
	 5wuWLVJhDia0fxhWdvMV/hS1ZC9PSgaVZzzZKJ6h2YHnmryEcHk3iHm7Op23Z7K7IESs4
	 dhJFBytf1yMevmrCfnl/EVUDx6Ore+Yl3azQlaR43W1GyWUVoHGGroRNVhx5FpYWManZ7
	 Q3R977A1hCRbyxi0gHoLVh3p7m9/2ijHa1DQ9fgc4Ih0wrkobW/iK0VQ3yhMUgLHtDA6Z
	 ZES5moJVrW6h7jBlzOi/itco+nN5CYzPNNuiMIsdoVN/7VEPTZZfqVYSerk4R5UYBMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f/a0GvPFpNxLtOqAz3NIZlOQZtokHDo590QSGEB9UPc=;
	b=mHibAGVT8ZgdkuPaqwDvhLwU3WVSMsCNQIDy9SvaLZF6q464/F9YDgmviPRkKhbgMQL2
	 OakzIslv4gxyMM0nEex1DDcjoIKAskaI+l8z9SZDhKbFdM5SwT2ZOu4jzTO8noMMWwzco
	 lHOEc/FkR9h1WaQY9lVXDn4Eoxi8sLiWo+PSrJafApi9cG/GmQEg9J/Dn9RSv5vjrYvoL
	 A7+Tqta8LPc+2YUNABm/CF35iz0Rbt4Yw3RSbkwjN52jgVM0QxirPln3mLlqf5tmUP3tg
	 3KrParKjfNJNDietPoR81jD6OMdi8/2K9G58Qmd4ppZ09tB60KaVs0BMWB5STXB0S+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxFhe4n5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843EE606A688;
	Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxFhe4n5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770E51F000E4;
	Wed, 30 Dec 2026 18:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656809;
	bh=f/a0GvPFpNxLtOqAz3NIZlOQZtokHDo590QSGEB9UPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxFhe4n5ZxREaiEkw0TgPbXZi/mXj3FuqMXxdOQr3KHBKoTzXfrDg7klM559pIzr7
	 UBAzOjYpdJ5boWhJPGbJtiZcheewpku8lY/vd4USeiNxQJRUGxBzBuHr342rts67XG
	 sRRjaeUDZN/2+AckfpK9Ok7++YQcIFcd5s6X/7zfPxnA1cWrRZpR215tNhKJuZ7SZ/
	 rlDu2h9y+NeU1TSCphtowayu46NiWiL7KRTQK+eIDtJB2eDeLhJOgRGFZY1qdez2Hi
	 v7AU4MOHUOTA/m+cWsQK64DEe6JSQhPSZpZamFVIr50Jg435BRJRA0K74xibDwP9/O
	 ZYNMvbiL1qsUA==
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
Subject: [PATCH v2 1/3] kho: read 64-bit subtree properties with get_unaligned()
Date: Wed, 30 Dec 2026 13:53:23 -0500
Message-ID: <20261230185325.3308678-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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
