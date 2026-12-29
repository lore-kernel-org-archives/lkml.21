Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530137;
	b=Kxavc0alGuN/ne1zEp0PMNjEbs7cEaA5KujNq4dUJs0Ezp0S9DCz4K0TH7nKAbfBfO3B
	 YxZEBzMha4GQtN5OX8IHMjIpCIy1g5nfFFROEB7nAcNnIvQk9sTY7Nkk4+aG58iDsywQy
	 RuMh2bRpju/BRncC7vm8ZjbEvPdUyQ4nNKWXKz2GgNpuDatoaT9jCP5y0P00y3fNzd8vp
	 0SGf4s9n8WbE6WpZQnUNFQb5SFcDsF2UPAUdSyvP1mGakpyKkcJXUearVtXlnq1LvUVkI
	 WxJlkboZQ3Hpp4gfr7hHcw1veQL4cN3YkTBtLEcPsq7c1PGy3hUNkbYClp2wXis3mKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=58mhU4TFPcre3TP+gL7xO0zZvwmceZVIa5rh1nYLg6k=;
	b=zJAUkZzBKFn/YQS1UQCuMD/r+1E5wgjNusUtr2w8Q6Kh5mxZxrCnJT4hkTKSH/4EfzKY
	 kAeCzbvoHHyblG3oz6XtT9NHA/BVksoMyMdsKlvRi+DJTBkhupdv08CwEOQoJfki4i10E
	 72h0IVEpxxeri3Vnslqo7zsqIPT1Rw13b3chqGQsTu0OoBkue3m4mXbbi9IeDpQ5WWVNf
	 sSnwNgLLfU7RIyayWtmIpmWd+Wg+ZJIB9nn80hk7+XO4QYpoV6zreo2OrwixB5dvjwJjF
	 M0R87mLt76AIp6h2rF+nwP3DlFdPGvQihiQzQldlzumsXW7RcT7JVHwMKvqj+KywtiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKDrMWdb;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054C2606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054C2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKDrMWdb
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc751eddf25so4348357a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798530136; x=1799134936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=58mhU4TFPcre3TP+gL7xO0zZvwmceZVIa5rh1nYLg6k=;
        b=yKDrMWdbC/R6LG8LaFUN+/l9PjJ1y9GMsO6/4xlRHe6wfNyW1PfjuGHLQdEXr2OFm1
         4WIAxLL4AIFSMJlheJN3XEQKE2P6PaMR6FRN0EcsX4NT+QgXUQW7UjRa+88IqSSrN6El
         Fe4nszirUqGn6XSwufGFZYD08rpgvAVo0J9Wt8vghdsQMLiryh08l3h2jvnk6KZxlHVo
         hKAO6Ml3EFXz9rtO2i5bYGAHlK4LlcCx4TMJ/xseydul6cJubce+jFKh3qIoqMXT8J7u
         RcxEFM2+t/xigsNeJEYqZlwJFHwJBvY46FouSmndq/CcfwGjp3eIMJA+Wf//TXMGHkHW
         h8kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798530136; x=1799134936;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58mhU4TFPcre3TP+gL7xO0zZvwmceZVIa5rh1nYLg6k=;
        b=FHD0t4VGLuQ9fu58R7DQxaq+mPybwWuxaRHDiAUufMgIQpkTG4fWC1iH2Rot8omBMW
         L/ttiKz0bMMyyiZwiSdfdFoWN0jqDd1zYcgPwaczJjZPlHNMBpKrHmCPHz6PthJXhiSo
         9vvoGUB/n6TpjVAjKAkbnJOPF0j4U9xyhONbCEaRDLAFIzKVcpShqPbKe/Kckim6VpHY
         xntV9R9/ylCEk1NckqFDnJ9mr7yqZOfdX8kgOQgnJwoZvsZRLsDolGWors9vnRHUThiH
         PPBA1e5IXqxs7Mdx5SZw0sU/VjPLb7/0DZwXluh60oqtT5bNCuh3xzchcV+gj0/M0Dm3
         jIVw==
X-Forwarded-Encrypted: i=1; AL+hErHpEtjqA2ldfmdOjViGAACDC2ZInIKXcWqVdVtCV/e1lONhfeiBlBL+BaIiLGbpXOfDyvJunZ7+bgt3hlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuuC/g8Le8tMYvDimRsZtXlSwbBuaN7ay+tj5u6pRAniInM2LI
	mfEROC0oD90akbwNJVD1hq6wlsJkU3gvf630sn1z5IQtUo4yudtYy9fJ
X-Gm-Gg: AZFdTZeCsrrUwy8EbxjVHC5VVIJTPrxib5E45giTdY0g1XHP3h77Nj3gFagJ3/e7MSJ
	TRwsysQ/D3zOhzChuKk9GonISwK0NXJulmq/UikH9SlVDzEM1J9Wsm+qAwLi4knKNeH92xs5p4i
	7KsDjrM1WpkeAWGJj8gHTN4DEjTQiQp/W66LDNBmszwAjf5JKv+fxjbqwHInuDKF1Fe01FzbzZf
	nY/YDyBvw7IDMl7my7qAe8W7jj83IBPPXOiAmBN7dPpsi4u+FyTLGL++59iKGSHVn5HE+Ilkf9t
	xN8Fw28dO9NGIRv7nAs+Uom44U8rqo65du7Ys13lwOY6Aynkdqa/MN5sYuPWpLqoQxVLIVXXfuP
	hBoT0mIM5Pfji81MXQGs6NA0nSWarfYWajr2UP8eQjW9vurGj6Xnfe3S/yWXv2B5AYBlq3xZgAS
	XsVsy4iNFBnhv46YMsv48DljVyDdLmaHxobw9OLdTaSPmL0nYFRw+bNE+gA/QpBbOvfmKbYZGuw
	rQ9bmtE4CImjdb/KVmAMKUa1C+q2LWt0CPqMSAmvex7+uXjrKjmZI19Fsyllsb8O637AwJDQQBx
	+tSUBaJZhOLPL/bOBJ0CA7whZ9/7szpXUhfKvTaAX6kxXP92p1BCM7u21Cv5/dXUypaIa6trr9I
	DODBQO5aJY/5j
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17386528a91.20.1798530136080;
        Mon, 28 Dec 2026 23:42:16 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm2616579a91.7.2026.12.28.23.42.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:42:15 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: mkp@kernel.org,
	James.Bottomley@HansenPartnership.com
Cc: mst@redhat.com,
	jasowangio@gmail.com,
	pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: virtio_scsi: don't use freed virtqueues after a failed resume
Date: Tue, 29 Dec 2026 13:12:08 +0530
Message-ID: <20261229074208.2849560-1-wahidzk0091@gmail.com>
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

virtscsi_freeze() deletes the virtqueues but keeps the pointers to them,
and virtscsi_restore() replaces the pointers only when it succeeds. If it
fails, or if the virtio core fails the resume before calling it, the
driver stays bound and the SCSI host stays registered, so the next command
is queued on a freed virtqueue. A read from the disk does that, and so
does unbinding the driver, through sd_shutdown():

  BUG: KASAN: slab-use-after-free in virtqueue_add_sgs+0x2b9/0x2e0
  Call Trace:
   virtqueue_add_sgs+0x2b9/0x2e0
   __virtscsi_add_cmd+0x521/0x740
   virtscsi_add_cmd+0x6b/0x170
   virtscsi_queuecommand+0x44e/0x600
   scsi_queue_rq+0x1e30/0x3110
   ...
   sd_sync_cache+0x2e6/0x5a0
   sd_shutdown+0x1c5/0x4b0
   sd_remove+0x18b/0x290

Clear the pointers when the virtqueues are deleted. A command queued after
that gets -EIO and completes with DID_BAD_TARGET, as it does today on a
broken virtqueue. Also skip del_vqs() when there are no virtqueues, so
that removing the device after a failed resume doesn't delete them again.

Reproduced with KASAN in QEMU without fault injection: hibernate with
num_queues=4 and resume on a device with num_queues=1. virtio_find_vqs()
fails in the image kernel, and the next O_DIRECT read of a file by an
unprivileged user reports the use after free. With more reports enabled it
also shows writes to the freed virtqueue. A suspend with pm_test=devices
and a forced failure of virtscsi_restore() or virtio_features_ok() gives
the same report.

With this patch those reads fail with -EIO, unbinding the driver completes
and there are no reports. Reads still work after a successful resume.

Fixes: 4fe74b1cb051 ("[SCSI] virtio-scsi: SCSI driver for QEMU based virtual machines")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/scsi/virtio_scsi.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/virtio_scsi.c b/drivers/scsi/virtio_scsi.c
index 35731b18c51..cdbdaa916bc 100644
--- a/drivers/scsi/virtio_scsi.c
+++ b/drivers/scsi/virtio_scsi.c
@@ -243,6 +243,12 @@ static int virtscsi_kick_event(struct virtio_scsi *vscsi,
 
 	spin_lock_irqsave(&vscsi->event_vq.vq_lock, flags);
 
+	/* The virtqueues are gone if a resume failed. */
+	if (!vscsi->event_vq.vq) {
+		spin_unlock_irqrestore(&vscsi->event_vq.vq_lock, flags);
+		return -EIO;
+	}
+
 	err = virtqueue_add_inbuf_cache_clean(vscsi->event_vq.vq, &sg, 1, event_node,
 					      GFP_ATOMIC);
 	if (!err)
@@ -481,7 +487,7 @@ static void virtscsi_kick_vq(struct virtio_scsi_vq *vq)
 	unsigned long flags;
 
 	spin_lock_irqsave(&vq->vq_lock, flags);
-	needs_kick = virtqueue_kick_prepare(vq->vq);
+	needs_kick = vq->vq && virtqueue_kick_prepare(vq->vq);
 	spin_unlock_irqrestore(&vq->vq_lock, flags);
 
 	if (needs_kick)
@@ -506,7 +512,8 @@ static int virtscsi_add_cmd(struct virtio_scsi_vq *vq,
 	bool needs_kick = false;
 
 	spin_lock_irqsave(&vq->vq_lock, flags);
-	err = __virtscsi_add_cmd(vq->vq, cmd, req_size, resp_size);
+	/* Fail like a broken virtqueue if a resume failed. */
+	err = vq->vq ? __virtscsi_add_cmd(vq->vq, cmd, req_size, resp_size) : -EIO;
 	if (!err && kick)
 		needs_kick = virtqueue_kick_prepare(vq->vq);
 
@@ -765,7 +772,8 @@ static int virtscsi_mq_poll(struct Scsi_Host *shost, unsigned int queue_num)
 
 	spin_lock_irqsave(&virtscsi_vq->vq_lock, flags);
 
-	while ((buf = virtqueue_get_buf(virtscsi_vq->vq, &len)) != NULL) {
+	while (virtscsi_vq->vq &&
+	       (buf = virtqueue_get_buf(virtscsi_vq->vq, &len)) != NULL) {
 		virtscsi_complete_cmd(vscsi, buf);
 		found++;
 	}
@@ -834,9 +842,23 @@ static void virtscsi_init_vq(struct virtio_scsi_vq *virtscsi_vq,
 
 static void virtscsi_remove_vqs(struct virtio_device *vdev)
 {
+	struct Scsi_Host *shost = virtio_scsi_host(vdev);
+	struct virtio_scsi *vscsi = shost_priv(shost);
+	int i;
+
 	/* Stop all the virtqueues. */
 	virtio_reset_device(vdev);
+
+	/* None are left if this follows a failed resume. */
+	if (!vscsi->ctrl_vq.vq)
+		return;
+
 	vdev->config->del_vqs(vdev);
+
+	vscsi->ctrl_vq.vq = NULL;
+	vscsi->event_vq.vq = NULL;
+	for (i = 0; i < vscsi->num_queues; i++)
+		vscsi->req_vqs[i].vq = NULL;
 }
 
 static int virtscsi_init(struct virtio_device *vdev,
-- 
2.56.1

