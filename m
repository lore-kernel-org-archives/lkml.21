Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264658;
	b=vYI9YW5dGIRV+KckWYLAOntaDLnb8h3Ovm+mQsKgpyzK+ZpdDXIjJEfez80MyIK0phnX
	 2GSJJhLHSt8OqdcGuqyfVSKDupzGwHOk49GD24YBOTUz6NBvBXx+EfrDLfrFO6mM7ESBZ
	 YNF3/MlwYiMHIBerMbrmUBIm2ZeoBfy3h1/wq0QnfUwOtICUyiPXOyTglPrTmwJgo3dpy
	 nbq2WdenF4ag2fQVgUq428P3vCgB84giG1NQiI55PMH883+X8CoJS0plxHftF8TzXp8hH
	 ZbjryqDLEKznBORwB7C7/PeeObM0hY/0FkCNSs3lFxJ3imJdJK+T+NLMLFyoZqVMnOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264658;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Scanned-By;
	bh=I0P8T5V5c4Vv6IJmu55Z6+1wX/YjGXu/Vbh6niAeInk=;
	b=RQHIR8PP5fU18ZW8PM4koJWNA9Drd8hjeYwOBY4IymOxtJJiiaTDxF9qKs4xwgdYhlHl
	 PHWmZtsMg+9RQwc0PxC0v6yHiz7Gc9GdK3AOZUD26ie9ygZPBD2kuYqSKF0p4sZ18J5CS
	 8G8JbGbyHVNSKdkeLWoPmHlGFTbHuosrWC5gjd9hWPeHeFcamvGclZQgwASUsp2wx3jyk
	 L+oqDC6GsWbsO5wmKPbvf7iE5Z446kRppKhjh/rviDmQ9oGu/9U676gcZa+6RCK8CMmmx
	 316bFRJaGKD1RNWqLuUxQLcx/TkKoDjWEwQdaIr+Hgshisvt+V9JKXrTSB6CSOhS+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bbhn0uzx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2B5606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bbhn0uzx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797264656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=I0P8T5V5c4Vv6IJmu55Z6+1wX/YjGXu/Vbh6niAeInk=;
	b=bbhn0uzxi8uiP4yKw819vC+fK4DQSkFIF5x9BgDWyugzfx+y7R46jmcoXrWCeCLfiQuTEf
	F0E+GV4Wfl/zyCZejwCqxWmR3Me4wWvxwv4IVALE3uqPHngXsCnInoM8qQfPA/stZprQG1
	u3tvsHrz/NRzMFdYKqx9lwB8d6a0yC4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-296-CeZerr8bO1Wmkltmwh6z9A-1; Mon,
 14 Dec 2026 16:10:54 +0000
X-MC-Unique: CeZerr8bO1Wmkltmwh6z9A-1
X-Mimecast-MFC-AGG-ID: CeZerr8bO1Wmkltmwh6z9A_1797264653
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D72F8195604F;
	Mon, 14 Dec 2026 16:10:52 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 178F91800351;
	Mon, 14 Dec 2026 16:10:50 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: lvivier@redhat.com,
	linux-kernel@vger.kernel.org,
	Jason Wang <jasowangio@gmail.com>,
	kdutta@redhat.com,
	virtualization@lists.linux.dev
Subject: [PATCH] virtio_net: don't send guest offloads commands without the feature
Date: Mon, 14 Dec 2026 17:10:49 +0100
Message-ID: <20261214161049.1401125-1-eperezma@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

virtnet_xdp_set() turns the guest offloads off when an XDP program is
attached and back on when it is detached, sending
VIRTIO_NET_CTRL_GUEST_OFFLOADS_SET whenever vi->guest_offloads is not
zero. Since VIRTIO_NET_F_GUEST_HDRLEN is part of vi->guest_offloads,
that also happens when the device offers it without
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS. But the virtio spec only lets the
driver send the offloads commands when VIRTIO_NET_F_CTRL_GUEST_OFFLOADS
is negotiated.

Only send the command when VIRTIO_NET_F_CTRL_GUEST_OFFLOADS is
negotiated.

This was discovered in the work of enabling CVQ for VDUSE devices, by
removing the rtnl in the path of sending the different CVQ commands.

Tested by:
* Create a VDUSE net device able to handle CVQ commands.  Manually
  comment out the CVQ block in VDUSE kernel module.  It just prints the
  CVQ commands received.  Enable or disable the
  VIRTIO_NET_F_GUEST_HDRLEN feature.
* Load it with virtio-vdpa, and load and unload an xdp program on it
  with "ip link set "$IF" xdp obj "$XDP" sec xdp" and "ip link set "$IF"
  xdp off"

Fixes: be50da3e9d4a ("net: virtio_net: implement exact header length guest feature")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 drivers/net/virtio_net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 2c056d4e57bc..a21c596d54bb 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5871,7 +5871,8 @@ static int virtnet_clear_guest_offloads(struct virtnet_info *vi)
 {
 	u64 offloads = 0;
 
-	if (!vi->guest_offloads)
+	if (!vi->guest_offloads ||
+	    !virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS))
 		return 0;
 
 	return virtnet_set_guest_offloads(vi, offloads);
@@ -5881,7 +5882,8 @@ static int virtnet_restore_guest_offloads(struct virtnet_info *vi)
 {
 	u64 offloads = vi->guest_offloads;
 
-	if (!vi->guest_offloads)
+	if (!vi->guest_offloads ||
+	    !virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS))
 		return 0;
 
 	return virtnet_set_guest_offloads(vi, offloads);
-- 
2.56.1

