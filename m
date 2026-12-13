Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143363;
	b=b5Fsm9VMpaHL2dpJwcD840Mf24Hz/2T7lbv5b2+FWFAT8p14xTIhnR+k4Up+SSEPjMBo
	 hNra8CbLVqVtVqy9UTk3whWg63s5shkjyJmbSEVyQKRBh+7ASolRxqmo1qB7bvVj441H+
	 FDFUQG1P9ZGxblV7+AqmPGBmvY2MyTsdKdsQu2Cq5mZ+Au9Q+WD1bn/CwJDbnlXphfo3p
	 aCWa8vz6H5Ponm8+A3r0NAbnOz1DDX75ePzu/tIwTqtL+OZDyUiUnMFopw7dvC80yRjbw
	 Srt1uZnub7G5WwhHoyx/J/m27Z6fAQY7+Ku8271Cst5x33Eou5sLMvJ/i4fM3GXjr1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
	b=RKdZtQXkRBmYbQoroyCnpBy9YtnRIsv7vxqBuccZXp+rQxSYK2jolwxS+s771c4lbgAt
	 4+xnDBA8pve6klQrACJ9Qjy7F4jOB5e10N96e8sJJpUxjc3NE6/vTC5gGXg+Msw6s25VG
	 oNEZafCEhfyBZ2wsYrm/cxDDIv62ujfzJw9Q2XcDhff1Is2oXvGWz2H5NW1L+2xL6A30F
	 VE1OB5fUiOt8qF0CCEH52W4ZdU79qMwTOwJxGIkdc0ktDZ1gDcpmPlzm2bFxr7fpUWkF3
	 CwqTpEnKwxI1bmdSY27aZKxt+VWXtUGgTegMvD0Z1dt7Tx9RQlGQR7oaGz7YqHwVVTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmh7qZsQ;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC1C606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC1C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmh7qZsQ
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad5f20016so1460466eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143361; x=1797748161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
        b=zmh7qZsQrfV9l+j7wA7CD5yUqfnnnMDrpKok/SGrIjFfESZJq3oGP+t/kHsxXVSc6T
         0J8vS4J7DOTf/7lPeDb8UEsKtLLdEastVwL64HQ+uuertDKqrSRVzA7HJYn2rUMyZA61
         iyuXG3LT+p5bFCk2MDPjIcRPmo+nA4dbpznH50ZH7JmBTz6Vkbp5LDJulhWyy6afPwgI
         5zWqiEkm4FjK5G9PtMG/15jg/nZIG7kpMWlXsiWgOcBb/T0XC2TI+gIJtkJ5avUQFRKe
         rLP1QHPeHnvIKQ7HMk43zx5MA3nFxTfV9+YVDfKt6S4Dj7qpc8oe0neGEW1rGJuiIppX
         wevA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143361; x=1797748161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
        b=a7HRW9+cQkYbS9Dwd5O0hifrLzHezGlOf+hw38jOPGi2zZZVRlQSuo4idxtTBVYXgt
         8pIK2z1SMCUjRDvXqMM7S1JfMBncj/m+XQL2WXO8VncHsdwwBqAxvINMA2+Wd30VQRZX
         1AQ0jDiPuFA030+hx56di6Q8CFZ+4kKQbdsuavX2/VDcJ2ByoA9tjiqXA3GljcM5doRb
         YonyU8qwhPANEeZFwLFeWFrvXWtSBfHM/UcgG8WsYQjhqGo9fKt129Im22UaGzPSoDW7
         cmABzTvHn1zJgOMBXCosvJPsSIKd/38xv4rpWWpK0g+U9usPHkOtb2nBuoVFC7CKtGfx
         1XbQ==
X-Forwarded-Encrypted: i=1; AL+hErHobkoWaY0ulWB5MhuPERAy+1QSX4xNf60Ry2WXusOhXzDyrPguWmL0Y7dMDzx31yK1LklmBc+3nbrqgqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XvVINc0fgc1Ue5jeK5DpNV/P9KWgFarGnWFUy6NH6+xcXO1ap
	A9GXU+JkuQiogipsWOBvplf8ZOQVCroBtRqkPbpmatwHDNADn2SgvXNnujAk3w==
X-Gm-Gg: AZFdTZcy7h0ZBBZcpJUXNT2KOzdPXe0VPyVfXbmi2ZxCCarr7oyjIe8SmOVI7PUtP+z
	jOAocSB3Op7MKIMk4v3CST1HJxOK4nHxI48zr6JYzRD0OUbGXhr0lALYcYLq2KWE1dqWi1nfBdQ
	cS/g8mD1sR5vbwJ/d20uqhvGSlcxfgEps5rzg9iLKhaKiHWF9emNJXxqWZ0Nmkpuql2G9qddEGZ
	+Dhu819dLVFYYHWH6gOVkpL1SoOGPzGQRcbnYfMRM69ROQFdh/A/Ix8AuUkghkYr8jZjCvOJs1L
	lNhLnIdXrCdSIrY9iOTs9gFgWGSeDBLslvIGoN35m1nVzebeFvKJYexE94FFmx+1THN0roEKHeN
	jWir9LeHjBBV1ogZNBcSUaiswW6HwHbagYBEhHTJvsqEQhyO0XgJ17rbpQNEg4MDuYp55p8XRvx
	AXbRQtmPA6jCa9nCLp7ZFzjIxq9WcFl5Hc6y+TTrrbosl7qVR578oeuoOO1YOsDjTOqnMNg3aQ2
	KN5HtLw+iyUjT0UqIR7TqbRNvguNFZ+ClnzZr5CIOAafucEk7FBL9svEsDcx6K7KkmGdWrtyjih
	pDabbeFeDky+Tqr5u05mcJJR8MJpNvdNMjrkBSSyEhcKUyelNonI8k3Mg9pI/MY2VDxIKfW1sp/
	rUrFLCfDsU+1dmnb/28NmBcRvVyIv1N3E/GuqTPX6S9MUB7dGtZwxPOwFa5I2/+It02GDplQFmr
	AGJA1B/6/GIpRZ
X-Received: by 2002:a05:6820:4def:b0:71b:416d:eb26 with SMTP id 006d021491bc7-71c6236241amr2868902eaf.24.1797143360934;
        Sat, 12 Dec 2026 22:29:20 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3943337eaf.3.2026.12.12.22.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:29:20 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtiofs: flush the done works again after resetting the device
Date: Sun, 13 Dec 2026 06:29:02 +0000
Message-ID: <20261213062917.1520799-2-oss.patchbox@gmail.com>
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

virtio_fs_remove() flushes each queue's done_work while draining, and
only then resets the device.  A broken or malicious device can interrupt
in between, so done_work is queued again and can run after the
virtqueues, and with nothing mounted fs itself, have been freed.

Flush the done works again after virtio_reset_device(), before the
virtqueues are deleted.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with
vhost-user-fs-pci. Test-only parts: a fake vhost-user backend that answers
every kick with a used entry for a buffer it never got; a hook that kicks
the hiprio queue just before virtio_reset_device() and waits until the
callback has queued done_work; and an RT task on the CPU that takes the
interrupt, so the kworker runs only after the remove is done. Unbinding
the device (nothing mounted) without this patch (3/3):

  BUG: KASAN: slab-use-after-free in __queue_work+0x12e8/0x1580
  Freed by task 1:
   kfree+0x129/0x3c0
   virtio_fs_ktype_release+0x74/0xa0
   kobject_put+0x101/0x1e0
   virtio_fs_remove+0x395/0x5c0
  Last potentially related work creation:
   queue_work_on+0x6e/0x80
   vring_interrupt+0x204/0x560

followed by more reports from virtio_fs_hiprio_done_work. With it, the
work runs before the virtqueues are deleted and nothing is reported (3/3).
I did not test the mounted case.

 fs/fuse/virtio_fs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 6ddb2f181a16..e28aa6defb7c 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1242,6 +1242,7 @@ static void virtio_fs_stop_all_queues(struct virtio_fs *fs)
 static void virtio_fs_remove(struct virtio_device *vdev)
 {
 	struct virtio_fs *fs = vdev->priv;
+	int i;
 
 	mutex_lock(&virtio_fs_mutex);
 	/* This device is going away. No one should get new reference */
@@ -1253,6 +1254,9 @@ static void virtio_fs_remove(struct virtio_device *vdev)
 	virtio_fs_stop_all_queues(fs);
 	virtio_fs_drain_all_queues_locked(fs);
 	virtio_reset_device(vdev);
+	/* Callbacks before the reset may have queued done_work again */
+	for (i = 0; i < fs->nvqs; i++)
+		flush_work(&fs->vqs[i].done_work);
 	virtio_fs_cleanup_vqs(vdev);
 
 	vdev->priv = NULL;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.56.1

