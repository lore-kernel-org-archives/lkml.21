Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026159;
	b=QmT4ylU/u/EcrAIrvDN0FVTVtht/qVKRw5Pgpf18XmXL/GjUCm2SMlPjPMt5JV/1xv45
	 +H8LUosp2uni+g/0PL+lLqmGp7PXRcStX6c2mN2NiZd2Drin4Xor24x8qBtg2IM3Ay/bj
	 Atj7GjmAS+nf45NReSlHzztGh3tlTeQf2gZA8k7P7DGWt+8C+9f3YOC5/sPNnbp0tdiih
	 vLRuQPXXPd0Hx40cPKSefp3XqnTyv1ezPp3CtZquLNGClGdXR4oE63TfhAa+BN9nKDVVh
	 4417BxPYiMEfNkeR3dKxsXyCrBnStxfRf1awd9fySHsrQ2oLTudvz7F4OmmgYwWtMLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026159;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Q7TAyaAr3/dlMkiDPUBe/4eOkTLvQMHWuDb3cZCbo4=;
	b=XdFFJjDkYq6RFlR/MiOBByIUYtI2d/YNwo2I7oqVvYtjRUUba44gXxZOBa40XVGuPKyS
	 3FaH45JsU52xXkhl4btEaPa+HEU9zL5hyV7EEFpxPm3tTlwtz2c7BOBh3OUWgo2iYkb2k
	 44w1xh0Hr9VN6OSR04IwWUQOwcvyqSMyCwa/Ns1wONsDsxA1AeTWxa8QS9xhY8R82cjSM
	 6CtjbcYz2mfllWtLWfXiyexqNck6wlUglDeku/J/3YJBV9/4QR4wv3PwYOG28txdtso8J
	 p9fERo2HyAPbcjAaanHd9mauFkLj2LCA2WcFBu6ufSog0Wpen9lTXiGPTn9ZzW8dQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i9XL0O4F;
	arc=none smtp.remote-ip=95.215.58.36
Received: from mta1.migadu.com (out-36.mta1.migadu.com [95.215.58.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C743D606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C743D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i9XL0O4F
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3jqbQqxQK1lzq2M44KmXAvoUVBNaC6jl4FMYD7MS224=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796026156; v=1; x=1796630956;
 b=i9XL0O4FUh3DK9Vay4MwlGx0phm5xmQkQU/Uk1N3du+xSLB1exhtQkaLojoWQ21Ng0cBDNam
 GztdS4iOV2Z13NV24gzgSX8t4GBNgq3MnPzoxiPP4w6V4iegsaPvCDIHldztTHoFcUhVf+VDBaH
 FQSPlLUE5GSAivR3BxCv7aZ4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9c0ffe5826bc53b9;
	Mon, 30 Nov 2026 08:09:16 +0000
X-Mizu-Trace-ID: 9c0ffe5826bc53b9
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/5] irqchip/gic-v3-its: Zero ITTs reused from the ITT pool
Date: Mon, 30 Nov 2026 08:08:55 +0000
Message-ID: <20261130080856.636755-5-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130080856.636755-1-fuad.tabba@linux.dev>
References: <20261130080856.636755-1-fuad.tabba@linux.dev>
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

Commit b08e2f42e86b5 ("irqchip/gic-v3-its: Share ITS tables with a
non-trusted hypervisor") moved sub-page ITTs from kzalloc_node() to a
genpool. An ITT freed back to the pool goes to the next device as the
previous one left it. MAPD is then UNPREDICTABLE: "When V == 1, the
specified ITT does not contain all zeros" (IHI 0069H.b, 5.3.10).

Zero every ITT that comes from the pool. The ITS then no longer needs
the pages added to the pool zeroed, so drop __GFP_ZERO from their
allocation.

Fixes: b08e2f42e86b5 ("irqchip/gic-v3-its: Share ITS tables with a non-trusted hypervisor")
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 drivers/irqchip/irq-gic-v3-its.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 5756ffe4ec13e..6eb2dbec5f0ed 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -270,10 +270,12 @@ static void *itt_alloc_pool(int node, int size)
 
 	do {
 		addr = gen_pool_alloc(itt_pool, size);
-		if (addr)
+		if (addr) {
+			memset((void *)addr, 0, size);
 			break;
+		}
 
-		page = its_alloc_pages_node(node, GFP_KERNEL | __GFP_ZERO, 0);
+		page = its_alloc_pages_node(node, GFP_KERNEL, 0);
 		if (!page)
 			break;
 
-- 
2.47.3

