Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256967;
	b=gwiw0ukcutui8NecMr8cltbd+uzGOVtt6w7rNg3aKs5IH1BLEk6hNsZ1QhEd6HtTHuyH
	 dv8RyZocLG8aL8AdLXTJo+a0SKhpJVAQGh4QPDCgjkk6hU6cQb6hw89ulr/9aqxbzewmw
	 s9sJyWGTHQlbRPVwQJfLWzye+OyCXyNCecxixOaG6YhMqEJmweTptqOK553aHweW2sIO6
	 17qAtIl5B8eiL4qTmdT4MJL20g7Qg0pU7sDgbHxcj28NyDnXfL+2DGZhdh9x3tpyeSfW7
	 XTQluQHy9a97+heAaQZY8MN8gzNSzKk6AoGZjwoY1Unmu/CRziPk/uEfDygh1EAa76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256967;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Mailer:X-Mutt-Fcc;
	bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
	b=MOxMXrEorRUg3xrZBuxT5BNPut0Ppt9O4jRzGBjPpW5Kn/Glwi9HSNvJIl8dw12qMDkG
	 V/PheacEiMHpP0QswUq/g3K4mnPxgKDl3KfpaoIkjzAz9AMwRsI4+C9B5WezUXRiVXNbr
	 nSqsH/9eYR9brXmUGKSv27lwZ3EhOZ1bcdINIsiSzPGdBdpMe16HLWb/afzp8G+pkTg2k
	 9SL+hBsb4tVs4dpymaZZDsTmbXCJSaqtiWdoh3th/6LY+ozmeMkmuLO6Mk6om9/I9ScJI
	 7JPU3oWEvtzexjdXoNXfMNHZbZjHnkZL218yz24+yCMzUojX7bZKu91xgC71Sgv4bbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=alNmckpg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UEQZ7okr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C315606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C315606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=alNmckpg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UEQZ7okr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256965;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
	b=alNmckpgyDln4KSP5KYcXzn2L1YQiKVccb1AKnCcD2u6baW7X52kvalKvEvAcCOJsQXz6F
	kT8T/EgKV9U7j0R/NDUnIVYGv4BaZOGT+lVqgObmDOaZZgod3Rfq+3pE+l2gHo/oWl828D
	47tEjc6MgzMd/gOhvQYcit98WXkH7J0=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-moNm8fopPsWvFo58bzrsnA-1; Mon, 14 Dec 2026 14:02:42 +0000
X-MC-Unique: moNm8fopPsWvFo58bzrsnA-1
X-Mimecast-MFC-AGG-ID: moNm8fopPsWvFo58bzrsnA_1797256961
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5be5c404468so1282478e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256960; x=1797861760; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
        b=UEQZ7okr5QKhwFqovyJLolNEtRR9Xgl5ZeOUzjQ55HAoizM29CCh8RO+0sVbMWkMCN
         OD/OBhTBCaSvR3URxxWED3AX7cXMHwU/xaWSZWOq1fdUZjPmAGm2EFlGs5Mp3ni7xSZc
         WFSQZvA3kpuNePxgSbPFVDonfMNmM/DMhS6g8mj5ymnFINIhwhGscYAJqEHTZ7uquvFO
         ipgUdxSO/qUBB+Tu21lWIMVCjip3KxAYI835cBnufBRlvOp1jbiiybBESK6g4UrBEzDo
         su+scM+9hE4jI2Oo6WzMuxi/aA2aLDUdfNAjn2GOotktoOO+sQLbgcQ94jIXtSqQBtWI
         EeCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256960; x=1797861760;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQNrCLhDNqonQAaWiIVnTJl6W8fYejXbUeaRJVQldMA=;
        b=FvKFHIPdrQzQ4+qsNabdsDM6IOmTF9RxHLnDjwPjArPp98eE2FvPQ1PRxgzQKB6qei
         0rni6TPTOVOU9emLp2mRnk/jb8M079TaT4UnGcpoq1CndIgOhtggQvjNQ3vQZXtlzx2I
         tYNE5mR9eUh2kfPuN3I+bj6aNGWwd6RoMDEp0Dsq60aQ93X/em9d4ckqHEqHCHe5uW/5
         tDPJhW1/JwdM+PAHWWopjQoJnJB9qVivQHZ5PY354NLZ/lGWnr+qb3vyeLrp9fBkzYTp
         LA3qcJaDoA5iCiW0+MBl9TDuk3pF9gkyZYFhzEkPGwrmcD2lv+irnXsRO5jHXFvwhT5o
         NNQw==
X-Gm-Message-State: AB4q+uE0B1mXST1ZbqQSjoECKJsrQXLURPM4L+Rgt3qEDiDNXqc3Ld3U
	ZxsR2MrIQ/A95QgpEQc4fMBBigk8Htv/eM8L4IcnF0kjziR5f3yWemu/9p8+kI58vBsGebYDm2Y
	wA4h/o1Rl1kWZMwfBrp9g+yHlkfLr98Y2XPF4p+SdN8m8mzFgb/jNvXlgBoDPBraA5Tb4VdVul3
	j7LuPjGSJ7CUwAj/TeJLj6svqzgdVmcSmSeLfFJY7ubDE=
X-Gm-Gg: AZFdTZdd7lFa0mHFjvIKbpkkCG9+OH2IRGgB/pkMLYo3EiJF0LNnTGaOCmkdZRZOSwc
	eybTfjnjz3wyTcl087Q0+V6C0nfoTsSJARI89kVurS4pgdh734u/mvE4JQ3JRntF3AwlZGmdwtU
	LcyceocbNTtoCIUU3ln18g7tjy9jcjNog1NJqDK+PN5GOHo0oxZWLWekD5C/29tV8G0T/+JLUI8
	acevMRUjrURjyhwkURA8uhetyHXJoOfYBNVzKDg+l7VoquHEPFcUkqE9tYlJVCGTa7SEGVUrV+O
	PyIYsbfbuW6cNQI4S4Kyoqh4b+5p0pGUU4GdrpQAdTWf/aGjYXah/3hnS1KslMchJs47ZIgFRsY
	6y2ND7hzh18uZZL6oRYJFtMbqeSGfjiin452+DFJR7g==
X-Received: by 2002:a05:6512:34c1:b0:5b8:f0d9:98cc with SMTP id 2adb3069b0e04-5c52cd4f507mr572544e87.61.1797256960208;
        Mon, 14 Dec 2026 06:02:40 -0800 (PST)
X-Received: by 2002:a05:6512:34c1:b0:5b8:f0d9:98cc with SMTP id 2adb3069b0e04-5c52cd4f507mr572465e87.61.1797256959430;
        Mon, 14 Dec 2026 06:02:39 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d16cf51sm9773734f8f.45.2026.12.14.06.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:38 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:36 -0500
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
	linux-mm@kvack.org, virtualization@lists.linux.dev
Subject: [PATCH v12 00/11] mm/virtio: skip redundant zeroing of host-zeroed
 reported pages
Message-ID: <cover.1796055726.git.mst@redhat.com>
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


Many hosts immediately discard each free page guest reports.
This means that re-zeroing them in the guest after allocation
is redundant.

This series lets a page reporting device advertise that its completed
reports guarantee zero contents. It tracks that state through the buddy
allocator and uses it to skip clearing freshly allocated user folios.

The series is based on Linux 7.4-rc3, commit 666539eecdf4d.

This is the first part of the project. Further hugepage support, along with
the init_on_free and FPI_ZEROED additions suggested by Matthew Wilcox,
is left for follow-up work if this series is merged.

Patches 1-2 add PG_zeroed tracking and the page reporting device's zeroing
guarantee.

Patches 3-5 skip redundant zeroing in the PMD THP, order-0 (including
x86), and mTHP anonymous allocation paths.

Patch 6 adds VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED to negotiate this
with host.

Patch 7 adds a flush parameter with an approximate reporting budget for
deterministic testing.

For a 512 MiB anonymous allocation using MADV_POPULATE_WRITE in a 2 GiB,
one-vCPU KVM guest, ten samples per mode gave:

  task-clock              feature off          feature on
  PMD THP                 229.0 +/- 20.0 ms     74.7 +/- 35.8 ms
  order-0                 336.1 +/-  6.5 ms     99.2 +/- 19.3 ms

Assisted-by: LLM

Changes since v11:
- 4 new patches 
  virtio_ring: add virtqueue_enable_cb_delayed_max
  virtio_balloon: submit reported pages as individual buffers
  hibernation: clear reported free pages before saving the image
  hibernation: clear zeroed free pages before saving the image

  to address code review issues. The 1st 3 fix existing issues and have
  been posted separately, including here for completeness.

- Fix DEVICE_INIT_REPORTED with page poisoning and init_on_free.

- Make the flush only accept 1 as a value, avoids integer wrap arounds.

Changes since v10:
- Rewritten along the lines suggested by Matthew Wilcox [1].

[1] https://lore.kernel.org/all/aiePVsiV-w-IZ8A4@casper.infradead.org/


Michael S. Tsirkin (11):
  virtio_ring: add virtqueue_enable_cb_delayed_max
  virtio_balloon: submit reported pages as individual buffers
  hibernation: clear reported free pages before saving the image
  mm: add PG_zeroed page flag and buddy merge tracking
  hibernation: clear zeroed free pages before saving the image
  mm: page_reporting: support host-zeroed reported pages
  mm: skip zeroing in vma_alloc_anon_folio_pmd for pre-zeroed pages
  mm: skip zeroing of pre-zeroed order-0 user pages
  mm: skip zeroing in alloc_anon_folio for pre-zeroed pages
  virtio_balloon: add DEVICE_INIT_REPORTED feature
  mm: page_reporting: add flush parameter

 drivers/virtio/virtio_balloon.c     |  78 +++++++++++++----
 drivers/virtio/virtio_ring.c        | 127 ++++++++++++++++++++++++++++
 include/linux/highmem.h             |  31 ++++++-
 include/linux/mm.h                  |  29 ++++++-
 include/linux/page-flags.h          |  15 +++-
 include/linux/page_reporting.h      |   8 ++
 include/linux/virtio.h              |   2 +
 include/uapi/linux/virtio_balloon.h |   1 +
 kernel/power/snapshot.c             |   6 ++
 mm/huge_memory.c                    |  11 +--
 mm/memory.c                         |  10 +--
 mm/page_alloc.c                     |  43 ++++++++--
 mm/page_reporting.c                 |  33 ++++++++
 13 files changed, 347 insertions(+), 47 deletions(-)

-- 
MST

