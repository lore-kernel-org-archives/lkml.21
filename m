Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106463;
	b=SuKf8Iy6+TkgMJ8O7IO4yZxVGzASH94fqQ4XEbvF0FdfqDndTexBGtznEpNDebS6Kzqu
	 bKfju2REbI8UqL3EUZFPS6zv0ZlXzkxPkcdLorAAsgpZCozXRPSwqjQEDgsunQT9ZaDnG
	 G62iBxUG/1LhvzWqjrL6rtp46eLkVMYTb4hqjTQ6QJx6AXWxkYhJtmYrUsrGCDr/EYwwW
	 kjZDWFHdKmO1Za+QH/hV9opz/Oj3f2bXpNcjclOIiW/Sf9fZBzW9s0dfx5aak8zHlzcLu
	 23n4cTBviFR+UjyMQokd0QidRnIxGFxTiRbxI5dQNMVn6kr76xqLIF/lh6NvNJiACYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
	b=hRK07bN+YKdDbp7Gf7UE5CRbGU0br00ZrQgJ+0ldGnNFBqdorQZVk7AM5dwl511+pH9p
	 lavH/ClfW7oxGOGZbuhYaFaZ7YpH1nB8yfytunQboSSmm3CZXuERNeVLC3cMxLRZuM+9o
	 Q1L6+I49SmXRrMckr9l+NnVaUNavN4/jWA0FQs6f8NS8cbqSdePEd7AQaX8AtGVGqH329
	 GGoumAazY+kCrh/nQbJfL97Xd1v7o2XZ56VeA+gpVMMWUFU9zHevLHKN8tzCtAZn+/12K
	 faIWt0HPuk4ktjRqRoJ4gtPjETj7ezOn0fuZBe6Dyo1ZLh5lXEIfEimx4ngXxTvl0UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gt3gx+jl;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192ED606A683
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192ED606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gt3gx+jl
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so6488422eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796106462; x=1796711262; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
        b=Gt3gx+jl5MR0UMHIw7nTjDjluPiCr0vx/D9LaTwHCBMzWvgtEDkd+yVrbISQQ49rzo
         IlnulxY0kXR+6nJjLDsQyZZL7c+z2oWD8gebFKm1WbeuNwpLNd5NAZQPr7EQuaG6W8+q
         9vzkfbamke0JgV2QPJIxQ6XilHJ+OrKhgRqAs8UMGekRD2STodhSxfh7MwGMD9qfBYil
         QsGH5gvRXSEVNERMjXPK6Zw8WgO7DEz8PVotaQrHkkHGm+Ktk38dwREVNfuK4PYidmVM
         FSUb1ujr+prs1iUMHQsKQ3KZkEvY4qq8/4P4GlJ+3RvnANjF89XNk4c2LkEGmDxUR8t/
         tvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106462; x=1796711262;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+dD6PB0OiPe+1mVASqCQmrpn11VGGUuwaXFSalu92Q=;
        b=Rq119j0YMo9tg/4gdbIzgXTkaTRW8ipG//pUD4xoMnbmp5wCrrmd2yRSMAd75b60og
         xL9jcj+bj6a2SFTe/LaZ8D4A8oBJSLJKeCPpE8Rt4DqPlCcYl80+o3mT2nRsquXS2OJV
         DVGKlAgCIH9Fa3vCJt+DL4AMvOSBrqwtNKKEFT4kR3Mi7UNQhjEuWIxxFceYbScGbpD2
         J3U+eDqsZlLJA2A/obImcOFAE/P2uHIRPcC21a4OpEhZebaO60mcmDTF5bEp5Flfo+Rm
         k2KhK/S+pg8LDbF5YNaYcBjnD1savsOgPbsJ46UpOr935/Qjg4QN/5rmC197wKZyXnMk
         U1mQ==
X-Forwarded-Encrypted: i=1; AL+hErGHIqRI4IZqtNh7kgRF573rNx/q9g020hw81QMpc4cSfCsa9D2SCneXGOqcoTUsknDUpM9JnmE7B9Jgz6g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EIVlx4jKfu8EMWsN0yBkpE5Zphc8Bo1kUV3Do2M4yHqO4SA7Q
	CQZhhuRSX3WvPS09xTCtkPuKO+Z2wOy0d/791aSBMwAfFRUPAvUqJ3/u3Kgn4oT0d5fDL2ibF/F
	zYfHCebRE2sYY5XJFdg==
X-Received: from dya19.prod.google.com ([2002:a05:693c:6213:b0:381:1c8c:a899])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:87d2:10b0:386:effe:512 with SMTP id 5a478bee46e88-386effe0580mr12296952eec.32.1796106461910;
 Mon, 30 Nov 2026 22:27:41 -0800 (PST)
Date: Mon, 30 Nov 2026 22:27:29 -0800
In-Reply-To: <20261201062738.1047159-1-penghuang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201062738.1047159-1-penghuang@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201062738.1047159-3-penghuang@google.com>
Subject: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring encoded
 read completion
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Peng Huang <penghuang@google.com>, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_encoded_read() takes the inode lock shared through
btrfs_encoded_read() in the submitting task, but
btrfs_uring_read_finished() may release it from another task once the
reads complete.  With CONFIG_RWSEM_SCHED_BOOST the submitter's
held-lock slot would then outlive the lock.

Call rwsem_boost_untrack() in btrfs_uring_read_extent() before
submitting the reads.  If submission fails, the caller's own unlock
simply finds no slot.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 fs/btrfs/ioctl.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 6ba883db107b..073450a6df95 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4725,6 +4725,13 @@ static int btrfs_uring_read_extent(struct kiocb *iocb, struct iov_iter *iter,
 	priv->lockend = lockend;
 	priv->err = 0;
 
+	/*
+	 * Once the reads are queued, btrfs_uring_read_finished() may
+	 * unlock i_rwsem from another task, so stop tracking it as held
+	 * by this one.  On error the caller's unlock finds no record.
+	 */
+	rwsem_boost_untrack(&inode->vfs_inode.i_rwsem);
+
 	ret = btrfs_encoded_read_regular_fill_pages(inode, disk_bytenr,
 						    disk_io_size, pages, priv);
 	if (ret && ret != -EIOCBQUEUED)
-- 
2.56.1.839.g22a8290db9-goog

