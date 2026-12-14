Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256987;
	b=X78Pi9HslVWtY6VTd4aMO/kAbVJsNuKxqzZKadODZKSuS+ilhA8TDpssp6LfV35QLJF1
	 wP8M/ozEOLYS06j9EAINeEA7y738z5neAFMDQ6Sdl0GAEAOdLn7zyoyIZQPqHku1MGnbL
	 YahrBZTw7K2mjoMVQUzg19saQc58UUwYdV1TEhcNLKMWOd8FQ4lo3D2s02S3iQMPBP9F3
	 eche7kTQRV8S2eO5X7ceRK6V1uG5yj6kj3HPa3Gp03DFc21tFXxRkgjk7QeHm+BopZQXy
	 g1WkAZHMgvvNovmR1+NlQO98cyW/0MFZGXoqux4T3Snz69OjR9sB7jOBdMpO20cFn4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256987;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Mailer:X-Mutt-Fcc;
	bh=mEMmlCeAnZbfga0Jz65oZMM2ndj8f0GI/jGsh6nqltc=;
	b=AaK5nptRK1We5TmnGf593QJ32ycmMeNVtgSFh0fBrIyKwZeiNIjpWTTMqgyHyFrpZ9Tk
	 3mPx58lYX7q7HT1B1LtGTiI8EgEZp1WfwbGLGNq3qjr4ZcAvoO+MJW6sOcTRZeULqyWKn
	 /OaEZVV40K/1e/KJivaW/aXiKpJ4PhzoIS1EDjB/fae8cyGzsshZelE8C5qY6e1OYxH6L
	 2uttp8L7+l/lVAMdKT7NDYfMe8OR5Z/a5l+ryUqNGI8kVst4KDBdQVwyo1eQsYKxmgB94
	 DDzgeV4vwfqLwyAg0SFvm6Ifq6WyAj87wUUzTo2N4o4udjUE8PyX7FIHqsZA2eY+cOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fRiE9wDR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="helA/4fb";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE705606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE705606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fRiE9wDR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=helA/4fb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256985;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mEMmlCeAnZbfga0Jz65oZMM2ndj8f0GI/jGsh6nqltc=;
	b=fRiE9wDR6N/QYStreKSSb6yhKWBACX+F3xHYqmj/dPL86Cf9ofumKSV9wsU4eiyeWAvujD
	Mx8SmdgtlMh8D1yATkFZxBWqK4N27hEW575IF1xwz39QC5stfnvWQaIgK//NM3EevMbeRT
	jalOtbVo/0X4BFtK+eRYwTgt3/EIuk8=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-350-P-x0IABpOVyYnXSAqUaLVw-1; Mon, 14 Dec 2026 14:03:03 +0000
X-MC-Unique: P-x0IABpOVyYnXSAqUaLVw-1
X-Mimecast-MFC-AGG-ID: P-x0IABpOVyYnXSAqUaLVw_1797256982
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50c9af44d6so4872366b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256982; x=1797861782; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mEMmlCeAnZbfga0Jz65oZMM2ndj8f0GI/jGsh6nqltc=;
        b=helA/4fbVTtyceo6flRypHKXIfKcBR3Mpsdi+TU/lTBpe7sHM8yym7Raspw16F5QRr
         /d4uGwl7+NvuK5e0SRqZ2pfC+P9ZuRB7eR8gWHWRqYW69GnB9uYJHhyN5HfaLojvPnUL
         K2aW7Ar10Zxf2Y14nRCwkbO5zVeDXM2OVRV4BJ3Ouct4cF16rfuCHzNEZHqWSHlRtqd6
         PqjxD/q+huLGO4llrPK7L4iW09UgtVYHN65a9WZtdh0WygqFnn4ctyF7902AdyVb+ryG
         +kVwuOwI3pFj0vP7qw3xk7cvHYtwhDlOoSlA5HeD/5YQaQXtuc5Z/yM+YYi8EXRlIJP4
         zSew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256982; x=1797861782;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEMmlCeAnZbfga0Jz65oZMM2ndj8f0GI/jGsh6nqltc=;
        b=G7YTKW6/tBYw885fpKHLI6AjsaWj4lYOUzOSEd7Ub4kBFCLBHwlUoTqGU9smzAsCAs
         dTHikPrKxbI0EcirWEX9D0Bpx5KPxPAdGjMBS2l24gi1k7EVGMgbo+WS4ZWyaCIhK21L
         iPkEiTsCRHOYQNuOwpAbTXGh7utsX8nT/c9WRigHL0QmMB19IjwGtFf1Mk+/0XyJ3MF/
         1q/7efzQgjj3/FIqWDBykgiSfM6UAltyVahRXiMBoGR/Zp+HFxWU8NFwhwuYEmfmjbYz
         7cvdp2rzfckg749VkkgHa/x+pc3gzzX4MJteM6Qn1QHetpgmiuGTszXi+weVbTl8WNXm
         7TvQ==
X-Gm-Message-State: AB4q+uGB72XafpMW3XFxf6aJ60gEQOAREVIR9cCuVOenOhJgqCQs/8Bp
	k2slvJtGMzeYlNb2ydh44u7fecwLQZz14AXGpWbElr2PsVdYHpR32U/I+EVmNdgCa/3lZ2p3G5l
	lZvrVbT872MzXX2bZVBB4qfTtTG0BIxWel9cqtj1s8YxvQJE2CFL6/QVxeXTQ91h36t9cFO55mm
	UIW3VuZy++g05t85W6hotH5EX6vHOQvT2DLS8SnjK1vOQ=
X-Gm-Gg: AZFdTZeofXI0bo6OQFTBs12fJ9Z/EhIy9H7zOlR00q00b17V/b146x46U0gbWa66jRj
	wFOSLKMId3z3pmIV6RcbZzwuWa30vw78kM8naSbvBkOJB4Qbk56DVuREF3uxiOXfyBiF2TeIbnF
	qeub+x9Hjbc+0C7jkw5GKK2bEz4zsRjcKs3/66QiEkbQd9cgUdLso1IpPDoBDshRHPSoGEev/E2
	S/gxdrP3cEAxLlNRX/y/mE9hdPjtODkiRW2qATODquq3CfMaz2QjSEJHavjJMhpcuPvcntKMx5N
	IlUTzN9NfSVqAz6Yk0IyjQyjVEA6SlMmdiuNNtiitHEfwfsxEseo2k2MBApsuaLAchMJUOCgxRr
	CJal5iu5botqGdjUZuX5ghx43jvluHBxt0QLCOD5TMQ==
X-Received: by 2002:a17:906:5187:20b0:c55:c0e1:ef2a with SMTP id a640c23a62f3a-c5639e8f685mr5736466b.24.1797256981501;
        Mon, 14 Dec 2026 06:03:01 -0800 (PST)
X-Received: by 2002:a17:906:5187:20b0:c55:c0e1:ef2a with SMTP id a640c23a62f3a-c5639e8f685mr5570566b.24.1797256963218;
        Mon, 14 Dec 2026 06:02:43 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2616casm10464338f8f.50.2026.12.14.06.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:42 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:39 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Ruben Hakobyan <hruben@meta.com>, Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [PATCH v12 01/11] virtio_ring: add virtqueue_enable_cb_delayed_max
Message-ID: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
References: <cover.1796055726.git.mst@redhat.com>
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
In-Reply-To: <cover.1796055726.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

virtqueue_enable_cb_delayed places the used event at 3/4 of the
currently queued buffers, so with VIRTIO_RING_F_EVENT_IDX the device
interrupts early and often - this is a good fit for drivers that poll
and process buffers as they trickle in, like virtio net.

Some drivers queue a batch of buffers and then sleep waiting for the
whole batch to complete.  For these, an interrupt before the last
buffer is used is pure waste.

To fix, add virtqueue_enable_cb_delayed_max: same API, but the used
event is placed at the last currently queued buffer, so the device
only notifies us once it has used everything.

Tested-by: Ruben Hakobyan <hruben@meta.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <32e21059adb6cb1fd08c3f4426a313c77cf450ec.1793057483.git.mst@redhat.com>
---
 drivers/virtio/virtio_ring.c | 127 +++++++++++++++++++++++++++++++++++
 include/linux/virtio.h       |   2 +
 2 files changed, 129 insertions(+)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index ab7f38fd05b0a..752090f8e4b94 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -180,6 +180,7 @@ struct virtqueue_ops {
 	bool (*kick_prepare)(struct vring_virtqueue *vq);
 	void (*disable_cb)(struct vring_virtqueue *vq);
 	bool (*enable_cb_delayed)(struct vring_virtqueue *vq);
+	bool (*enable_cb_delayed_max)(struct vring_virtqueue *vq);
 	unsigned int (*enable_cb_prepare)(struct vring_virtqueue *vq);
 	bool (*poll)(const struct vring_virtqueue *vq,
 		     unsigned int last_used_idx);
@@ -1169,6 +1170,43 @@ static bool virtqueue_enable_cb_delayed_split(struct vring_virtqueue *vq)
 	return true;
 }
 
+static bool virtqueue_enable_cb_delayed_max_split(struct vring_virtqueue *vq)
+{
+	u16 bufs;
+
+	START_USE(vq);
+
+	/* We optimistically turn back on interrupts, then check if there was
+	 * more to do. */
+	/* Depending on the VIRTIO_RING_F_USED_EVENT_IDX feature, we need to
+	 * either clear the flags bit or point the event index at the next
+	 * entry. Always update the event index to keep code simple. */
+	if (vq->split.avail_flags_shadow & VRING_AVAIL_F_NO_INTERRUPT) {
+		vq->split.avail_flags_shadow &= ~VRING_AVAIL_F_NO_INTERRUPT;
+		if (!vq->event)
+			vq->split.vring.avail->flags =
+				cpu_to_virtio16(vq->vq.vdev,
+						vq->split.avail_flags_shadow);
+	}
+	/* Point the used event one entry before the last queued buffer:
+	 * the device signals when it passes the event, so this makes it
+	 * notify us exactly once it has used everything. */
+	bufs = (u16)(vq->split.avail_idx_shadow - vq->last_used_idx) - 1;
+
+	virtio_store_mb(vq->weak_barriers,
+			&vring_used_event(&vq->split.vring),
+			cpu_to_virtio16(vq->vq.vdev, vq->last_used_idx + bufs));
+
+	if (unlikely((u16)(virtio16_to_cpu(vq->vq.vdev, vq->split.vring.used->idx)
+						- vq->last_used_idx) > bufs)) {
+		END_USE(vq);
+		return false;
+	}
+
+	END_USE(vq);
+	return true;
+}
+
 static void *virtqueue_detach_unused_buf_split(struct vring_virtqueue *vq)
 {
 	unsigned int i;
@@ -2400,6 +2438,68 @@ static bool virtqueue_enable_cb_delayed_packed(struct vring_virtqueue *vq)
 	return true;
 }
 
+static bool virtqueue_enable_cb_delayed_max_packed(struct vring_virtqueue *vq)
+{
+	u16 used_idx, wrap_counter, last_used_idx;
+	u16 bufs;
+
+	START_USE(vq);
+
+	/*
+	 * We optimistically turn back on interrupts, then check if there was
+	 * more to do.
+	 */
+
+	if (vq->event) {
+		/* Point the event one entry before the last queued buffer:
+		 * the device signals when it passes the event, so this
+		 * makes it notify us exactly once it has used everything. */
+		bufs = vq->packed.vring.num - vq->vq.num_free - 1;
+		last_used_idx = READ_ONCE(vq->last_used_idx);
+		wrap_counter = packed_used_wrap_counter(last_used_idx);
+
+		used_idx = packed_last_used(last_used_idx) + bufs;
+		if (used_idx >= vq->packed.vring.num) {
+			used_idx -= vq->packed.vring.num;
+			wrap_counter ^= 1;
+		}
+
+		vq->packed.vring.driver->off_wrap = cpu_to_le16(used_idx |
+			(wrap_counter << VRING_PACKED_EVENT_F_WRAP_CTR));
+
+		/*
+		 * We need to update event offset and event wrap
+		 * counter first before updating event flags.
+		 */
+		virtio_wmb(vq->weak_barriers);
+	}
+
+	if (vq->packed.event_flags_shadow == VRING_PACKED_EVENT_FLAG_DISABLE) {
+		vq->packed.event_flags_shadow = vq->event ?
+				VRING_PACKED_EVENT_FLAG_DESC :
+				VRING_PACKED_EVENT_FLAG_ENABLE;
+		vq->packed.vring.driver->flags =
+				cpu_to_le16(vq->packed.event_flags_shadow);
+	}
+
+	/*
+	 * We need to update event suppression structure first
+	 * before re-checking for more used buffers.
+	 */
+	virtio_mb(vq->weak_barriers);
+
+	last_used_idx = READ_ONCE(vq->last_used_idx);
+	wrap_counter = packed_used_wrap_counter(last_used_idx);
+	used_idx = packed_last_used(last_used_idx);
+	if (is_used_desc_packed(vq, used_idx, wrap_counter)) {
+		END_USE(vq);
+		return false;
+	}
+
+	END_USE(vq);
+	return true;
+}
+
 static void *virtqueue_detach_unused_buf_packed(struct vring_virtqueue *vq)
 {
 	unsigned int i;
@@ -2724,6 +2824,7 @@ static const struct virtqueue_ops split_ops = {
 	.kick_prepare = virtqueue_kick_prepare_split,
 	.disable_cb = virtqueue_disable_cb_split,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_split,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_split,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_split,
 	.poll = virtqueue_poll_split,
 	.detach_unused_buf = virtqueue_detach_unused_buf_split,
@@ -2738,6 +2839,7 @@ static const struct virtqueue_ops packed_ops = {
 	.kick_prepare = virtqueue_kick_prepare_packed,
 	.disable_cb = virtqueue_disable_cb_packed,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_packed,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_packed,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_packed,
 	.poll = virtqueue_poll_packed,
 	.detach_unused_buf = virtqueue_detach_unused_buf_packed,
@@ -2752,6 +2854,7 @@ static const struct virtqueue_ops split_in_order_ops = {
 	.kick_prepare = virtqueue_kick_prepare_split,
 	.disable_cb = virtqueue_disable_cb_split,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_split,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_split,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_split,
 	.poll = virtqueue_poll_split,
 	.detach_unused_buf = virtqueue_detach_unused_buf_split,
@@ -2766,6 +2869,7 @@ static const struct virtqueue_ops packed_in_order_ops = {
 	.kick_prepare = virtqueue_kick_prepare_packed,
 	.disable_cb = virtqueue_disable_cb_packed,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_packed,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_packed,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_packed,
 	.poll = virtqueue_poll_packed,
 	.detach_unused_buf = virtqueue_detach_unused_buf_packed,
@@ -3289,6 +3393,29 @@ bool virtqueue_enable_cb_delayed(struct virtqueue *_vq)
 }
 EXPORT_SYMBOL_GPL(virtqueue_enable_cb_delayed);
 
+/**
+ * virtqueue_enable_cb_delayed_max - callback for all queued buffers
+ * @_vq: the struct virtqueue we're talking about.
+ *
+ * Like virtqueue_enable_cb_delayed, but with VIRTIO_RING_F_EVENT_IDX
+ * the used event is placed at the last currently queued buffer, so the
+ * device only notifies us once it has used everything we queued.
+ *
+ * Returns "true" if the callback is armed and we can sleep waiting
+ * for the notification, or "false" if some buffers were already used
+ * and we should poll instead.
+ */
+bool virtqueue_enable_cb_delayed_max(struct virtqueue *_vq)
+{
+	struct vring_virtqueue *vq = to_vvq(_vq);
+
+	if (vq->event_triggered)
+		data_race(vq->event_triggered = false);
+
+	return VIRTQUEUE_CALL(vq, enable_cb_delayed_max);
+}
+EXPORT_SYMBOL_GPL(virtqueue_enable_cb_delayed_max);
+
 /**
  * virtqueue_detach_unused_buf - detach first unused buffer
  * @_vq: the struct virtqueue we're talking about.
diff --git a/include/linux/virtio.h b/include/linux/virtio.h
index f923e42cfd011..0e209190c391a 100644
--- a/include/linux/virtio.h
+++ b/include/linux/virtio.h
@@ -114,6 +114,8 @@ bool virtqueue_poll(struct virtqueue *vq, unsigned);
 
 bool virtqueue_enable_cb_delayed(struct virtqueue *vq);
 
+bool virtqueue_enable_cb_delayed_max(struct virtqueue *vq);
+
 void *virtqueue_detach_unused_buf(struct virtqueue *vq);
 
 unsigned int virtqueue_get_vring_size(const struct virtqueue *vq);
-- 
MST

