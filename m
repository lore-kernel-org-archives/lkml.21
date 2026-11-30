Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053818;
	b=SDg5M2wi55//hafbzTO0NdAxoZAVHXdN8Os1onIwEOwa/dgKCpshqa19ZVvWMkKDkI07
	 Z/pOvbE0kJ+KwD1mmr2ktUp+Q9G543+2/epOVisK4NyusFPyTDtSiSwV+m3zBjfBHfnBC
	 kCRHh+NZ0qVQaFYFUoPYkHr8MftiLbxbkMxMTQoUsbjRRYgshH+GzCdQkQDy/lqrsI2Ik
	 hFXvVBQwh4QqCjDuupGMW6Idl1t3myoBXqOcFO7wbLO3UbuSp1fGWWagj2ThKFLPlJhQ7
	 3pHkT7b/gxHEPxiDgtTo5F1Qhaa/R6hH7HCQdn7wCsgUWRhS+hzgYfUFuUOdz+SHB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053818;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 X-Mutt-Fcc;
	bh=dqrqCGk5v+VnyxqainEEu6RtDylvWONsesJs1tTV5WE=;
	b=D1Tw0kv8X5Rkjh9Y6GRYlxP+PRblR8TDRwS+fU67L45sF7M6P3Jc7vrp0lsfM4iY22QW
	 nf+fNV3d20d5Oyn/PSlc9xv1Bm3Kx1Sxq1eWhKA8RTQxlcNQsQtDFP+rTgcl4Q1FzhKMg
	 PmqW1ReXvCTB08Zc/Ko7zp7JGfdPtFUqJdHre5qNAoihnwqA4urlZRauXEcrIt90nKzf6
	 P7d77qIcjAss6v6Wi8Yv+sL2DWOYZi7MSSNJS8xM0FJHtixs19NHi9EtGML4OnQnMNtvz
	 K3sYzRj636eNDWSX8sqh8ikhGpdari/mn5y5+QCSv41+qN60+nlc9K0+zN1+k/vQs3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P3q1PI+z;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="d7/F+J+t";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9A7606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P3q1PI+z;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d7/F+J+t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796053816;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=dqrqCGk5v+VnyxqainEEu6RtDylvWONsesJs1tTV5WE=;
	b=P3q1PI+zyls1nW3id8DcM5ZT0n/7dPS1dFkZVEEUszA1s2rwViNu8+bYTYPyXH0UTZ1dZN
	YBWVwWuLDq87rPjvO/DWTzKXnb06unn2AD/bJrqkCpPidfiqENJ6lf9MKDicvXpyNuEkO8
	rFbhm/poK2h2vglkQ2X/zweuMsZZx9g=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-695-kw8vw4E3P_6WkSeinG945A-1; Mon, 30 Nov 2026 15:50:14 +0000
X-MC-Unique: kw8vw4E3P_6WkSeinG945A-1
X-Mimecast-MFC-AGG-ID: kw8vw4E3P_6WkSeinG945A_1796053813
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4aa0500c979so6506283f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796053813; x=1796658613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqrqCGk5v+VnyxqainEEu6RtDylvWONsesJs1tTV5WE=;
        b=d7/F+J+tLjPQWJEOg4NNCudjTMzE+DCxVpiwOlLUk9n6oJPNhtrGLsE9LKfsYdeaob
         fS4UjtGebOo5PN6ynCeeGLc6/fFRdZLDO8lpYgiJYMhEoMMhiXn7NPk+HFT7Z+T74c+W
         NuzQhPPuzFvO3Rb4+f7NCXiX4LMQ7ppPo6BQaofH9EOGVVEjS3ru3FGl0TSPvClzs5+R
         RYkUIUeljRegvBYh31OK/s+fPBbpULDiMfJYPoUQ0y63RXRXUGYzaFpp38uFS/3Tl2IO
         jqc+Fip6sn0RsfyUbH4xbUe2XX2aTteC7zoX78kpxfVWkFErLOZYsIKL208ByjdAwzKR
         eQog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053813; x=1796658613;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqrqCGk5v+VnyxqainEEu6RtDylvWONsesJs1tTV5WE=;
        b=UzoP582peL/DO5FzsXX7BROna4VAXA1SxKFH3U6jcPqmgo5T3TaTV2hPQ7TW2NvGrD
         m7/vftF2x+44dfQUtIiHTRcZJBkZbky4dxIlk0BZ+cC5k9bCA1XTdDzjqnomLRv7X34t
         c98FA2Z0UWFkyutwgze9qoqru5pmeFBEZ2qfucV9qhLBgbXJil2lq5dwaF7OWyFodeaz
         tpiN6upugjfwaJFHh9wQCc7JnMHWdeUXU/jGrpE/uCF0AdoG++1s/1YNJKnIZ6NpT3fg
         aaQ1Ztu6gpTtErPkvHcKsWgwVcuhi2ld8FuwJSXWBWXJ/n9ea2qcr8qo8poHftObQ2d/
         nWVQ==
X-Forwarded-Encrypted: i=1; AL+hErHNwnyn6BHBbhgGspM5XG7eWEyBeY/KPh4o9OgV40szwQdt71azTWSXZSUFXxxrWcDE1Ja427w3RuXVhcI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lXlUHmEb6i6hK3zuyqBl11iKLv7KIqPA9UM8gT3yQT5VkwCXm
	TEtMRkZGoimkOJzW42GN9i5bL5JmUS/ZcUgpPI7TEPaCPFQIzI/i1K3KMIodQ2ZoFXmkan/Xl6v
	cFd1h/Z9K2zHF+U8YG37R0owceOxHtDbEDuZsfOstXRXl06yua4dFIc57W/v/J4mdkQ==
X-Gm-Gg: AZFdTZfeQBHEWxsKstcZR9ExubN5XSvy8ya9gHNK/9teNIOR77hH/CYw6WFM4mBZQxy
	ry3tkKP6Aeec4kJkIgknuKyPLwUDdg0MtHQqqXZ4APmxGh6PwToptF3bNE0pK5n095QneTWQmsg
	9p1wAa9EQCCpFfW5roGc+s2tabStGV6Unz0erHbT993ryel9dYqwmFVxv6awHrNobvRc4ySTZHd
	9yt5PHz8qpwH2JF1vIxCtwSg62BGjbdGNI2HFSSL9Z85XylLo9p/W7RH4Hqqjn2Fg7Du33xvqhM
	+7OLmaJvpHHOpXftDJdqxSm8vUGSP5i0iMHHO8sTViAEKb1/18uiEjTM5P15IuFlsOIKqeD94Ku
	Q+Uq9lYIj0A+FkYauKxMClaTN6rxH2NEddV87LQTkwIc=
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bb88810991mr721179675e9.21.1796053812641;
        Mon, 30 Nov 2026 07:50:12 -0800 (PST)
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bb88810991mr721178925e9.21.1796053811930;
        Mon, 30 Nov 2026 07:50:11 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm642178935e9.0.2026.11.30.07.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:50:11 -0800 (PST)
Date: Mon, 30 Nov 2026 10:50:08 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	david@kernel.org, elb12345@hotmail.co.uk, eperezma@redhat.com,
	francesco@valla.it, gubin@cmss.chinamobile.com,
	jasowangio@gmail.com, jhubbard@nvidia.com,
	karthiproffesional@gmail.com, michael.christie@oracle.com,
	mst@redhat.com, oss.patchbox@gmail.com, sashiko-bot@kernel.org,
	shakeel.butt@linux.dev, shunsheng1218@gmail.com,
	stjepan.poljak@gmail.com,
	syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com,
	u.kleine-koenig@baylibre.com, virtualization@lists.linux.dev,
	yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com,
	zhaoguohan@kylinos.cn
Subject: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <20261130105008-mutt-send-email-mst@kernel.org>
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
X-Mutt-Fcc: =sent

Sadly, a bunch of issues still left. Working on testing and merging.
Notably vduse is still borken, and v3 of a fix just landed in my
inbox today (/facepalm). Doesn't seem prudent to rush it in, though.


The following changes since commit 5570a998b884c988dbe105430d7e2d8e9411e37e:

  vhost: split out-of-order used ring batches at every wrap (2026-11-12 07:44:36 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to b31ad78b6fc87209556621f615020fc02390f005:

  virtio: Release the OF node when unregistering the device (2026-11-30 10:39:43 -0500)

----------------------------------------------------------------
vhost,virtio: fixes, tests

Just a bunch of small fixes all over the place.  Nothing stands out
much.

A new test in tools - given we had a bunch of issues around logging
discovered recently, seems prudent to just include it.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Aamir Ahmed (1):
      vhost: Run TIF_NOTIFY_RESUME work in the vhost_task loop

Gu Bin (2):
      tools/virtio/virtio-trace: fix swapped read/write label in path error
      tools/virtio/virtio_test: advance next_reset by reset_n, not completed

Karthikeyan KS (1):
      vhost-scsi: use FOLL_PIN for DMA page pinning

Khan Zhao (1):
      tools/virtio: add a vhost dirty log test

Michael S. Tsirkin (1):
      vhost: set dirty log bits without pinning pages on x86

Mingbing Zhai (1):
      virtio_balloon: drain update works on probe error paths

Stjepan Poljak (3):
      virtio_ring: return an error pointer from vring_create_virtqueue()
      virtio_ring: reject a split ring size that is not a power of two again
      tools/virtio: vringh_test: check that a split ring must be a power of two

Uwe Kleine-König (The Capable Hub) (1):
      virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

Yaohan Li (2):
      virtio_console: defer HVC polling out of the virtqueue callback
      vhost: synchronize worker freeing on vhost-net teardown

Yige Jiang (1):
      virtio: Release the OF node when unregistering the device

Yuho Choi (2):
      virtio-mem: only mark the device ready in kdump mode with vmcore support
      vdpa/mlx5: Don't free QP buffers if destroying the QP fails

 arch/um/drivers/virtio_uml.c            |   4 +-
 arch/x86/include/asm/uaccess.h          |  23 ++
 drivers/char/virtio_console.c           |   9 +-
 drivers/s390/virtio/virtio_ccw.c        |   5 +-
 drivers/vdpa/mlx5/net/mlx5_vnet.c       |  10 +-
 drivers/vhost/net.c                     |   4 +-
 drivers/vhost/scsi.c                    |  50 ++--
 drivers/vhost/vhost.c                   |   7 +
 drivers/virtio/virtio.c                 |   4 +-
 drivers/virtio/virtio_balloon.c         |  22 +-
 drivers/virtio/virtio_mem.c             |   2 +-
 drivers/virtio/virtio_mmio.c            |   4 +-
 drivers/virtio/virtio_pci_legacy.c      |   4 +-
 drivers/virtio/virtio_pci_modern.c      |   4 +-
 drivers/virtio/virtio_ring.c            |  19 +-
 drivers/virtio/virtio_vdpa.c            |   4 +-
 include/linux/virtio_pci_legacy.h       |   2 +-
 include/linux/virtio_ring.h             |   6 +-
 kernel/vhost_task.c                     |   9 +
 tools/virtio/.gitignore                 |   1 +
 tools/virtio/Makefile                   |   7 +-
 tools/virtio/vhost_log_test.c           | 432 ++++++++++++++++++++++++++++++++
 tools/virtio/vhost_log_test.rst         |  61 +++++
 tools/virtio/virtio-trace/trace-agent.c |   2 +-
 tools/virtio/virtio_test.c              |   2 +-
 tools/virtio/vringh_test.c              |  11 +
 26 files changed, 657 insertions(+), 51 deletions(-)
 create mode 100644 tools/virtio/vhost_log_test.c
 create mode 100644 tools/virtio/vhost_log_test.rst
