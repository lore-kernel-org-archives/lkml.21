Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669846;
	b=lfaMnWsBAzPzbvThjqrrFFm/bp+KIAULwg6SHmSWimEAaK1P2tYIGCopHM+8Gf1hnXSS
	 jC2hXbUEdgxMzFFMdPKgc307Hpl8VXEPqlxWXtsAC9gb1ddiDrTGShaX4YF84MFGYsJRF
	 j/lKW4UuFvxcYYMcrPTsbboX6u8LF8fEeUgAKrJ2IeUfKycvw6nDoO34Iy9KvedxtFC1k
	 s4PkKTfmBRXo84FhPlVIUOR0JKZVJPb1Er2OuPQzWCFSYY1Ku7pVd4bmVFP6CJ1hjIUoD
	 7H7HUHysOOZ6K8avlNoQYKV1xJ35nBRRUdr2Hqevv3qq/8qD7vG1bsGiH8HopzbilXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
	b=ty3HlypTHY7Mq9GWD0dU+oZNqEG0uop+Hg24DD04TyK7uRTGAp6aMiIImN98ErD6swjs
	 nEtaHfH3PkLChqFUc57Z6BAtYM1Vi7Oqc5+DbGKFS3VFWioSYlVaaKTbqKoOzhYhMOpNS
	 C17RWZmnC/8CynncLEP8E9fnAHi+AHmoY0D8VM7sDesYsPKC40tAnUuovhahjBaO7gvW5
	 xlbfklrPLmTYzO//9wCh+28EL6x1duzKqg5mh0UREDZvs8GQg0gAslpfwU7nURs6Iv5C0
	 gU+sE1Tk77DVgFQtnK82goymUsn66i/FKBuj0jIO0OWqKjE9buYyVg0iRt9BDVXguqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crusoe.ai;
	spf=pass smtp.mailfrom=crusoe.ai;
	dkim=pass header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=Azpgxtpp;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E08606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crusoe.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=Azpgxtpp
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5623b93f4bdso38441061cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=crusoe.ai; s=google; t=1798669845; x=1799274645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
        b=Azpgxtppk7vgsKbzGjd5aAqbZblbh2MtoRZyoYCYMV3XgRCPKA/14B+eOXmlL4v16h
         H/Q3GgbeEMgl9F1zl+WSwrUzZltvLHfJhmZVLk/yYlyUxz3fTvSZTKTl+U0bySkHRZh4
         tqPvgdchKnYsiXvwCdit3XhEaZp+5OcwR9q/sb/6Hl9+8L/r7wpxk7GmDRnpW/XhqQPn
         U3/5A8QGvjoqqoYF9gLg6EorW5yWzNrSCfxA96gBD+7fzVIpJsV14e5QrR7SxV9YYAlU
         8penym3uT0lviU8tBCxMKdwmY1/bow/1Fw4GWBRMq05ncVLQ0uAYVSOcaTrIFK2NsMOT
         /feg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669845; x=1799274645;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
        b=hVOVz7GfJIRbt/hHKSpDOCqZS3SBDJ5kctKFIaeBEDlxfqjNZlGXp6Sjz9wBAL8UJe
         vQgHfKR24f6UvsQm78RiIXRjIGupXrFJ1ZMcV03lZqvEMtusuNfMKrh9OeEnAn4qShFI
         VXt2kE11gQMpnsT0Etld6n7Bf8mYnfxJkK+lbqjDuCY4cLaA8pwts9DOIksJHYLIeWdb
         mxPZzqZf6su73PJU8vKItXz4NP2WKtzGC5Dpyn4tjdTVzn+dgDOYxMtQ2Cw5TI4ar0+H
         JkHWRhuNM24ybPQWUoTWiug0/WzC103wTgdHeLV4HGb/i0E10ypD4Eqc2uB8YWc9cS+N
         YlXg==
X-Forwarded-Encrypted: i=1; AL+hErEqujRtOhKO05NW2P+SCs9cKtCN5DEaeaYab+iMu/Dz2PH9VMlSi2AoFCh88pRacOwY1wt3lDWneTq12AE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn8kimTEn0i6nDADsLBVICjYhy92MupJL1Fk3lwqFIdZONuOM2
	e9dnu8v+Zna5SwJrcIz8Y+hVI3vTgjJhNbZblsFsyQ9H+THspxfLC0zl5GJULGcMx3w=
X-Gm-Gg: AZFdTZcC79MVrd/i7T3bIOjq3IhVgAkeproZ2XuMTYiLoeeHUYeIFvynE+8uyeZAbHB
	4Z3Di6Exh3JNP1OWEXM58BqooOBJAyaKSZk6so/4q5zzcDc8bv0K7h8Vf4kEyixl0dhF2CRn4om
	K5w8VHTYg2NSrH3ol9wNtIlgBk6A4AjblXYEY68vu1JObV++56c7QBfFh9g+9+peLhG4evz5M+n
	D+4BQ2GUlhTcXaGfNBrt+TyGPyL6gmFa+9GQg8tUjWEbR5vqyaVGzG1VfNjvuuRbdFEbdUnTrGB
	7OwFMMHxa5duL5lED6JZJyDxXtXDYfXVMeL3SM4ymDr1q0/A4iTPW6Eo9ReizmcwBQYVHQOAAYl
	JyRArq+L21e4FNboBAy/pq9cqrXc5TAoKSthRG0H3jqK5RbT2VTayr5jdxL1Son9XMILgZifwj8
	Jluw1HJkCoH5Mi9B3HAFXttIoLnYAFBX4wUfomINRx6Wmf5TxOvLTOU2CZ9Ws7oagnB7TLYjNKH
	bPNNMbMyTSTkkRGI0V1u4fO4a0PJtfUZU8D2698Z7E7UvfFuC4GwmVgD2r3mrhahjgTLipeJBk4
	Myzplqao6wwl2DrMPmqtCboo3OnmMZI74rQOb0R0s0ehkDOLR7SzqcnY2oK3/Idjduussme9K95
	cTKbVd+u9ijhXwj2v7zDlduVueJOw94/+JmXrin0v5D9i2T18iy9rhPVOKRax3SByN6QL+yKa6A
	==
X-Received: by 2002:ac8:5fd4:0:b0:55d:31ac:d86f with SMTP id d75a77b69052e-5608c943a13mr412978121cf.13.1798669844770;
        Wed, 30 Dec 2026 14:30:44 -0800 (PST)
Received: from MBP-Krishna-Iyer.civet-hops.ts.net (bras-vprn-ssvlon3939w-lp130-32-67-71-96-89.dsl.bell.ca. [67.71.96.89])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm274904391cf.23.2026.12.30.14.30.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 14:30:44 -0800 (PST)
From: Krishna Iyer <kiyer@crusoe.ai>
To: jgg@ziepe.ca
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	Robin Murphy <robin.murphy@arm.com>,
	Fred Griffoul <griffoul@gmail.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com,
	Mostafa Saleh <smostafa@google.com>,
	sjpark@crusoe.ai,
	yshi@crusoe.ai,
	schakrawar@crusoe.ai
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient contiguous range queries
Date: Wed, 30 Dec 2026 14:30:40 -0800
Message-ID: <20261230223040.13932-1-kiyer@crusoe.ai>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>
References: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com> <20261208194411.GZ1074888@ziepe.ca>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> Guanghui, I forget your motivation, does Fred's approach help you too?

Not Guanghui, but we hit this in production, so here is our data.

We run GPU VMs (8x H200) under cloud-hypervisor with a legacy VFIO
type1 container. Guest RAM is ~1.9 TiB of 1G hugetlb, and each GPU's
256 GiB BAR2 is DMA mapped too. On VM teardown vfio_unmap_unpin()
walks all of it in PAGE_SIZE steps with iommu_iova_to_phys(), i.e.
262144 translations per 1G IOPTE.

I backported patches 01 and 24 to our 6.17-based kernel and timed each
vfio_unmap_unpin() call with function_graph, 4 teardown tests on each
kernel, same host and VM, Intel VT-d:

  mapping                    size        before    after
  guest RAM, node 0          977 GiB     35.4s     18.7s
  guest RAM, node 1          980 GiB     35.3s     18.7s
  GPU BAR2 (x8, each)        256 GiB     4.74s     0.34s
  total, all 95 calls                    108.9s    40.2s

With patches 01 and 24 applied, the time spent in vfio_unmap_unpin()
drops by 63% (108.9s -> 40.2s) per VM teardown.

The BARs have nothing to unpin, so they show the translation cost on
its own. What's left on the RAM side is 6.17 still unpinning one page
at a time in vfio_unpin_pages_remote(); Li Zhe's v6.18 series fixes
that part.

6.17 doesn't have generic_pt for VT-d, so for testing I added an
iova_to_phys_length op to intel-iommu that returns the size of the PTE
it finds. Patch 05 is not tested here.

On Fred's series: as posted it only covers iommufd, and we (like other
VMMs on the legacy container) go through type1. Whichever API you pick,
type1's vfio_unmap_unpin() needs converting too, and I'm happy to write
and test that.

For patches 01 and 24, backported to 6.17 and tested on VT-d:

Tested-by: Krishna Iyer <kiyer@crusoe.ai>

Thanks,
Krishna
