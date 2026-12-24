Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151384;
	b=Cx/YV77TMVct8LIdCwtMLiHcU0JFhC8mlLcgnrtZjS2XJwND4HvhCUkOiHk+M+c4pIe/
	 s45+XSMgpmAKcaMQnzgwBE90nZ5Elc01CfbQOgJe6FHn0NOIHozt1YTcwo7VKSrkNIe0I
	 M6l1SEP6GFa4JDQBwJg9nm3ahWLyOQpJbFQXSx7FOPvjBJPHvVshKpCEgEvVfP27VX7Yl
	 MbGN6ek1EGZuHesb3LXCrZkYeSv7qvWWdq+kBbyedSjg6EKKmsoTeDQ3xEtmxXLG1GiYs
	 40FiQNTn47j8IWXtmeHHUu0HkYDBjDtB3DnLzWCbSTaV8+GTK6qtz6AYW5ZSN9shZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BaW2DwC9Xq3stqHDcGZyjTbvko6MVErpw4gsLkCvlso=;
	b=TtjNg83PZtcY/tZQlFvRiJN1GRr9PQRqRPK7HszEgARifemo1R+189A0AdfXryEKiMss
	 3xphvGPNBZFJBClYuRJtUJS1BD0e6XJxpd1vqXxObeVGTC1TZXuvFQ/yp81Iap8Rm3NAL
	 SpbVD1c6E9vCrtr1qYTyO/004OTseKdvYZIWNGBlmAPuCR/gHarGBJRCv3ZfxuQrTv+CR
	 aqch3hCRVAPS6XxkHutumB9Sf0z/V2Nm84RZmaGTpuVeIhX7rZWMuy2cGcH9G7/bgezcj
	 b+MzlPSRjxKTWH3vOwhG+v12280AwSMcbgm0l20MdxKwEAJRp0UjiRMuOaqSVGtCQqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORrcvFuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6464606A31A;
	Thu, 24 Dec 2026 22:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORrcvFuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF7B1F000D9;
	Thu, 24 Dec 2026 22:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151384;
	bh=BaW2DwC9Xq3stqHDcGZyjTbvko6MVErpw4gsLkCvlso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ORrcvFuzF/xK+F3oKSGnEAdSB1fTZJWY51kuPnKwZLDHqM+DWWV4XnmYJlQ6Jcb1c
	 UHAKTUDC1sTkZGpU2tVxGvUGiD2/RBTa87VzUoRWJqk/0MNxprguiuIHrqUepXObZn
	 3bQ5svz3tt9k0BaqAxlOQe7jCbHphWG9DFJdP+dXToIgsWkGmwCxlc9IWRNuR81WLa
	 OYKowEJBmewOMwLghjkl5iDlU9kxsGMyGSmesYzwuoleH+aysmwX4Y0z98bt/znSJp
	 dCHi44noIf5MsQ3A6QFAbjPN2GOigcQAT4zYqTwBHSBH2eTsDkMMprT2RM0vppmx1x
	 T9sxSjqcCbmHA==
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
Subject: [PATCH v1 3/3] of: kexec: remove stale kho properties even without kho support
Date: Thu, 24 Dec 2026 17:29:38 -0500
Message-ID: <20261224222938.811248-4-tatashin@kernel.org>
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

A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
properties in /chosen and can reuse the memory they describe. On the
next kexec it copies its boot FDT, but the code that removes those
properties is compiled out. A third kernel with kho enabled can then
try to revive state at addresses that no longer belong to the handover.

Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
new properties only when the current kernel supplies a handover.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 drivers/of/kexec.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bfd38..2c5e1edc1ed1 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
 static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
 {
 	int ret = 0;
-#ifdef CONFIG_KEXEC_HANDOVER
 	phys_addr_t fdt_mem = 0;
 	phys_addr_t fdt_len = 0;
 	phys_addr_t bootmem_arr = 0;
@@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
-	if (!image->kho.fdt || !image->kho.bootmem)
+	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)
 		return 0;
 
 	fdt_mem = image->kho.fdt;
@@ -288,7 +287,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
 				       bootmem_arr, bootmem_len);
 
-#endif /* CONFIG_KEXEC_HANDOVER */
 	return ret;
 }
 
