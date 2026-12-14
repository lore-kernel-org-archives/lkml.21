Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257000;
	b=K++TUJ6EjcuqyiqQh9ryV0h9WOFE9iinRhNarTOS0Ogmeubm4jrB9IToDyGe5YSzQe7+
	 OhBSsftu54XFEHxrEpKd8jpF1i4PfDtewtgTFmS1hS4NnvkqwayS0fc7xmv9f1TxTO7SX
	 C2WCP7f9yNzXNqpf8fVMGnQu1gudEbdXABzu6HbtQKo4jLAwaWfB7kbfaQwLuamc+X6+Z
	 4SBRNV9Jeuoo8wxcIUYaC4Y9MU1xfResNqvYuMmbEF48DEYi7lLCqEhKGcN2MbkrmS0pt
	 +AHcmRtT20hLgJlrD1/+ZzeL/ecxo8aQkF35UW3YMuX5vt0H23PIF2KOwaIuQ3DQDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257000;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
	b=r0XiRFZrzGc4JUqf2AypLxPAHyxkajx2F6VeffQ6CZqrojepSvb2UP0qG1hf6X9vtII6
	 pGrRwe/0o1wYZEGqBD9Vj9vjC5m5hJomR6n70JmNu5EXq24oJ2ZQO5P3bcHP7lxygIWIR
	 WIC4U8/WN40CIS4jZqqMn9lGJiZ2/Doy9gNN4H2TPMsc/QB51CTuCwQpobD5Dp0fM9PMP
	 lnUtfXpOZ5edIohbQI3lSv4bkGdaFFkctLgL1VGltYZLpT010tFit856ADWNPt0k8ri5m
	 KHcXan0Mxel6z1UUxXqpFuyoTHppsQr0kz+O4p553k8iF/VRtmzJ+1bHLglCv98J5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iqmsVaJ8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XtF0KPpc;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C84606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C84606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iqmsVaJ8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XtF0KPpc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256998;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
	b=iqmsVaJ8O+vRYz2NoePgQhfJeI76qxIVPQra5053AUMGSqFInpOORGkH/VlvPWCsAS1R7/
	tvFLeh8OmIfyJ6gJU7+yqaUrPeO4fXbhyWCv/hhJ6+FH++oZsHl84GMndaLQmfccft9Dbx
	rILFsLpRAy9WcSEvUPQroY2DQPOg3mM=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-198-OHTyFwuNP5WIvlirZUnbew-1; Mon, 14 Dec 2026 14:03:15 +0000
X-MC-Unique: OHTyFwuNP5WIvlirZUnbew-1
X-Mimecast-MFC-AGG-ID: OHTyFwuNP5WIvlirZUnbew_1797256994
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3b40fd27cso472742e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256994; x=1797861794; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
        b=XtF0KPpcGEv53kDPMhFUreOU+XdBznG9UxYGKQXV02oCLYfyisJMmO/N4NqIXTlXii
         qSCsi6Qyl/Afs3hXc7vnZU7q0X+ZWaXA3R2Ft4oddW/ukyd7NO1OiBxE2g58GJoySfOt
         qZYgnLS1vtyZJr63ipqPIHvoibvnUFntr47xGEiWCFbY70K+BAXz1u/botI9O54qn6iu
         MtJgCsrcIuQXOC0gljNSCUfClhovysgzG7IdII0po7/SYa2PjgUK/2tLFJV8lQ9FYOcw
         Eel6woZl7Xi62YUljAmm/72J/ckh2Ffv8hVohJAGYAbjM/0t2Wfz7tbxl3AD8nefiJJ5
         fWMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256994; x=1797861794;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mpRC5If/qCECMrfHfwuRO2q+VU7df5sXEfdx5u+S1I=;
        b=kSUpbOvCgxH38G1TsQezRUDSSP8qboybGDLegcmlY2nsOwqwvDD7vQPWhcrIHquRF/
         FK1y8DjLTsJ/ElZaoxWxAxds+/UUAqMFcPeB253NKfunJtAdRLFfVkZ5nmiDf46Q1jCD
         L75Dz70ezIDcTZ238pO+Abf2XuLB8UOZkoiRXdX9BCwouk2f0kdhoaYfztUQCSkYGWSP
         YIPujk7djL/FnKGJvECo4iKStdXGSgj1xuc7zzLeA6DVaE8jdhg3Krq55ZNJo4Nk+fur
         sHeYsn+dAaFWibcUN4z4iOhMR3Szyt0mvsXZu7Fbu1Ojaw4isgOtOZuNbVR5DrJAHW6C
         pUDw==
X-Gm-Message-State: AB4q+uFlOZcmhNpSzIji5tM+Hm/f4zrXAsRKnApbKRQB+oOadI/p/cHb
	A8ExIefCNo891JZZaS5smbnOnmXSlBcwsHGIHDIJbvSrPvp0SvLcAtc6N1cKSEDCzs4ic+AX7xO
	1h5ScyR2xb7dTxba1aPnTFjArJ4vVSZly0dvEaYO58xepEgMVa+6ZJCGgaMoPawik1k99M3BC6U
	Kx+9Q3/NEY8oFgK2tYi+0vcvRu7igOMLhesImHYn0RQzc=
X-Gm-Gg: AZFdTZcblNzhjsUUoeB62bAsRqjvbIE357OjYT1/J8NMQgyqTqxv1VsaoG7aS4NvB6H
	43SIc50xidDXS8LmOzsHVHnvxx7Jp4zuFWrJ8JKv3sOt68KAjyp+4HWaq+yjH6met9CgsiwV8x3
	LqhJQV0cOGhNO5kxUjiSsdM3Me4Ce8oJ1PQfnOsmDcO2AMY31QyXKks8yqiP3e5IJbxoRab3Bz1
	BAPJn0YRbsFsmyIBeu5l7NjIek0Qc04PwrWbqxE+Q710F/dqBKfqu3ixnpMzTDt4QRXkcNEQHte
	a0GoT09N/LDUGS0HA/qe5hUVlPspq9JyrtiHQWiRZ8XgNu0dGj0Fl1XAitfY1kHdJXYrPA6AVYC
	UtHr+gX7EmP8vIiescBcqUY/dpNlpNSodv5C7wC9+Yw==
X-Received: by 2002:a05:6512:2381:b0:5bf:a12b:9ba8 with SMTP id 2adb3069b0e04-5c515f7a6femr1536217e87.65.1797256993672;
        Mon, 14 Dec 2026 06:03:13 -0800 (PST)
X-Received: by 2002:a05:6512:2381:b0:5bf:a12b:9ba8 with SMTP id 2adb3069b0e04-5c515f7a6femr1536111e87.65.1797256992654;
        Mon, 14 Dec 2026 06:03:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10739672f8f.51.2026.12.14.06.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:10 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:07 -0500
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
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>
Subject: [PATCH v12 07/11] mm: skip zeroing in vma_alloc_anon_folio_pmd for
 pre-zeroed pages
Message-ID: <585f6e40fa3b9478f8c768da9bc11ce2242bdf84.1797256779.git.mst@redhat.com>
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

Initialize newly allocated anonymous PMD folios through folio_init_user(),
to skip initialization of PG_zeroed pages.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/huge_memory.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index bd44d58e86845..076494e174c28 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1375,17 +1375,10 @@ static struct folio *vma_alloc_anon_folio_pmd(struct vm_area_struct *vma,
 
 	folio_throttle_swaprate(folio, gfp);
 
-       /*
-	* When a folio is not zeroed during allocation (__GFP_ZERO not used)
-	* or user folios require special handling, folio_zero_user() is used to
-	* make sure that the page corresponding to the faulting address will be
-	* hot in the cache after zeroing.
-	*/
-	if (user_alloc_needs_zeroing())
-		folio_zero_user(folio, addr);
+	folio_init_user(folio, addr);
 	/*
 	 * The memory barrier inside __folio_mark_uptodate makes sure that
-	 * folio_zero_user writes become visible before the set_pmd_at()
+	 * folio initialization becomes visible before the set_pmd_at()
 	 * write.
 	 */
 	__folio_mark_uptodate(folio);
-- 
MST

