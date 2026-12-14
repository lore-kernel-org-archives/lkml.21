Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256992;
	b=1L8zb9tY9ASJGyoR3W8qJjA2aBrJRNduFhM/mhPhQ8mkOQvb5hAoOatlxwxbnIOdWzgP
	 SoHXDYyfTgzpY3wRH42HfhoJm4OcEhNxDO8/mGlourlCWg0rFq7HiCGkw60ar5cUEiUNI
	 3DQTYqhe7PMKbxqsIE6uQnRGEHo4T8tOTwQ7zIXs9BWk5BkBiwopjHGJpmufRI2g9kjc8
	 Tew+SdJ/mEMiskQEq9Wv8BhTEWWoil5sDLP8jOP88lkOAOTCnUn9400vJLSxUDllcf6IN
	 H6Ow7BvINsmxuNeQmUydRY7TQ55sMOhc0AEUBYBF7Y3ElXSklRlS4cMsIdnoxi7VZvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256992;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
	b=re2UQVDWq3YroU1IuwOExnz9hlt1VKAiod+ZRNKyqGcWr7zOZNy37mdAPyLbTxyZWIYQ
	 XEm5TL+k5NJVkDd+WvtbYIhPGoBRtlW9IpuVlHI4lSuswwYVbiB8Z0QYN4zsEFN+6+K3l
	 Px0gW4nf6DrvrRklJ9QHw2/q4qCIniwG1R2qErQUM7wf+CMRYcC0TtqHcDdQt8ArWbSlH
	 YgwgoxQGbqJAJGUIpIaXeA/8YQW8zV8IL0dyVt/pHyNIOD4UQnI6rjFxbvZQCYuRfCUHS
	 j3iqFR2dHVxOzo/mKtWha5S50xX2Jjv4BUTnd2AETwyQVpyb/Q0/ZToFmbIyQOIopWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="bl/GM+hk";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dCPVzXXX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55DB606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55DB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bl/GM+hk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dCPVzXXX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256990;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
	b=bl/GM+hke5S/reWK0xPlLDjZu4Il1nnQ8fjBKyFPJSSZI2RkL2X23ccifsmvS1Ihbxsk6g
	EIoNxZxqUZSAmXb7nkM6lJHOmHia+SI22z0lzy5+jddXjfdCpESgyB+wLSbHpVwLoOjVM0
	mt0JcLSz/IRy2rtV0y4zM6V7z1TuW7Q=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-167-NwzVqJ91PYCEJ7hgRqvAgA-1; Mon, 14 Dec 2026 14:03:09 +0000
X-MC-Unique: NwzVqJ91PYCEJ7hgRqvAgA-1
X-Mimecast-MFC-AGG-ID: NwzVqJ91PYCEJ7hgRqvAgA_1797256988
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4db89ee9994so1759431f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256988; x=1797861788; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
        b=dCPVzXXXyWZFKzoqSP6RbMIaGWOie9xfJKn4KwpDw0I8Kr285snHmkUoSOrl6cWKDR
         JeMAIaujKZUf82bo50ToN4pt7QLi0e1qCwso/RvTEy1u0aKT3VpL9hxzTG0rUnrrj0na
         GxRjKklKxjZbBwDf8JIb28ppQBYDWi6nWEZRetaMWcSgkH0Lhr4qunjTtnE76otb0AIT
         dH0fbRrXP+VvsBdYcRkHbRqibDw9BRH3EDn7I+JmUkdu+40Gz9wwz9qm9c1GdsCFI+xO
         hYnV4zIeH/pWHhthDfTKl0DYn/2xx38f35J/aKHe6dDx/XrlHuqDyScYvkESuUFXaNPD
         vuVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256988; x=1797861788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A4AW+1r5ioYbTqiBhF66CNLfZpJFNCdMJyMeafN4jyY=;
        b=PkTe0tqeDcpCOrj61ZOGperDVqJJ/W/TALnDqD5uHd33XCbKThqGw9zaJXcg0gQbvK
         Za0utWlkt78lE8OBCS4NkLYpMTDjzvv12ALdoPWDk3X7sVmBtT4/rmZpLTZN8MsT7k9P
         aQuVI59YXme8DO2MoXH8vuvCyvqbaLQZqCjdirQpYJczkFUFZLKdwCnbLt0hQosq49uH
         Y5itSwESbeXPsSh635YQvX/EVa4R+fyfBatxbfcVTnEr4GFY+2AIYJIh9w/2p/PAExsP
         pEH4rsng4sajmUyxasKbPCGd1hFvs0FeyhHqLr56AWB7W2HF7C2Q32pCE7mmOT8cqV7K
         WC/w==
X-Gm-Message-State: AB4q+uFy7Jyvs7KZiq8iEIeFBzGHKCo9nUAwwWYNuM578KAd7jTy2BLU
	0BSGZivS2wxNE10zcFca//AXjACByoBpVL4+IPeSspQq5U3gZSfp5PpHqhAO1wEZ2R4XmVOEEFA
	LLX5vMJTrFtmO2EySP8g64TD7gDy3sEpL4L68lS7UI640QUo320w3+ieh01CG0wGExRAii0oftk
	6+pm1WbKYA7wdIDaoFdHGOJrFb1D2zPV3jlyZiUKOu1sg=
X-Gm-Gg: AZFdTZcSque3GrN0SGVot5q+z1Sy3YWveuYrV1zCgGKzMuGiSJa8OoTFzMbssTNBdQT
	0WG+kptE7RFYCc0l5ZvqHQ+7NzqoVdpib4XO7fZ0l8htNL9/QFVdFBccL8Mw668UQbmfeBtcgd0
	/I/YqmiWX2fm1ZYUzQ4YkaNZ3VluChm9GgeO0kng411wBrD7Yf+IUbMUAOj4aHT3073Gtn1okHS
	5ok/nHUEQdPbzBZXDyCZSG1hihvcoBrqvorxXxAH2tzVgdi8Ur+dezgmvEesmMWdsVKTPF9IsTu
	k+PXHEFg9HBkahq93ZKPWkI5iYANs6iDGNqnvuTBY+iWjAFPlxc1rDiFUgNSo4L5MKoJzO6TpZb
	DJXD5c+E1U+H1GM58E2VhgELC16xnmGOQAWuqZ+JOiw==
X-Received: by 2002:a05:6000:2ad2:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e4e6c7fe29mr8547910f8f.13.1797256987941;
        Mon, 14 Dec 2026 06:03:07 -0800 (PST)
X-Received: by 2002:a05:6000:2ad2:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4e4e6c7fe29mr8547821f8f.13.1797256987043;
        Mon, 14 Dec 2026 06:03:07 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm10633630f8f.9.2026.12.14.06.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:04 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:02 -0500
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
Subject: [PATCH v12 06/11] mm: page_reporting: support host-zeroed reported
 pages
Message-ID: <1c2c52ea64dad1bc839dc217b7a471c2f7e44754.1797256779.git.mst@redhat.com>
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

Add a host_zeroes_pages flag to page_reporting_dev_info, allowing
page reporting devices to declare that their host zeros reported pages
on reclaim.

On successful reporting by such a device that guarantees zero contents, set
PG_zeroed.

Note, that hosts zero the pages for guests, safely, even on
architectures with aliasing data caches, and even without knowing the
guest user virtual addresses.

Specifically, ARM64 data caches behave as PIPT; KVM handles cache maintenance
around stage-2 mappings and invalidates the whole I-cache when it aliases.
On aliasing MIPS, host unmapping flushes the whole D-cache, and slow GUP
flushes the host aliases of replacement backing pages before KVM maps
them.

Any host that can't handle this, will simply not set the flag in its
page reporting device.

No driver sets host_zeroes_pages yet.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 include/linux/page_reporting.h | 8 ++++++++
 mm/page_reporting.c            | 3 +++
 2 files changed, 11 insertions(+)

diff --git a/include/linux/page_reporting.h b/include/linux/page_reporting.h
index 272b1274efdc1..49adfc5d45804 100644
--- a/include/linux/page_reporting.h
+++ b/include/linux/page_reporting.h
@@ -13,6 +13,14 @@ struct page_reporting_dev_info {
 	int (*report)(struct page_reporting_dev_info *prdev,
 		      struct scatterlist *sg, unsigned int nents);
 
+	/*
+	 * If true, the host zeros reported pages on reclaim.
+	 * This includes any architecture-required cache flushing or
+	 * invalidation, especially on architectures with aliasing data
+	 * caches, so guest accesses observe the zeroed contents.
+	 */
+	bool host_zeroes_pages;
+
 	/* work struct for processing reports */
 	struct delayed_work work;
 
diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index de587be178010..841dcd64777d1 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -127,6 +127,9 @@ page_reporting_drain(struct page_reporting_dev_info *prdev,
 		int mt = get_pageblock_migratetype(page);
 		unsigned int order = get_order(sg->length);
 
+		if (reported && prdev->host_zeroes_pages)
+			__SetPageZeroed(page);
+
 		__putback_isolated_page(page, order, mt);
 
 		/* If the pages were not reported due to error skip flagging */
-- 
MST

