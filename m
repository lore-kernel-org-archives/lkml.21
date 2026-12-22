Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911053;
	b=J8Om7j1MfDb6MrSVfB7jH6Dj42k1GzvnQTGb2WzycvX2TBPeJ03V9K9Ea/zH1ghTqZTY
	 7d5IePlncDpxEIR9ENlMWLbTGeyGzoPFsYM0mqbkBKLGjr30PVIu7AGuk9CExNvkOyDAy
	 aHL3GwrTM0SixkW4D7vtg51tQyRUzKXuDLK9vlRXTWwoj3GSgxIRALnx89UGhJx0OkiFc
	 2HrG1PbKyWkKcZGfZSk0uWgndiZPJBEC8ozAh2fWiBjMQjEn4GchwkaDc+Vo8ucMtSApk
	 WA0dIvU4kB5051dkuMIAP9i3hMHkXQhbYUbaL8zJ0pxEOnF7/ginYr19D3/1dyMPzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rWo2AOxbCIL56ds+eUEAEji81K9gVuVkrrbfE8OnaHY=;
	b=zQfB4usUHbyZMzd/DD9AXhED4xbaSCrVjpjUfqxl7aPC2FsqO+db8D+bCWpD8QoYgR7d
	 hCZ4qqKbHQyY5C6QnIR3aHF4VCPzDxN8cHTk2W6ehFM6s/ssk403cbTO4RAUyLv6+INdg
	 oHHN+zuGd/cwFFU5zBp3Xo+h+zKOBMxMy25JtoWB8vM+JZniGf63dsRNJi4+cPqzbX9+m
	 JIkstEshWDt+snXDN+Ip4KE39IWWp1mefFjjzVgho7l4AGjxlwH3HfsriOOhGDeHFtjWG
	 rkzoqaJ0N2nti3CYYOQYiifQed+tol7LIpIVWCQKGMeNseWL9CJ0uo6kjfurlneyNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzXMUZir;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F33606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzXMUZir
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-722d0f567c5so268179eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797911052; x=1798515852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rWo2AOxbCIL56ds+eUEAEji81K9gVuVkrrbfE8OnaHY=;
        b=AzXMUZir1RnjwaegW8DNCTLvCGg//vTuSZEAUpYuUCmjXF+ODJmQit+O9OFOYl8YQk
         fhlKVsJaxKj52wUmAGyY9t9BB1LlPTLGHP0ZKCVvlBt5KjyFZkH3sp4Y4WFwehV3z0uW
         1T7TPk4FuRwg2hIimPBx1sX6YXFQJMzSM++PsWaUK9zOSfVHU3nzpQ6VxTI1Gfe0e9Um
         MTldQTtZ6L9EHX5ecOufcSeNSlcBxVpINKC6GESErUKtpbJdCDYdudrjzJobogNqSQEH
         ydJR4HdWu0ZvEyqzKGDf25GdouTw2n5Xg47+W1A5USrW7syS4vRuTEIEa/VErtOm2Kts
         BQJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797911052; x=1798515852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWo2AOxbCIL56ds+eUEAEji81K9gVuVkrrbfE8OnaHY=;
        b=IdU4Ow5OgpxIo+cR6JGypYNiuMYPmFc4b2mKlq4fRyNF8WTjbiJoTxCpsgiSRBez1Q
         NZiCY6UGUDCJ5tlZOEwvq6OXyIPgGF1b0kdiyhC91iA4CpG8+K6BHcX8lWPZ8D+pzGKb
         BEGuJ9Gu3RndOzc0ZnVyL6pMjHM3P5dBP4qtj6JTvP4qTMz7UUSlETXIIw8UzTvPKq9L
         nl9NbtUodNDtCyaU0xbHoXlDTQF4Gcwx1N4hUbtGCUlRlY2Ywo9mOLyba2WSZ8DGADWE
         nm2Jc0vUqAnscFy85+XhJ2M5OP1yZ7Nm67YzR/LTrQWE8dE+NhbMA8X4v/oK4d5yWQHS
         GMNA==
X-Forwarded-Encrypted: i=1; AL+hErEuZHEqgGhBkfxEiWhfnbq8MRegIYg1PjytsQ+CRSkqNHyrLuWxttlBUflzgzH7pui2I3XvaiRL3CvBGgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHttaH3IdTi15XFk/ABU9LN9bIsUI0V+B81IYkzdatNIPqQCsX9
	rfzKOMpb70rM32p7mTeWEI3/82pojb+tnuvKmpXi5oV6XhKS80xBRhNV
X-Gm-Gg: AZFdTZdvroD0gOnuXIKE2q576fTbpHkqafdShjgj0BZXsgsxLD+YmX1tPD60ggBitXw
	l/rwAD87VnhcBDw0dXgAHJaXdSOVTrxbNmpgMQEXDXZUoRfucbS3tTDV8/ZkqmQqSxQUB5i6Dg6
	msugUYxtxluw1sBDRTs8iueATtnB0abFXDaFz4NusWpTFuJddaEShB1Srh2aXgMEX+mND+Y1HxT
	KidTdE8Mt7nvN6LgTQQZCvz8YffujaMO3wmS9SF2vTArHJIjJWb/AqZi2Bdn3NUb+i4UGBNGU9M
	hh/2EQ0uMWOsQM37xnmNw3++uW7KW9xRgRvZK8hs0eCE5tJmUShqZHAUq4zwVwGWxwQiqCKXANS
	OdcgA0j7ikr9mlHjr+AH/7EXJAsTQjmV3goLwwvavXASoEHXfd487K2PQPe2gBJMjub2ceMRgCS
	fImI28+bJfrO2Qteh+qpjJhpG78L/kgGFclRFyP7B+dYDMjzmD1/nMM7LGFjsCgurlY/SktwRrF
	seaeGEZIsnV9kfTcdyXHmov9//ElFMoTy78b568y2CjEy4ICJ6zOIq1ImnD337jVWZq97vu/4ro
	rZlVkzsGTZ2O101MH6psZuGqrcTxHrdiMjp+NCiMu52dSHfRB4UULyFs3XRmK/ypK8jGj7jepyV
	AwNZ7u7t3wH/JEF+UfmFwxrrZugOR7+r7obuUmnH0S7C4lIRWrJEJVVKv+3Yc9Jdv6t+tREbWfC
	jQaRc+3erYPPNc
X-Received: by 2002:a4a:ee0a:0:b0:71c:8173:62a2 with SMTP id 006d021491bc7-73abcd629camr586332eaf.1.1797911051710;
        Mon, 21 Dec 2026 19:44:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-513118217e4sm8215210fac.5.2026.12.21.19.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:44:11 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] rpmsg: virtio: Set vdev->priv before finding the virtqueues
Date: Tue, 22 Dec 2026 03:44:01 +0000
Message-ID: <20261222034407.1212056-2-oss.patchbox@gmail.com>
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

rpmsg_recv_done() and rpmsg_xmit_done() take vrp from vdev->priv, but
rpmsg_probe() sets it only after virtio_find_vqs() and after posting
the RX buffers. A device that raises a used-buffer interrupt in that
window makes the callbacks dereference a NULL vrp.

Set vdev->priv before virtio_find_vqs(), after the wait queue and
locks the callbacks use are initialized.

Fixes: bcabbccabffe ("rpmsg: add virtio-based remote processor messaging bus")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run and the reproduction test.

Tested on mainline f0457033b41d (x86_64, KASAN), which has the same
probe code, with a minimal virtio-rpmsg device and a test-only QEMU
hook that completes a never-posted TX buffer and raises the interrupt
as the TX queue is enabled. Without the patch, 3/3 runs:
    BUG: KASAN: null-ptr-deref in _raw_spin_lock_irqsave+0x82/0xf0
    Write of size 4 at addr 0000000000000090 by task swapper/0/1
     __wake_up+0x1c/0x60
     vring_interrupt+0x204/0x560
     vp_vring_interrupt+0x83/0xf0
     ...
     vp_modern_find_vqs+0x7f/0xd0
     rpmsg_probe+0x2c0/0x1360
With the patch, 3/3 runs probe with no reports. make W=1
drivers/rpmsg/virtio_rpmsg_bus.o: no new warnings.

With priv set first, an early TX callback only wakes sendq and an
early RX callback gets no buffer from virtqueue_get_buf(). This is
independent of my earlier "rpmsg: virtio: Reset device before deleting
virtqueues on probe failure"; the two apply in either order.

 drivers/rpmsg/virtio_rpmsg_bus.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/rpmsg/virtio_rpmsg_bus.c b/drivers/rpmsg/virtio_rpmsg_bus.c
index ab960057ab30..003a657b3012 100644
--- a/drivers/rpmsg/virtio_rpmsg_bus.c
+++ b/drivers/rpmsg/virtio_rpmsg_bus.c
@@ -903,6 +903,8 @@ static int rpmsg_probe(struct virtio_device *vdev)
 	mutex_init(&vrp->tx_lock);
 	init_waitqueue_head(&vrp->sendq);
 
+	vdev->priv = vrp;
+
 	/* We expect two virtqueues, rx and tx (and in this order) */
 	err = virtio_find_vqs(vdev, 2, vqs, vqs_info, NULL);
 	if (err)
@@ -958,8 +960,6 @@ static int rpmsg_probe(struct virtio_device *vdev)
 		WARN_ON(err); /* sanity check; this can't really happen */
 	}
 
-	vdev->priv = vrp;
-
 	rpdev_ctrl = rpmsg_virtio_add_ctrl_dev(vdev);
 	if (IS_ERR(rpdev_ctrl)) {
 		err = PTR_ERR(rpdev_ctrl);

base-commit: e4a3ce840f78363d281bf1ff4da1961b63b58bd1
-- 
2.56.1

