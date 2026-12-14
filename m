Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256979;
	b=4g7RHeaXeNVWC2y2OFfoabHcHXk3m8lO2j0B7JY0Myz+rJqWLxN+CTYdY6+BkiWmb/Yq
	 Ld1cogqo5TnFFWIf+n2xwq51+yp+aGQdrS5LynbTxncYnW9wB5W+oL7H/vskfcbbekWkK
	 VrTdWzzswQaoGvBVRIUdkAxQ1e3bBJeXZVngTU2Qy36kb75CAs+8xBkiUruqARKYVKn4w
	 3eCq2sGWyeXQH19E0RSjSrCcH9GRfTNOSC17mOLPV6N9jGt6eUEkdWHF8ISFWjOuPu02X
	 5dskSb847eTeO0dlAT0Z/mlFt74WyOg0AfZFSvfB1hLfudnNHF2xvDZkueR+kaYwt/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256979;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
	b=zK8CeDgAKwEvk9Y6cuPh1YnCr7H+qVjAY+887+XLwJMI5Yzbr473dxcSyLDl2EwAtGKf
	 Ezj+qINclxJB+czu5qBMSR5Dnmhc3cYAVuQ3ua2ZwCw9XppVk44Yun+Ehai4wpcxP0aIG
	 sDSYtYIu8ZSGzVo2vGgoDCeyHEWuveP96RMDJsVhj+lXoHdYvO4uOECppn1fvXgNI+MIY
	 8VpMKUYfBz+vqO0J3kqSdHshMTfrq7mcpDIjAxWNZ7W5OciN0mYJ5/6TccxtgUKsOGAhw
	 rTSbKwSKtg2weNjQAwpMth+oY3m6NMdZhP5199ofYf3++8AGTaeT86wGJyf25DlNv6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIv5GNQ6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RAe9Q2Mq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA97606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA97606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIv5GNQ6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RAe9Q2Mq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
	b=OIv5GNQ6gmEa30zx3W1DTS0nc/T3Q72/6T45XZfRB85C0ZHs7IiUhY5+dI4mFBZwpH89qr
	u2W2Gx6yMu6ksuIeN7i1rh+3RyfQuTH4BO39Q9WCUJeNKj33Bq3tWPirytjuYGY53Zyiij
	lFf/wZf7ecB9M/odnOm5jz1fUnwy0Jo=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-269-iz27ht_BPlSIEoXcXuxang-1; Mon, 14 Dec 2026 14:02:56 +0000
X-MC-Unique: iz27ht_BPlSIEoXcXuxang-1
X-Mimecast-MFC-AGG-ID: iz27ht_BPlSIEoXcXuxang_1797256975
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso11513755e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256975; x=1797861775; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
        b=RAe9Q2Mqw5gC0vFfiwCxOnOT+YrNmnVh9T3z2ZKgnv3Izy0L1rAjMgwfOmUc4/aR7n
         Onwwd/Al7MIRuttMlFRaL4YSy+ewxfKOAO3YpE1tuCbrgp5fcmGLZxooDsB9yB9xk6zA
         TbJrKvJK7Qcwlp/tlTOQPYl/QcrvsrtPlOPkYmlVfHlCbPx4lcYjJJJWTc5fXcvPuHJB
         qRM54nB4rICMDZhf+Uy21+8CiZ6FbFuHmyz+fxXxb8/MR7M5CtgAKqYKvLy36rqgC53+
         TJw/Tped98Ous6bC4te5sVWST3/9uHNuLwyZLa39Mfw63seXeRGgZ1DBcgUzj5l+UcZ8
         6lCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256975; x=1797861775;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
        b=MnoIv1a5HMcn3ILPq40TVpuhZKyDQUwBkKH/6EckI0UumH2INFcPG4GzoVaHKTQ/BL
         nIyBGSbvuX6OyFmrZtluVmhR8hJFrPawyNibOGNMcXdcoJ0dBw2weqcjq/sOH6OoY2Ij
         mhnE7t9+p55HqryDjSy5pPH8c+JatZxc+QX5PU8I10QtoQOS1IlkmH1bGtGPwCmMvhYR
         L1WvUEUIx2oJWHpAnj0B6m3Rb9WZYUt4QXqCdTWK9zvRNd01DpxYBib8oAXz1IszZFKo
         sbSmiaAXeIUtDJxwf0rPIlClmsbVW6+c4etiK0jez32sovdfSvTOgd55LGBKABd9VM6p
         YA2A==
X-Gm-Message-State: APuU4Z+T5vjfiWyGgjPMp+728GMhrWuhIvNqlrHW19V3Sq9O37qk1gRC
	30xnk6TW0ILTyVXXjFUrv/3qtZT5xlAcBjruaK5MugE5ajcYVnjYaAt3VV20qFTIn3gP/jSr2NV
	FT9ti0n5/8NK7V8jU3YklwS9Vy6iPCh+eHGgyiOvbDrH6m5xO+5hvXNOmzFpNj4+YE41FnYZflN
	8dlKNh3wpxmMreNi3jvMZLSCu9rzBvMxt7bct5FZ5Ys54=
X-Gm-Gg: AZFdTZejJFuC6CJqnP1B9P+0SVs2YtWSRYooTpv/nGiXW/i5WbJcHLBXEDyKnxMOYmz
	A2cFWVDCeNYoN+jQI309rPYR4lHLKV5vtxfE1lTzvwt+axton65Qggl7vahshTu/wvGyOKJUkAo
	4EOpoqXKhp+JQwPUQP23762BVzjv36SaHyi0f2Ir6xALQO1QFygfkjXURbzy7iiupYMHuqV2p5f
	pTIYQfuYFGYfCtyJVstXMlRivCbsIFqauodvL4r3cwKqGYyuW0v2fFkCSPu0yHmm//6fuyAZqPi
	hd2GEXtZx61/TuGrKoMUodEYmvXMDNRb+EAK69DCBloviqmknZgyPwGl24ftGpiCcd4GgBp3JpZ
	b34amuATS5x+oKG+WjR/zoh/fsBavZUFeJbtsH5uxWg==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr111596595e9.18.1797256974602;
        Mon, 14 Dec 2026 06:02:54 -0800 (PST)
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr111595805e9.18.1797256974134;
        Mon, 14 Dec 2026 06:02:54 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm843845e9.15.2026.12.14.06.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:53 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:48 -0500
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
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Mel Gorman <mgorman@techsingularity.net>, linux-pm@vger.kernel.org
Subject: [PATCH v12 03/11] hibernation: clear PG_reported before saving image
Message-ID: <6bc7abf52926173ef5a085c2cac09fc99fe0cd4c.1797256779.git.mst@redhat.com>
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

Free buddy pages are excluded from the hibernation image, but the struct
page entries containing their PG_reported flags are saved.  If
PG_reported is set, then after resume, page reporting will never report
these pages. But this is wrong: the restore kernel may have written to
these free pages while loading the image. So if we don't re-report,
the host will not know these are free.

Clear the flag on save.

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>
Cc: David Hildenbrand <david@redhat.com>
Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: Luiz Capitulino <lcapitulino@redhat.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Nitesh Narayan Lal <nitesh@redhat.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Pankaj Gupta <pagupta@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Wei Wang <wei.w.wang@intel.com>
Cc: Yang Zhang <yang.zhang.wz@gmail.com>
Cc: wei qi <weiqi4@huawei.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
---
 kernel/power/snapshot.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2eb..2b32d882da5c4 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
 		list_for_each_entry(page, free_list, buddy_list) {
 			unsigned long i;
 
+			/*
+			 * Free page contents are not preserved across hibernation.
+			 */
+			ClearPageReported(page);
+
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
 				if (!--page_count) {
-- 
MST

