Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253453;
	b=GdDUjfa1oUwzAE1HUGFbbew6Q8HW/Gm9uVH8LM4hh91ivCFTahL2IqVroNVQ6Sz0QXbz
	 ag9NhSDRmG4uXYcUGZOXM4xuAHk/danejvk9n//OPr/Wl/tIfQ3ONPttDRwEw0gT0t/V/
	 PI0nPToy11j0X16giJyy19C+pk7xOf5A7nKqHN1GT3jmJesRaeByHNwMGHB9MtfKV1qVV
	 93WCYEBj6GviWdsrlBRvkOI5Lh4qDpXXfhpYDdlwo4ideBN5u/e3+HgpDjiwmMicvhYvd
	 tgpftkW5iRmO2jU8EidKcWSpzWCYLuuByCVyEJZncHJIqeynaqc0qvqQmzsgdrLOUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253453;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Mailer:X-Mutt-Fcc;
	bh=B9Bn4WVZBJ48b8lwlm6IHtr1wDEejTw236vzGH652gk=;
	b=DUr/TWcyNzJD60NXO9Kzp7Mj4WEGUvhBxIq916qivMHPoGTq3sXcRVIcviF2miSb6kBd
	 ERu5iVnOosht3cJPCI1/gd++S1f0aMlkIhHu0MtZALc/FMhn/v+Je6zXFjx5qRattwGwp
	 IrNkj/tuM+Lqt54II+WUYqSqF+EdzAdpr5Dzgy9X0r8jaQlIdzHgk6do+L7q17ffwhZx+
	 ZdvYNWkeaKqs9nqDfFFj+j5L8VDoUm9q7zilhowU49RngaVBkgYRa3scC7OGO2tZpOGE1
	 zFNIEL6RWoqXhvEyIklhYmRj+lOnBEZog4qSbA8slxDQUGEi+cEryHNfCYRSgXnHs2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oq47nXN0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q31ywvin;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D881A606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D881A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oq47nXN0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q31ywvin
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797253451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=B9Bn4WVZBJ48b8lwlm6IHtr1wDEejTw236vzGH652gk=;
	b=Oq47nXN0fM8+3+40sHUmK5nlGGUcJL0/ucp8JwzH8vpOBGGvxK5SGU0GAt/GXC7sp6Cx64
	4TfJoVx0Y3//rgOi9+1ES7vmD3LflghqE0BrUnLVveKm0RZZya25jnvuXyB68Aw97v28ks
	q8/Y+6e3X5DA5eDFEFTJUiSmSyCjE0U=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-jxPyjjnnM0q4HBTEdfYeew-1; Mon, 14 Dec 2026 13:04:09 +0000
X-MC-Unique: jxPyjjnnM0q4HBTEdfYeew-1
X-Mimecast-MFC-AGG-ID: jxPyjjnnM0q4HBTEdfYeew_1797253448
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc3a3f2161so11322505e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797253448; x=1797858248; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9Bn4WVZBJ48b8lwlm6IHtr1wDEejTw236vzGH652gk=;
        b=q31ywvinF/zMH6QYT19cvCSltVNlg/w2m6WXKjWbx+TkW1EntXCSkXjHQx/wFCTVDh
         xxLo33mi3gHVmygPtYsA3ILFCSixT42sNBSPOefDrloLnXfqqUndYGfz8JpRX5yWrcZO
         W0rdyjj/SqHQAB4cBDs3eHGd8PzAX/IaJIZ0Woao1F0ZWpMWYcv4I/fuin40mBZfbUOF
         DO6Xzs/5lIZvFb8tZxirM2clMggHTzdOgJ1z85rOe7JgrNdJ95nmpe7QWtUp82nfQz3M
         QtC06ao0awf/kIHuMiZeOUncS7qVBQe9tjSwd39QUj1jFlA0yNMMIQUqksUWbfDocXOg
         m/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253448; x=1797858248;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9Bn4WVZBJ48b8lwlm6IHtr1wDEejTw236vzGH652gk=;
        b=MLDDJ9cSm24KCRP+xt5Rp9R2MjqBKFCwPbjZAZYtH0HH4WG44oZnGe2OxiaHjJ7iRG
         ZFosGNSIYnEa90fvO1hovJ+oT9m9h6hBvAc+YCYMreU2wmKj28FYSrwCJv59L6z5beIM
         mmnFjYFv/5mP0Y5B9Kiubd9WRmYkS81EkrtiMcvg8tUTgmwL+Z9ZlMGkpNuTVs9BINdq
         U0XfsRKJwFqZXPrSSDCcKCRapK6HBtLVwvBZdwZXOV+7MlJaZxD5MXdGR17kICsiOAof
         fF09IMwdJddy2lhJB5pj1jCwD0zafT3VbPkvOEBocb7og0N/X605jPS92zq/iLJcAW20
         9ecg==
X-Gm-Message-State: APuU4Z87EG8c0CNQTuDH7WToLT4A++GxCyjOH1HibLQuf70Z0euNNmvi
	aD3R6mM//1sQFDveM+PN4PXcKR4TlqbLDr5y2e1UNEFafozgM4w/dOvsMtfkDGCBf85PLvla2Hs
	v0R180HJhZslKWS1vPGfcwvJia8+TEhdkQ9LzKifJWiX4VAEKRXvdW/1bw4zF4E+v3ZaIoIzcCp
	zZ6GRZfvgelL9sEl9BiTqLVwlN07FoFD8uXx/O8AWDkpA=
X-Gm-Gg: AZFdTZdWqWRAPMrsn7m4NxIUOyEi7VabalIHj7jud1Al42OeNSrjMga1qO1b9ZzPhew
	xU5r+E2wDkJfBrIeEKKwvaXc6n6NJdYQpc5L64cPbSpEDasHghqgzci/uVYVWFBF6GxKclm9C2B
	eX4gp2JFfLnoJl2HxcWfWqebPUVEuZQwKWYy7k2NFJJ1bWe989NqR6EWJSlf8fjXmwDW0pMXMjf
	8zM4c0NHeAG1SH2E+N5FfkCNeu5fQr5WuHHWODPuzDQi+p76Co6KCSJsVCQNYwQl5dowZ1cxZgn
	2ZouF/teoQSCTlPN2O8+VqWA2WJJAv44LCrmKwiHAUjd99fy+/JLOCQMWzvnxb0WewEwGcZhyzf
	eUt4kCiyh2jLgP/Ds2UEzWCx10JygBURWW8Zl57NggA==
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr136806985e9.15.1797253448077;
        Mon, 14 Dec 2026 05:04:08 -0800 (PST)
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr136806035e9.15.1797253447522;
        Mon, 14 Dec 2026 05:04:07 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d91cdsm11050706f8f.23.2026.12.14.05.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:04:06 -0800 (PST)
Date: Mon, 14 Dec 2026 08:04:04 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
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
	Andrew Morton <akpm@linux-foundation.org>,
	Mel Gorman <mgorman@techsingularity.net>, linux-pm@vger.kernel.org
Subject: [PATCH v2] hibernation: clear PG_reported before saving image
Message-ID: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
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
---

changes from v1:
	- avoid __ accessor as suggested by Andrew
	- tweak a commit log explaining why we should report


 kernel/power/snapshot.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2eb..3c3c9f4336181 100644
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
