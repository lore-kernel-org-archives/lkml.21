Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925146;
	b=t9iPkowA69sNW4yHxfveFwdXK5qx8HWtoQHKFQIhhwdFWDuCd7s03r+BFJhQdN55YlyO
	 X6ChZIwnA50FKXnW9K65FBGdvDuSbLfNSrcJ0i3M7Qt4srzgwi17gn4+Dylt+VkPf3S7q
	 RqzNjQWZoZCTt51nMOys5jRePrpEWQn8dJ8XARvT4l0BJfmLxgb5DQ+cINz9bwrQ9GNSA
	 HrCUmqGHJ8v4HmQwiJ5XcYX7foTDhJI49mRqChH48r24U3nVNW9vgcZIBa/DX9h3V4IxO
	 DkaB25gQLBrlrBT8LgJArXBqqzZTC/CxenZS1IA5GHKUP8li3+gbhqHE1vOACBHIEkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
	b=lBTsUKRo7zy4IkUyb9/hVUVuKN8izNcxiOKitwzntk9QUz3zpxV1cmOjscLnRAMq2AUE
	 /xWVwDCuo6RkPOCsHFPsh/RjmJjn0p2zZCplbljSjTTUdFXOn7Q9PF+YNr1pgrI5s1TBK
	 F8ITfUAurqRw1I2Kq1rh4mpikGA8pwGA4xGWnXDEupvgxBs/XIUdQ8EKC5qJe8R8S+91T
	 c1n2nWxBhfWEfcRVHtJi38y1O2Qk+lhaNcatVUqsSijE9gAFb/VIRUhbp1f1kwtmuHiGI
	 FQiSEWK/GY+srC0eJVEosYfCfqQlPDMYulnLgIGQautDdooSu0Pzg3xQltgX4xSzOfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dzABCGPU;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4455C606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4455C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dzABCGPU
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so27592f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925144; x=1797529944; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
        b=dzABCGPUfBKW/YOjjygdOOiNYjPxxP/GCHemCHL1/o9LwbI53E/qWqYMNcNCoOJMz2
         FiCFI5J6xIinbaZHyaiCYMoTigOILnZ2CIdJ5ZKx9RDsZH8Yu5BlxLb0+v/mvC9HtHtC
         30oUatTpDNhr2jWWzyj6npBmauo/Puvlpc++SawjsR2D7ey/X7zrYG7Gl0zdUWK/RIPa
         CkXpC5y/KfAnbnyM3zOCEhhfqWo7RdRnRz0HjjTil7XQt0WgPihCwJQriwsModzCyo3c
         F4qrWiGBxqiYjcIUGyuOMafQ98Rr/YG/nrK71u2tUQ5eLLpKFhH+iPrSANghEUL/Q1aq
         8Q+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925144; x=1797529944;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
        b=pfWWbU2ceZKdCFCPTntQyf5kjWekMnShXNKonwuBwhseAs2Yb0exm3BIPvz83r7Z3h
         d8RcIa2eJL0R+qxXMYva8U9yd+a/5Cw4emgKqa1zysixn1hbsBAk66Xx4VP1CUKJ64ao
         3LGmEUYw75PcN5xqAfLrLFyE83uG6zEKml4sgWPGyGvp+ZaIehVxNVcxh4YP0wTcdqTC
         dLBhllaOOPU+FmBt0rMyLfz0dmExEx/gSu3Lx05GjTZD42DnicGsP408VYgCZqop2A8v
         TWkElVcwc/NrgoatUuxiyQwlXj3zY3opNRATRzkUWBsNeTMPilkavGxbxKGqhS55tg5P
         888A==
X-Forwarded-Encrypted: i=1; AL+hErGqswop4Rhiz8h+Ss+832m9IFZXqBrkFKbaFm1gFz8v7Zegs3zqMQJoyzP5IaZQh6oje8kpiFs78cf6HfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG71Xav12OnhAlVzWVe5bTXmkad5gZzJqktoh2hh+58NVGyQWSf
	e1Wicnlvner8QEI6GCXp6uLwJiZvBBEpK7Vt/6/Vcx3lg2rkwcpHehYKMC+hDJjNXOaAqRZe5r3
	EA8i0gS14r20NjUHoZgQScA==
X-Received: from wrmo17.prod.google.com ([2002:adf:e811:0:b0:4b7:c1c5:a935])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:420d:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e048b6f5a1mr11716089f8f.12.1796925144381;
 Thu, 10 Dec 2026 09:52:24 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:01 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-2-vdonnefort@google.com>
Subject: [PATCH v4 1/9] memblock: Introduce MEMBLOCK_PTEMAP
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Keeping PTE-level mappings is interesting for arm64 as it allows
mapping/unmapping pages from the kernel direct map without the risk of
splitting blocks which, under the break-before-make rule, may trigger
page-faults the kernel can't handle.

However, mapping the entire direct map at PTE-level is costly. So
instead, create a new memblock flag MEMBLOCK_PTEMAP to selectively apply
a PTE-level mapping.

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 include/linux/memblock.h |  9 +++++++++
 mm/memblock.c            | 39 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..67ef20a1c5e2 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -52,6 +52,7 @@ extern unsigned long long max_possible_pfn;
  * know is good to use. It is the only memory that allocations may happen from
  * in this phase.
  * @MEMBLOCK_RSRV_HUGETLB: memory is reserved for hugetlb pages
+ * @MEMBLOCK_PTEMAP: memory region to be mapped using PTE-level mapping
  */
 enum memblock_flags {
 	MEMBLOCK_NONE		= 0x0,	/* No special request */
@@ -63,6 +64,7 @@ enum memblock_flags {
 	MEMBLOCK_RSRV_KERN	= 0x20,	/* memory reserved for kernel use */
 	MEMBLOCK_KHO_NOPRSRV	= 0x40,	/* memory with no KHO preservations */
 	MEMBLOCK_RSRV_HUGETLB	= 0x80, /* memory reserved for hugetlb pages */
+	MEMBLOCK_PTEMAP		= 0x100,/* PTE-level mapping */
 };
 
 /**
@@ -160,6 +162,8 @@ int memblock_reserved_mark_noinit(phys_addr_t base, phys_addr_t size);
 int memblock_reserved_mark_kern(phys_addr_t base, phys_addr_t size);
 int memblock_mark_kho_noprsrv(phys_addr_t base, phys_addr_t size);
 int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size);
+int memblock_mark_ptemap(phys_addr_t base, phys_addr_t size);
+int memblock_clear_ptemap(phys_addr_t base, phys_addr_t size);
 
 void memblock_free(void *ptr, size_t size);
 
@@ -305,6 +309,11 @@ static inline bool memblock_is_kho_noprsrv(struct memblock_region *m)
 	return m->flags & MEMBLOCK_KHO_NOPRSRV;
 }
 
+static inline bool memblock_is_ptemap(struct memblock_region *m)
+{
+	return m->flags & MEMBLOCK_PTEMAP;
+}
+
 int memblock_search_pfn_nid(unsigned long pfn, unsigned long *start_pfn,
 			    unsigned long  *end_pfn);
 void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..b8b6e762917a 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1068,10 +1068,15 @@ static int __init_memblock memblock_setclr_flag(struct memblock_type *type,
 	for (i = start_rgn; i < end_rgn; i++) {
 		struct memblock_region *r = &type->regions[i];
 
-		if (set)
+		if (set) {
+			enum memblock_flags map_flags =
+				MEMBLOCK_NOMAP | MEMBLOCK_PTEMAP;
+
 			r->flags |= flag;
-		else
+			WARN_ON_ONCE((r->flags & map_flags) == map_flags);
+		} else {
 			r->flags &= ~flag;
+		}
 	}
 
 	memblock_merge_regions(type, start_rgn, end_rgn);
@@ -1221,6 +1226,35 @@ __init int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size)
 				    MEMBLOCK_KHO_NOPRSRV);
 }
 
+/**
+ * memblock_mark_ptemap - Mark a memory region with flag MEMBLOCK_PTEMAP.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * If supported by the architecture, such region is mapped using PTE-level
+ * mappings in the kernel direct map.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_mark_ptemap(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 1,
+				    MEMBLOCK_PTEMAP);
+}
+
+/**
+ * memblock_clear_ptemap - Clear flag MEMBLOCK_PTEMAP for a specified region.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_clear_ptemap(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 0,
+				    MEMBLOCK_PTEMAP);
+}
+
 static bool should_skip_region(struct memblock_type *type,
 			       struct memblock_region *m,
 			       int nid, int flags)
@@ -2854,6 +2888,7 @@ static const char * const flagname[] = {
 	[ilog2(MEMBLOCK_RSRV_KERN)] = "RSV_KERN",
 	[ilog2(MEMBLOCK_KHO_NOPRSRV)] = "KHO_NOPRSRV",
 	[ilog2(MEMBLOCK_RSRV_HUGETLB)] = "RSV_HUGETLB",
+	[ilog2(MEMBLOCK_PTEMAP)] = "PTEMAP",
 };
 
 static int memblock_debug_show(struct seq_file *m, void *private)
-- 
2.56.1.987.g2ec0ab4260-goog

