Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524202;
	b=Z1ugWS34j9bIiCt9uOcoXjz5tUWR+6LqV5/7jvWPn9DfXmgRBDop33oOswMar6XKqpJE
	 euhbTZ95SqjKWIq36RhlJCZV3KcXyb2piq1ei6VtcgY5EdR+YtfJGHvgqXLqWzPf3V0gk
	 iV2cW2tZpztXtryPPYaJt4ZaizuRxo88Bh1PdUxSgjDfTT94yjdC6J0BLYdXhJFFSMlNB
	 s5qOEsXO3oK3YBPfibGEC8oCu2tkuSlP4BMvhyIMp+Sul41xKxmJOtQNQ7JxH6V/ek2nk
	 FOGp3tCzp3R78rbYkjDfE/j0pIc4fbyJOK+ONilYF8CQu9t/K1ZRgCqSEkYEOyURgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524202;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Scanned-By;
	bh=Gn976Z3Ia37b07ZlFeXfcj6Cm6HnemZ/6cjKmTF0MmE=;
	b=MmZDYWKUR+lLWOY6FlDApSeuYAYGViB4UEvIHHTv4z3P9YtsIb6hCzN7G4Dx8we8YA4i
	 eBira8jHTebUOzKE5wMFaji97dnz/7TD0AKcLkeAWt5kdgwb8n8EOYKGZE/8IP71qEgZ0
	 MMk55joETuIKV5YS7raH+qUlzQgRHFviulWCM95C48V3uiCk0ULFExuiJK8abppQKL0cs
	 JoA8mD0EciEfu7Q1RLUEF2QK3ixnM1JZUZbj+CjpGVa/kipBDHd6oHFc/GaOlz5l2Kt61
	 fRtAgx18XdiYFkibqUdPzyVy1YP00dpG2rCV5hBw0ahzVa5EAxwEQCxH2T0qrV0xNkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="F/F62Rsq";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C14B606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C14B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F/F62Rsq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797524200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Gn976Z3Ia37b07ZlFeXfcj6Cm6HnemZ/6cjKmTF0MmE=;
	b=F/F62RsqLtNaXTTGTiDn9ncnEaB4/iNbkZIt0lGMRNlGXH8LNcM0r8vVllV0c3HUpdV1BS
	ZVQdyBnc4pX8r4qOVtahCAKW35riIQrDaJVV44eVmNpoqk+NByjbZgFxKALob+zWl5LAjE
	13f1oFQPim9liDO/dtssVsCwDeJMwPU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-85-0vyUQipUM3CahqTiYr11Mg-1; Thu,
 17 Dec 2026 16:16:36 +0000
X-MC-Unique: 0vyUQipUM3CahqTiYr11Mg-1
X-Mimecast-MFC-AGG-ID: 0vyUQipUM3CahqTiYr11Mg_1797524195
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EA8F719560AF;
	Thu, 17 Dec 2026 16:16:34 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A5F4830000E7;
	Thu, 17 Dec 2026 16:16:31 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	kdutta@redhat.com,
	Yongji Xie <xieyongji@bytedance.com>,
	lvivier@redhat.com,
	Maxime Coquelin <mcoqueli@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Dragos Tatulea DE <dtatulea@nvidia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] virtio_net/vduse: allow the virtio-net control virtqueue in VDUSE
Date: Thu, 17 Dec 2026 17:16:26 +0100
Message-ID: <20261217161629.2443530-1-eperezma@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

VDUSE rejects VIRTIO_NET_F_CTRL_VQ because virtio-net waits for a control
command without a timeout, often while holding rtnl_lock, so a device that
never answers can hang the kernel.  This series allows the announce ack
feature with some changes to allow unbinding the driver if needed.

A VDUSE device also needs a way to know if it can offer a CVQ without
being rejected.  VDUSE_F_NET_CTRL_VQ is exposed for that reason.

A series adding tests under tools/virtio is on the way.

The series applies on top of
https://lore.kernel.org/lkml/20261210162851.743693-1-eperezma@redhat.com/

And implements part of this RFC, solving some of its issues:
https://lore.kernel.org/all/20261209164104.205631-1-eperezma@redhat.com/

This patch is also convenient, as fixes the sending of a message without
checking that proper feature flags have been negotiated
https://lore.kernel.org/lkml/20261214161049.1401125-1-eperezma@redhat.com/

Eugenio Pérez (3):
  virtio_net: drain the control virtqueue on removal
  virtio_net: break the device if an announcement blocks removal
  vduse: allow the virtio-net control virtqueue for link announcements

 Documentation/userspace-api/vduse.rst |  5 +++
 drivers/net/virtio_net.c              | 18 ++++++++---
 drivers/vdpa/vdpa_user/vduse_dev.c    | 46 +++++++++++++++++++++++----
 include/uapi/linux/vduse.h            |  3 ++
 4 files changed, 62 insertions(+), 10 deletions(-)

-- 
2.56.1

