Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935623;
	b=tm9MuF7jRfSUcuz/2hEfZWOsaIBDbpz4xf16XPkoe9BCs/P32bKRQJbjkqLW/9umfmdR
	 dnsYrS+4+OuyTEe1Rww7RFK1D9B4o4PG0om589ehuXIzQOXNbdIWeXUhaE4PZ7ZBhtAeE
	 i6bQcpo4rS7sfVxLGnwDpwon/MJ9KoHuqkDSjEDKN94hDFYMbPPTm9JGyqFpkPLtZawTA
	 IOd62yKlF0536MOaVSSBGn1IZbTQXZNCGtRAcMw0r3ub5kGRSJM6/M1wM1Rn9Ruqut76m
	 Oob/VFOKOeFVXe3Eoxc9Xfft9rjebexCLyOPUCV0a8woEJaiSmiqA4cTwHozJGPzFpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=duapCSV6CxI6hpm2A0cHj0/RZMe87TIRn0cVQHqM1/o=;
	b=gh7+NU44ueA+UokK2H1b9aLrMl2xjLToTlM3TWpgEebxxQSf3fsBSs7BV0gge5G/NHjc
	 JBL0W5euu9pT46siWpr7kkselgbJXLvymX6ha65WSeWDmReObhkVhGSrjWQ24nxdEu+2K
	 sSazAgQ1BuuGJWQXrLoYvCJ0rIlXFNZ68WgHwOskVy66y4jGCam8nLQerdWh9JCCCi5Ro
	 WKyVQXI+nRdjMuznOuFrH8qLI011yRY1hPVbzplUimIQWCZbDXexQa5bkTuUjSu5Y8wI1
	 WayQG4AsUevaJn9SM+tRIfHwzmPa/z5StWYFnMzYecGAaXo5UNhGpOJM+C6j7yoNTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpgooZZr;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F087B606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F087B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpgooZZr
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so726464a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935621; x=1798540421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=duapCSV6CxI6hpm2A0cHj0/RZMe87TIRn0cVQHqM1/o=;
        b=FpgooZZrXs6wroEUZ+eEU2Wh+wphxhKERLBB2169bm8AsW3/WH+JQbPLksMuyYXzgG
         UMsojjh2LEqodRXWP0ICqG2WRjq6eU/kdopZyT3KAD/NXxhrvyzWOcRfAqQ0YmoED1Q9
         E2tAus4uSzGHngnayN46TCLc3WDF53aBfT0rGSD/rpKuS/aJR5Sre+ok3066+b/ZKy8i
         Sy+sXC457Sc+O+SjYdkw8ETSY0V80nEqDLDkgZpGSxCk5Li8PJyScENFUq2EAbtHl5Dk
         VagCrZaoyVbayKwNcbnBNYXhx8ufpDAleLCj6ENN1/1+eHXrX8Gz/7H4rcesjcnNUU3v
         PR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935621; x=1798540421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=duapCSV6CxI6hpm2A0cHj0/RZMe87TIRn0cVQHqM1/o=;
        b=Nssw0pXPhAFmRD1WcWsPsycCsznhj+FpQo2g0EKkxE5r8wGs2PO3ColEw5QukgDU4s
         IZQLbzT1iIzE3PuLwJtdX+ur1r5fgySqqFF/MHNZVe5/oy2zjG52VgXpN3VUkndRBdZs
         /mQ8sQfzyAX1eqcYukoZRtzCgAnI8Ihi6UEk0EJmMYeT7udqRKfO+H6zhaZTIeHouhyv
         j3YsxZhcAmua1CqUYoJoO3co4+IEEh4k63fBn6L2TBcm9WcC+QYYtDT3q9rB3vkpLTij
         GO6WAnCCzYSVvZNpxqAwOLD94WAqSD/AtZ9IeHjQ1J/yCijHwuovrzjlyghsvKyfpaWF
         OrgQ==
X-Forwarded-Encrypted: i=1; AL+hErFXscbKUIhLuT05agt9InaNf0paISmvyzh69fqv6z4NbqVD06jnTdXD3FGDvuXPRttuRY3RoImJGqd2lNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL+CHFrFtSRMN6dltAAG5Ih2In/Z0nFUsg5SKb8hhN/tB9qPhq
	wAIyamQwcWcrxItiDrE8um0MpWXuOE5TeJPQiQwoBL/IjdlioEQpJNpn
X-Gm-Gg: AZFdTZcCjiATNDOXQs2GCuxeCilo0eDT63a5nNNAd90phDfJxtm8kn73kAssvDhDW/Z
	EUwY9ylXxFY087FBnD0TMXrZdV05C17TmrtNBOhf/ki7tOmycbchJBdkUAiuaV/+Jjw9KINXPKj
	6CvY/9GcynWa1qIQfnew6gT+j74XY9gsOiAp3aBNLdtMBv9cOufIflGXTNXXx6PepXLLNV2sJ50
	alI0WJJ3okNqNMWX/ws62AON3T8KDyezf6HvybKLx7IxoBrwpsjBckj1fi+zwYetc4vuWZZZ++V
	FjpnCGPz5TdUpGYLKvC3PHB6j74BS6MaqX4y1Exy+q0hmhN8T96s0VHpjBwXBj2pWyUkLlg17nu
	pN/cZZr6r3416gHj0kzrwArRZM5m0bSinIIpTIvvX5KNunfbWoDCANULzRlw9wqsIL92PZpir6m
	7krLmKa6KZM1IgfzQd6MN++Qr2uXETyontYx1sU2hg+s1FpYwHHh7o9KbyA8GWCrDk36JYctup0
	P2gc8Ux/iLS+Lz1DoZuihgk5yCxya1WxhN4ZkU5soV7oHqQxH+3Yd+dHj/D33MidL4ykg1CAGbM
	zsvkKy2CUAABr3ekBTo7g/S641Chc3Z+x3WrlEz44i0bIBrDYrrtDDWZVzZQ4+Rh5d713LpxGue
	V59e8lY4=
X-Received: by 2002:a05:6402:1cc8:b0:6d0:ec0e:b852 with SMTP id 4fb4d7f45d1cf-6d2ffabc01amr893592a12.24.1797935621034;
        Tue, 22 Dec 2026 02:33:41 -0800 (PST)
Received: from localhost.localdomain ([179.253.227.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1796593a12.5.2026.12.22.02.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:33:40 -0800 (PST)
From: Haibo Zeng <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] pNFS/blocklayout: Bound GETDEVICEINFO payload and deviceid volume parsing
Date: Tue, 22 Dec 2026 18:33:18 +0800
Message-ID: <20261222103322.8260-1-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes four XDR and volume-topology validation issues in
client-side pNFS GETDEVICEINFO decoding:

1. Bound pdev->pglen to pdev->mincount in nfs4_get_device_info() so
   layout drivers do not decode uninitialized page data past truncated
   GETDEVICEINFO replies.
2. Decode nr_volumes as u32 in bl_alloc_deviceid_node() and validate
   it against zero and remaining XDR stream bytes without capping
   multi-layer topologies at PNFS_BLOCK_MAX_DEVICES (64).
3. Enforce strict child < idx topological volume ordering across
   slice, concat, and stripe volumes and reject empty concat lists.
4. Bound recursion depth (PNFS_BLOCK_MAX_DEPTH) and recursive volume
   expansion (PNFS_BLOCK_MAX_VOLUMES) during bl_parse_deviceid().

Changes in v2:
- Patch 2/4: Added Christoph Hellwig's Reviewed-by tag.
- Patch 3/4: Fixed continuation indentation to preserve dev.c's
  two-tab style and dropped unrelated re-indentation of the recursive
  bl_parse_deviceid() calls in bl_parse_concat() and bl_parse_stripe()
  (Christoph Hellwig).
- Patch 4/4: Rebased context and continuation indentation onto patch
  3/4 (no functional change) and added Christoph Hellwig's Reviewed-by
  tag.
- v1: https://lore.kernel.org/linux-nfs/20261214104059.215469-1-coderzeng@gmail.com/

Haibo Zeng (4):
  pNFS: Bound GETDEVICEINFO page stream to received payload length
  pnfs/blocklayout: Validate decoded volume count in
    bl_alloc_deviceid_node()
  pnfs/blocklayout: Enforce topological volume ordering and non-empty
    concat
  pnfs/blocklayout: Bound recursive volume expansion during deviceid
    parse

 fs/nfs/blocklayout/blocklayout.h |  9 ++++
 fs/nfs/blocklayout/dev.c         | 79 ++++++++++++++++++++++----------
 fs/nfs/pnfs_dev.c                |  1 +
 3 files changed, 66 insertions(+), 23 deletions(-)

Range-diff against v1:
1:  9fb4986e8 = 1:  1be1641b5 pNFS: Bound GETDEVICEINFO page stream to received payload length
2:  44b88ebf2 ! 2:  22ac9c447 pnfs/blocklayout: Validate decoded volume count in bl_alloc_deviceid_node()
    @@ Commit message
     
         Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
         Cc: stable@vger.kernel.org
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
         Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
     
      ## fs/nfs/blocklayout/dev.c ##
3:  540459fe7 ! 3:  a80af341e pnfs/blocklayout: Enforce topological volume ordering and non-empty concat
    @@ fs/nfs/blocklayout/dev.c: static bool bl_map_stripe(struct pnfs_block_dev *dev,
      static int
      bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
     -		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask);
    -+		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
    ++		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
      
      #ifdef CONFIG_PNFS_BLOCK_LAYOUT
      static int
    @@ fs/nfs/blocklayout/dev.c: bl_parse_scsi(struct nfs_server *server, struct pnfs_b
      static int
      bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
     -		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
    -+	       struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
    ++		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
      {
      	struct pnfs_block_volume *v = &volumes[idx];
      	int ret;
    @@ fs/nfs/blocklayout/dev.c: bl_parse_slice(struct nfs_server *server, struct pnfs_
      				   v->concat.volumes_count, gfp_mask);
     @@ fs/nfs/blocklayout/dev.c: bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
      
    - 	for (i = 0; i < v->concat.volumes_count; i++) {
    - 		ret = bl_parse_deviceid(server, &d->children[i],
    --				volumes, v->concat.volumes[i], gfp_mask);
    -+					volumes, v->concat.volumes[i],
    -+					gfp_mask);
    - 		if (ret) {
    - 			bl_free_device(&d->children[i]);
    - 			bl_free_device(d);
    -@@ fs/nfs/blocklayout/dev.c: bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
    - 
      static int
      bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
     -		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
    @@ fs/nfs/blocklayout/dev.c: bl_parse_concat(struct nfs_server *server, struct pnfs
      				   v->stripe.volumes_count, gfp_mask);
     @@ fs/nfs/blocklayout/dev.c: bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
      
    - 	for (i = 0; i < v->stripe.volumes_count; i++) {
    - 		ret = bl_parse_deviceid(server, &d->children[i],
    --				volumes, v->stripe.volumes[i], gfp_mask);
    -+					volumes, v->stripe.volumes[i],
    -+					gfp_mask);
    - 		if (ret) {
    - 			bl_free_device(&d->children[i]);
    - 			bl_free_device(d);
    -@@ fs/nfs/blocklayout/dev.c: bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
    - 
      static int
      bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
     -		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
    -+		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
    ++		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
      {
      	d->type = volumes[idx].type;
      
4:  9aa6f4311 ! 4:  2e8886ad2 pnfs/blocklayout: Bound recursive volume expansion during deviceid parse
    @@ Commit message
     
         Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
         Cc: stable@vger.kernel.org
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
         Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
     
      ## fs/nfs/blocklayout/blocklayout.h ##
    @@ fs/nfs/blocklayout/dev.c: static bool bl_map_stripe(struct pnfs_block_dev *dev,
     +
      static int
      bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
    --		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
    -+		  struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask);
    +-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
    ++		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask);
      
      #ifdef CONFIG_PNFS_BLOCK_LAYOUT
      static int
    @@ fs/nfs/blocklayout/dev.c: bl_parse_scsi(struct nfs_server *server, struct pnfs_b
      
      static int
      bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
    --	       struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
    -+	       struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
    +-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
    ++		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
      {
     -	struct pnfs_block_volume *v = &volumes[idx];
     +	struct pnfs_block_volume *v = &ctx->volumes[idx];
    @@ fs/nfs/blocklayout/dev.c: bl_parse_scsi(struct nfs_server *server, struct pnfs_b
      
     -	ret = bl_parse_deviceid(server, d, volumes, v->slice.volume, gfp_mask);
     +	ret = bl_parse_deviceid(server, d, ctx, v->slice.volume, depth + 1,
    -+				gfp_mask);
    ++			gfp_mask);
      	if (ret)
      		return ret;
      
    @@ fs/nfs/blocklayout/dev.c: bl_parse_concat(struct nfs_server *server, struct pnfs
      
      	for (i = 0; i < v->concat.volumes_count; i++) {
     -		ret = bl_parse_deviceid(server, &d->children[i],
    --					volumes, v->concat.volumes[i],
    +-				volumes, v->concat.volumes[i], gfp_mask);
     +		ret = bl_parse_deviceid(server, &d->children[i], ctx,
    -+					v->concat.volumes[i], depth + 1,
    - 					gfp_mask);
    ++				v->concat.volumes[i], depth + 1, gfp_mask);
      		if (ret) {
      			bl_free_device(&d->children[i]);
    + 			bl_free_device(d);
     @@ fs/nfs/blocklayout/dev.c: bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
      
      static int
    @@ fs/nfs/blocklayout/dev.c: bl_parse_stripe(struct nfs_server *server, struct pnfs
      
      	for (i = 0; i < v->stripe.volumes_count; i++) {
     -		ret = bl_parse_deviceid(server, &d->children[i],
    --					volumes, v->stripe.volumes[i],
    +-				volumes, v->stripe.volumes[i], gfp_mask);
     +		ret = bl_parse_deviceid(server, &d->children[i], ctx,
    -+					v->stripe.volumes[i], depth + 1,
    - 					gfp_mask);
    ++				v->stripe.volumes[i], depth + 1, gfp_mask);
      		if (ret) {
      			bl_free_device(&d->children[i]);
    + 			bl_free_device(d);
     @@ fs/nfs/blocklayout/dev.c: bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
      
      static int
      bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
    --		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
    -+		  struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
    +-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
    ++		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
      {
     -	d->type = volumes[idx].type;
     +	if (depth >= PNFS_BLOCK_MAX_DEPTH ||

base-commit: ba92c8e1771d5abde20da68570e7a5b1a2c63f1f
-- 
2.43.0

