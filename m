Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935642;
	b=XJo0xMfc8UFYbSB16W++DWqVvV5c8/r3l0theUiXjtLZriVn65+6NqrT/F3Lefl2DJnx
	 tkr7v5UA9b/HnYQol2JK7hWkoN4PTYkXkVxrtF844I4SMTJaNKGh2zxtAkD/AHjKIstXM
	 VE9rShVXhqapTaOY955St0d0W87cyiRWZITIphFjn/PTxFhqbgl3PZtCpc60z79ZRff+2
	 67W/YMyR4ZPq02+pgX9Na5d4Op9jNKCwwTsc39OIHugd79C4GYEubnpT4qNMHduMriHWd
	 Uj3yy2LrGn2IsvO8pQciUL9qAONsIuqei2CEdahee8MVCrp0+uobxtkCTymqav+Ftcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXXExCeUUcgz+QSUeTj3YccE7IkEFhyge7dMJf0dyIg=;
	b=FYPRQiq85boKhaij6uZSUG7v8eqbro5EfQJVAAVCombJo9KCyL600za5wTGFgd8aGsE/
	 3IXJ2E3xhLreBz2ZXbtdHDSqpEYHggbZJcRiyAqQ/1uA0jrjoMEVlKr0E1Gil9+cW1z6v
	 gUxdIC/ckkdF+3KYrVFf1x9emIyUI38uRkdk/+giMgROjUeUTjyXLY3F0FGxSIniRBbGc
	 An4y7aGhMn0cPIGthbxADCaVXyiG1GHHLAVzo0Qbqhcb1yDYXhdYcoLqEUFBaQM2lWra1
	 sNv4CLH14f1zOYd8FQjvtVl5hhaYLNQyseEk2uJ9enumUFXdUYxscR8CwWA6UvMbfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwT9yi+N;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A810606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A810606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwT9yi+N
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so651292a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935641; x=1798540441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXXExCeUUcgz+QSUeTj3YccE7IkEFhyge7dMJf0dyIg=;
        b=NwT9yi+Np3uSQjH88O2H4Z+Bk4yv5ZKJ5F8frPChJxO87BBOiFXLEVpOGqzSVLyDES
         jVQFBfv2jGwq3C6w1AbKsamUvsHwodtDyOGyl6gtbXIGdHCAVa08tZcoAKjcNkwrL3Mg
         5f6yGc3HT27GKm0xoPqPkxNU0ObTUD9YLjyX+yWJd6L+9Cph7lFtc+Sd6MYb+703X0WT
         r5M9zu0lKt+Y6UM5PqMAi74mtR+7njisi8bLkVl5sLlbPhWmAlB+6BUsyCf5b+/5JnUJ
         f+ogsKiDXKFzk5Y3AhlPxoTLgxZUv6L57iFuyE/G15J9UIN3TH1QC7ZYv5KnNKN9dmWI
         kvGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935641; x=1798540441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXXExCeUUcgz+QSUeTj3YccE7IkEFhyge7dMJf0dyIg=;
        b=uda13Fcu1eI/wZ+0D4/8KOt7mVYBHCUXhJcgmPpHj6lFTY2BC9FE87iVI6ukwoq2X3
         6kR8VL+SDgZcyDYyo8vyd7ihsHhvWeXlG4baS6lItyFxkDom3toU8gvV6ITe2/bHxU1M
         Dbk/BVjZEsjC/IlHTENADCCt93/hNb7/WIPL68gQkAJmrf1+RzGWWPMmHKVsx0hmSC0P
         Ax95h4hLZ5YwzznXUqTDby4ZEkkil2Zc4CPouSpruRMhe4FWy6cKgT7XohHRdftkT7v1
         kTPJ8gUmvfjHfhpQrWtr4zKhasVWGn6Uu6/2TwR8e2KwSy2iHJGu6Xri9fCECxbt4a/h
         BKPA==
X-Forwarded-Encrypted: i=1; AL+hErHps8E1WVWoQHmz8BrwUS8LR+GVhIrR4R1zdMUfPBAteXYYM28LJ57u7D71KNiY5tBbtg9X73QHJwHNkWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRKoJrHVtFGjpi4EC35l4WeemYQfXnJyS+KNxOjYIENkQ4z0pB
	Ghio2DSLcgTtNcwGyAigUc0teoOpaAiOihuhE2laarXQ/P7ELIIqRAOZ
X-Gm-Gg: AZFdTZeIaTmO9Xt5INw9gVmyicO1Hcrar/APopKvdL5j3PrLUVvSQylD0L+FeqtvCw3
	npqeVqsjWSBY00Aj1yvuX/TBsIbf4eCkAzmaP2sXB/cw+el15Mc4jf4lApSTP+LSz0DjUZbtp37
	WqbAKtNNNqtaCCnb1ux/Jbv2h8w7pNtdk24tK05SkX6XC1f9pBQu9hxdYRWkcHea6s9HsmcQoW5
	xW7TgAw1Sz4sAoYHrAG4Qe5TVyV1DyYf5x+pM+DwYItikllIpp6yZXBNL+hSLLqQJtvfp6F9AoK
	pgoTGRe2DWxw+l8hkiK47UVB74eDn+dr7VGNcI7D4aoqBSrw7+urrco6usXL2ynn1Ohf8l8n2OQ
	T/ExLNnyCJyqW7xFsiv6e4edDcqKQX0DckImt8FX31uOFeJhvhryB2Mvh/E+pUX0c5uZ+JYMCwj
	5PfscvLDlKLVCCsqlVRdjujK9o/Ksoyq8HJo8la0omgrdpzrCIwLGEKLafBqOUiEqWMabex53wY
	EvPjKhHGXPHS9jZEan23ZA0YysMFPr587xeEtAaXQX6NPfuOaNnRb/QzYUGcF5qhAfxYoZkZoIO
	c2NyWDLEhBz2CNUgbFLkIDSJv7IaYGgnS5pg8u697tN67sHtU/vyeUTqApKtTNXHYXFq+e5kxx+
	z5vcUAlo=
X-Received: by 2002:a05:6402:4597:b0:6ba:6ec7:abed with SMTP id 4fb4d7f45d1cf-6d2ffcac909mr934263a12.27.1797935640746;
        Tue, 22 Dec 2026 02:34:00 -0800 (PST)
Received: from localhost.localdomain ([179.253.227.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1796593a12.5.2026.12.22.02.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:34:00 -0800 (PST)
From: Haibo Zeng <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/4] pnfs/blocklayout: Validate decoded volume count in bl_alloc_deviceid_node()
Date: Tue, 22 Dec 2026 18:33:20 +0800
Message-ID: <20261222103322.8260-3-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222103322.8260-1-coderzeng@gmail.com>
References: <20261222103322.8260-1-coderzeng@gmail.com>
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
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Changes in v2:
- Added Christoph Hellwig's Reviewed-by tag.
- v1: https://lore.kernel.org/linux-nfs/20261214104059.215469-2-coderzeng@gmail.com/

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

