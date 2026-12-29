Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528236;
	b=hhTkYlZHLXSwOPhEUVOmpzScdUu7OWLSSzDtk8/tGpPBgu7fNPDSkEXYE+RbzhCX0b6f
	 gaotf/ml/3m+DK8idn5kt9ZwYyqSdnpihiaO84d8uMff0rYCOKKoRd9BVOqYNeb+CNPEQ
	 CaW/KbxUVu7WYOH+zbKNnL9MqxnNg86lf5jIXE0pwT5O6JoCmd4H0NLXTdj9huSrKOz7t
	 BdTtHsWUr6KrzmhywMoWSuLuSCGR6ThrNm8tpsE6+nkz+y6MwRZWXWRdBdU+Ceagp/pWn
	 +6V1+FN6ofMI096wDchR8/a1Pn/W20kfoO1RaEXBETCLGsuCe3P240J8ph7p9dApaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vHilzT5ZwyVTnmfLOzlckb7z3uZ3cL2WWYy5G5Gn6S0=;
	b=IvMdLvdrBQApbxUdWhiiitKGxBPYqwcGyLA/OrzgYHW/D9dxkex2raQYUidxZqrc+dLz
	 VE6glpyZ0w/eTAiGE1wNEeixbbn/xfdcHIzF8vUfu5GdvG34nFufpdb2FTQzjGiSZ1QNN
	 9QhUD3vwKU4HNFFm0cGjZMmVQipD3dpsIdoHfptmiqYa9WsnbHmIPWtHA228mtp/rQp9h
	 XzPF3yH7uw6mmbaR8veMLtZV7Y+NglzCxSZiCYpuYyLks2t/OcZ/D6xk+MFJSoonA/TEA
	 pH81uKickY8Mkq6gXRt/LoczBY6Z21UsQBOD3MLaU5n9qMjZMzclTx0jHppxtAW0nDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyGrOwir;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5DB606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyGrOwir
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-523d251aaa0so1619912fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528234; x=1799133034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vHilzT5ZwyVTnmfLOzlckb7z3uZ3cL2WWYy5G5Gn6S0=;
        b=IyGrOwirfSc05nuvTnrFLikPmcYFPl2CBvZLIyoKUFkEI2rHC+G0O4xYf7Z3Ca/N6x
         31c4x9HIG83B/n7bIbz18mWoEMm4Svd/eDzmVwwgQGA/ZRZkXwF9kGHAGWkEcDsJnh2F
         yX6jeUEJvhSNRB/7HYAes+gxLFbryP8ic7KgngSQTYWD+GmSp6agtHVebRaFfR1byqwZ
         KVJ7uc8/wmY3k+a+7XPps7xtjTKTZErQC3rLBvfkOHNDb5zozu9/H4jpwE3IccbdzHGi
         R38RP19r1dXFQBYWKo3B4r8pOlLf2jDVHy1gyGhjXm1hXHBqxnDqtNKKN5EN/reyZpKa
         xkcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528234; x=1799133034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHilzT5ZwyVTnmfLOzlckb7z3uZ3cL2WWYy5G5Gn6S0=;
        b=1biHbFRUjZtFKvY8lCYqMRsAhGovB7jBtBsSOYipeO2xOuwJsv6APXXYB0jnooMi4x
         8ri3OEwrjmZxoQW/6NEN09pn67c6lKzwV2+MyGzFq4FC2FWPZR8RozHwA9SSJKeGGTjz
         sDlzXlhyMzpU2A9SxO10l9KevB0zCKQlxQKHLGyLMDRudABuC8oZUPTtqgz3xhla9lFS
         VBOXO55oQAfSYc55Iu0BFaM8bInf+AnGr8hV5HDzes4gdm9E3bWhKHiircCz3ZoNFR8J
         TtvdGt7VqpQtjkPKwMwKLtFZzSx+BYNk44Cvw2AiGjy45ZRw3kzHOsqobqyByHypo1MW
         1VaQ==
X-Forwarded-Encrypted: i=1; AL+hErHmqxT8iwDSsj0ZChkPnzSK2DyzP+aZyd3HSN8xDV3dXMrOZ4+IyHNqNEp+iZyUIPeqG4nHVyqbiMkNk6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAh/y4on73JBgetCRtdj5MuTAEZpPIc7AlgfLZCFlGzJ2VQ35n
	ZZxqmHbXnZWlwW3JTsKD72KixfABsbn1Nq3Swg+rmYULwZRF/lVcc82TC6TkTw==
X-Gm-Gg: AZFdTZdqvcvPzNVUKrg62jiU3pAsXqDw6LCMOr6Yv+CaQAHxqpT/hNlg8t3FvEhw/pU
	NEN627BuBT9V+cFMcQ3XSjMg64TUvVf2mTj74Gzx/L+kUsFblQjbPRJXKeg86YR45JSIrxjP+kV
	gLI1uc9MUCbkhgjX9TT46lZiKUcmoRv8xJ2IFMCTGs5lFZP3ekqcZgAHpD5I1ApfUFiJolrYEO6
	WZ9HhXTjWtzjTCzd8WcFfQ64t1O/hAk39yAbZgElZJGwGSVWj2V2qjIYAD1RgiONlHAVAYiFgjx
	vSM+0rcvxQmmW442Zvr/apg6wu60e15PXvUJb3R/zq1PqmiL4cf9P9n9H0FrRvARCtOSuuU4rYO
	5kqlccxd2gbzBZ/fQ85/dn+80mOodIvSrJumQ0AxyAapaKpNf2iDRgqUX0M3eyWIr7ca8p8DZOG
	8Vf8W0fy8h2G/Q40wdT0DOMe/Dk+6GDwoZVforokdCa0GVxI7F38uAwsoAtutodMDHIYjN3DRgh
	k9sT1Ezl7J5mieLQNBpdTCRooRFvmoW9JKI/qu28PLuh8/ch4ABbJvSeD0tlnojX/ww//3dvrGd
	GCoxrc3JGm2CP2+CVBBG7qzDvigRn2qGvyk8v0cI4fVqUS2qVs2RWn1ke78q7gt6NaNphibx9We
	nDecZRImmn9PQ+03Liab8MKc2wr8uGzuP4NqFAszqutJZQfqGm7F5XQvUCtWg+DJqtMg71SrOOY
	7DibDjqk4IZLEoSha1AKIGpCdRuU5LkMN22w==
X-Received: by 2002:a05:6870:718f:b0:518:5280:fbdc with SMTP id 586e51a60fabf-51a783d5b19mr19019997fac.32.1798528234340;
        Mon, 28 Dec 2026 23:10:34 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm14708535fac.8.2026.12.28.23.10.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:10:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	David Hildenbrand <david@kernel.org>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Petr Mladek <pmladek@suse.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtio_balloon: keep stats work stopped until the stats queue is set
Date: Tue, 29 Dec 2026 07:08:18 +0000
Message-ID: <20261229070935.3992593-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The stats callback can run as soon as virtio_find_vqs() enables the
queues. If a device sends a used notification that early, before
DRIVER_OK, stats_request() queues the stats work, and if the work runs
before init_vqs() sets vb->stats_vq, stats_handle_request() calls
virtqueue_get_buf() on a NULL pointer.

Ignore the callback until vb->stats_vq is set. The pointer is set
before the stats buffer is posted, so no real request is missed. On
restore it still points to the old queue, so clear it first.

Fixes: fad7b7b27b6a ("virtio_balloon: Use a workqueue instead of "vballoon" kthread")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to help write and run this reproduction test.

Tested in a KVM guest on 9e74372f2d5d with KASAN. A test-only QEMU change
sends a used notification on each balloon queue as it is enabled, before
DRIVER_OK, and a test-only 100 ms sleep after virtio_find_vqs() lets the
queued work run first. Without this patch, 3 of 3 boots oops:

  KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
  Workqueue: events_freezable update_balloon_stats_func
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360

With this patch, 3 of 3 boots are clean. The unpatched kernel without the
sleep did not oops in 6 boots (1 or 4 vCPUs), so the window looks narrow.

With a normal device, inflating the balloon and stats polling still work.
Polling also works after suspend/resume (pm_test=devices) and when turned
on right after the stats buffer is posted, with a test-only sleep there.

The clearing on restore matters after a kexec jump, which does not freeze
the workqueue. With the same test setup, test_kexec_jump gives a KASAN
use-after-free in 3 of 3 boots without that line, and in 0 of 3 with it.

 drivers/virtio/virtio_balloon.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index eb84ed9d93cb..9a789ebbfa2d 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -462,7 +462,8 @@ static void stats_request(struct virtqueue *vq)
 	struct virtio_balloon *vb = vq->vdev->priv;
 
 	spin_lock(&vb->stop_update_lock);
-	if (!vb->stop_update) {
+	/* Ignore a callback that comes before init_vqs() has set stats_vq. */
+	if (!vb->stop_update && READ_ONCE(vb->stats_vq)) {
 		start_wakeup_event(vb, VIRTIO_BALLOON_WAKEUP_SIGNAL_STATS);
 		queue_work(system_freezable_wq, &vb->update_balloon_stats_work);
 	}
@@ -648,6 +649,9 @@ static int init_vqs(struct virtio_balloon *vb)
 		vqs_info[VIRTIO_BALLOON_VQ_REPORTING].callback = balloon_ack;
 	}
 
+	/* On restore, stats_vq still points to the old, deleted queue. */
+	vb->stats_vq = NULL;
+
 	err = virtio_find_vqs(vb->vdev, VIRTIO_BALLOON_VQ_MAX, vqs,
 			      vqs_info, NULL);
 	if (err)
@@ -658,7 +662,7 @@ static int init_vqs(struct virtio_balloon *vb)
 	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_STATS_VQ)) {
 		struct scatterlist sg;
 		unsigned int num_stats;
-		vb->stats_vq = vqs[VIRTIO_BALLOON_VQ_STATS];
+		WRITE_ONCE(vb->stats_vq, vqs[VIRTIO_BALLOON_VQ_STATS]);
 
 		/*
 		 * Prime this virtqueue with one buffer so the hypervisor can

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1

