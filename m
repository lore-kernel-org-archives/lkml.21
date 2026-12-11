Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966329;
	b=Nw7sVBoPvPwVJCuLhUd3GLTnq0E2cvXKYtCIlkfs4bLqy/M/OnYD5ibZqDKR9H7Y5+Vy
	 g7b8CzCWV0NWqaOPJkIGP7+Ui6L6DV/3qpJIkiudmk5kW83N2lYvNCY3AC56rn3Ld+wFs
	 jc/mN6pEkdNacjTI2m7df+issbGFeJI+cw2ozgdW3w4n5A3uIC01zJjfHpEcMmMCtoFq/
	 FhlygXfBFVFjAd16G81bkqx+GMm7ps3R0rGMiQ30FiKkKB2HPCLTeBa4Yw0mkq7vIzyaD
	 kHhwn0JwV7OC1PBuxRGNJKwkq/FXnoRbj1RMcFK3ovc3gAMBLL2VE7kflO7rZH4+NzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=;
	b=EVz4GKuqAJ+Lam7wgYt9kSLNSfwFh3QlYzv7OM+hrheBiUfh9XjmunqUONTnibBYoYGT
	 nVALH44GWMQj1Leeb2XXVV1lq0BIELAJXj2dRUnmXJl571aqbIepQk6YQ/DcQLhe4Q+na
	 qv7z8ZcrAkmuuX/1RnueD8QDVbkWlVd+iQm/nZAt+A2RJR4QWW3GneUzbowQGWCM1F5iN
	 kM0Lb/JK3oDHIv3tEcW/+AbeZueynymu9A5zG6xBgmU4cfcvBRr3TL3IyKquOe4/FY7kc
	 XonrPMn2Ks16kau9od83DvMKHBYCfqazgS+s8pVcMuj4ilybVDn0x6z3YXiY0DzJQaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Me2WwE5U;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D98606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D98606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Me2WwE5U
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b315dd057bso3119837b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966328; x=1797571128; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=;
        b=Me2WwE5UKpSYk3SaJpxO0uJVHCfi77ErIiPsGYUtys0rINTLLalylv7K6evzZLNbja
         pUaa9aQVvHWDhFHeLkmAmHAXfqwPzezNHXjK/YSSHtxfGM6o1Q98C/D+4GzH2rXeKI6G
         xdd3bogP2yU5yg9C7tLPjLhyspII0K4Itt0u0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966328; x=1797571128;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=;
        b=L3oUxxEeEbd5klCh2anreMeaWKBJuqZtMIHguaKRXIhRFrkagvQp+dqPRVFK/nOjqF
         Wwf0BcA9bOoALIlHZWlzZ7gfMSgzhLZ8+lhNkGbF2osFNiPIMqzBgVIyAseMVym8gB3C
         SGWx7j6snkkm3rtIUIqq6xswunW0AW5d2ehO4GNqn+eYbI/G2otqSBHz3R3E7fziK2CV
         vcdKmPAlML4v84/uHlghG46YFiYzI7/7pV2YQ+ukkGBAs9OhKh0UiDOS7Gh9Bmh614qM
         HNgykgEN0dlIfXbn9dfqw8s+32R6b4vHy+45lSftR843yWSuDT5u/19kutmieuubC5kk
         2U2g==
X-Forwarded-Encrypted: i=1; AL+hErGIDfEtEhlnxSwfqGYrPxJwyQj0G2ku2bAqo0Z8A6CABq1X6PirY1bnABOt/GaI1Ss3y1NHC30qZfjo46o=@vger.kernel.org
X-Gm-Message-State: APuU4Z94dPqo2agOtyb6w8zdbLWmbu8GOZqehfvigNJZu1KhDXQlNBF3
	dc6619O4suFYsc5JcV/SNBOVcOGN/LSGHSlMXKeGmxvT74eY0Gd/sQJkQ52hi9UaZ/g=
X-Gm-Gg: AZFdTZcx9gxUAXLGW6Nvvq+lOyuzcUodMXWcviDZYDJihmbartnpBMjpQIHRE8bZYjN
	p2YpSBSnksXd1rPj1OmxrIA2JF07Q7QKq45XJ9iNe+ZEXmLIuIe1ir7nS8ikTw7DVd6Qi2THxU+
	oiD1fmNRehsnx47WKsOZy0OALHWt9IOjIAyDRUSoyxBhAeFhG7MruMzGa49dGbaZnHf/ygDjnQu
	4CakDbJZ/5QGm54TmuS+ELkvvTDv2V7gEy0sEXkjfasJHn7JUjiRgD7ZqBi07tZ+zgLJ4e7I446
	EJAtCByNjo7wA+lJvo2CA3Lvn97SeTSlBzclOOjhzKXNnh5esDOtMMRC64kpj8o8QAmo56AV5vs
	lteYSe9fLvSnGCDc0ayoyw4a4jDXvFz+dnZdUbgFA47X+KuAreNyk6VUZ/PtC2BRyJdXEmxPqeS
	hY71o+TZTyG+YQDXQognyvlrpbBajrzBnx6LmWf6yJL57iSbb0Cgb+klwRTDvjnR877gQZi2jIb
	s7x0OwaJEKnENsm9FTec5dgjkiPAvU2sfT38URVuF1CLWD31+v0iVxozEuTp7WwQPa/cDDqTvV8
	/sxKYYh3JQ9Skcyr12Nqn03qAtr9++z5R4W9wYSOZhtmUo9uXA1SNUpnQYRSZIKXTMSR/WUMODU
	H4GAHxjmyxGPo6DN4X8zdhTLqLtuWLNabIDe2RReEPeA9SzzblcN9EvUhSdJAdnShdfvhOUlmVr
	nyTOsQAWp0ZWn+vrllRZVZLDk6rtmptO6DIZhYBct1wPJ43czpkmYMl+cL7bDVmbSgQIkfHVqvY
	4wB+8l/wDL8zx7J5NA=
X-Received: by 2002:a05:690c:60c4:b0:8b7:5eb7:973f with SMTP id 00721157ae682-8b75eb7988emr10346577b3.29.1796966328345;
        Thu, 10 Dec 2026 21:18:48 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebf019csm5995577b3.33.2026.12.10.21.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:18:47 -0800 (PST)
Date: Fri, 11 Dec 2026 00:18:45 -0500
Message-ID: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] memblock: keep KHO preserved memory out of free range walks
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    Mukesh Pilaniya <mpilaniy@redhat.com>,
    kexec@lists.infradead.org,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

After a KHO kexec, the memory that the previous kernel preserved isn't
reserved in memblock until kho_memory_init(). Until then memblock only
allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
are not constrained to that however, so code walking free memory also
gets this listed.

This happens for example in cma_declare_contiguous_multi(), which
Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
range, the fallback can build it on top of preserved memory, and the
pages are then handed out as HugeTLB or movable pages. For example with
a 2G reservation and test_kho's test ranges:

    hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
    cma: Reserved 2048 MiB in 2 ranges
    hugetlb_cma: reserved 2048 MiB on node 0
    [...]
    WARNING: kernel/liveupdate/kexec_handover.c:529 at kho_restore_page+0x137/0x150, CPU#0: swapper/0/1
    test_kho: KHO restore failed

early_memtest() is another such case, and with memtest= it writes its
patterns over the preserved memory before any of it has been restored.

Let's try to fix this more systemically than previous patches by having
both iterators only walk what memblock considers allocatable.

Note that calc_nr_kernel_pages() is an exception since it needs the
whole list of ranges, otherwise the hash tables will come out too small.

With this applied the reservation above correctly fails (because the
fallback no longer finds 2G free), and test_kho restores its data.

Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com [0]
Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is the memblock change that I asked about in [0]. If we go this
way then "mm/memtest: don't overwrite KHO preserved memory" [1] isn't
needed any more, since memtest= on a KHO boot then tests the KHO bootmem
instead of being skipped.

[0]: https://lore.kernel.org/r/axmdfizO_6qL_Hgy@chrisdown.name
[1]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name

 include/linux/memblock.h | 16 ++++++++++++++--
 mm/memblock.c            |  9 +++++++++
 mm/mm_init.c             |  4 +++-
 3 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..d3a5c3779d0f 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -336,10 +336,14 @@ void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
  *
  * Walks over free (memory && !reserved) areas of memblock.  Available as
  * soon as memblock is initialized.
+ *
+ * The walk only covers memory that memblock itself can allocate.
  */
 #define for_each_free_mem_range(i, nid, flags, p_start, p_end, p_nid)	\
 	__for_each_mem_range(i, &memblock.memory, &memblock.reserved,	\
-			     nid, flags, p_start, p_end, p_nid)
+			     nid,					\
+			     (flags) | memblock_free_range_flags(),	\
+			     p_start, p_end, p_nid)
 
 /**
  * for_each_free_mem_range_reverse - rev-iterate through free memblock areas
@@ -352,11 +356,14 @@ void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
  *
  * Walks over free (memory && !reserved) areas of memblock in reverse
  * order.  Available as soon as memblock is initialized.
+ *
+ * The walk only covers memory that memblock itself can allocate.
  */
 #define for_each_free_mem_range_reverse(i, nid, flags, p_start, p_end,	\
 					p_nid)				\
 	__for_each_mem_range_rev(i, &memblock.memory, &memblock.reserved, \
-				 nid, flags, p_start, p_end, p_nid)
+				 nid, (flags) | memblock_free_range_flags(), \
+				 p_start, p_end, p_nid)
 
 int memblock_set_node(phys_addr_t base, phys_addr_t size,
 		      struct memblock_type *type, int nid);
@@ -613,9 +620,14 @@ static inline void memtest_report_meminfo(struct seq_file *m) { }
 #ifdef CONFIG_KEXEC_HANDOVER
 void memblock_set_kho_noprsrv_only(void);
 void memblock_clear_kho_noprsrv_only(void);
+enum memblock_flags memblock_free_range_flags(void);
 #else
 static inline void memblock_set_kho_noprsrv_only(void) { }
 static inline void memblock_clear_kho_noprsrv_only(void) { }
+static inline enum memblock_flags memblock_free_range_flags(void)
+{
+	return MEMBLOCK_NONE;
+}
 #endif
 
 #endif /* _LINUX_MEMBLOCK_H */
diff --git a/mm/memblock.c b/mm/memblock.c
index 0f466fcfc719..4b9dd0682d7d 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2573,6 +2573,15 @@ __init void memblock_clear_kho_noprsrv_only(void)
 {
 	kho_noprsrv_only = false;
 }
+
+/*
+ * The memory that the previous kernel preserved is not in memblock.reserved
+ * until kho_memory_init(), so we need to skip it until then
+ */
+enum memblock_flags __init_memblock memblock_free_range_flags(void)
+{
+	return kho_noprsrv_only ? MEMBLOCK_KHO_NOPRSRV : MEMBLOCK_NONE;
+}
 #endif
 
 #ifdef CONFIG_KEXEC_HANDOVER
diff --git a/mm/mm_init.c b/mm/mm_init.c
index 0744c433cfd2..0609ec6b46a8 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -1342,7 +1342,9 @@ static void __init calc_nr_kernel_pages(void)
 	unsigned long high_zone_low = arch_zone_lowest_possible_pfn[ZONE_HIGHMEM];
 #endif
 
-	for_each_free_mem_range(u, NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr, &end_addr, NULL) {
+	__for_each_mem_range(u, &memblock.memory, &memblock.reserved,
+			     NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr,
+			     &end_addr, NULL) {
 		start_pfn = PFN_UP(start_addr);
 		end_pfn   = PFN_DOWN(end_addr);
 

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.1

