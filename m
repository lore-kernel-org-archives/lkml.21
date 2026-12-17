Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482592;
	b=PxbK4Vp+xURwu0eOOG0bpaBHXPyIopTlBp3E115V0OZRKDBAi/EJQXVht7HNB+mEyQOW
	 tpJy0zIMXkv/vS0P/V7BXp6SLvgNhqVmD5XlI94oDvTZ3Ne8W7Wtkwy960MjlRwSlRsd9
	 irIQT3F+G4AZkNGpf98SjFMM7EED8N8WGOQsU0ZGwV3Xmxd6QeKYvV5mMkNXMqgLzh1eM
	 LfNgJ8EgJIZKn/6e7chhnZrP0xIqQKxnXn4ZJ6y0gxEBdGQcnWTuEYChdoXQCGyXbK7Hx
	 AK6A4WiQb8W4K/KqeSiqclbibXQiE4I0arCHPCKNj1vXuOwubr4hD4xj1fejPzwesXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482592;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
	b=iv2CBJUdQwaNR3yNgUZKzaVQeKzDEgnfQg89RQxfA0vZ640FB7PCBsJyVH59tzjI5sBW
	 b6Ndlf8A2a7h2Yi9tqVBEM+cRkr7mFWNQQICS7ANnskJgIf3lMoxbd1WXSiZxaJfNHK9G
	 gfDyA9HeaeZhyAZl5399Mf7lyYm+fciflLxOxlKKuEaFrDUoYw50Rd/zLEJGzhoueaEcP
	 fFg3He80xxrr6djSwkTvzedA0U3Mz5htBtipDvO1dFFiX1e2VuBdAg+LZR6Vnum+nWBuM
	 kz6TfrPni5ubUPE9ow00WJ8JRQkN5lsmhCpNoP9UsDXQyYh42SnaJ4zWjsNA5C0Dnjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BaWgQwCI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B9W6XdFJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7360E606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7360E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BaWgQwCI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B9W6XdFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
	b=BaWgQwCISM2qp4STtbdyw3wmhy1+QWoI2P+YFkv5u7Y/hG8SoaoZI2WNXxA6I8Mmec58M9
	3c8wyivC8qukO9mYRt8bxBUXr0pT76H90CzUYZIOjn4cCBRV3cuVIF1kfvXEjO87PltWyI
	LvxqhaJMMuIYntg88nkM2Z0vUT+FH/c=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-6-EW1Xzo1-MQij7YODvNFAOQ-1; Thu, 17 Dec 2026 04:43:08 +0000
X-MC-Unique: EW1Xzo1-MQij7YODvNFAOQ-1
X-Mimecast-MFC-AGG-ID: EW1Xzo1-MQij7YODvNFAOQ_1797482587
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3a3eeb9daso117601e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482587; x=1798087387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
        b=B9W6XdFJ5rlYd+YFfriJYf1DY9evMwxKP9AnfEU/ZTtMAYQdsyu42y7dDu5AH2Cv54
         ptbSVXWmyRFKjJucu/E+3fRBYB+JRB5fTp0LCaZ9c29ShLTbi9B5QDC055X9BqvkRooz
         zjVCTFTQT9wXoGcJkEyP9147yw3e2F/sLgToktB1iVhLQTBXVsdTOYdkN83xzGtdmPVm
         XbsF68DSTy1VQb1sJxojDPz6sISj8wXd2weDM3guUOalvdeUbG/9581BTozOHGKdG+WU
         GFGzY0e/01WT3ktkTouQkyCTOLRIqeKegw9gHGNW0LXbam36eGpF2TTH2y0xOsdSo8L2
         29HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482587; x=1798087387;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
        b=FPXnfei9rxG3O3KRtmmi182w3QTgIgNr2viXLkFWDRkXxJue6C4/LADTouLJYQ8gMr
         YJ1nYxomkOXzKUJv7OLBfsm++pYbHE4BWgngB/o57q3peQa3r5gTQcI9YJ2t8/qzZ73W
         ML4Q4OFomAZ7xj+1velhIWUVDj//NxYEdSsEPqt1kVZnEvCEZiJsQIdcM5RCvHDvkFl8
         D/sz7mYBLjkkj2pCzUDf9JBisp/QufdQAz+MTzkMUyLB0YZAnquB57EWIw6izJRphmBy
         mk9xi4G2dqGnXGnu5TNyB1t8yORnWdzXYS8d8jA9cUkEW5/AlkAHBegTFa8+uGVDFEmT
         d3OQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ1mAoDgudZ+ktY8HHzJTbrwS/crMw8iPxxNWDzePTvi01WhJI8QCUS/S3b3eV7uMP9JcgSKT7TixdiqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEusHjgTYAhmbxfaVtJSE1rvqU6CxoAVAPcKgfzhSj/ICMmW2BK
	f/iv4X24gi6Xq8jy+9B2VW7sehViLoQAP1yRuT7UYdKHOZY97WMdGgCT1TPRw6g8vAR8jbeaotl
	vJKIvg/vC8I0U9A1avRyN4OyYfrWxBSA23c5kYrOjh3Leg0pbRT+vL3PIq8QWADF7k9Ta6dlteS
	c=
X-Gm-Gg: AZFdTZe9Q1JtiW07pFS6/FzcHi6v9U0iZ7eS4f9VxUvLBGNjegEAO8ZfjPqwX+pL1ke
	4fzcH5IFodVF8XOxRVTqQ/WoBcNBTdWJCKD4EvVmVZwKB5uteFkOD71bOBLduMEN4TCJfb4iOjJ
	iG6IIHE3xWVzfOLGW8DUxCVj1SIvSy85925QjHeTGTEYGg235W69wW3Z+PuUKqUDRR+JmbupT/j
	JgyxJB0lo8ee6zTXK1R4i0+AZndk5yAHZXMrLIxVVO5WH1f0k/RRhhiJ5r/X5HCcvVllfrpNYFW
	AEz3mygJkY8iJXozHPMLoHyQdwvmJRqyCjKD8X/BIns3jxWCL5ngYFk5EY7HJuRrkeHTF0Zf8Eu
	KO/UzdkUlSThc4kYrtwyE2M31445U8UqoM6pbyNU1f0mGcY34Liw6XHrYDcvvp6UdWZj5wBY9dV
	Up7U27
X-Received: by 2002:a05:6512:2308:b0:5be:536e:cfbc with SMTP id 2adb3069b0e04-5c55aee98c6mr166038e87.17.1797482587002;
        Wed, 16 Dec 2026 20:43:07 -0800 (PST)
X-Received: by 2002:a05:6512:2308:b0:5be:536e:cfbc with SMTP id 2adb3069b0e04-5c55aee98c6mr166031e87.17.1797482586543;
        Wed, 16 Dec 2026 20:43:06 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:05 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 10/19] lib/test_hmm: don't invalidate the page past the end of the range
Date: Thu, 17 Dec 2026 06:41:59 +0200
Message-ID: <20261217044208.3464597-11-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mika Penttilä <mpenttil@redhat.com>

The last index of xa_for_each_range() is inclusive, so
dmirror_do_update() erases the entry of the page at range->end too,
which is outside the invalidated range. The device then faults that
page again; for a device private page that is still mapped only by the
device, nothing maps it again and a later read of it fails with
-ENOENT.

Stop at the last page of the range.

Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 63226caea5da..545e4d39e621 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -315,7 +315,7 @@ static void dmirror_do_update(struct dmirror *dmirror, unsigned long start,
 	 * Therefore, it is OK to just clear the entry.
 	 */
 	xa_for_each_range(&dmirror->pt, pfn, entry, start >> PAGE_SHIFT,
-			  end >> PAGE_SHIFT)
+			  (end >> PAGE_SHIFT) - 1)
 		xa_erase(&dmirror->pt, pfn);
 }
 
-- 
2.55.0

