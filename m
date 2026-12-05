Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796466471;
	b=Ze7y8eW37w2zvsMpJAeDXwJ5AMV8GmbnVZCC8H7naXd3QfjB4Bk3hRfeaydpy3Q4jLml
	 kvapwbV75wiF+XWMo6gtakcXAbx2stf4D5/DIEMVhMzHv4E38H5SusJ0B66wEaCqNsTkr
	 F7plrjSe9cdZVs0odCyhWlcKb0sZxzS0EeCSRFMbFSVsOdtpWtXLiGlg1xljI2WjUgOK1
	 CpUoSTAi7ttLUMEn/4dmrUS4wOSQ8zddnX+sgTRfw1CmUT/YnlO/5G6wji3H3MU0YeT5l
	 uKo/o07pUi1/MLHa25885VUeXNLLexYxUvCBHTtZQkeOKWhf5zLfJtYUxQEmyZJjG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466471;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=PL7OwdGgPGc6BIQ7z/bQnsP6CIIVBi5V8HRpB/r9Zeo=;
	b=gLD5c+kORnqyDWH2yyvuIK6RHafFmRqiFE83O+40bGmdSPjd48aKSVrCvCtxb77S+kCC
	 2A3JyilT3O2p36NH0cWDKdBXKhQsZXyqzoKfOSkro3kmOsMr9QL80e78r8rxrvNbUwsM1
	 YQJLSGcY7cESoULaoGL2euBaT6OJluEFCRA0lvemgjJ5mVtyYIgT334mDL7N2iwmXjDsU
	 JYax6PVgQPjye0a6R4o6FCksweNPEVgp/SdyvVAXu8zJh8Uaifyau2jlogqaGIyl21VrY
	 QTMIOEfVn2yixT5/XlRfnXHfB7w9IoKANU4F9jY0p2RN1gPdJqZPHLovErOW0Mqa/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LF9Rr4/1";
	arc=none smtp.remote-ip=91.218.175.227
Received: from mta0.migadu.com (out-227.mta0.migadu.com [91.218.175.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E945606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E945606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LF9Rr4/1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QjAb5Uvx9/+a4vzSQsRuMhNIZxXKh2oLKcnTnGSPfio=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796466467; v=1; x=1797071267;
 b=LF9Rr4/1gZQZmJdWPzEOj7baSyBnrVRJpTlXMAPmcFvIR7zmh1DkVG6jb1/UIQ5CBeAOc7oT
 8cVR4mTWHbbteu7GYOKdtOYyHkmcQgtCXlyduwNXfc6iCVzTGYFkocDakfJf8NJZyrc4hnbPEmN
 Oy/Vglp+QZfX76ND1NxQth/A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 748146cd559c95a5;
	Sat, 05 Dec 2026 10:27:47 +0000
X-Mizu-Trace-ID: 748146cd559c95a5
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Sat, 05 Dec 2026 18:27:26 +0800
Subject: [PATCH] virtio: reset the device when probe fails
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-virtio-reset-v1-1-c2203390b005@nxp.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBN0IBddJVpIjjUbjVEkEO+et
 HyL/zsUEqYCm+og1LhwThN2UXDePl2kOUwDGnQWzaobS+WshQpVjeYMPkTnvIswk0co8vvv9mO
 MD+FmKrheAAAA
X-Change-ID: 20261205-virtio-reset-20cdadf66a6f
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

From: Peng Fan <peng.fan@nxp.com>

A driver probe can fail after the transport has already enabled the
virtqueues. virtio-pci only clears queue_enable on a device reset, and the
modern delete path does not clear it, so a failed probe leaves the queues
enabled. Because register_virtio_device()'s reset is not repeated on a
later sysfs bind, setup_vq() then rejects the still-enabled queue and the
device can never be bound again.

Reset the device in virtio_dev_probe()'s error path before marking it
FAILED, so a failed probe leaves the device in a clean state for rebind.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
A driver probe can fail after the transport has already enabled the
virtqueues. virtio-pci only clears queue_enable on a device reset, and the
modern delete path does not clear it, so a failed probe leaves the queues
enabled. Because register_virtio_device()'s reset is not repeated on a
later sysfs bind, setup_vq() then rejects the still-enabled queue and the
device can never be bound again.

Reset the device in virtio_dev_probe()'s error path before marking it
FAILED, so a failed probe leaves the device in a clean state for rebind.

My test code as below, two parts: a test ko, and a userspace program.

---------------Driver-------------------------
// SPDX-License-Identifier: GPL-2.0

static bool fail_first = true;

static int vpt_probe(struct virtio_device *vdev)
{
	struct virtqueue_info info = {
		.name = "vptest",
		.callback = NULL,
	};
	struct virtqueue *vq;
	int ret;

	ret = virtio_find_vqs(vdev, 1, &vq, &info, NULL);
	if (ret) {
		pr_err("VTTEST find_vqs failed: %d\n", ret);
		return ret;
	}

	virtio_device_ready(vdev);

	if (fail_first) {
		fail_first = false;
		pr_info("VTTEST injected probe failure after device_ready\n");
		vdev->config->del_vqs(vdev);
		return -EIO;
	}

	pr_info("VTTEST probe succeeded\n");
	return 0;
}

static void vpt_remove(struct virtio_device *vdev)
{
	vdev->config->del_vqs(vdev);
}

static const struct virtio_device_id vpt_id_table[] = {
	{ VIRTIO_ID_INPUT, VIRTIO_DEV_ANY_ID },
	{ 0 },
};
MODULE_DEVICE_TABLE(virtio, vpt_id_table);

static struct virtio_driver vpt_driver = {
	.driver.name = "virtio_probe_test",
	.id_table = vpt_id_table,
	.probe = vpt_probe,
	.remove = vpt_remove,
};
module_virtio_driver(vpt_driver);

MODULE_DESCRIPTION("virtio probe-failure rebind test");
MODULE_LICENSE("GPL");

-----------------Userspace code snippet------------------------
static int scenario_probe_rebind(void)
{
	char dev[128];
	int ret;

	if (find_virtio("virtio_input", dev, sizeof(dev))) {
		vlog("VTTEST probe_rebind SKIP: no bound virtio_input\n");
		return 0;
	}
	vlog("VTTEST probe_rebind device=%s\n", dev);

	ret = writef("/sys/bus/virtio/drivers/virtio_input/unbind", "%s\n", dev);
	vlog("VTTEST probe_rebind unbind rc=%d\n", ret);
	usleep(200000);

	ret = insmod_file("/test/virtio_probe_test.ko");
	vlog("VTTEST probe_rebind insmod rc=%d\n", ret);
	usleep(500000);

	if (has_driver(dev, "virtio_probe_test")) {
		vlog("VTTEST probe_rebind FAIL: first probe unexpectedly bound\n");
		return 0;
	}

	ret = writef("/sys/bus/virtio/drivers/virtio_probe_test/bind",
		     "%s\n", dev);
	vlog("VTTEST probe_rebind rebind rc=%d\n", ret);
	usleep(500000);

	if (has_driver(dev, "virtio_probe_test"))
		vlog("VTTEST probe_rebind PASS\n");
	else
		vlog("VTTEST probe_rebind FAIL: rebind did not bind\n");

	return 0;
}
---
 drivers/virtio/virtio.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
index c8be1a3f479d..bf3ae7210456 100644
--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -362,6 +362,12 @@ static int virtio_dev_probe(struct device *_d)
 	return 0;
 
 err:
+	/*
+	 * Reset the device so a failed probe does not leave enabled queues
+	 * behind (virtio-pci queue_enable can only be cleared by reset), which
+	 * would otherwise make a later rebind fail in setup_vq().
+	 */
+	virtio_reset_device(dev);
 	virtio_add_status(dev, VIRTIO_CONFIG_S_FAILED);
 	return err;
 

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-virtio-reset-20cdadf66a6f

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>

