Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257002;
	b=mzZhrRZIn2Gp1kfhM415HrZafqx+G/ZDFug8rDWMqawkeRUxOhAF7HHNWH0hCxvpnGWO
	 MuoEi+F7RrHhdlDXJmzwQAac//thwQtttWis0KLTZL2hqqEhFw6JdvNawrjtUDIfFbJtA
	 EciikytKDuJtO1iwHikloMBwIZUXq+lIsj6+RISJ38pjcXbqCK0a0u5r3PP0bL+KAhTLh
	 creLtss9ky6qqQOGb9nrJFmsb9gXKe+oL7DEbVqEU1G/LbjKjysm32PakS8a7g4rPng2o
	 VnAwWNnUWx46ARqKMMv3ISEJaGR5CllidbLeRIR0+8Q7UvgQRWe1YCoJfY4hHWb3pqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257002;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
	b=JrC+2xen48nr6r7D81RAK4y+qlxeLGA4QWCPkHp+7eiciuu0CDDuhhnygRkbX8LyLZK+
	 PdOs2Tk960P20FTPXeqLwcACrNCURWiLZUgFqbFTh4JxN4IndrJ35DUCthZ/+COi3RUau
	 cIEvrNYYsVk/AoEZLd829NcDZChoJa7JUrxUxKqj3ezwjixbtwIJljHGd05RONV3c1pj8
	 qziEhWLAjKFX//96vQY0GRf4i/GF75qXzUY4ABpzlE+AGiIdoUHEDetJ6TkcaW35nGUb6
	 kXucD+U+D9yigUkWcHKVMj0rPIYtK1e2zn34urSgjSRkdNHb0h06Re3I6Bkwi5Q2XrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSQGYIZU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBBnK0ug;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26499606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26499606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSQGYIZU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBBnK0ug
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257001;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
	b=GSQGYIZU185sygDhI55pf2q1/vaJHD6Qw0padNB8t8WrZ0zb9/PqL9AMbrgHAV3Au5MdmB
	Psslu6Gv3vd6mSjMgOgp/4dOLcid/XexNVRWzgOSKwqp+4s5OL34CLeVZiRpxfOAHehk6a
	upH7U47nv2XpKxkn47+cPxf/CpefcHQ=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-qFD_mjtrOd69GDudz4qorQ-1; Mon, 14 Dec 2026 14:03:19 +0000
X-MC-Unique: qFD_mjtrOd69GDudz4qorQ-1
X-Mimecast-MFC-AGG-ID: qFD_mjtrOd69GDudz4qorQ_1797256998
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c514c051a65so9139066b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256998; x=1797861798; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
        b=PBBnK0ugdMvSkHwYsFeiL1DpNv4nw6KDqy1WR7iqhtBWFrsj+QAxF4gdr4nWBnNnjI
         P8hZECB2DTHgwoB2Ton1EhRUBdHylKkVSUc4N2rk3GCi9ZRce67szdx9ZNg5VBeUyOyO
         dXdkO8fJUzPvP/pm33eBxpg5F5PvFUthqRAdVUWNHaHgNOleiv0i0Nao5WGPNgZf7Q+f
         3AltbYVv08dXa3SuVcf3PF0NRde1mvTYd8Je9tz+qD20dDvDMDi5JAYwsPNFvSj1IlJv
         PcB/Wmz+RztSnEirdjPL8gC4IhAHR6jmmTpFFa7wLRPJyhsRQW5QCB14kCuUDhDs9wvl
         eGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256998; x=1797861798;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OA/zcsjq63JPzuMzWBQkG0QeVMcla04oMpDXuuT9Bo=;
        b=ORre+0KrFmY53sne/fjB/YwXp5NGZqfngKPF0sUxjH112L90r+pKZtRSRVhCGWE0uB
         2dV2avP4miM2j9BFAR5Ho5hDECM/EHQv7EF8xZCMTUbND7v/G2yWF6N4fbYePj8AoSIC
         Pcbu2uV4EQ/jkmCLKCJMJlGdHuEEVWucmh3fE5aCwygEfci51qaG3pAqS6ZHzlJ9I6n3
         Ysn8YhCrgN4SQuqfiXIEwKzUBkPk1szMn/INfggOzLa46Z5dO0q9tnPQwetgVuCXltbt
         vM0Oz3L0MRcBN0RuyRVnPicDCVKepmYBAyT4BitP552f/erFKxLgpyNbNO6gHGiJNyHT
         lS5g==
X-Gm-Message-State: APuU4Z+IZ8pMW/8znI6ZuE/1DKGAR2M+lBy7HXHiIX535wNlg0BsQ8aY
	7PDVQY4KxRWr1C/0ZV0s21iZRRPEk75bSlJCSH2hg2Zvbpc3xE4jrH7smEgmuwlrWKD7MxwppQJ
	/lgc+c9dz/Wd955n+3ruPTNy31myQ2A8LWDcxP5V+VnSEqRoiqcGtYGV/crRZpZo6dcEMwuHiEN
	vMpV8aRW4PfwMNC/O/NT8tWtXpPG8QfxCo2hG9XfNCDKg=
X-Gm-Gg: AZFdTZeA3WoA5V60Bk3tO61XjqTGlJPcrbOBdjXiP4F63XZwh7TCm9e9uA7ZoEwKccY
	9fsKElqJvZo7dnVUR1CQXULQAe7k9r4qd0+KH2EtCGDux92KC5gLX/j7taNAG7oQHIT5jHKf0dj
	8rUgBv2ux4U6ESbm8LWiCEX7Qpfy4ZlhkNwlNbNZh211eRSAWqhVyCAM7WOIMARk6DjGLtNfs7+
	0pzZJFekKa6FsnRIy/F3xZptvWbs88vtZ/JX5T3vIqdHOBDqrr+EOsn50VFI91kvf+KEDOCHjVt
	SpHjwtGW39QbPUpzacU/TmeMvHXrmJx0HKYbYYrNm9cuVVxh9F+7DWYKF1pceQTtBfcAl0tguFX
	3gLOZr4PVxwcwvXF8nOvb4o2Q7U8tJK/xGcKGrzkPFQ==
X-Received: by 2002:a17:906:794c:b0:c55:4521:a8b0 with SMTP id a640c23a62f3a-c55eddd2ee0mr438442566b.28.1797256997898;
        Mon, 14 Dec 2026 06:03:17 -0800 (PST)
X-Received: by 2002:a17:906:794c:b0:c55:4521:a8b0 with SMTP id a640c23a62f3a-c55eddd2ee0mr438429166b.28.1797256996758;
        Mon, 14 Dec 2026 06:03:16 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10740098f8f.51.2026.12.14.06.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:15 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:12 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 08/11] mm: skip zeroing of pre-zeroed order-0 user pages
Message-ID: <8a4ad7440213786e2423c84f655b969233d9954f.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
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
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

Skip initialization for order-0 PG_zeroed folios.

For the generic vma_alloc_zeroed_movable_folio(), skip clearing known-zero
contents and unpoison KMSAN metadata.

On x86, vma_alloc_zeroed_movable_folio() requests __GFP_ZERO, so check
PageZeroed() in post_alloc_hook() to cover that.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/highmem.h | 8 ++++++--
 mm/page_alloc.c         | 5 ++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index 030917cad9b4b..348e38a50e60e 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -346,8 +346,12 @@ struct folio *vma_alloc_zeroed_movable_folio(struct vm_area_struct *vma,
 	struct folio *folio;
 
 	folio = vma_alloc_folio(GFP_HIGHUSER_MOVABLE, 0, vma, vaddr);
-	if (folio && user_alloc_needs_zeroing())
-		clear_user_highpage(&folio->page, vaddr);
+	if (folio) {
+		if (folio_is_zeroed(folio))
+			kmsan_unpoison_memory(folio_address(folio), PAGE_SIZE);
+		else if (user_alloc_needs_zeroing())
+			clear_user_highpage(&folio->page, vaddr);
+	}
 
 	return folio;
 }
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 681aa8d2939e9..00161d137e39e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1825,8 +1825,11 @@ inline void post_alloc_hook(struct page *page, unsigned int order,
 				gfp_t gfp_flags, unsigned int alloc_flags)
 {
 	const bool zero_tags = gfp_flags & __GFP_ZEROTAGS;
+	/*
+	 * Skip zeroing if already done. Sanitizer handling still needs to happen.
+	 */
 	bool init = !want_init_on_free() && want_init_on_alloc(gfp_flags) &&
-			!should_skip_init(gfp_flags);
+			!should_skip_init(gfp_flags) && !PageZeroed(page);
 	int i;
 
 	set_page_private(page, 0);
-- 
MST

