Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656810;
	b=1RM87gTjmiFW4GTfOczgNRk/q4Kb5paCqvZQqo1fGNL5Byv3UFKJOIdj80xJ9HJl6wbP
	 XG3Tr/YyfGrhwiQHL2N6ywNrwZ1wegya6ZDTSBI666KYS/1L7WsO+RdAWFuiWevGup441
	 owtCbjJ3ceFNM3qhqS64xB/Mi8pMf+Ld5AmXgIh+aZ3BEmLVUvGcjNWu0E14sHNHYlsBm
	 OUa/g2wHq55HIwvlcvKJa6v7VhB/Q5+w6L2g4H/R1ExEoRAXVzl5qq2T9Dg/o+2n2dt/0
	 fagzWlHIY2y9qVnK/2k+7PI5VGETxGeGxbjNhH1pWnOw4SGBjF5UTjNJjlh8aqPTu7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=707tBqM0DpB4pe77FAtKTQFS7/M6YPQD1aDuDrU9YMc=;
	b=vlCi/LdbGCL/z6Gg9VNahDlAkqxO65fJt8cG/YmaFasLNqmophHTTnB77KHf2ftM6Ku/
	 ih5M3BcAd2PtiMohCtt9kjssfXjpbDcvTsAXNjuptHIu+9g9VN42v/tBEH/ft+sA3Aa63
	 +BQh0XkHv627su3W/pCSF2wUfpv4rqfZ7BX1x9MEF6jLO8E+MWd26y3gvZwrTH8A5Lbpw
	 a9aQjzAhgknyT4Z1lHMK7gWrv12r9Bg76mLtYUSY4iJPGzPdo20pUHhvD1nsaM13eIfgI
	 jQJedPAy+xh0/0IEFoHLLqY2P+bmrMxrproeFqtdVOXlrRE/BbydrqzOAUlEwqqarAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbpuF70z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18B8606A68F;
	Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbpuF70z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94D151F000DB;
	Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656810;
	bh=707tBqM0DpB4pe77FAtKTQFS7/M6YPQD1aDuDrU9YMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dbpuF70zcxKXyt6sN+PJ8HVA/Gt25CVgDet7y5xDHHhk78kwkBvZde6X5HZa60x7s
	 m7st4v0YlITF/7JkdcOb4noealRHx/6yyyE7+uv7EuwcJ35ZCRJOsVihsjUYWn9Hai
	 kth9FxG+h3aUZcIf4Koi1HkN3/iPA2RMcAOc+FeEpz5U7OIc9wf4i0m1ZCfXqhh9Me
	 1K2PnebU/Iow1GNt6JxQnprWZ3+8ls1A9OYNGFjwK9TwfIaWnLSki8pRctaLntxMuY
	 pHVrTiJpPL0WgMA8A29eDvgDO9x6oXXdJXA09bwKZgKYxCrMnkv3mOj4ILGMD4aPhB
	 0/cBa54Y+DlCg==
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
Subject: [PATCH v2 2/3] mm/memblock: use get_unaligned() for kho memory reservations
Date: Wed, 30 Dec 2026 13:53:24 -0500
Message-ID: <20261230185325.3308678-3-tatashin@kernel.org>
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

reserve_mem_kho_revive() reads the start and size of a reservation
through phys_addr_t pointers. The two FDT properties are only
four-byte aligned, even when the reserved memory is page aligned.

With CONFIG_UBSAN_ALIGNMENT=y, a kexec with reserve_mem=12M:4096:oops
reports a misaligned load of start. With reserve_mem=4M:4096:log the
shorter node name changes the layout and the load of size is
misaligned instead.

Read both values with get_unaligned() after checking the property
lengths. Use the local copies for validation, diagnostics and
reservation.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 mm/memblock.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/memblock.c b/mm/memblock.c
index 3e356299167c..7728cd5ad2da 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -18,6 +18,7 @@
 #include <linux/memblock.h>
 #include <linux/mutex.h>
 #include <linux/string_helpers.h>
+#include <linux/unaligned.h>
 
 #include <linux/libfdt.h>
 #include <linux/kexec_handover.h>
@@ -2708,6 +2709,7 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 {
 	int err, len_start, len_size, offset;
 	const phys_addr_t *p_start, *p_size;
+	phys_addr_t start, saved_size;
 	const void *fdt;
 
 	fdt = reserve_mem_kho_retrieve_fdt();
@@ -2734,15 +2736,17 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
-	if (*p_start & (align - 1)) {
+	start = get_unaligned(p_start);
+	saved_size = get_unaligned(p_size);
+	if (start & (align - 1)) {
 		pr_warn("KHO reserve-mem '%s' has wrong alignment (0x%lx, 0x%lx)\n",
-			name, (long)align, (long)*p_start);
+			name, (long)align, (long)start);
 		return false;
 	}
 
-	if (*p_size != size) {
+	if (saved_size != size) {
 		pr_warn("KHO reserve-mem '%s' has wrong size (0x%lx != 0x%lx)\n",
-			name, (long)*p_size, (long)size);
+			name, (long)saved_size, (long)size);
 		return false;
 	}
 
@@ -2750,14 +2754,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 	 * KHO reserves the preserved memory, but that happens later. Handover
 	 * failures can leave it unreserved.
 	 */
-	err = memblock_reserve(*p_start, size);
+	err = memblock_reserve(start, size);
 	if (err) {
 		pr_warn("KHO reserve-mem '%s' could not be reserved: %pe\n",
 			name, ERR_PTR(err));
 		return false;
 	}
 
-	reserved_mem_add(*p_start, size, name);
+	reserved_mem_add(start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
 	return true;
