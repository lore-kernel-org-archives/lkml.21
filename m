Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270694;
	b=RI6oXQclJi/h9ygHPRmxymoKwy8neHlDS2Wg2oo1QyvZ3tbvX6e5mwSQHtp72fJc1bd9
	 g+Yl1dCSeZHZFwUSUcBbx0UPtYZ2BuvQJEKg9cLudwsJVJRpbMZDfDynSiG8DdTT3+Fl3
	 N8gPtkFyJBPU38lnfKhLwURwSpMv/wRy3cBQ4uWXEJ0PvzKFsbInwzNnvon7TpXwWxbKU
	 9Pcc1yq5WlXYQAyQY1n85JGm7/kpjsCQN4cznJfSd3VI7TSLZmzHF1bZk2oDiziE73bdd
	 VxdtufqyUPQ/iMTVR/SWtRylbgPvsUjAc+TlKK/YdQYUNzT59Djm1IjjQXrPo+KGxwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270694;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
	b=UIHsuehFfXbFajKRqIsD+Y23x+EbLFV3wDNf/JKpqc/IOQKTu5FGdSG9E4HZ2nMQv8ui
	 3rylLaKuhXJxbl3gGZorzodMGFwRy35VeZJvUVmXVMX/g2KVapwFxFq9GLcz2/fUrEp6m
	 cv273fegHQHpBLR/TxWUQKrXWqIigufusrZ/Fqc39fmC43xr1tD9jZXqowFjF1YRY6wck
	 ix+7mmWJm/5DrwigjdzU7a1Mcztn371xmJX+3LroXOXGR0JWom/ONYk9MrsPe3g4/Iv/D
	 Y7G9xJo+Fs+teiPOHay2k9ewAbgbhsRCXxWp96Gigm6sqUFLrTSJtvxAYsfb/lMQKDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=So15mbpB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gftEimYr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE28606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=So15mbpB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gftEimYr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797270693;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
	b=So15mbpB+nCh5NQu0GS5m5X1PgeQg/MDSdL+fedjYGa7cOucVWkTxTCho/RwM6+yh/RrXG
	CsVkg6H4k2V6d1qu61eacHA5sPptwjPNyvg8gods5sFv4qT0WmH7TJy38atr77crj15Ae8
	9ISyDteFuO4ogKsyx4mp6hCq5N1b4xc=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-634-JqsjU7SBNZufhju2BjGc0w-1; Mon, 14 Dec 2026 17:51:30 +0000
X-MC-Unique: JqsjU7SBNZufhju2BjGc0w-1
X-Mimecast-MFC-AGG-ID: JqsjU7SBNZufhju2BjGc0w_1797270689
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55867a4809so86208366b.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797270689; x=1797875489; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
        b=gftEimYr/p8WQOBEdM37jqNvmwMC8EMB5V9zs5w2rra+tBWYKroiHLKkIzxnEkU0Xr
         JGcdbKVnSjpxC4+v/uVnRTyqe7WacRH8F+KBgfJPGqRcPyG6JsOy/+oViXycoxnrA8o3
         Pawcx3zTA7HhohiyWhe8Azx9WSFvq4Y75ZA4er5l3W7VOIcQdVVMlTx1vKV+PUGgC+in
         b+UWrV25h3idDJKLgXaZJdN0tw/0Ns+I9nvsUvL8RK68k/0b3B8X75S1yDiOVNHIlT59
         269GazJFaH6yCPVmlq5wIO46x1wxuhM+mkq9B0SIpMH4lkzCdJp08CrCxsbNXGpj8AC8
         +OYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270689; x=1797875489;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMAwP9Y3++Ka8AK0tr8pZJs5vkry6jz69LAJcMzpgBQ=;
        b=DRHEbID8AGcR1BW7twW0ND7sDS53VPPLVdk20MZDOVzSRxQXyZxSLIusalfrs2PR3u
         935uBytwtHAnqvHz6Ss0p/lgonf8h2JdtE1Wy5eNy9guWL2cymfY2Mscg2TnskPSUvda
         4OiQXc+Dnzzu6u8fo2rbja5SjdbVGAU2tHiVt5jpI4/F4uyb5U2+uta/JudRQPp82q5l
         uzLTNkqMfqbHoJmGHOCjba9uqvi0XYxeXPihQJ6W+HvcQZeoUSJ3NCkrWuAc2rNRVZMb
         34IQv7CeZjDMm/+7Yq2DvorkAi42qYAkUbo8LlFhKoPu/mo22cUGeUQJU8BxnMxpfk6I
         pwCg==
X-Gm-Message-State: AB4q+uFJt55qjyRxt1kD+FeNVsTauwXFHqrkXSE0jwY9ArXdz+G9eK0a
	i3vLbZcRPqnvea0xhli+SK/izy2xE0d1k2gNJabQnMCr5TYVVMrNEguC2OF+JTZoEqKXxChSLp7
	8yVQXCrlWJlI2ah0RiLJrFiMt6GeNmiPPzt1UsLdw7yoWpj3KnGe1uIUb3/KI59vP9+njGZAbXj
	/G/hs58AjUL58FTyaIbHFF2H20oBGw7LilTvXJVIb5ZNY=
X-Gm-Gg: AZFdTZd3w1Q4TFbS41K0Av/f+QosNsRdBZutm2+f0bIjUzkKz4xuVs2K4oX7g2gk4RB
	4zNurNzM1u86o1Wor3Ip47uA8eQw/tEua7jibK54EXVhRW5mHPGIIl2oyo2BpimZ0myS91UBCZe
	x/FLKQr4HXEDYMCisyDYdgyN+bOqZHFO6GIpAbaFE8ctys0lXAFVTsMzGKz7VPxie+9K2g8cVmt
	6cnTvqWzL7dnDN8r5tlFMN1NxCMnVwxqmrXD5FWTdWIwz5ZuUsytOdUCfbzE8z3IGnsNg2fE36M
	etJFhmhxiXvMNXjVYvjjgLl/ZK+jXDb1uB+eT/9HE7dR+xzgkVFWaFUfDr/S0+ZshITa42lZFLD
	y20Yl6D5RsQKuGx+Jr5c7hFdQp83lVbpfLCPbrJzcxQ==
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr441132366b.5.1797270689163;
        Mon, 14 Dec 2026 09:51:29 -0800 (PST)
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr441128266b.5.1797270688478;
        Mon, 14 Dec 2026 09:51:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181710esm207629066b.81.2026.12.14.09.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:51:27 -0800 (PST)
Date: Mon, 14 Dec 2026 12:51:24 -0500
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
Subject: Re: [PATCH v12 00/11] mm/virtio: skip redundant zeroing of
 host-zeroed reported pages
Message-ID: <20261214125029-mutt-send-email-mst@kernel.org>
References: <cover.1796055726.git.mst@redhat.com>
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
In-Reply-To: <cover.1796055726.git.mst@redhat.com>

On Mon, Dec 14, 2026 at 09:02:39AM -0500, Michael S. Tsirkin wrote:
> 
> Many hosts immediately discard each free page guest reports.
> This means that re-zeroing them in the guest after allocation
> is redundant.

Ugh, looks like the decision to make "minor" tweaks at the
last moment before posting was not so clever (.
Pls ignore will post v13.

> This series lets a page reporting device advertise that its completed
> reports guarantee zero contents. It tracks that state through the buddy
> allocator and uses it to skip clearing freshly allocated user folios.
> 
> The series is based on Linux 7.4-rc3, commit 666539eecdf4d.
> 
> This is the first part of the project. Further hugepage support, along with
> the init_on_free and FPI_ZEROED additions suggested by Matthew Wilcox,
> is left for follow-up work if this series is merged.
> 
> Patches 1-2 add PG_zeroed tracking and the page reporting device's zeroing
> guarantee.
> 
> Patches 3-5 skip redundant zeroing in the PMD THP, order-0 (including
> x86), and mTHP anonymous allocation paths.
> 
> Patch 6 adds VIRTIO_BALLOON_F_DEVICE_INIT_REPORTED to negotiate this
> with host.
> 
> Patch 7 adds a flush parameter with an approximate reporting budget for
> deterministic testing.
> 
> For a 512 MiB anonymous allocation using MADV_POPULATE_WRITE in a 2 GiB,
> one-vCPU KVM guest, ten samples per mode gave:
> 
>   task-clock              feature off          feature on
>   PMD THP                 229.0 +/- 20.0 ms     74.7 +/- 35.8 ms
>   order-0                 336.1 +/-  6.5 ms     99.2 +/- 19.3 ms
> 
> Assisted-by: LLM
> 
> Changes since v11:
> - 4 new patches 
>   virtio_ring: add virtqueue_enable_cb_delayed_max
>   virtio_balloon: submit reported pages as individual buffers
>   hibernation: clear reported free pages before saving the image
>   hibernation: clear zeroed free pages before saving the image
> 
>   to address code review issues. The 1st 3 fix existing issues and have
>   been posted separately, including here for completeness.
> 
> - Fix DEVICE_INIT_REPORTED with page poisoning and init_on_free.
> 
> - Make the flush only accept 1 as a value, avoids integer wrap arounds.
> 
> Changes since v10:
> - Rewritten along the lines suggested by Matthew Wilcox [1].
> 
> [1] https://lore.kernel.org/all/aiePVsiV-w-IZ8A4@casper.infradead.org/
> 
> 
> Michael S. Tsirkin (11):
>   virtio_ring: add virtqueue_enable_cb_delayed_max
>   virtio_balloon: submit reported pages as individual buffers
>   hibernation: clear reported free pages before saving the image
>   mm: add PG_zeroed page flag and buddy merge tracking
>   hibernation: clear zeroed free pages before saving the image
>   mm: page_reporting: support host-zeroed reported pages
>   mm: skip zeroing in vma_alloc_anon_folio_pmd for pre-zeroed pages
>   mm: skip zeroing of pre-zeroed order-0 user pages
>   mm: skip zeroing in alloc_anon_folio for pre-zeroed pages
>   virtio_balloon: add DEVICE_INIT_REPORTED feature
>   mm: page_reporting: add flush parameter
> 
>  drivers/virtio/virtio_balloon.c     |  78 +++++++++++++----
>  drivers/virtio/virtio_ring.c        | 127 ++++++++++++++++++++++++++++
>  include/linux/highmem.h             |  31 ++++++-
>  include/linux/mm.h                  |  29 ++++++-
>  include/linux/page-flags.h          |  15 +++-
>  include/linux/page_reporting.h      |   8 ++
>  include/linux/virtio.h              |   2 +
>  include/uapi/linux/virtio_balloon.h |   1 +
>  kernel/power/snapshot.c             |   6 ++
>  mm/huge_memory.c                    |  11 +--
>  mm/memory.c                         |  10 +--
>  mm/page_alloc.c                     |  43 ++++++++--
>  mm/page_reporting.c                 |  33 ++++++++
>  13 files changed, 347 insertions(+), 47 deletions(-)
> 
> -- 
> MST
> 
