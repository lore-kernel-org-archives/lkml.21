Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220860;
	b=CmysgHbCUDW2Nl8DDppH48cFxZTJ01NCfTQSKZvzheyu9mCpllynKplRAGN+AXVRI2V3
	 aXGJXluCWHLA4EY4Na2711PoRtM+1Fl4A+MlNRp30P5fTsWw4uf301BJV1qGHzdvLzuhB
	 pwBlhB8lY9TmjgHlM1qeNzsDrMQUptNNpgwKYodlqZsUcqohxP6vUPaULw0f7rdCv3nwk
	 sdsasKH9UMgTsS/g0g3HGmN4w+KUwlyhiyqO+pej7c++9PrTuOq4IBy7QTzD8nEOgBloW
	 JFmd1R4ywTPMu+bZhPw/hOorK9g1hi42AZAQWki0ISYWWNrHkHCtiQ65tEcSV4pTrBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
	b=1KWjrJeGcM5ya41AXeCBQ+hdE9TYpNg0NwxexPXuuVd1Yfy88qtLDakWAlF0klTo7aSP
	 4kthwSm0ip5WKN8cycqHIa7IQpN7RaLUGyOlLwrHm8C9dLd46wrITTVrTZr+h0lHX68WF
	 dimdypWhFSUSKYB0mfsOpTsQ9S7AcM8fEDqJUGFtQMFXDJ4+IXmf2x1ZquacEZ2XVyCKa
	 Q1wWscHLUiGCA1w/vBfs+CxfDC301khdwlNQFOfNLneOUu+K5M+QvLF5ErkI8gmEfWtmO
	 mUs5SIViKHEIZhiBkOzWPJdYMy/oi3b6bdzS/bHExP4QXR7L1LhGvSl7EVqFvdHCHIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dpmeQ2e0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6531606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6531606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dpmeQ2e0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso25627865e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220858; x=1798825658; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
        b=dpmeQ2e09nB8UZjavjdC5QD0nYcFIp6JyXQ6qL9UGMPKva4MCf0HIL2tgK7k2BUGo1
         ew/cp8YHSyqQ4ue8Ooxhr+EfNGgQ1uIfGNFZvlsTK5jLLxLpVUWzZZcQrCuGqXI4j76e
         CgSetgU8wTBw5c4g/OV0K8Yw4zSqYLdks7B7PegYpftc2D90kdofypK/NRkU9VZOGiQo
         ZfkZnbbSrKCITs/PlfFcJ2TidwSwoaXcLHHM1tb1zgHYfWfrehnANCr3HPgg6uGn2e9A
         XFzdBvZCd4jZ24x85eLJstdLI3FI94DxiHL50AKHXlmkvBD1QIf6qpxmkUoJmKPEuYYn
         HL/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220858; x=1798825658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
        b=L13ZZQNq0E8gTuWvS55RkU/daTPTx/qqUAmuWneHp5eTPlBQw3CXwKrYv2HgWDxu3F
         ATRt8/Gl9kIJD9uFyFO8B0tatnFOYzZOd2GkkM3CzytOssvIMc/6Bl/qHTab2/FHVMtR
         alWmm7G0qbFtr8EDgaEtIPHDD68s1OslSr8opY7IFUOzyJA4IBsapw9wY+VWfw4hlMLy
         sAPI3UfGIyBcACXj3sQlSOwC+iFVkVvQC0/mdQQU5cp7kngCDlboFx0fSLuMA3VHbpcF
         wBD6CjBu+GzPlaXXbY5G3K12aESMBFCWw6wu8wfXL+zwwr2xqWTsxEcgDT53OhzLEpK8
         FZGg==
X-Forwarded-Encrypted: i=1; AL+hErEQvnbC8/vMkrWs53+1cwdjYoXjALnPr7ALpkQmqq8KMDtLxgMfM6YFtEAWWpP3nBoUdt2jfRbRkVg5/y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFKpo2aGphP+fyqksfmyhQ8nS+/9aj+HGZ4IwoQ7NV0EUxVJPR
	kl/N+N0I0vcGZ5kZf9Q77eguGuZr+KXRojFWCI6IShUPczEunK/n02YFLQkIdSxty7s=
X-Gm-Gg: AZFdTZfR4E7nKd44I5kZq1jeUeSYqqqgucWEdPa2dgSRQgTK4hyIdlBr9H8MazZgiyf
	4xGYwHPmEF10pBko7iARV0k41HA2+kwQQYuj9FJX70HakGaik567v2ka+Q/lqpTriaBjK2xySyS
	Zp9wa39FTqjqslvqdzqsdSfSJaIk8Q153NpqOQCO1CID/sXBDu7UJffefnt/q2kvU5eHq5FAg0c
	a2QKqQT8oX4KLZcYOK3q0zfOJQph0ob016ShJ2F2uqgj0VbXfjnWKRVoMCnmGCehYhvK1hCymTb
	Uj/P4cQPATtHw+0K3P/4Kb0GnRKmp75huJxCwOg3L7X9G3EsI1WtZzo6SDkzTe04MaoKLE0CVVP
	jFcPPbx5giYCL4xya3tKe1bjIywrnJXo7/OqR9fwyPP6TrGNhVRmlAsmFXltKe0thCYL6WqcjBi
	Ad+6OVBle+iQw0aU0So3e/o4lPZiz/fnYOo5clQAo7oPon+fCCK5iqZyBRQgpiT3SqsSW1iS9OV
	tcbDAg2boXpXs0VejBuPG20mdp9CGSfZYXiCx6PjVqzV9vTkijuzBPO3+VWUdPgVw+91jYT5avi
	CWsjBF5wDB/c35wsAPjrpIKz6XDA0cWNyXhIqf7t2pJbS93h0M4MwW5YSbJxuZa9iYmkomRnyNX
	cgar0a+OEmuFvDs9rMUImKQ==
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdcf85bcdbmr166100755e9.4.1798220858418;
        Fri, 25 Dec 2026 09:47:38 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm80545145e9.9.2026.12.25.09.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:37 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:37 +0100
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
Subject: [RFC PATCH 9/9] loop: read the range past the end of the backing
 file as zeroes
Message-ID: <4aab309db8c529036f409e84efa754167e1c3662.1798220518.git.lars.ellenberg@linbit.com>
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

A read of a loop device at or past the end of its backing file fails
with an I/O error. That range exists when the backing file shrinks
after setup. Before v6.15 only direct I/O failed there; buffered mode
returned zeroes. Commit f2fed441c69b ("loop: stop using
vfs_iter_{read,write} for buffered I/O") moved buffered reads onto the
direct I/O completion path, and the error comes from commit
f9de14bc7e7a ("loop: handle short DIO reads"), which needed a way to
end a read that makes no progress.

Treat the range as if the backing file were sparse up to the device
size: a read that makes no progress at the end of the file completes
with zeroes. Real I/O errors from the backing file still propagate, and
the buffer is still zero-filled before completion, so stale memory
never reaches the reader (commit 306df0716aa2 ("loop: zero fill bio
instead of return -EIO for partial read")). Writes there already
succeed and extend the backing file.

SEEK_HOLE reports that range as a hole, and SEEK_DATA skips it. If the
file ends inside a sector, a read of that sector still fails.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/block/loop.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index cf44d3a36c7f..52350caf1998 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -354,8 +354,10 @@ static int lo_req_flush(struct loop_device *lo, struct request *rq)
 
 /*
  * Short read or write - if we get some data, advance our request and retry it.
- * If we get no data, an oversized completion, or a non-sector-aligned
- * completion, end the request with EIO and zero any remaining read data.
+ * A read that gets no data is at the end of the backing file: the rest of the
+ * device reads as zeroes. End a write that makes no progress, an oversized
+ * completion, or a non-sector-aligned completion with EIO, and zero any
+ * remaining read data.
  *
  * Unaligned completions cannot be passed to blk_update_request(), which
  * advances rq->__sector in SECTOR_SIZE units. Backing files can legitimately
@@ -364,18 +366,21 @@ static int lo_req_flush(struct loop_device *lo, struct request *rq)
 static void lo_handle_short_io(struct request *rq)
 {
 	struct loop_cmd *cmd = blk_mq_rq_to_pdu(rq);
+	blk_status_t sts = BLK_STS_IOERR;
 
+	if (!cmd->ret && req_op(rq) == REQ_OP_READ)
+		sts = BLK_STS_OK;
 	if (!cmd->ret || !IS_ALIGNED(cmd->ret, SECTOR_SIZE))
-		goto fail;
+		goto end;
 	if (WARN_ON_ONCE(cmd->ret > blk_rq_bytes(rq)))
-		goto fail;
+		goto end;
 
 	blk_update_request(rq, BLK_STS_OK, cmd->ret);
 	cmd->ret = 0;
 	blk_mq_requeue_request(rq, true);
 	return;
 
-fail:
+end:
 	if (req_op(rq) == REQ_OP_READ) {
 		struct bio *bio = rq->bio;
 
@@ -384,7 +389,7 @@ static void lo_handle_short_io(struct request *rq)
 			bio = bio->bi_next;
 		}
 	}
-	blk_mq_end_request(rq, BLK_STS_IOERR);
+	blk_mq_end_request(rq, sts);
 }
 
 static void lo_complete_rq(struct request *rq)
@@ -1802,7 +1807,7 @@ static void lo_release(struct gendisk *disk)
 		__loop_clr_fd(lo);
 }
 
-/* Reads past the end of the backing file fail: report that range as data. */
+/* The range past the end of the backing file reads as zeroes: a hole. */
 static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
 {
 	struct loop_device *lo = disk->private_data;
@@ -1820,19 +1825,17 @@ static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
 
 	pos += offset;
 	ret = vfs_llseek(file, pos, whence);
+	size = i_size_read(file->f_mapping->host);
 	if (ret == -EINVAL || ret == -EOPNOTSUPP)	/* no hole support */
-		ret = whence == SEEK_DATA ? pos : LLONG_MAX;
+		ret = whence == SEEK_DATA ? pos : size;
 	else if (ret == -ENXIO)
-		ret = LLONG_MAX;
+		ret = whence == SEEK_DATA ? LLONG_MAX : pos;
 	else if (ret < 0)
 		return ret;
 
-	size = i_size_read(file->f_mapping->host);
-	if (whence == SEEK_DATA)
-		ret = max(min(ret, size), pos);
-	else if (ret >= size)
-		ret = LLONG_MAX;
-	return ret - offset;
+	if (whence == SEEK_DATA && ret >= size)
+		return LLONG_MAX;
+	return max(ret, pos) - offset;
 }
 
 static void lo_free_disk(struct gendisk *disk)
-- 
2.53.0

