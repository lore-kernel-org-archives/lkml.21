Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163543;
	b=3BSGQ/TC6MXUYMzqDqvMf9+cW0OQADAnBOX+exUvrCm9+LKEfQ2TyVf0z/Ihd33z/luD
	 2CxVwTKxiK2yPVHx9FEBkc/T63IYAedCxkz6vLa9wpcEPGnzlfEBg78w0glF8y+Ne54uB
	 tbuYYQttrNsXjn4vswlu+G6+f+W5C8o1ULZMOCJeawDRj1ur4MU+zvdqCKFE8uaMfDXnA
	 3cenKhfFySRWncv2ATiDzqaNywVN11J7R/5arV/0gh8/KYKCY+Ax3HV2r8GuUYn9J0E+J
	 bJc1SbgIxhfnYL2kEGT+ecW6NJYPnTeVzyl1gvKfJORhQSallWKqHbkICxG56HODzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163543;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Mailer:X-Mutt-Fcc;
	bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
	b=1PQlMD9B0XR3Z4DUKmgPR6VgncymKHkwO50nK2vx6lZRExs5UNjm+5oGkkvL+pLSghYc
	 JbvdZeh7ls3GTczGi5EWBkM4q1qDRxF584ECM6pKeX+K8Z3WVtwqEWr+oYT9VLFJNiF+o
	 5pMnoYO5EYmghCgaev7O+8/+vgYg3AGv7mqHS9RFhxNk2X54JwV6qnyB4o4DCkIHGsd4q
	 YnMCdmmBs1phMDTUojpglTwQLDg7mZPZomb+XPXyJHBQ/jCQGghs+yguAGPlrfo3G0cDb
	 25RXOvNwe9j8yDmBeDGvv/3FbfHdmZrutgra7s08cHY0i4KZnJn9yFvErcTXmSCk44w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cMsjJOg6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P6AoQPIT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7C5606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cMsjJOg6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=P6AoQPIT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796163542;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
	b=cMsjJOg6SsWAL4sEa6Jc4FX68R0cK/RZx2gysfoNqxqsmXMDKzjyb1Lq8soMuZeb17c3yu
	HePy3SAQRDOjiIBfjzjMaOwEGCZEDzviki9gx3IFfLK8yMRYeOql92r/7ZDcF68mmCBofw
	nVvdbn+C4sso29gIMkXxtPXpsdMwQdM=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-652-nJBeaPf-MF2dkx8QSzWEUA-1; Tue, 1 Dec 2026 22:19:00 +0000
X-MC-Unique: nJBeaPf-MF2dkx8QSzWEUA-1
X-Mimecast-MFC-AGG-ID: nJBeaPf-MF2dkx8QSzWEUA_1796163539
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4a68703d177so6066593f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796163539; x=1796768339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
        b=P6AoQPIT4D0C1orQRMMa4NGmcfZaEy1cK2XYRaL7wghhns2KlSsoN2X5zk5yTCqTGK
         G6izGAAwNhhNRRyTuNs8hkzpr/OXf5eWQPjHjFLycS5ll6QqfE+DFs+7NCnppVlIv0XQ
         KLZWX95q9rVKQKY5BC4qHUdv5nKm7oTIgJhR9bbkJqqAt7doWvI5spk12Ubtj18OgJOo
         jnAv9e+Tln0Z3p9RSfZXqFRrpQrNZ5+wz4PeBM26Kblnzv5RdeagkFpx+Bk2ununyAD1
         TntVAoHATuR1u/FWvAoEkN5J5L9LiMttTy3MXgTTSQC22UZQsJ95E6KSwiGF13i3iO0B
         z0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163539; x=1796768339;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZ48MngefBJdWf0J8QKgc4p/60pjqTYdCLU+OvMSko8=;
        b=PccCMiVAPtnyPr2831QA5Eso+zf9E01VZZFWLVsGG/CBDZOMJeMu8jzmjRZwi+GG/m
         afMZ6eClKxu7rh78FEUtEYn5bnRB7fy7MCy7y7wfb5dIr0SyW/nTYQPd2xE2ZhP3hJX6
         3NScazeVElIfjIjiFlYnDW0uuWfJO+1C891fQxGwALPK8IEpQT03gJmEPg5T/KH1q7bh
         i65+4kqjlWL5omKIf0zmcsjLhkLA46SqChoUtMDqAlDyr+mIuWk0X7LrlYxD+hgU/8WH
         LoqLxj51Yn7q1K6ByxC0hrAyM3HNg5R/jya9vd4BbIOSKeEXGQsPxKRZvkISafslzQxA
         G+ww==
X-Gm-Message-State: APuU4Z/8Z2Oyv7I5mmBTAeEiRh/4e896Lm2yEgWJnQozjmCbcptPdxbV
	E335YG2Oxpb/Z5NrhibacMNyzKjOZZ4uJipxq5fx1ZxrBayZpEdarCqBsbO/ZLQ136Yv9Ms41KX
	5koLxWIqvK1cueDB2/dsfz8KL/gWPzcUx4SevS5qNUae68szhIoPLinhDkLUCmN+neNjHfskU4F
	Xw7z6lDYfxjDkU4/OlyhxjVPo8ILSCrCPz7lN+5G0ptO0=
X-Gm-Gg: AZFdTZfV9mlxp1I4hSUj44744v4AxhVKCkNbF63P4RRhlvkaoYQ/t1b61xlT7O5ENdZ
	b0lJz8v+qWa3ozmNRBBdWl2rKnN+BSbLMQ1OLVvIgppFumW9Uav/jBWP/Mzwy2eh7VpSKuS0CLy
	0WpA8NpHXW5UoiW8f9W+KBl0YsBJSsIUWJ/cBBCwtPsieToQyin8+jyDHnDN42fDsthUuguX5mh
	dAqbGWNNaDRjRiZS0i/yIBl0TpnJJmAPEM6ClcEpMBfQnCkjOg1cvVt+iWLi9G/o/VpBe01Uvp9
	aCRGTh+PN7eWacNNaif6SGUsUPIt6WUsD8wXVsPh3B/nwQkxmy+Lnc/eYrgegk/U7o4Tumv6cGS
	l+9zi1bGt0G1q0kXLOrfKpGNfyjAKRLTzS9PgjnAyYA==
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr761272145e9.31.1796163538697;
        Tue, 01 Dec 2026 14:18:58 -0800 (PST)
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bb8882358dmr761271725e9.31.1796163538138;
        Tue, 01 Dec 2026 14:18:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm73481653f8f.42.2026.12.01.14.18.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:18:56 -0800 (PST)
Date: Tue, 1 Dec 2026 17:18:53 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org, Seohyeon Maeng <bioloidgp@gmail.com>,
	minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject: [PATCH] vhost: reject used ring batches larger than the ring
Message-ID: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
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
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

A compliant driver never has more than vq->num buffers in flight at
once, so a batch accumulated before used->idx advances never exceeds
vq->num.

Reject used count > vq->num in
vhost_add_used_n()/vhost_add_used_n_in_order().

Cc: stable@vger.kernel.org
Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
Reported-by: minki@morningstarsec.dev
Reported-by: YanXin Li <fadouse@pm.me>
Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring entries")
Cc: Jason Wang <jasowangio@gmail.com>
Cc: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 drivers/vhost/vhost.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index d1831f4e09981..a00151932e4e5 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
 {
 	vring_used_elem_t __user *used;
 	u16 old, new = vq->last_used_idx;
+	unsigned int total = 0;
 	int start, i;
 
 	if (!nheads)
@@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
 	start = vq->last_used_idx & (vq->num - 1);
 
 	for (i = 0; i < count; i++) {
+		total += nheads[i];
+		if (unlikely(total > vq->num)) {
+			vq_err(vq, "Added %u > %u used heads\n",
+			       total, vq->num);
+			return -EINVAL;
+		}
 		if (vhost_put_used(vq, &heads[i], start, 1)) {
 			vq_err(vq, "Failed to write used");
 			return -EFAULT;
@@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, struct vring_used_elem *heads,
 	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
 	int r;
 
+	if (unlikely(count > vq->num)) {
+		vq_err(vq, "Added %u > %u used entries\n", count, vq->num);
+		return -EINVAL;
+	}
+
 	if (!in_order || !nheads)
 		r = vhost_add_used_n_ooo(vq, heads, count);
 	else
-- 
MST
