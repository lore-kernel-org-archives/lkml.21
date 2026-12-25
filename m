Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220847;
	b=aud1IYUsNcmJkgZ56npCBxJNZ7GQhi86wSuQAnC1mBnXynj6JYNBd5Jn0nuQmVKWqNMz
	 TFI3gth0EN3hHa05A0g1gZ7IrMNpUbub+mvjHd53Aj9CPex5wcPN7TbiCfM4BIMG3sd+a
	 19M1Y9NLZP0x4VfND2gnrLEKN1hGn/ZjvgAYxTFyhyk2E5SklTrF11mig4IOO0Ql8sXDE
	 nQJeu1jOVv5JaQL6uu2KCLFVu7lp6DAOzVVoWkQn7ufjE520XApJCZEKt90VOna1UDTTo
	 bktAA3MPckO7Jgc2GvZQbqJiev2m5ZW2h72oLCiKScJQWcJboKWcU2yeMtaN4++egTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
	b=NFZubwd4NbrPFV02VfuZygArS04388TwIP1S+JgsQPjR4RMHuFQZBtL6HwTz5nHuzUJL
	 yAw/ksUitY1mvOBpKc3+/VQSd9/zxDtiwkve0Q3gboTrqwlngj5OuD5BL3opENePl0IW+
	 MW6jXi3W2kKm6D4h7aE/GYd9/XbvKKogC/+dTNdNWZ+oDnZZinW+FKcAN0G7H/+f7j/hP
	 x1dVgRoK8X6SIiWPMo2d+dAe0EZBUDmqpfcYeWKIXGBqEYkg1fchpDGoNNpHPYVrOU6dp
	 h95ANnib95SQ31ANX2shonQYyVxwyU+92U1W3ErwaQDan+6Sjp2JCrKIJ8yRViOECgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=FTsJthOf;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4DF606A323
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4DF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=FTsJthOf
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so1431864f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220845; x=1798825645; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
        b=FTsJthOfp/vTpAH7iaRXN2Yzrv5oWEDUY3U1tyIrA34/wMSPguut0SxqoddJvA8lRN
         XRa+KXZ+YTElRxPYFpUEA5Td+iV9pfQVd4+PG+33HIyjGBxdLK0YjzTa2pCI0ssnLCYk
         db9fWaR1EIUiW2Leb6HsVeBzCCRflqnmcvNa7bqwQMz7xKv3vWYLR9JD7/Uwwn0XTukY
         KfaQJG4Xetua1KFRYVnnR1lg1f6pGO9XkK/UPDHYOlpvE3atMZUQRtAntPLdTvZOTiBx
         lX3ivTsIQCXwacS4lHdFB62EgwgcZBhvIcjQsWMGQqvSd1tLhRnGyXytyLeicgOp8ghz
         3H/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220845; x=1798825645;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
        b=d+f/xykagHAePMPhzTHw8rywO6d7REOHq6iSYLO6RwIOLGz/b/9y1aQOptnWAsCJoc
         H/CMx+5TjVxuF+0YlB4+LvV7aofhgihi3H4e63nart46jHhs5SxzkZsZq3tYqRMllQNX
         7fCaNqYXBwf5RrrjsAJbJsYsHu5r3vIbFhh1WYmlXsmEzXUURgoBer+CeMfayz1brRLA
         uDH98b5iM0e15e/6ffup30n72vY8L7gEc5sOgw0dZHEgDBUF3/WGPjwrph4rdtg0cLh5
         hOuhMIHmrFcf4p3dBDFcdAPd5mVzBL6bIbvMg7I3c7Qwm7NmL4aahoVwOsNBGIBKLNwf
         YaVA==
X-Forwarded-Encrypted: i=1; AL+hErEUUmrz0iUoaCyZM/9hB2yCIAjL3lbIU9BDozB34BFlE5ICmNNT1AMf+u3d7JgLcMzKcZj26PbKhMFfzNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIHX1X4DvJL54eNVZJiQrMXPogYRBaFyS/5eClvypNUCJZz/8n
	AR+SCnKTyDr0gs3T1dhzq4OjqkhHQv0FuImCrC+eu4aSs15PhQAPv8l+LVTU+tH7eaY=
X-Gm-Gg: AZFdTZdy/ZiyOASDffhwRmetcrdWGJClrTicy54IkIfQD7yzNadUos9i49zC1hQJsL6
	gMH4Pt6nyLAmQDLD29Ep9j5g84O65fhYFnkFuLi9y+/ve9XBe0WAOcpjbOYtAzVS3aHMhtm9w7B
	c6PbPYKHtapwSvJhpvtoQDCUZIpniwZ8irvwPVaTQydufrijwxMCA7balBUEf8492i3emL1XtqR
	0hrWY6x0XqDid7BOArwp1B9uUmZwNz9uOJH37qqCVYkS/+aJ0MxuGo9IXoFjCiuJj/o8F62zLCO
	7E+tRoxKw/Gc1jG8GYWUceisMoRts2+A0zhesPHxGkqLWxZxplSDmDqBaUbMChWruPcYhOVy1Jl
	SyqntGq78QNcd9dTmIZPpJCM7s96RC+QRVB3d4/Id+mnryCB4/Su5LYzDlAYBCKsn8QUpV5LtU1
	qPv2++N+gGaoB442JpBHsLuDp1xmCmqSz+27U+vNSRrd8Of8fLzT0RI7B0twhDGu15qIy6yHvfL
	o2xV4NnNzG9dEqN8zSLTMaokCqptp45mhPU4/3tMNy+zm6cJcko8BAwC1rqmowT1vySiMFd0QIn
	NAbPqw3O2dehwj1Ed9qQ5MkhdzRTLFh8BpG+Joo5AzywN5YLFxA5luqcuZA+AlqYR4iBB9HRxwK
	zMcqwq/NhOczcnf15iw1O5g==
X-Received: by 2002:a05:6000:2383:b0:4ef:d4dd:44a6 with SMTP id ffacd0b85a97d-4effbcc1efemr21459302f8f.30.1798220845234;
        Fri, 25 Dec 2026 09:47:25 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm17950711f8f.11.2026.12.25.09.47.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:24 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:23 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 7/9] dm thin: report unmapped blocks with SEEK_DATA and
 SEEK_HOLE
Message-ID: <fee4b95b0082e3eba5b67545d0ac70c958bccec5.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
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
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A thin device reports all of its range as data, so tools that copy or
back up a thin device read and write every unprovisioned block.

Implement ->seek_hole_data() for the thin target: an unmapped block is a
hole, a mapped block is data. Holes are whole thin blocks. SEEK_DATA uses
the existing next-mapped-block lookup; SEEK_HOLE uses
dm_btree_find_next_absent() in windows of 64k blocks, so that the root
lock is dropped and fatal signals are seen during long mapped ranges.

With an external origin, an unmapped block below the origin size reads
from the origin, so the query is forwarded to the origin for that range.
A pool in fail mode returns -EIO.

dm-thin inserts a new mapping before it completes the write that
provisioned the block, so a completed write is never reported as a hole.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-thin-metadata.c | 34 +++++++++++++
 drivers/md/dm-thin-metadata.h | 15 ++++++
 drivers/md/dm-thin.c          | 90 ++++++++++++++++++++++++++++++++++-
 3 files changed, 138 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcbe53..f97ad0446cad 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -1638,6 +1638,40 @@ int dm_thin_find_mapped_range(struct dm_thin_device *td,
 	return r;
 }
 
+int dm_thin_find_next_mapped_block(struct dm_thin_device *td,
+				   dm_block_t begin, dm_block_t *result)
+{
+	int r = -EINVAL;
+	struct dm_pool_metadata *pmd = td->pmd;
+	struct dm_thin_lookup_result lookup;
+
+	down_read(&pmd->root_lock);
+	if (!pmd->fail_io)
+		r = __find_next_mapped_block(td, begin, result, &lookup);
+	up_read(&pmd->root_lock);
+
+	return r;
+}
+
+int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
+				     dm_block_t begin, dm_block_t end,
+				     dm_block_t *result)
+{
+	int r = -EINVAL;
+	struct dm_pool_metadata *pmd = td->pmd;
+	dm_block_t keys[2] = { td->id, begin };
+
+	down_read(&pmd->root_lock);
+	if (!pmd->fail_io)
+		r = dm_btree_find_next_absent(&pmd->info, pmd->root, keys,
+					      end, result);
+	up_read(&pmd->root_lock);
+
+	if (!r)
+		*result = min(*result, end);
+	return r;
+}
+
 static int __insert(struct dm_thin_device *td, dm_block_t block,
 		    dm_block_t data_block)
 {
diff --git a/drivers/md/dm-thin-metadata.h b/drivers/md/dm-thin-metadata.h
index 2f64f48b5f19..f09d0fcb1719 100644
--- a/drivers/md/dm-thin-metadata.h
+++ b/drivers/md/dm-thin-metadata.h
@@ -156,6 +156,21 @@ int dm_thin_find_mapped_range(struct dm_thin_device *td,
 			      dm_block_t *thin_begin, dm_block_t *thin_end,
 			      dm_block_t *pool_begin, bool *maybe_shared);
 
+/*
+ * Find the first mapped block at or after @begin.  Returns -ENODATA if
+ * there is none.
+ */
+int dm_thin_find_next_mapped_block(struct dm_thin_device *td,
+				   dm_block_t begin, dm_block_t *result);
+
+/*
+ * Find the first unmapped block in [@begin, @end), or @end if every block
+ * in that range is mapped.
+ */
+int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
+				     dm_block_t begin, dm_block_t end,
+				     dm_block_t *result);
+
 /*
  * Obtain an unused block.
  */
diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index e695fc356c4d..8c98f8f242ca 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -4468,6 +4468,93 @@ static void thin_status(struct dm_target *ti, status_type_t type,
 	DMEMIT("Error");
 }
 
+/* Unmapped blocks below origin_size read from the external origin. */
+static loff_t thin_origin_seek(struct thin_c *tc, loff_t pos, int whence)
+{
+	loff_t origin_end = (loff_t)tc->origin_size << SECTOR_SHIFT;
+	loff_t ret;
+
+	if (!tc->origin_dev || pos >= origin_end)
+		return whence == SEEK_DATA ? LLONG_MAX : pos;
+
+	ret = dm_bdev_seek_hole_data(tc->origin_dev->bdev, pos, whence);
+	if (ret < 0)
+		return ret;
+	if (whence == SEEK_DATA)
+		return ret < origin_end ? ret : LLONG_MAX;
+	return min(ret, origin_end);
+}
+
+/* Bounds the time that one metadata walk holds the root lock. */
+#define SEEK_WINDOW_BLOCKS (1 << 16)
+
+static int thin_next_unmapped(struct thin_c *tc, dm_block_t block,
+			      dm_block_t nr_blocks, dm_block_t *result)
+{
+	dm_block_t end;
+	int r;
+
+	do {
+		if (fatal_signal_pending(current))
+			return -EINTR;
+		end = min(nr_blocks, block + SEEK_WINDOW_BLOCKS);
+		r = dm_thin_find_next_unmapped_block(tc->td, block, end, result);
+		block = end;
+	} while (!r && *result == end && end < nr_blocks);
+
+	return r;
+}
+
+static loff_t thin_seek_hole_data(struct dm_target *ti, loff_t offset,
+				  int whence)
+{
+	struct thin_c *tc = ti->private;
+	uint32_t spb = tc->pool->sectors_per_block;
+	loff_t block_bytes = (loff_t)spb << SECTOR_SHIFT;
+	dm_block_t nr_blocks = div_u64(ti->len + spb - 1, spb);
+	dm_block_t block, next;
+	loff_t ret, mapped;
+	int r;
+
+	if (get_pool_mode(tc->pool) == PM_FAIL)
+		return -EIO;
+
+	/* Each pass looks at one unmapped range and the mapped block after it. */
+	for (;;) {
+		block = div_u64(offset >> SECTOR_SHIFT, spb);
+		if (whence == SEEK_HOLE) {
+			r = thin_next_unmapped(tc, block, nr_blocks, &block);
+			if (r)
+				goto fail;
+			if (block >= nr_blocks)
+				return LLONG_MAX;
+			offset = max_t(loff_t, offset, block * block_bytes);
+		}
+
+		r = dm_thin_find_next_mapped_block(tc->td, block, &next);
+		if (r == -ENODATA)
+			mapped = LLONG_MAX;
+		else if (r)
+			goto fail;
+		else
+			mapped = max_t(loff_t, offset, next * block_bytes);
+
+		ret = thin_origin_seek(tc, offset, whence);
+		if (ret < 0 || ret < mapped)
+			return ret;
+		if (whence == SEEK_DATA)
+			return mapped;
+
+		offset = mapped;
+		if (fatal_signal_pending(current))
+			return -EINTR;
+	}
+
+fail:
+	/* the metadata lookups return -EINVAL when the pool failed */
+	return r == -EINVAL ? -EIO : r;
+}
+
 static int thin_iterate_devices(struct dm_target *ti,
 				iterate_devices_callout_fn fn, void *data)
 {
@@ -4504,7 +4591,7 @@ static void thin_io_hints(struct dm_target *ti, struct queue_limits *limits)
 static struct target_type thin_target = {
 	.name = "thin",
 	.features = DM_TARGET_PASSES_CRYPTO,
-	.version = {1, 24, 0},
+	.version = {1, 25, 0},
 	.module	= THIS_MODULE,
 	.ctr = thin_ctr,
 	.dtr = thin_dtr,
@@ -4516,6 +4603,7 @@ static struct target_type thin_target = {
 	.status = thin_status,
 	.iterate_devices = thin_iterate_devices,
 	.io_hints = thin_io_hints,
+	.seek_hole_data = thin_seek_hole_data,
 };
 
 /*----------------------------------------------------------------*/
-- 
2.53.0

