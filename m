Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482596;
	b=4kHq5wWHgBBBllMaggbF9Iohtqao7okn0EZz/oFsVVXMPHWaDqJ8rDXEiPMDdSwAJiGA
	 DdwmxIH4nQdr6U1GAvO+Of7wWeqC3EYfqxcYQlQW18kgv62LighGkSiihf3d3TYDHXynz
	 c1ThBIyuQXWf1JhkZTCAdkv+2rrwU0GVMC0rArSHe8xDxLYpsU3WjrwA8ZBw+5r0P0qup
	 aEJn5WbTRaKWaQ3O9Zu0ccBE5WZ116GxVyrD00Ejqy5wXx3dOLpNrsAmymC7Pd7ndQM8V
	 S3rzFVrBz5s1i4r1TGZxeiLkuYxDg2lBFbpwgVb07PeVgZCjvS3Z+DswzhuZ4xD+Jhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482596;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
	b=VgpR6EjyvyLXUI7+Gj/Y0PdZAhY5AG2aluc62a7XG/hoigK2yFDvTgi5EuwoXGthMhXd
	 +6Ciyzu/whBtjMjofsba1zPQmur+pHLdhYIFTieqdHS2EWDZJvTu6UJdQ7Zuh9af/QfZC
	 7Q7Z0Ox8Z8NcqUDCFjEppjcuahxupzr/2JpVkV2kQ1jRM7g0TmoIrnAtBfWJux2c1W66l
	 zDFh9GN3q2HO+YijtLs/wcQVafyfFNlaxz2YPJNp3qp3qeTyqrOKUFa1XPGiYl93M5Zf6
	 mKDbJCNtTknRgDXAiukFuMG/djaUfdGBIYS5D8ZWGs5WtHsEKdlnj5xJUF0sR5vaIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NsYae7fc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OswUo5x8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02333606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02333606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NsYae7fc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OswUo5x8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
	b=NsYae7fc08Ti3H2JBhLcHAFO/AiPydzgCSSdTYREa72ydXw4D6ySK4r7CabmlM65QPiGc8
	m+IVuIrUCqjuK2OErFK90J6tAzgqFw5HnPL0O2b82mHdpB0GKTE82KicjXm9G3vACV+9Xm
	p3GgDkaTZl5451yIlPLYXxxbR7vqQwc=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-240-wE0g5oJmPPu53KAdGXKpNw-1; Thu, 17 Dec 2026 04:43:13 +0000
X-MC-Unique: wE0g5oJmPPu53KAdGXKpNw-1
X-Mimecast-MFC-AGG-ID: wE0g5oJmPPu53KAdGXKpNw_1797482592
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3b24a8b89so83273e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482592; x=1798087392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
        b=OswUo5x8hMqao8A2yIcR48SBAB+P0oArU4ap0DWliYv1poDr0OC+/SmnRADRYQ1wLP
         UlZQ/vlrliUS6XG44MmeGEdY0q8y7ag0eEZYEobDeq2o5OcFdNsKA3Qren+20vVkzGWh
         mr4RtA83fthSCJNSWPXfYeSk6XwjIDcZB4iMvCN29Veag0Ge89Xp9gGaF25W+rUme8Tp
         QHwITJUE4hjRtS0ZwSTpJRudlcPrxZ33ZlbB6Cpbz2S0iBIwiZKe+XaCp8NPcZxZDsYJ
         QdtxT4ZrZKzZLU5qMkBJHEkxIrIV4y+bW1FWpG1BMUzg96cZFBZImbWLIT2v5ecpKxKw
         aXnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482592; x=1798087392;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
        b=b/8QD6DUOLDZODMwZS5u/f6ohRsfB0PgYTPXBTbr3khSo5LcUPbVR2iPPcZODc+z6z
         HroKHb6SkhOcQxeVlw24l3AgCB9SDuDB+/wx8J140/lgVyT9AzUcyqR7wcH7VHWCnmNq
         n+9Af0Q9CysytVT4sWGqhmp/RdvlrF1BMVBexqS989X7ZAtCXMtVEpmOSOOfnqER02Rp
         OYDcfgXs24zkLjbHO7fZiOItSxPj27mmw9q9ur2vZ+FZ6NqthBNlZva3qJQAcSwrHwyA
         WhKjzcOZOGiSyZ0y+em9VqZWnbADDaR2V/JMRLeDqoz2Pjiv4Q2x9J/uIAGZZBF7Lf+Y
         f9OA==
X-Forwarded-Encrypted: i=1; AL+hErGzRE6zLkKgvwbmC6tzvQl+D8Gx+7bHc+HHYdRTnQ4SCuyyQCyfwRGMSaTRnlXm3j7ylKBJFKrHfCzmHsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOYiX6RL0R+yyTm0FEzicmM8/1NIT+T02Vz9Oh9VlkYb5KxmY8
	tfk/2tq6laxBMmXu3jLFkvuGT0CzmXJGNJEi96PMLRpaZilcaH0OkG6381TtamoRrirs613vBWw
	mOl/pI9PAlHU3ta/tAwPI2pR77patohiNA543UsgfGyG7bczPWMdn5iv9AdnIk6dY
X-Gm-Gg: AZFdTZeHWVme9uUt8DU5lL9rEGdTR4jQZfWyt9/2brnaxI1hbIH39ShA8OaeBQF9OFT
	YNKC9EmOVzdS3FSNY6igzBBnDLdTN/7uRrS0w17wiQPnAjTEl0vCXrbzXcv0FsU6k+zIgtbRAF+
	eh+GsAVf+Wt7Qx3LFgUHx/PH3o8GkStnhXxhts8SKBOlMpoKsI9T6TwFRQXLhZcpdHHokiG0KNP
	nUByGcU1GiFOxF5HMCVFERi96aQRH1KsZOI/ib9W9VcaVRF2k0GNDIDbJj5FdJPzF4FJjTZMwsM
	ANcyqhdBgtP7lWsrZPzZ78FDLs1f9Gbrny35UuSUqSyS8DPzmMmXtxCA9rWPguCs6jyWwWAxKN5
	AtNFrCLWjJjL+R5p+uiEQ5W2v4tZy3lEp+G4BIMdwP3qQilffXwpDtyA5j7P1QC+VPWC33ahJgb
	2GMO3q
X-Received: by 2002:a05:6512:3d8e:b0:5c5:1c97:6502 with SMTP id 2adb3069b0e04-5c55ac765a2mr169435e87.2.1797482591898;
        Wed, 16 Dec 2026 20:43:11 -0800 (PST)
X-Received: by 2002:a05:6512:3d8e:b0:5c5:1c97:6502 with SMTP id 2adb3069b0e04-5c55ac765a2mr169415e87.2.1797482591375;
        Wed, 16 Dec 2026 20:43:11 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:08 -0800 (PST)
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
Subject: [PATCH v19 11/19] lib/test_hmm: skip only a dmirror's own MIGRATE invalidations
Date: Thu, 17 Dec 2026 06:42:00 +0200
Message-ID: <20261217044208.3464597-12-mpenttil@redhat.com>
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

Every dmirror of a device skips MMU_NOTIFY_MIGRATE invalidations owned
by the device, since the migrating dmirror updates its page table
itself. But a second dmirror of the same device (a second open) never
updates its page table on a migration it doesn't run: after a CPU fault
migrates a device private page back, its entry still points at the
freed backing page, and a read through it is a use after free.

Record the task running a migration in the dmirror, and skip only the
invalidations of that migration; a dmirror's ioctls now run one at a
time, so no other thread on the same fd overwrites the record, or fills
the page table while the migration skips its invalidation. Other
dmirrors, and every dmirror for a CPU fault back, now invalidate.
Migrations back to system memory don't skip at all: the invalidation
clears the range from every dmirror, so the xa_erase() of
dmirror_devmem_fault_alloc_and_copy() is no longer needed. That clearing
shows in hmm-tests' benchmark_thp_migration: about 0.13 ms per 2 MB
migrated back to system memory.

A second dmirror reads the device's own device private pages through
hmm_range_fault(), and dmirror_do_fault() stored the device private page
itself, which has no memory behind it: dmirror_do_read() and
dmirror_do_write() would access a pfn without RAM. Map its backing page
instead, as dmirror_migrate_finalize_and_map() does.

Fixes: 7d17e83abec1 ("mm/hmm/test: use the new migration invalidation")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c | 43 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 35 insertions(+), 8 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 545e4d39e621..914dc212f53e 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -93,6 +93,10 @@ struct dmirror {
 	struct mmu_interval_notifier	notifier;
 	struct mutex			mutex;
 	__u64			flags;
+	/* Task running a migration for this dmirror, see invalidate */
+	struct task_struct		*migrating;
+	/* One ioctl at a time: none runs during a migration of this dmirror */
+	struct mutex			ioctl_mutex;
 };
 
 /*
@@ -172,6 +176,7 @@ static int dmirror_fops_open(struct inode *inode, struct file *filp)
 
 	dmirror->mdevice = container_of(cdev, struct dmirror_device, cdevice);
 	mutex_init(&dmirror->mutex);
+	mutex_init(&dmirror->ioctl_mutex);
 	xa_init(&dmirror->pt);
 
 	ret = mmu_interval_notifier_insert(&dmirror->notifier, current->mm,
@@ -290,6 +295,20 @@ static int dmirror_do_fault(struct dmirror *dmirror, struct hmm_range *range)
 		page = hmm_pfn_to_page(*pfns);
 		WARN_ON(!page);
 
+		/*
+		 * Device private pages are backed by system pages: map those.
+		 * The entry holds no reference: when the page migrates away,
+		 * every dmirror but the one running the migration invalidates
+		 * it, and that one updates its page table itself.
+		 */
+		if (is_device_private_page(page)) {
+			struct folio *folio = page_folio(page);
+			struct page *rpage = BACKING_PAGE(folio_page(folio, 0));
+
+			page = folio_page(page_folio(rpage),
+					  folio_page_idx(folio, page));
+		}
+
 		entry = page;
 		if (*pfns & HMM_PFN_WRITE)
 			entry = xa_tag_pointer(entry, DPT_XA_TAG_WRITE);
@@ -326,11 +345,15 @@ static bool dmirror_interval_invalidate(struct mmu_interval_notifier *mni,
 	struct dmirror *dmirror = container_of(mni, struct dmirror, notifier);
 
 	/*
-	 * Ignore invalidation callbacks for device private pages since
-	 * the invalidation is handled as part of the migration process.
+	 * Ignore the invalidation of a migration this dmirror is running
+	 * itself: its page table is updated as part of that migration. Every
+	 * other dmirror of the device, and every migration this dmirror isn't
+	 * running (another dmirror's, a CPU fault back), still invalidates,
+	 * so no dmirror keeps a page that is migrated away and freed.
 	 */
 	if (range->event == MMU_NOTIFY_MIGRATE &&
-	    range->owner == dmirror->mdevice)
+	    range->owner == dmirror->mdevice &&
+	    READ_ONCE(dmirror->migrating) == current)
 		return true;
 
 	if (mmu_notifier_range_blockable(range))
@@ -1194,7 +1217,6 @@ static vm_fault_t dmirror_devmem_fault_alloc_and_copy(struct migrate_vma *args,
 
 			src_page = pfn_to_page(page_to_pfn(spage) + i);
 
-			xa_erase(&dmirror->pt, addr >> PAGE_SHIFT);
 			addr += PAGE_SIZE;
 			copy_highpage(dst_page, src_page);
 		}
@@ -1320,6 +1342,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 
 	ret = 0;
 	mmap_read_lock(mm);
+	WRITE_ONCE(dmirror->migrating, current);
 	for (addr = start; addr < end; addr = next) {
 		vma = vma_lookup(mm, addr);
 		if (!vma || !(vma->vm_flags & VM_READ)) {
@@ -1348,6 +1371,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 		dmirror_migrate_finalize_and_map(&args, dmirror);
 		migrate_vma_finalize(&args);
 	}
+	WRITE_ONCE(dmirror->migrating, NULL);
 	mmap_read_unlock(mm);
 	mmput(mm);
 
@@ -1371,6 +1395,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	goto free_mem;
 
 out:
+	WRITE_ONCE(dmirror->migrating, NULL);
 	mmap_read_unlock(mm);
 	mmput(mm);
 free_mem:
@@ -1634,6 +1659,7 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 	cmd.cpages = 0;
 	cmd.faults = 0;
 
+	mutex_lock(&dmirror->ioctl_mutex);
 	switch (command) {
 	case HMM_DMIRROR_READ:
 		ret = dmirror_read(dmirror, &cmd);
@@ -1676,8 +1702,9 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 		ret = dmirror_read_unlocked(dmirror, &cmd, 0);
 		break;
 	default:
-		return -EINVAL;
+		ret = -EINVAL;
 	}
+	mutex_unlock(&dmirror->ioctl_mutex);
 	if (ret)
 		return ret;
 
@@ -1820,9 +1847,9 @@ static vm_fault_t dmirror_devmem_fault(struct vm_fault *vmf)
 	}
 	migrate_vma_pages(&args);
 	/*
-	 * No device finalize step is needed since
-	 * dmirror_devmem_fault_alloc_and_copy() will have already
-	 * invalidated the device page table.
+	 * No device finalize step is needed: the MMU_NOTIFY_MIGRATE
+	 * invalidation of migrate_vma_setup() already cleared the range from
+	 * the page table of every dmirror.
 	 */
 	migrate_vma_finalize(&args);
 err:
-- 
2.55.0

