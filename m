Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834476;
	b=V0XVJ4XP5ovXOQkEsSjTrJeyz0p62MwYcxz7M0xFsCu+gTfkXm/NpCDtuRfNxRMWfLYV
	 wqo+khBAlCaC96HMMHZvKNhljY1e+PDiHJ2TpBniGROHu2OmZyJzZ5D6cjxZEP9N7IDhX
	 ziN1powqAoKrrF7Bt4ZuHIsI1Eiu9+u2GPsSYm3WwtdkyO3KnzZSWpLqVbjOo2xub5dS8
	 5EK4hMWaST4fxdZ4tyBGVFSxGlplw8u9xQ1Nd56mE2lMg7aLG+2rKvyBaE+H/psxwN3ib
	 WrplfaB7IM0+RNo8+KootnVu30+ofBfEFjiS5qVsS+XDa333I9pVVDPgkwySB4GyZjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834476;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Scanned-By;
	bh=R+XDtMtPcmFzMQoRXWUudf0u/k1VnAmB2fNhI6/ji1o=;
	b=SPBS6j3FoKz7Gz3EFnX1xN3vh/qAiy1OcpxPP4eqknxBavVgAmUE8pBWCu4KgNnXZwXZ
	 yaFp/Il/Yg6tLGQPoyFWXs5QlMncx6G+e9xBqUiQXNB1I0m0W+YIg7h8hu3jWVXdnywDv
	 mLfV1CwgO5m2OUGdqxMlipodhGdK/iq8Vrk2FA7NaO84BzkxGVNd59tkonVDIbtnokJlp
	 aqNBYwYTSrh+3ig39gImp/u0bDm4WsL610zsp/1+Ic2X14U3vSYO4/lk41sDBxLL7nEWQ
	 16CwcOQnXykNmmHoEvy6BNVJZVpeQThwV7UtgzIShRfwe9aVZOQtTUBLtJa0NgPhRiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gqWeVnEd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1896B606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1896B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gqWeVnEd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=R+XDtMtPcmFzMQoRXWUudf0u/k1VnAmB2fNhI6/ji1o=;
	b=gqWeVnEdTWUYPWo3EZ1aOPm/DmwUt2syhkFomW4b8GsELcqfcezHniw89fN7uuwNui5W7n
	X0Klr2xFK37c0I0Rn4jeaLEJ/TA77WLyTm/0TyNUsSw86t5LWkGFWUIIUMrGg9Utylv1By
	K4ZNFLkwe3Yv0edk61G5wStVUerUDZ8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-532-TfbComjCOBW_2va0JngVgw-1; Wed,
 9 Dec 2026 16:41:11 +0000
X-MC-Unique: TfbComjCOBW_2va0JngVgw-1
X-Mimecast-MFC-AGG-ID: TfbComjCOBW_2va0JngVgw_1796834469
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 31DC919DDBFF;
	Wed,  9 Dec 2026 16:41:09 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3E2511803AC6;
	Wed,  9 Dec 2026 16:41:05 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: Dragos Tatulea DE <dtatulea@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Yongji Xie <xieyongji@bytedance.com>,
	netdev <netdev@vger.kernel.org>,
	virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	Maxime Coquelin <mcoqueli@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [RFC 0/4] virtio_net: send coalescing CVQ commands without rtnl and allow them in VDUSE
Date: Wed,  9 Dec 2026 17:41:00 +0100
Message-ID: <20261209164104.205631-1-eperezma@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

VDUSE does not accept VIRTIO_NET_F_CTRL_VQ since commit 56e71885b034
("vduse: Temporarily fail if control queue feature requested").
virtio-net waits forever for the device to answer a control virtqueue
command, often while holding rtnl_lock, so a userspace device that never
answers could block rtnl_lock forever.

This series stops holding rtnl_lock while virtio-net sends the
notification coalescing commands, by moving virtio-net to the netdev
instance lock, and allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ when
they only use control virtqueue features whose commands are never sent
with rtnl_lock held.

- Patch 1 converts virtio-net to ndo_set_rx_mode_async, which the core
  requires before a driver can use the instance lock. It follows the
  IPoIB conversion: the callback only schedules the existing rx mode
  work.

- Patch 2 protects the DIM profiles that ethtool updates with the
  instance lock instead of rtnl_lock for drivers that use it, so
  coalescing can run without rtnl_lock.

- Patch 3 moves virtio-net to the instance lock. Interrupt coalescing,
  ring resizing, RSS and link settings, and the ethtool GET operations,
  no longer hold rtnl_lock. set_channels keeps it, and so do XDP,
  features and MAC address changes, as the core still calls them with
  rtnl_lock held.

- Patch 4 allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ together with
  VIRTIO_NET_F_NOTF_COAL, VIRTIO_NET_F_VQ_NOTF_COAL and
  VIRTIO_NET_F_GUEST_ANNOUNCE, using an allowlist so new features are
  not allowed by mistake.

The check uses an allowlist: when a device asks for
VIRTIO_NET_F_CTRL_VQ, every feature it offers must be in the list.
Unknown features, including future ones, are rejected, so a new
feature that sends commands with rtnl_lock held is not allowed by
mistake. Devices without VIRTIO_NET_F_CTRL_VQ are not affected, as
virtio-net sends them no control virtqueue command. The check can
become a denylist once virtio-net keeps a reliable list of the
features that need rtnl_lock.

The next step is to allow VIRTIO_NET_F_CTRL_MAC_ADDR and
VIRTIO_NET_F_MQ. Coalescing goes first because it needs fewer changes.

RFC:
===
A VDUSE device offering VIRTIO_NET_F_CTRL_VQ, VIRTIO_NET_F_NOTF_COAL,
VIRTIO_NET_F_GUEST_ANNOUNCE and VIRTIO_NET_F_STATUS can still make
virtio-net hold rtnl_lock forever, blocking the network configuration of
the whole system. The net core takes rtnl lock or vdpa lock and wait for
the workqueue to finish:

- ethtool -C keeps the netdev instance lock while its command is stuck.
  Closing the device, and unregistering it when the device is removed,
  take rtnl_lock and then the instance lock, so they wait for it with
  rtnl_lock held.

- The link announce acknowledgment is sent from the config work, and
  the DIM work sends per queue coalescing commands. virtnet_close() waits
  for both works with cancel_work_sync() while holding rtnl_lock, and
  virtnet_remove() waits for the config work with flush_work() while
  holding the global vdpa_dev_lock.

These steps reproduce the issue with a VDUSE device that does not reply
to those commands:
- ethtool -C eth1 rx-usecs 50 & # VDUSE never replies
- ip link set eth1 down &       # waits for the instance lock, rtnl held
- ip link show                  # hangs

Maybe we can break the device after a timeout only in these teardown
paths?

Eugenio Pérez (4):
  virtio_net: convert to ndo_set_rx_mode_async
  net: protect DIM profiles with the netdev ops lock
  virtio_net: request ops lock
  vduse: allow the virtio-net control virtqueue for coalescing

 drivers/net/virtio_net.c           | 37 ++++++++++++++++++++-------
 drivers/vdpa/vdpa_user/vduse_dev.c | 41 +++++++++++++++++++++++++++++-
 lib/dim/net_dim.c                  |  8 +++---
 net/ethtool/coalesce.c             |  3 ++-
 4 files changed, 74 insertions(+), 15 deletions(-)

--
2.56.1

