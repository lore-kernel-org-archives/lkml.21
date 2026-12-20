Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778944;
	b=GMqwVKpDeWeHs7gG6OFGWQ1oCSPRB2VQBjDkfXJvpX3OMKV9+IOA+VjvnOcL4ywinGnr
	 iTIkT7iTcfJP2l5reBN+6yyeDjqIQJ3dcpp33UMT0fX4BIxdFesQIjve/L5ol47lOC/BH
	 gVXLwgVjGN4jIhg1iFLZQwvy44Vx7+Og8FgWpD0AK6tyQpLkhpf5da64T77MREeHlDRJn
	 HTkdET5J+BJW4pa4mJyakT+Vwc0Hq3FQsaeo109/rg69+tHTmdkfNYpM0DtqbghG89gcf
	 bKMS5wcFW6osQVx95C7x9Za7OTQmCRD3EsZaJf0PFCPWAvyeBRhCRWZmR5em7dNkLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778944;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=hcJS1kbu6gcnfcJCKrhV1jUlVT5UFQnejLyCMCs/zIo=;
	b=21d7DyDbihIW7ddwBKkaV8cCRY2AjFyXfo7Z1rGlLQwTjso7Cxh+x2nQo/d+msm+iwUA
	 Z6gWnER0F48Okha5Tlgp6jEdVDWlw6COZLKR5ntt1EHPWlMHnlWxALnGgMpDgvqxcbHvO
	 g0yVb9G/RfZ2WTfIhaJV6T7lTz/2r8I8aLaKf1HwBgUMY/sUEbttj63KiaIWwkmvqSJFD
	 0WLJlCLjUSxDWaJAwf88y2+Pipo6q1POIW+u6JgEYhP/1JjUWOpe5SUi6mck9IyG88uX4
	 cWM9/uL7CXR3rvr2CTfksDgGl47O9U+JeLmzfaY9Tlw5F/MFgtY9WH1UKC6ygnlA4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=danielvonmitschke.com;
	spf=pass smtp.mailfrom=em901383.danielvonmitschke.com;
	dkim=pass header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b="G/crgy+3";
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442A7606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 442A7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em901383.danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=G/crgy+3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=danielvonmitschke.com; i=@danielvonmitschke.com; q=dns/txt;
 s=s901383; t=1797778942; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=hcJS1kbu6gcnfcJCKrhV1jUlVT5UFQnejLyCMCs/zIo=;
 b=G/crgy+3Q6l6JHvmzkplk+IGViVAdt7CVHXmKnEBXBIaOzCZpnq1a+N4+XgbAEBVClZsY
 NCjwzYpKMuuobWgkdc5Em+xKiM5awlv0Z/B6bHcWYfLcC0oTVHGSJhXCTAv+sGwj+P7xsSi
 dXplzZ7PDHPzRnYLIsfFSUjxIq+rxaJ5b6Un+KfwPOZDWPVb7YVvaa//VTQEdzFTSnPSjSl
 GfpE8rzhoBIiBgwJhDTECauQqYfA5p58g9WfU/TNZzmDg0cbYFrofyeAsM/705xpee1sCp1
 x/GacTsBBkIHquk5qJctfpTEyDJ9azaVUdt/hzOfvmcIrC8x7Mkw09Ejd+8w==
Received: from [10.27.245.57] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA512__CHACHA20_POLY1305:256:X25519)
	(Exim 4.100.3)
	(envelope-from <hello@danielvonmitschke.com>)
	id 1xfIQS-4o5NDgrtJNd-fnUH;
	Sun, 20 Dec 2026 15:02:17 +0000
From: Daniel von Mitschke <hello@danielvonmitschke.com>
To: o-takashi@sakamocchi.jp
Cc: linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Daniel von Mitschke <hello@danielvonmitschke.com>
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management ORB login response
Date: Sun, 20 Dec 2026 16:02:08 +0100
Message-ID: <20261220150208.9807-1-hello@danielvonmitschke.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220141539.GA332498@sakamocchi.jp>
References: <20261220141539.GA332498@sakamocchi.jp>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 901383m:901383afVN8WO:901383sTsYH_mHSs
X-smtpcorp-track: qkU62mTwpVP9.plSP05pnkj32.IyIqagdaNrb

Hi Takashi,

On Sun, Dec 20, 2026 at 11:15:39PM +0900, Takashi Sakamoto wrote:
> Could you please check the offsets and sizes of data structure, taking
> cache-line alignment into account, particularly for the memory regions
> whose addresses are passed to the target unit for DMA transmission?

I built the unmodified sbp2.c with debug info against the Raspberry Pi
6.18.65 tree (arm64) and read the layouts with pahole. The offsets below
are from that build; other configurations may differ. The PCIe nodes in
the device tree have no dma-coherent property, so the OHCI controller is
a non-coherent device, and it is not behind an IOMMU. The CPU reports
64 byte cache lines (coherency_line_size), ARCH_DMA_MINALIGN is 128.
This kernel has DMA_BOUNCE_UNALIGNED_KMALLOC disabled (see below), so
the kmalloc minimum alignment is the cache line size, 64; /proc/slabinfo
has no kmalloc caches below kmalloc-64. struct sbp2_management_orb (376
bytes) comes from kmalloc-512 and struct sbp2_command_orb (1336 bytes)
from kmalloc-2k, so both start on a cache line boundary and the offsets
below are also offsets within cache lines.

Regions whose bus address is given to the target:

  region                         offset  size  direction       target
  management_orb.request           256    32   DMA_TO_DEVICE   reads
  management_orb.response          288    16   DMA_FROM_DEVICE writes
  command_orb.request              256    36   DMA_TO_DEVICE   reads
  command_orb.page_table           304  1024   DMA_TO_DEVICE   reads
  scatterlist data buffers           -     -   scsi_dma_map()  both

Regions that are not mapped:

- The ORB pointer in sbp2_send_orb() is on the stack, but it is 8 bytes,
  so firewire-ohci copies it into driver_data->inline_data while
  fw_send_request() runs. It is never mapped.
- The status block arrives as a write transaction at the address
  handler and is copied by the CPU.
- sbp2_logical_unit and sbp2_target are never mapped.

The only DMA_FROM_DEVICE region in the driver itself is
management_orb.response, and it is the one that is not aligned:

  64 byte line   256..319: request (32), response (16), response_bus (8),
                           done.done and done.wait.lock (8)
  128 byte line  256..383: additionally the rest of done and status

While the response mapping is live, the CPU writes to the same line:
response_bus, the request fields, the completion (wait_for_completion()
and complete() take done.wait.lock), and status (memcpy() in
complete_management_orb()). The write to response_bus comes right after
dma_map_single() returns, so the line is dirty, with the old response
in it, before the ORB is even sent. On unmap (and also on map for DMA_FROM_DEVICE in this tree),
arm64 runs dcache_inval_poc() over 288..303. Both ends are partial
lines, so it uses "dc civac" (clean and invalidate) rather than
"dc ivac" for them. If the line is dirty at that point, the stale cached
response is written back over what the target wrote. This is read from
the code; I did not trace it or dump the corrupted response.

The command ORB looks safe in the current code. Both of its regions are
DMA_TO_DEVICE, and the target only reads them. The request is mapped
last and not changed afterwards. The page table shares its first and
last lines with request.data_descriptor, misc and command_block and
with page_table_bus, which the CPU writes after the page table is
mapped. For DMA_TO_DEVICE this is harmless: the map cleans the lines
and the unmap does nothing on arm64.
It would become a problem only if a DMA_FROM_DEVICE field were added
next to them.

One more observation, which I have not tested. Mainline arm64 selects
DMA_BOUNCE_UNALIGNED_KMALLOC (arch/arm64/Kconfig in 7.4-rc7) and always
sets up swiotlb for it. With it, dma_kmalloc_needs_bounce() is true for
a 16 byte DMA_FROM_DEVICE mapping on a non-coherent device, so
dma_direct_map_phys() would bounce the response through swiotlb and the
corruption would probably not be visible. The Raspberry Pi tree comments
that select out ("Disable this to save 64MB when DMA controllers can
reach all of RAM"). So a test of the unaligned layout on another arm64
board with a mainline configuration may not reproduce the problem, even
though the layout is the same.

Thanks,
Daniel
