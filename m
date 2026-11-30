Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063229;
	b=rbpnAke4vyBImskQBlo0fpJbZLY43mbeZmne3ELXBO5VQPC2/rxdL6tm+p2P0ohcTn+A
	 O1D2Q98YOMPpKv5DdsYOUustTt4Itlrcr9hrHVJ4940CicF9BVfaMjVXEjijxby0y2AY2
	 SJ+fNf5uXMKV5lSRym+fK2a+WW445faoPz+rjzZl2MvV0SK/mZNkck/lkaL9JK1eqzw/I
	 PL+z8dCudpwdva8+5zK22Es03n3pmsjRAEK9J8dnBqaEQ8IJb61bGbqihs78MjCZ6yLha
	 9JGVXZjTrbekNVOdl7GvxQGCbcLAnrHc9U0SJ9d3TvEgoItox19UO7Xc+fRwvtEFBQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
	b=fVHYDb4wyqRCYzpQXZpersTUWm2gc1BnRsc5lq3BpaMkONUdF8rzEQrqT/THKiKH7H0J
	 1qE1Q1KP3Wv7K6GcSiE0a8svbM8IMsvULd3YbxSkSSBaW7nU6Hm289Luc9gDgH3ugd5+y
	 NpcYdHWl689Y7TY+cam5qfPYXeGkUCjcWCPOd05dkEGkB3epXmULdwqCBBg5kYU8lnmVT
	 t6+Dr9MueK4G4t38IKngiEmgDyzFEhlFNp5ExBfJ+fLcV2H88krHa4Sk7w7do8RjLm8r7
	 qNaSmZ5O+7lI41BiPzfTrRzvhyP3C2vs18aZAbEMVlbGWM8q4vRjy2wWERgfV83uMbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b="X/8JgMsd";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54084606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54084606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=X/8JgMsd
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so10489257f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063228; x=1796668028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
        b=X/8JgMsdo2U1bNUC63Y1RxyIm+YJTLyYLevW0UMCtJvd6bQaZoPPbFnbuW3a6HG/p4
         IRsVuJmSgI+TO8wgenMjO3Er7ZGfFqHr23SeI2gQFikO4+VMiSy6tE1dolCwdkEnMore
         j8V92DDZv5NjdesptvnqPXXBLtyVyl+6mVaDwvkwv1C8qpvypy41JwzxFCa13Bjzoaot
         QtwAU+IVBlM7DNmtCD9Xms4Ar1M0q9c2IhaC/O5QFaHwWsy5wLL86tu2M1J1tXPWKBnJ
         bP56iybcVJ4mRkc/t9354b71ZlBU80S/ScBIIdqNGFTXq4vN4GRj9Xg9BHQb12KZd9nE
         GSGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063228; x=1796668028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
        b=VxQ8adVDb6xvwFnx1LGdURvNNKAVJFZBewwqqc9sgv8YgjLgv6p7+Iita8hfOx38Le
         Vra29vpttgrlaos8PnmWsVPnGx6JsfOZp8nN4RIE6fOMVotYLKZ/j0qopuvqI90wX71u
         Yba2KWQOcnRIFIkgT40Uh3nl3qIVPt6hvLOfqUhxVgJdMLTvtWYgB7Mk79dn77H/qToZ
         gNkDmcGkwze23EyuNEDg1gaVQasvDGrHL2ZrMnsRBjkRXcZB3Biblk8epGF9C+Jg+o+Y
         lWNf5Ybdu3if2n/1ubI8SsMjlR6CxiAxW9/kV/IW99+UHLWxMYpojX8QPySBqlV8MfwD
         VlMA==
X-Forwarded-Encrypted: i=1; AL+hErEZ4cVgeVreksIEL/3H094fi3MSM3K8F4tUn3j5Cao+doRgFrh2BBSxKR6wV0rHdP+2TYekaPYOYviYly0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z3HLfpgcV7w8aJtB9DNEC/T/lXMq4F+4oKxcuRuGE+sjjPqgC
	2tlKPweE+PLREsZtztmZAKE99uR/69W5leeZq8lOrdDPrfEjDJK9AF0+UW4N9nQ6R+8=
X-Gm-Gg: AZFdTZevmRCG3y20XlDz5jjuE2SXJY2kL71xv25xNtQm+aP7zSi+NCF3YtDoPtPlIlQ
	AGn1GwKapJ+iryhHgohzvroLp6wYHY/Mzj0WMxd4CoObZexukcPzetzFvDGp02NSEXhE8ScBtib
	Kz5B6pKALGUdziEVnpNCUsI6JWaPXNJnGr5cKKb79HovgYnAbvZ5p6WmmHsL6/QVV5DLX+NwSA4
	NWqOWpIZYiq6MSMs4ac14d6svLBlbNQnkBbksLaNUybbE3PKD86Bk5yBtHM+KICkb6Gz/hkn8Wg
	ODzLoCsupf/9JjUUU4xQIK+O6DlWfb+5K0TS0rg6EmQWWqNCbWv0nUdagfr3ZEo/122qcDD7C9B
	gNuY2gwV9RAj49zS8cRpcU7ALj3bFgRlnN98iY4XVtiAQIxdncJ/oKXw00IBkuvfw1Ag7h4XTK2
	gNzNERoOP7Qpkp0tSGfh0iKU7fYaUo2ffx7rbUsS5KkCkkiFLoH3mwos0lrkX5XdYZkFprupCM3
	URZor8tD6qAHn9ltyXioWvBT01oUlZMr2xAXi19boVkp0Al90cJEe+9df2Rn04hUE63LgIsY47O
	krBHmJTwjRnPmSj+hzI08Sbbdb0=
X-Received: by 2002:a5d:65c8:0:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4abb2ecfbabmr54153575f8f.27.1796063227702;
        Mon, 30 Nov 2026 10:27:07 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:07 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 1/3] dm persistent data: put back the reference a failed shadow dropped
Date: Mon, 30 Nov 2026 19:27:01 +0100
Message-ID: <20261130182704.2728591-2-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
References: <20261130182704.2728591-1-den@openvz.org>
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

From: Denis V. Lunev <den@openvz.org>

__shadow_block() drops the original block's reference before it reads
the block, and every error return after that leaves the caller pointing
at a block the space map has given away. The block allocated for the
copy is lost on those same paths.

metadata_ll_commit() shows what the dropped reference costs. It stores
the new block in ll->bitmap_root only when the shadow succeeds, so a
failed read leaves the space map's index root at a block whose count
has already reached zero. Every commit after that shadows the same
block, fails to decrement it, and fails:

  device-mapper: space map common: unable to decrement block
  device-mapper: era: metadata_commit: pre commit failed

The metadata never recovers. dm-era reports "era Error" and fails the
writes it was tracking, which takes the workload's filesystem
read-only. A read of a metadata block can fail for a transient reason,
and one failure is enough to get here.

Take the reference back where the shadow fails and release the copy's
block, the way dm_tm_new_block() above already does.

The decrement of the original stays where it was. Moving it past the
copy would hold the copy's write lock across dm_sm_dec_block(), which
starts by shadowing a bitmap block of its own and so takes two more
locks, and the targets size their dm-bufio reserve for the peak
without them: commit 490ae017f54e ("dm thin metadata:
THIN_MAX_CONCURRENT_LOCKS should be 6") set thin's budget to exactly
what rebalance3() reaches today.

Fixes: 3241b1d3e0aa ("dm: add persistent data library")
Cc: stable@vger.kernel.org
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 drivers/md/persistent-data/dm-transaction-manager.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/md/persistent-data/dm-transaction-manager.c b/drivers/md/persistent-data/dm-transaction-manager.c
index 7401add01d12..90d0a95d940c 100644
--- a/drivers/md/persistent-data/dm-transaction-manager.c
+++ b/drivers/md/persistent-data/dm-transaction-manager.c
@@ -299,11 +299,11 @@ static int __shadow_block(struct dm_transaction_manager *tm, dm_block_t orig,
 
 	r = dm_sm_dec_block(tm->sm, orig);
 	if (r < 0)
-		return r;
+		goto out_free_new;
 
 	r = dm_bm_read_lock(tm->bm, orig, v, &orig_block);
 	if (r < 0)
-		return r;
+		goto out_inc_orig;
 
 	/*
 	 * It would be tempting to use dm_bm_unlock_move here, but some
@@ -315,13 +315,20 @@ static int __shadow_block(struct dm_transaction_manager *tm, dm_block_t orig,
 	r = dm_bm_write_lock_zero(tm->bm, new, v, result);
 	if (r) {
 		dm_bm_unlock(orig_block);
-		return r;
+		goto out_inc_orig;
 	}
 
 	memcpy(dm_block_data(*result), dm_block_data(orig_block),
 	       dm_bm_block_size(tm->bm));
 
 	dm_bm_unlock(orig_block);
+	return 0;
+
+out_inc_orig:
+	/* The caller goes on using orig when the shadow fails. */
+	dm_sm_inc_block(tm->sm, orig);
+out_free_new:
+	dm_sm_dec_block(tm->sm, new);
 	return r;
 }
 
-- 
2.55.0

