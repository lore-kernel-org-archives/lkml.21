Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395801;
	b=QchWacnN1Z/19+hskLU6MIOKNGXOuwey/s7+UnamfJ9p8kBv23SsridGpaKUOWEQG76C
	 PnWiKWtnBp8hdqjjMafrVirOCUf4JViL449fFU+4T76yZH6hMQ79SW3ZCDrMMLZo5SjvX
	 OiiLb+t2SEJq+fZW8DS9zLwcsA5bb8XWFb5m7QmSNUrenPPU2FIpX3yb793/boJ9GHkBD
	 M8xh2aA4wWODSfFvm4XcUYrSnICgGbjak9hWniaciKiwGtQBCZyZWUX5WHgV1D+10Wosh
	 let2jON6B5rqaxqEKHSN6NHgelhxGioUhzcXD8KIHk5rAUCmVx+F3L7dRMy+eiNlYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395801;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DG4/6Cwj1WitNDrsRzaiaayDGs8XLpzNrg/5tmwx2wE=;
	b=K/UyqAw1ZLQRfyjAnd3aet8KYuZwK+QHO2Lj34tbwXVBs8AtWkEhWgrskxLWzn5ihfGM
	 19u9wTbq7DMarn1Fab+GJn71zqg2o0jQZ9qoHFTLeOZIfCnNacWax2TO1hOexT1KqWHq/
	 zVIz+w3+L7gn0c3UN82lAHBn+MjsJfSBVPVstodD2w8FHwY1MzaJ2fjME5IdTtnA2y18L
	 Ly+1xanuBXQCo2iOKgHe8IMSaitD4s8ENMlmbfPXMtKs3MbvOwh6sF2dBQyCyoDrxsNcZ
	 JEiSOWEG2npaaxh3eYnxYT/U5MmDtMRBE0BIJQs3UVu75+ilnG8CdXq7es5QkPgo8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SfJfRR02;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD04606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD04606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SfJfRR02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DG
	4/6Cwj1WitNDrsRzaiaayDGs8XLpzNrg/5tmwx2wE=; b=SfJfRR02KLUEd4ycJp
	vEzSlwIgoXnQd3g+sp2/TEgGAqZA/Rg6tGky0FQwNC9Q/eJfTnHA8bTUu1AH8/VL
	cc2JiwGCUydaDpRPZR7BCZF5hhS1mUIu0JMWvDVjh5uSSWX+JSe87wefInNaL4qz
	i1c5y9xkShIFGhM6r1ydeqb0A=
Received: from DESKTOP-8BCJEBG (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3v+k0FSJrmLUgOg--.14420S2;
	Wed, 16 Dec 2026 12:36:05 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Matthew Brost <matthew.brost@intel.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Philipp Stanner <phasta@kernel.org>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/sched: Use READ_ONCE() in spsc_queue_peek()
Date: Wed, 16 Dec 2026 12:36:06 +0800
Message-ID: <20261216043606.505-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.55.0.windows.2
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
X-CM-TRANSID:_____wD3v+k0FSJrmLUgOg--.14420S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr1UCr4xtrWDGw4rZw1fJFb_yoW8Cr4kpF
	yDGF17Z3WrKr4UtayDJry7Wr43CFnagFW7tryxG345AF1DtF4rXryrur13XFWFyrs5Ar45
	ArWjga90qr17Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UuWl9UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8xW1o2siFTXYuQAA34

From: Yi Lu <amatri@whu.edu.cn>

spsc_queue_push() updates queue->head via WRITE_ONCE(*tail, node) when
pushing into an empty entity queue, and spsc_queue_pop() reads it via
READ_ONCE(queue->head). However, spsc_queue_peek() performs a plain
unmarked load of queue->head.

When the scheduler worker pops the last job of an entity and subsequently
calls drm_sched_rq_pop_entity() or drm_sched_can_queue(), it invokes
spsc_queue_peek() without serializing against a concurrent producer
calling drm_sched_entity_push_job(). That concurrent WRITE_ONCE() and
plain load on queue->head constitutes a KCSAN data race, and callers
dereference fields such as next_job->submit_ts and s_job->credits
directly through the returned pointer.

Use READ_ONCE(queue->head) in spsc_queue_peek() to pair properly with
spsc_queue_push() and preserve address-dependency ordering.

Fixes: 1b1f42d8fde4 ("drm: move amd_gpu_scheduler into common location")
Fixes: 27105db6c63a ("drm/amdgpu: Add SPSC queue to scheduler.")
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 include/drm/spsc_queue.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/drm/spsc_queue.h b/include/drm/spsc_queue.h
index ee9df8c..39bada7 100644
--- a/include/drm/spsc_queue.h
+++ b/include/drm/spsc_queue.h
@@ -54,7 +54,7 @@ static inline void spsc_queue_init(struct spsc_queue *queue)
 
 static inline struct spsc_node *spsc_queue_peek(struct spsc_queue *queue)
 {
-	return queue->head;
+	return READ_ONCE(queue->head);
 }
 
 static inline int spsc_queue_count(struct spsc_queue *queue)
-- 
2.55.0.windows.2

