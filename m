Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416846;
	b=dhWCP8UIfiE3y8A9wZKLKpu/OB9RsdHFEujYG8YYOiJx337IcL3mkYbj/IkNiax0Npts
	 gPCs7vLaKPVrUNodoxYF19LA8dqwK6qOufHQ8Xo9HeAoyj9cz6IJXcxcQ4UC1QXcSJD6y
	 JGA6iMY9BJiavE8FyBFNSIzgCBsZ3L+KqaIa7vT4jjWtobb3IK0KwX5zCmtVy1anabGi4
	 Jn8lbv1kitdRk0bPIvtbeqynY/exXv42KnNOjJfQd/MLQIDErRTIlGyHTC3xstsevsy4K
	 kcYQOW+Vj1O1me5/nkpDcNVgUG9tTfcAF0dexMiqti88xynX/B97VNLuM3oL+k7amyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416846;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aW6VFn4FuUPfXA7gehdZENZTECYpE7qWsL4c/WcLyoA=;
	b=hqr4MeCt3SG5C+HVgyHkoMx+RjI5fUoiS2v8fwUZ7vRVvwy0maLmzwMtrsDH6Dp8yz+t
	 ONgf1sQMOEj20ziJFJCYX9343vjuBq1YxDd7x74uHFz83JLUco2zDvfVblgp8atGHMhaQ
	 7rdL6tpNuylHAbaPrwAUwUL5d2GccUT0RBdIuwwEbYrOWpwMkXovlVtO99NjAK/4TAca6
	 CcNpCnWtYYAXABsjEwpnk6LGd5xXTGRzO6Bw+Um5A2xU6+NQDuSXotAbB73FEVnhJnRd5
	 Zl2ox58Z9hPlBJmxK4/5w5J5zJqZaiu9BYlVBMgGdJQwIRzI727/OlBdEEb+Z8D0cqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DygJTRCP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4140606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DygJTRCP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440661F00936;
	Wed, 16 Dec 2026 10:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416846;
	bh=aW6VFn4FuUPfXA7gehdZENZTECYpE7qWsL4c/WcLyoA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DygJTRCPzb1A3WtPDgNNaraHymn59DVLF7Id21lyai7Fn3+XbaHgcJP0oX/on9DF0
	 P//mwZGQAQwKix12isP+y/kVgrgus7IX+PIASpg8nMBQ60RuKXZ/zMFuScaqTN6SjI
	 tQrdUz74QkUFfs4JkvgzcVGJrTSIxzJpwNv802rYZRjQvvSFluHoT5S9gx1X4+7Qoi
	 Lc677qenWot0tYH27+vs6sfB8DinzamtPN0VZjaM4WfcBuIHeLULoZrxqCJpYkmcdf
	 Oc+a/avFi5CeLCZigKRzu/yRIrIMdm6Dr4Ujba3Z1RW+eHcoZsm0YEjnVBUBNS7BuE
	 Fc93rySDIw9Gg==
Date: Wed, 16 Dec 2026 11:27:20 +0100
From: Gao Xiang <xiang@kernel.org>
To: daejun7.park@samsung.com
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] erofs: allocate file-backed mount requests from a
 bio_sety
Message-ID: <ayJnV3-Nr7TqhkCw@MacBookPro.fritz.box>
Mail-Followup-To: daejun7.park@samsung.com, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>, Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
References: <20261103-erofs-fileio-bioset-v2-0-5b91af423f72@samsung.com>
 <20261103-erofs-fileio-bioset-v2-3-5b91af423f72@samsung.com>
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
Content-Disposition: inline
In-Reply-To: <20261103-erofs-fileio-bioset-v2-3-5b91af423f72@samsung.com>

On Tue, Nov 03, 2026 at 03:29:33PM +0900, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> Since commit 9f74ae8c9ac9 ("erofs: shorten bvecs[] for file-backed
> mounts"), a file-backed request holds at most 16 bvecs. A 1 MiB
> readahead window of order-0 folios then takes several backing reads.
> 
> Allocate requests from a bio_set, using the mempool that commit
> considered. Each path submits its request before it allocates the
> next one.
> 
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Reviewed-by: Gao Xiang <xiang@kernel.org>

Thanks,
Gao Xiang

I also applied the following diff to simplify a bit:

diff --git a/fs/erofs/fileio.c b/fs/erofs/fileio.c
index a0f745f0c172..1aa6324b3ff8 100644
--- a/fs/erofs/fileio.c
+++ b/fs/erofs/fileio.c
@@ -10,10 +10,7 @@ struct erofs_fileio_rq {
 	struct kiocb iocb;
 	struct super_block *sb;
 	refcount_t ref;
-	/*
-	 * must be last: the fields above are the front_pad of
-	 * erofs_fileio_bioset, and inline bvecs follow the bio
-	 */
+	/* must be last: inline bvecs follow the bio */
 	struct bio bio;
 };
 
@@ -116,14 +113,13 @@ static int erofs_fileio_iomap_read_folio_range(const struct iomap_iter *iter,
 			   offset_in_folio(folio, iter->pos))) {
 		struct super_block *sb = iter_ctx->realinode->i_sb;
 		struct erofs_device_info *dif = iter->iomap.private;
-		unsigned short nr_vecs;
+		unsigned int nr_vecs = DIV_ROUND_UP(iomap_length(iter),
+						    PAGE_SIZE);
 
 		/* submit the existing range if there was one. */
 		if (ctx->read_ctx)
 			erofs_fileio_iomap_submit_read(iter, ctx);
-		nr_vecs = bio_max_segs(DIV_ROUND_UP(iomap_length(iter),
-						    PAGE_SIZE));
-		rq = erofs_fileio_rq_alloc(sb, dif->file, nr_vecs);
+		rq = erofs_fileio_rq_alloc(sb, dif->file, bio_max_segs(nr_vecs));
 		rq->bio.bi_iter.bi_sector = sector;
 		bio_add_folio_nofail(&rq->bio, folio, plen,
 				offset_in_folio(folio, iter->pos));

