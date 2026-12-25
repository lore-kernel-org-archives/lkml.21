Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220827;
	b=a27jI5b+uQrdcdc6+yiQ5Bmk4NdMmUGI2tYfx9Xhu06xMG8t1/OWK2nLjITXqafROxQa
	 OWp1kgvBg/cObBAKBpSoC12fLSKhCSk9SudG9sFLbTRHMcNEXhTT+YaWA9RfrUlD/Rsax
	 dkzNDSjTOqUOgXo9ESmQrvEmGgIhz3NyFNKGX0pDp+BGeqevLU1LC2SUSAf2homRdGPJC
	 fYRj9X/4zR7KShRU67HGlibSbVbcXti87iOdz/aLtfwTQBQt1QfxUcKAO9AtaAmrZYlGE
	 fIPHqbNMShyzyWP9rXWWyzE863jeimw1y9oXReDv4PypwQdn64KahHlJsGR+jZEabmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
	b=JbHfohLAn5TCFKI+aqNn7ceB9Mxbz0gN1hG+33S4u3ZoA3J0nW+kUu4JK2FzQVxItlqx
	 8M0BVf9RoQ94+5A7l4mAyyMdqbT32FI6miuPzdlj1hnZXsSmVwd6SmdAy0ezVHHRZtMJv
	 v2O+EGc4DT5H+12GVnbOisxz5DdNnZ1eJfYfYdbU/IljlVUrgBdWzOKqfBoorMOCAsCp3
	 KpgzERpgwJqjcpCIKVtqWHAECv+4IpP7NJfyW5BQ1qE/aNOu/sW2TSZH73rF8UEEpxctp
	 0EyFnrwWoAv4JH927ZrAlPmx0wHYhHEkzehiPWeSTXafuHYIaxSrWNhYNDC4yyPACqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=bD0FOaes;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE92E606A329
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE92E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=bD0FOaes
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so213232f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220825; x=1798825625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
        b=bD0FOaesi8UFJ78yUmWNxfGB7wQOBpIlMiKyc+hgYVjlpKqnNu+/zJyfp0TW2kXC21
         RqFoJ4KUz9QvSaDdTE9LRVlTcQ8QJB/VNe2putInt6LDRPcqaruDZmeDHRdxAa7VMeN2
         UhhDnFpYpgXSYfOZV3uaSgGQaljW66nKFsdTYXdUwLJKxzGiITSPC+LI8SNKMsbQm8hY
         icaH/K3K5mletKGkEyIyYjE4r2Vk1Gp7jdyzOeyEyzV3ODGPONJNrF/xEv90ihYZY7Ur
         STinRr3SgVAwHd3/aSa8jn4pQ9sdp9L0CvjvHwjRkwRV+nGmhhY+owUYuNrexFw0MkWK
         fSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220825; x=1798825625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WVaT+n3Enhezphg1XFHTD60tjOOyhEJAH41BnEP1wPc=;
        b=2CsgRiFbZpgkE9TvGXwxV9xV/bElDcYDfN6UF3uFecWlJ10b8HdF3RBfqI5COGjdpQ
         9jDfsbal58FIR7eeWY1k2kpx1gmTvXuP4cLJH7sjlqJ+qUyugtv3D9npq+5c55GfrvNv
         NQWNbGWHnuTIqPV99iuGieg2rOCZOQptckffijzCZd3EdthQUdRq/7CtRn9ZaP3h5PcR
         8F0SCFCPur+iKmwBwMfh5H8XLS6F+CAFS76ySFNR0FNSlzUWGcE8x0gC7Yn9n+/dfBwn
         iMiV4M1yOQP4PNmsmUkeQnCCL0PmA3qjPBM7NxadYsFLqnDPx6JiPzwkNcm2XUHu8x7K
         d3aQ==
X-Forwarded-Encrypted: i=1; AL+hErGfWU8pOxwRPVw9uNNKpALBQIjAoopc+QcN0u2xWvpmiTqZ/VB5BdqaPZFtmBpdY7ZeOPk0hnFJxksDJGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyV0c56NLEE/ByukwFI2+Chh3rtWA/i8+7NxAR/y7uC77lkfgV
	u1QBRkRDblOG4T9zO8XkZj7Gkmiij1F7YmlEGU3pCPdMiNvMBxqpGiuubaMDVquCn7M=
X-Gm-Gg: AZFdTZeXZU+A7LLhj+ZXs+PF+LY1Bap9MnJhPU6qustdMuMJ/53B1R/ljrqDh2mgbKQ
	xHGnMXliACi86AR4G8KG4pSua9JE0S9ZocIKnzrmWne3tBloxef1pYbExQyVT7BiJvo+rLYL0dg
	9nwe6ZQ/rBPgqeyigw2bhw7VYMYi0cnqYHP63YpaP+4FY9aQtkbgbVC807LoAR5cyXpuAmWRu9w
	a1BohcAzKrT4WndGXqd5iqEBlRr9vdWXadF3plQSsXoziYAxJoX6Uxv8O0GUiQdWrMzLHjmBjMM
	z4SUqMnvV4+pCdFUsd9fBsR+N7CSlG1Qnu8QvHuyHH5derN5asWKHDuqXowMOTbHFhvVjWc2sTw
	h0YnyF6anqbi7PfXrpo9Ge/CJN91zgU3Q7fURbn0JAerLFdoQGOypGpmDa9CUEsjHVIBeYm986T
	4TIdiVckLXeMS9FEPC9lMNxwHNOT5AAAFNGro5bqygoKzgLSYbAIQy5GpgZYelT5dm16VHW1LTa
	EEKnuQgx7pQtNKHAHVzlRjj1klAWM3DssH7qDgRUbgZ5Nka0BFSkufR5YyJUCjPlNGfPsEWbdPs
	f+XHwyWjQynh07+dB90sNvGykM0g51GT6jx0wHO6yMk0hEpyC0V+ehFnXAZDsIXIh0qHgLNrAv5
	olVg6ToYY2r9uKIJBb7sNTg==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr10553249f8f.32.1798220825206;
        Fri, 25 Dec 2026 09:47:05 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm18825495f8f.0.2026.12.25.09.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:04 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:03 +0100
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
Subject: [RFC PATCH 4/9] dm-linear: report holes of the underlying device
Message-ID: <c5d4a79cd0378ced3ac7d9766a6936f1f3519c61.1798220518.git.lars.ellenberg@linbit.com>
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

A linear target over a loop device, a thin device or another dm device
reports all of its range as data.

Implement ->seek_hole_data() with dm_bdev_seek_hole_data() on the
underlying device, with the target's start offset applied. If the
underlying device does not support the query, the target is all data.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-linear.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-linear.c b/drivers/md/dm-linear.c
index 38c17846deb0..3dbd173a40f1 100644
--- a/drivers/md/dm-linear.c
+++ b/drivers/md/dm-linear.c
@@ -150,6 +150,19 @@ static int linear_report_zones(struct dm_target *ti,
 #define linear_report_zones NULL
 #endif
 
+static loff_t linear_seek_hole_data(struct dm_target *ti, loff_t offset,
+				    int whence)
+{
+	struct linear_c *lc = ti->private;
+	loff_t start = (loff_t)lc->start << SECTOR_SHIFT;
+	loff_t ret;
+
+	ret = dm_bdev_seek_hole_data(lc->dev->bdev, start + offset, whence);
+	if (ret < 0 || ret == LLONG_MAX)
+		return ret;
+	return ret - start;
+}
+
 static int linear_iterate_devices(struct dm_target *ti,
 				  iterate_devices_callout_fn fn, void *data)
 {
@@ -201,11 +214,12 @@ static size_t linear_dax_recovery_write(struct dm_target *ti, pgoff_t pgoff,
 
 static struct target_type linear_target = {
 	.name   = "linear",
-	.version = {1, 5, 0},
+	.version = {1, 6, 0},
 	.features = DM_TARGET_PASSES_INTEGRITY | DM_TARGET_NOWAIT |
 		    DM_TARGET_ZONED_HM | DM_TARGET_PASSES_CRYPTO |
 		    DM_TARGET_ATOMIC_WRITES,
 	.report_zones = linear_report_zones,
+	.seek_hole_data = linear_seek_hole_data,
 	.module = THIS_MODULE,
 	.ctr    = linear_ctr,
 	.dtr    = linear_dtr,
-- 
2.53.0

