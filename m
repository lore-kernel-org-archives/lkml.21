Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798860425;
	b=NFqGH8hMY2sDW6fTXd1quYy+NM+A7EVR3IzOBm+QVP6lRUXtvWBxsFvEbxgkE90ML5Tg
	 7AzAvk5PeE9hD7iwVmwVEjLtrNx5MxrwgfPJVpvlirTERSyBSAKq8Kmlo4RcEmECm3xJa
	 uRoUOkGS9ne3CpgH9SUYlyveq/ZC8aJUJO5BDldq0vgTHpmyqr1iMFp4tlf38KWCNo63e
	 Am4IUbJsUTKMdAyGVrsSXXbLjNJ0iFB5Jg1bmGTeX3I766LhE9oCsMwGNbOCcDZIOM2HJ
	 OKMkoCA+aAxmgSUQj0EStCtmt/oshjnFK7TN66A4kgdTpvoTkPGQijWhw5DjqHc1DjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798860425;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=lzlWn8u3HR24/wnPwjhWAxCFwMOj2m/OA3/SfcNaxBY=;
	b=lDi4pWDhDi3+/29M24jW1M5qcWswkyYM7QyPN4Vb3utRQB4757uFXpM7sJxWqgvETYPa
	 JSLVmGmchFQNWaNf0vkqZ3jGoA6oLRz5vGPeSJmfxWcVSQGBgx2vbvyGwJViWK++AG8nR
	 YpfcqtbHCXFG3m26mSjH7/XcaVDOelUxg3FZ20k9DVvNTa66oM21h5xTBBlWH8WhrrdRi
	 VdXZXti3W2TofH5rwVaU26p/Ht4isA3cEueInxIZPXeuasfJ+IcZhJgSbjnCHHP/YkNxC
	 KuAyAbZ6tBDvyV6pGD0NaCcKrU2p/QIxCzOAzp0dLlAQYCpnMRdOhrxs6Y1RMJKy/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=e1ZqrQ9M;
	arc=none smtp.remote-ip=136.175.108.71
Received: from mail-108-mta71.mxroute.com (mail-108-mta71.mxroute.com [136.175.108.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88899606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88899606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=e1ZqrQ9M
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta71.mxroute.com (ZoneMTA) with ESMTPSA id 1a2d46f9e2a000b42b.008
 for <linux-kernel@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 02 Jan 2027 03:26:54 +0000
X-Zone-Loop: 11048fadcdb5dc05ad973e43db4f9da766ceaf601332
Received: by filter007.mxroute.com (Postfix) id 4k1R1N3FrwzWZcJ;
	Sat, 02 Jan 2027 03:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:Date:Subject:Cc:To:From:Sender:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References;
	bh=lzlWn8u3HR24/wnPwjhWAxCFwMOj2m/OA3/SfcNaxBY=; b=e1ZqrQ9M3EzTvH/yATF7Lf0sjw
	RbQM1iSSZwtS7bWAzZ04mu6tbd+5fbvMBRWU1mC5BuF3fcwR/xx6VqrwYMLKoUL7z3re4HWeZxA5U
	2E32czGSDaktLu667/HaWhHvJfLQ1X0OX9kHzYW3BFYL8ilT3AJ5VcPaZNF0eWXV7HnP0lV3H8AHA
	xffIY7boxW0z2KB1qzBFNlDfdelocCJhQzIgMTlBoxWP6YuRil6/DYftrqoBJN7gO6ULgZBRd9q7Y
	DVXHKGxmLCpDZROindkE94zuRx/2nBLMjjEJPNBFmVpsbItNDNNOpUdGW3NVScWLt9BtHfPopq02q
	FJosw/tQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xjplW-000000031mo-2xAC;
	Sat, 02 Jan 2027 04:26:47 +0100
From: Dra <oss@bydra.dev>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Oreoluwa Babatunde <quic_obabatun@quicinc.com>,
	Wandun Chen <chenwandun1@gmail.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] of: reserved_mem: Reserve /memreserve/ entries before allocating memory
Date: Sat,  2 Jan 2027 14:26:34 +1100
Message-ID: <20270102032634.92576-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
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
X-Authenticated-Id: oss@bydra.dev

fdt_scan_reserved_mem() allocates memory for dynamically placed regions
and for the reserved_mem array, but the /memreserve/ entries of the FDT
header are only reserved after it returns. Until then memblock can hand
out the memory they are meant to protect:

- Since commit 8a6e02d0c00e ("of: reserved_mem: Restructure how the
  reserved memory regions are processed") a dynamically placed region can
  end up on top of an entry.

- Since commit aa05faf81583 ("of: reserved_mem: allocate and map the
  reserved_mem array early") the array can, too. It is taken from the
  lowest free memory. If an entry covers that, the kernel overwrites
  memory protected by the entry while it fills the array.

Nothing is reported, as memblock_reserve() accepts the overlap.

Reserve the entries before the first allocation, but still after the
statically placed regions: memory that is already reserved can no longer
be marked no-map, which is why the entries are scanned last since
commit b41328187629 ("of: fdt: Scan /memreserve/ last").

If the init function of a statically placed region fails, the region is
freed, together with any entry that it overlaps. Released kernels lose
such an entry, because they run the init functions long after the
entries are reserved. Since the second commit above, mainline runs them
before that, so the entry survives. To keep that, reserve the entries
again right after the region is freed, before anything else is allocated.

The call at the end of early_init_fdt_scan_reserved_mem() stays for
device trees without a usable /reserved-memory node.

The same kind of problem was fixed for the elfcorehdr by
commit 3e8ade58b71b ("arm64: kdump: Fix elfcorehdr overlap caused by
reserved memory processing reorder").

Tested in QEMU on arm64, arm (with and without LPAE), riscv64 and MIPS
Malta. The device trees put an entry where a dynamically placed region or
the array would go, on top of no-map regions, and on top of static
regions whose init function fails.

The problem was found, and the patch, its description and the tests were
written, with an AI coding assistant (Claude Code).

Fixes: 8a6e02d0c00e ("of: reserved_mem: Restructure how the reserved memory regions are processed")
Fixes: aa05faf81583 ("of: reserved_mem: allocate and map the reserved_mem array early")
Signed-off-by: Dra <oss@bydra.dev>
---
Found by reading the code. Nothing was tested on hardware, and I know of
no board that fails.

From the source only, not run: fvp-base-revc.dts and rtsm_ve-aemv8a.dts
have an entry for the first 64 KiB of RAM and a /reserved-memory node.
With aa05faf81583 the array should be placed on top of that entry when
the model is booted without UEFI. The EFI stub removes the entries.

Not addressed here: a statically placed region whose init function fails
still frees every other reservation that overlaps it, for example the
elfcorehdr. Mainline does that today. This patch only restores the
/memreserve/ entries.

One intended change in behaviour: a dynamically placed region that would
only fit on top of an entry now fails to allocate, as it did before
8a6e02d0c00e.

Related work in the same file that does not cover this case:
- "reject static mapped regions overlapping existing reservations", v3
  https://lore.kernel.org/all/20260920092852.614973-6-chenwandun1@gmail.com/
- keep the reservation when node_init returns -EBUSY
  https://lore.kernel.org/all/20261103162429.2053989-3-radhey.shyam.pandey@amd.com/
  A new version of it may change the branch that the last hunk touches.
  I will rebase if it goes in first.
- an automated review of 18 August 2026 already named /memreserve/
  entries under a failed region
  https://lore.kernel.org/all/20260818094117.8D2471F000E9@smtp.kernel.org/

Stable: aa05faf81583 is not in a release yet, so its half needs no
backport if this lands before 7.5. The dynamic region case is also in
6.12.y (since the backport 9a0fe62f93ed), 6.18.y, 7.3.y and 7.4. This
patch does not apply there. I left out Cc: stable because no affected
board is known. I can prepare backports if you want them.

Based on mainline 4282ca8931bb.

 drivers/of/fdt.c             | 36 +++++++++++++++++++++++-------------
 drivers/of/of_private.h      |  1 +
 drivers/of/of_reserved_mem.c | 14 ++++++++++++--
 3 files changed, 36 insertions(+), 15 deletions(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index a58efdc..ad61d45 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -485,26 +485,17 @@ static void __init fdt_reserve_elfcorehdr(void)
 		elfcorehdr_size >> 10, elfcorehdr_addr);
 }
 
-/**
- * early_init_fdt_scan_reserved_mem() - create reserved memory regions
+/*
+ * fdt_reserve_memreserve() - reserve the /memreserve/ entries of the FDT header
  *
- * This function grabs memory from early allocator for device exclusive use
- * defined in device tree structures. It should be called by arch specific code
- * once the early allocator (i.e. memblock) has been fully activated.
+ * Reserving an entry again is harmless.
  */
-void __init early_init_fdt_scan_reserved_mem(void)
+void __init fdt_reserve_memreserve(void)
 {
 	int n;
 	int res;
 	u64 base, size;
 
-	if (!initial_boot_params)
-		return;
-
-	fdt_reserve_elfcorehdr();
-	fdt_scan_reserved_mem();
-
-	/* Process header /memreserve/ fields */
 	for (n = 0; ; n++) {
 		res = fdt_get_mem_rsv(initial_boot_params, n, &base, &size);
 		if (res) {
@@ -517,6 +508,25 @@ void __init early_init_fdt_scan_reserved_mem(void)
 	}
 }
 
+/**
+ * early_init_fdt_scan_reserved_mem() - create reserved memory regions
+ *
+ * This function grabs memory from early allocator for device exclusive use
+ * defined in device tree structures. It should be called by arch specific code
+ * once the early allocator (i.e. memblock) has been fully activated.
+ */
+void __init early_init_fdt_scan_reserved_mem(void)
+{
+	if (!initial_boot_params)
+		return;
+
+	fdt_reserve_elfcorehdr();
+	fdt_scan_reserved_mem();
+
+	/* fdt_scan_reserved_mem() may return before it gets to the entries */
+	fdt_reserve_memreserve();
+}
+
 /**
  * early_init_fdt_reserve_self() - reserve the memory used by the FDT blob
  */
diff --git a/drivers/of/of_private.h b/drivers/of/of_private.h
index 895f868..5aa1533 100644
--- a/drivers/of/of_private.h
+++ b/drivers/of/of_private.h
@@ -185,6 +185,7 @@ static inline struct device_node *__of_get_dma_parent(const struct device_node *
 #endif
 
 int fdt_scan_reserved_mem(void);
+void fdt_reserve_memreserve(void);
 
 bool of_fdt_device_is_available(const void *blob, unsigned long node);
 
diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
index a5cd8c2..b6fe1d5 100644
--- a/drivers/of/of_reserved_mem.c
+++ b/drivers/of/of_reserved_mem.c
@@ -430,6 +430,13 @@ int __init fdt_scan_reserved_mem(void)
 	if (!cnt)
 		return 0;
 
+	/*
+	 * Reserve the /memreserve/ entries before anything is allocated, but
+	 * after the static regions: a region that is already reserved cannot
+	 * be marked no-map anymore.
+	 */
+	fdt_reserve_memreserve();
+
 	array_bytes = array_size(cnt, sizeof(*array));
 	/*
 	 * Allocate bottom-up, as some architectures (e.g. Xtensa, C-SKY,
@@ -590,10 +597,13 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
 		pr_info("node %s compatible matching fail\n", rmem->name);
 		rmem->name = NULL;
 
-		if (nomap)
+		if (nomap) {
 			memblock_clear_nomap(rmem->base, rmem->size);
-		else
+		} else {
 			memblock_phys_free(rmem->base, rmem->size);
+			/* Keep /memreserve/ entries that overlap the region */
+			fdt_reserve_memreserve();
+		}
 		return;
 	} else {
 		phys_addr_t end = rmem->base + rmem->size - 1;
