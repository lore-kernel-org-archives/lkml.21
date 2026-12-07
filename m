Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624260;
	b=yYSGhZQEVWU+E4x18oFN8yH3Q8MiFftwuOohDDSyalsnSL/ZXAekqeMRtkSblc5TzCOP
	 mLPqNlozlqcZhJ3+lls/W9ZQ4+cYFrKGPeVZyU0JKvpnaD3UyqsPb5vx3zo8LW9+9gMIl
	 ZMybsBgnjIFYEP34z432TYl/27dE+i5f+k58Zvo8xijWvdyt2/mq6+75GEMGXsz0wuDAR
	 PfZdrBQ9vpm9OP/btJhS9ZBPf+RnzxDPr0nXaQ77Buj9KqzXwhXy6DROb5G+FXUVrN/kN
	 tDp4lCbPROHkx8oT8XSJUetTf38Xx41BR0BPiyy7kIglvJ7/N7IT6Y/JD/Myd5Eii4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624260;
	h=DMARC-Filter:DKIM-Signature:To:Cc:From:Date:Mime-Version:
	 Content-Type:Content-Transfer-Encoding:X-Original-From:
	 X-Lms-Return-Path:Subject:References:Message-Id:In-Reply-To:X-Mailer;
	bh=ffSRmZ8DAa7R3fUdLJ/7FAtjJpRNwW++IIU+2g8f+m8=;
	b=u+xVWi48mlIkzEsInwUsju7ooA1A7DdCdhFfVJcURUwE+eZSjk4hwPHkiXlF5NQpxNTH
	 /gBjUSt13LjkjBKPmiGfv7Qh1m6qrHdkoVhcQcXnqXkVoajq5UpOwjEUUukBAbdu5m1kJ
	 lYkPmvJR2XxW26szH2V+EDmcjd//Sysl5sFILi4JAdF8gyxaiSgZhnSFIiMzMOGeEELnt
	 HI3srWYBREYgzSmFFGvY+CMgxXyyf4/qHCFv6qeZvpJiEIv6KO5YhtC+Zzs2x6OP5yLQg
	 9LyzZAy5Pqni7WRfppZnfjX+2sQnH962nq8Mubs54qIgOiqbR1bL/TOTEMhQpLmMe8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=A425EduV;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A013D606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A013D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=A425EduV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796624255; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ffSRmZ8DAa7R3fUdLJ/7FAtjJpRNwW++IIU+2g8f+m8=;
 b=A425EduV36l60JNm8ms97isZvr9Pz9RfFgP/2nO0q8cy9PuxK7AxHRe2iBfkffhH7UvSaJ
 Mae3GWfl6YwPgKQEZWrVnoVB/wqyVqlHosnSCNJeCScVoYO+mOt/cUkbIgSn93n6OrVGvk
 4ICi5lVqqwwk7xApdDpdN1HSjr6JIOJDsZy5FUp4IvU78PahSMPXN2B3mH5m4YYpafoX2Z
 DCA9+IbDpA2YiP1z3QM0AP4zopRvw8pfLvD8WQMuDTE6XbFrol+yvTXI7sX28uTulWp3ww
 pohVWKrVqXDnOwnpJ3qIx3PyygKK1nsK8gKY8SX238yITbkXslul/T9FgrOSNg==
To: "Jens Axboe" <axboe@kernel.dk>, "Tejun Heo" <tj@kernel.org>, 
	"Josef Bacik" <josef@toxicpanda.com>
Cc: <linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Date: Mon,  7 Dec 2026 06:16:46 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b164f7d+3e3737+vger.kernel.org+changfengnan@bytedance.com>
Subject: [PATCH 3/3] block: check request adjacency before blk_rq_merge_ok()
References: <cover.1796614246.git.changfengnan@bytedance.com>
Message-Id: <18820e406bdde5251b612b68ca1d013adad53a57.1796614246.git.changfengnan@bytedance.com>
In-Reply-To: <cover.1796614246.git.changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5

blk_attempt_bio_merge() calls blk_rq_merge_ok() before checking whether
the bio is adjacent to the request at all.  blk_try_merge() only looks
at the request's op, position and size and the bio's sector range,
while blk_rq_merge_ok() also dereferences the request's first bio to
compare its write hint, write stream and I/O priority, and with
BLK_CGROUP=y its blkg pointer.  For random I/O the plug almost never
holds an adjacent request, so that work is wasted.

Ask blk_try_merge() first.  A merge still needs both checks to pass, so
which merges are done is unchanged.

Same test as the previous patches, IOPS change against the previous
patch:

                      non-root cgroup      root cgroup
                       v1       v2         v1       v2
  raw bdev, polled   +3.7%    +3.3%      +3.2%    +2.6%
  raw bdev, IRQ      +1.6%    +1.4%      +1.8%    +1.5%
  ext4, polled       +2.7%    +2.3%      +2.6%    +2.1%
  xfs, polled        +2.7%    +2.1%      +2.7%    +2.2%

That is 85-129 fewer instructions per I/O.

Profile of the raw bdev polled case, self % of cycles, before -> after
this patch:

                                 non-root cgroup
                               v1              v2
  blk_rq_merge_ok          0.86 -> -       0.86 -> -
  blk_integrity_merge_bio  0.11 -> -       0.18 -> -
  blk_attempt_bio_merge    0.41 -> 0.29    0.63 -> 0.42
  blk_try_merge            0.25 -> 0.30    0.34 -> 0.32
  blk_attempt_plug_merge   0.28 -> 0.26    0.31 -> 0.30

                                   root cgroup
                               v1              v2
  blk_rq_merge_ok          0.95 -> -       0.84 -> -
  blk_integrity_merge_bio  0.15 -> -       0.18 -> -
  blk_attempt_bio_merge    0.63 -> 0.36    0.61 -> 0.42
  blk_try_merge            0.29 -> 0.33    0.29 -> 0.23
  blk_attempt_plug_merge   0.32 -> 0.29    0.33 -> 0.30

Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/blk-merge.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/block/blk-merge.c b/block/blk-merge.c
index 501ddc01c4499..6955d7b925a88 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -1090,10 +1090,17 @@ static enum bio_merge_status blk_attempt_bio_merge(struct request_queue *q,
 						   unsigned int nr_segs,
 						   bool sched_allow_merge)
 {
-	if (!blk_rq_merge_ok(rq, bio))
+	enum elv_merge type = blk_try_merge(rq, bio);
+
+	/*
+	 * Check for a contiguous or discard merge first: it only looks at
+	 * @rq itself, while blk_rq_merge_ok() also reads @rq's first bio, and
+	 * random I/O almost never finds a mergeable neighbour.
+	 */
+	if (type == ELEVATOR_NO_MERGE || !blk_rq_merge_ok(rq, bio))
 		return BIO_MERGE_NONE;
 
-	switch (blk_try_merge(rq, bio)) {
+	switch (type) {
 	case ELEVATOR_BACK_MERGE:
 		if (!sched_allow_merge || blk_mq_sched_allow_merge(q, rq, bio))
 			return bio_attempt_back_merge(rq, bio, nr_segs);
-- 
2.39.5
