Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244886;
	b=qpgWOMVycZ66Lh80Z1pcPWRxcO4lDGh4IdPIuY9W1nCSJRhJyVLgpuDXVkMMvhvuoWhL
	 5ZpgevC5c4RMIS5Pwn0yD7X7opDa49lFPozQOmGch8AIOrXee8ll1PvNS90Cwwlb1yIf5
	 pj4xKu/u7jf3KSbLu+vmmbPU4SB0NqQhesyRkMHjAjLBTTWOWbaPxa8j7xY5bdf1hhIsZ
	 /llM1YxmOwBvTcUyJyZ97QNUi/tf1hdulqgKhi2//qdbCV4v8+5cQTk/OKRh7cVt6F5eZ
	 k1owj1D5W9BDNu/k33ISF7yLYSmujOSQESsbdSV0RBfTbslJK5Ubq2VXfG14bsujIZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+w3hlvMS+SjjGsZhLJUnCTx6XXceWFLOMGCL1tTIM4=;
	b=o+AKCGB0woukRrPN8QlCPZCVBRJXw97V1F2wcWv8mQLZO0YZemgK8jlvtAniSbf68FNe
	 4oZmRWttK1nvTLV2gy3g+xHrIQRzpv6mOl95878+Ma9peO95DtvW2f4l6AoVpIuF48oxu
	 ZDRlHmQr1BgXeyFlEEnHmACtWOB7XcZCkikqr5rWy6m6HU8fUycne77WHIa4zF8Sb7F7z
	 Re6F12ySUhdYyR4qPUXSDQzaR5uWQkk0IyQQcfKjYEdCloZxFIW9NOyhVZX5fFPWs5ZGP
	 PIwCswQ6mz1vVwDtkIiGtTysnbVNOuuQSXFDUrLnLIN3Q2MHBRvjjtnGAetQaEQKVyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzSCBGve;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB684606A687
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB684606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzSCBGve
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so529738566b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244884; x=1797849684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+w3hlvMS+SjjGsZhLJUnCTx6XXceWFLOMGCL1tTIM4=;
        b=rzSCBGveq+gitj9PTdE35RJtgaVpnrcMNAz0iuwWeuP5gcol1cEarfDkoHLVdaxSrJ
         t9d7fGdLxu81xocMebsEndlhyqqrl9zLR04Euswot8MyIkf9Ep2zgvLtmZLci09qUvRB
         wKBtxNUl+N3J0xuZ2BrTqgjjGDO6+/nIDrv/5BfjamC6xByUQHplcvoqpK03XMwg9Dx6
         wmxHmSewmScoRsbmDU/ELACq0G7NkcroiioXViUM7b7hSCdZ1UZQoC+IshVbcj/6XTzr
         41VblfuNEM31DPsaWLxHq7dnEmQ9ugNf2LXrzMD8R0C3h3HHbCHSeVHLUdZKut7GsiZt
         1DOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244884; x=1797849684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+w3hlvMS+SjjGsZhLJUnCTx6XXceWFLOMGCL1tTIM4=;
        b=OZT58UoluQkdlutMHP8HKAIhWEXLAGN6vTBFpYWSc5lkTs6+JDOGcVdeEoiC8+yomy
         GNvBqu687KXkW9AH1NCqUf/P8SHmJneNRfWjvC7/fpNtPRsQiyh7PVlVZXSYp9Dj6bXf
         ps+wze5xH2OnSwF4iwhWJAjX5DzAL+kqe5jzrHZPU0/jOzQt1aEYuTYNVxHlKvWsy8ek
         BSNZRu2cXRl4kuV0gBf+hef9k1kfjdFIbugZniQEwLyo1dsRGmnGW9opYFZwhAI4DMTJ
         jYNGGjcW7w2AuJVujp153AVvvR6ZVeOGTmKws+KojAKr38WbarlTfhy8xWadz0moTrkL
         BNJg==
X-Forwarded-Encrypted: i=1; AL+hErEMfLg+JiB3E2TL/IGFWQRXyDgBMcULCuLAh23apF/y/Bll+UD7a9jXc94IBu+w2Z2MGzJc73oeWqwJLjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v1XXYnMIb7NpQqCStgwdB7ulwF5Y0DV8YjUKCyA353b18YL29
	dGgrVGRjdRoxhPx/DgwJX3qw7ZInsno7+EL/Hg8kqKC4yTm8CutGENBu
X-Gm-Gg: AZFdTZegZ/QbWY/y31DXH8U+mO8U3l10l5tPWNJwMoJVGJ4RlEGUq9rvimzQV8rb3Ty
	xKKA8m2g800wajgc0QGtDfADMkru2ltOo5ebfsJTomH+65Rk7DJJnIU4nTuTchjEi4eRbTREeRF
	Z2K6RjgeUXx6X37xFrye9AuNNosSIfFoTvnxzCsQjXCJYyvMnlB9WGTDpLK/dAE+Z/UIxxoCWD5
	tvZKSS2KkXnlWa9sGBJN5+Xlp6CYSJQcuXW0sVuBvjecky26l1nxhYDq4fYQoARGlPhVRjikTc2
	AJpWMs8I38W85bd0jPhppO7o2uQxb7ETBC29tBJt3P302qdutiqPGio+eRjcY6EfZGwBoVfwBSS
	jQpNkUrGYywW8O2Q2AJtxNMIdzp5xJTc2byAUWkSK0A8AItO5pgQfZbBgrjfaG+pH01rqnP9R3Q
	alX9CR5OxsF4+KtWs0uq8EujYIPGrS+NC3xiLAM/uPjVbAqEHZDgR291beB9agya9OWvX4CCR90
	wHkuYYzTaS0kpy9ZGBeWrPEbAE3X2Gy/EURIbyPTvfYiwrtU0+me3mZ4FYJ9v7NxMI3bIHEXt2h
	qRYWYsXW7W9/evlFl3f8sP7UFwmVOmxHDk9HmIMFzr3Jjqr/rDNwHnQOYOm3IgsVfftsUTQkoa2
	e4fUUGgIxRwG4xnSl4Q==
X-Received: by 2002:a17:907:8e95:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c55ede04cf3mr351818566b.43.1797244883927;
        Mon, 14 Dec 2026 02:41:23 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm162985166b.18.2026.12.14.02.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:23 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] pnfs/blocklayout: Validate decoded volume count in bl_alloc_deviceid_node()
Date: Mon, 14 Dec 2026 18:40:57 +0800
Message-ID: <20261214104059.215469-2-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214104059.215469-1-coderzeng@gmail.com>
References: <20261214104059.215469-1-coderzeng@gmail.com>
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

From: Haibo Zeng <coderzeng@gmail.com>

bl_alloc_deviceid_node() reads nr_volumes into a signed int without
checking for zero or comparing against the remaining XDR stream length.
When nr_volumes is 0, kzalloc_objs() returns ZERO_SIZE_PTR and
bl_parse_deviceid(..., nr_volumes - 1) indexes volumes[-1], causing a
page fault. Negative or oversized values attempt a large allocation
before failing during volume decoding.

Make nr_volumes u32 and require both a non-zero count and at least two
__be32 words per volume in xdr_stream_remaining(&xdr). Do not bound
total nr_volumes by PNFS_BLOCK_MAX_DEVICES (64): that constant only
sizes the direct child array of a single concat or stripe volume, and
a multi-layer topology (for example 32 simple/SCSI volumes, 32 slices,
and a top-level stripe) can exceed 64 total entries.

Found by static analysis (Invar Verifier).

Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Related threads on linux-nfs:
- Piyus Kedia and Kapil Vaswani (Dec 7):
  https://lore.kernel.org/linux-nfs/20261207170716.2905979-1-piyus@iiitd.ac.in/
- Christoph Hellwig's review of Werner Kasselman's April series (use
  unsigned nr_volumes; do not cap total volumes at 64):
  https://lore.kernel.org/linux-nfs/20260421100338.1227152-1-werner@verivus.com/

Invar Verifier excerpt:
  error[E0101]: out-of-bounds buffer read in `bl_alloc_deviceid_node`
    --> fs/nfs/blocklayout/dev.c:631:8
  631 |     ret = bl_parse_deviceid(server, top, volumes, nr_volumes - 1, gfp_mask);
      |           ^^^^^^^^^^^^^^^^^ read of 592B exceeds object bounds (0B)
  note: memory object allocated here
    --> fs/nfs/blocklayout/dev.c:617:12
  617 |     volumes = kzalloc_objs(struct pnfs_block_volume, nr_volumes, gfp_mask);
      |               ~~~~~~~~~~~~ allocated 0 bytes (idx = -1 -> &volumes[-1])

Tested on 7.4.0-rc6 in QEMU (CONFIG_KASAN=y): nr_volumes == 0
(previously faulted at 0xfffffffffffffdc0) and nr_volumes == 100 in a
16-byte buffer now return NULL; a 65-volume 3-layer slice+stripe
topology decodes as before.

 fs/nfs/blocklayout/dev.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index 3522e69f7..b966186bd 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -599,7 +599,8 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	struct xdr_stream xdr;
 	struct xdr_buf buf;
 	struct folio *scratch;
-	int nr_volumes, ret, i;
+	u32 nr_volumes, i;
+	int ret;
 	__be32 *p;
 
 	scratch = folio_alloc(gfp_mask, 0);
@@ -613,6 +614,9 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	if (!p)
 		goto out_free_scratch;
 	nr_volumes = be32_to_cpup(p++);
+	if (!nr_volumes ||
+	    nr_volumes > xdr_stream_remaining(&xdr) / (2 * sizeof(__be32)))
+		goto out_free_scratch;
 
 	volumes = kzalloc_objs(struct pnfs_block_volume, nr_volumes, gfp_mask);
 	if (!volumes)
-- 
2.43.0

