Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100263;
	b=W47Rno0Sdn0pKuGgocJzJ5QNV6KXVUAiY76hBof8Ep3w6gLtHkwZehnSa7uPPETUrMLJ
	 qLYA50dm1o6BuvqkjSPJa3NRPCU9eMBQeh0xBRKKOzBZf+U3ANIIOI42IOZXE7LwwyTFc
	 yxX1iVvuM60yjHIvj1KTTMOaOYap2G+dg1fy2qv8o4Ax4uNXcEk2w6YnuIwTRC8XjGABu
	 KanqPlvTsBMkoQCMYFR57Sfujx6LDqIlmy1Udb9ZVUdDqk1y9sj6Uug+01bUPCLMi/+n3
	 fzD91RSn26Zy/T5scOZ2W/j991Sa5rxdC5z/3YTLRG5sJaRVhA5B+sgaesnU6evh5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100263;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=scIZvp+IhoV9Al6cfhCikGP7Z7t6UoIelpfEhFEXBd8=;
	b=zk7kKAqb+nSIJnzBbT+zyOLMl33OMcUef0pwtnir6U9SSNI6Pt2hL/+zU7nyrzWqLoCY
	 CiyAOljKgCtEjabblJZsuXrqD33DdThhYk2N1GLY0D7gegrF71J0eA+cyi0x1D05ndLp5
	 xvyVsM3gbqWn4/K2KzphaeEwwagBsoO51Axwbi/5uU6aATMKzFgJX13QaSaosWuC9JJWc
	 m4A4sbZ2qtFHu5LWA4BJdV18o4l073ajobWNiAX56T/knxQHruPxXsQP8BJe5uKpiimqB
	 65QddWATHg/Euh92J+lV0EXnZuizBiaG9pz/uVyAoFaZgOtZ4gjo26pQo9OKHDOXf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bOE678ll;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EF0606A31A;
	Thu, 24 Dec 2026 08:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bOE678ll
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=scIZvp+IhoV9Al6cfhCikGP7Z7t6UoIelpfEhFEXBd8=;
	b=bOE678llceMJDwLrvGn+jL6in1gAL8dcXs9urVi27HfVZLTUksB9qXtetNfHrjeLAqHR1uzsI
	htMNtOvApb+hLQkLyB3R5Qg8ZAriDBq/F/seZTEWRzd/BKpCxlO7tdaRJWZCMxKnOWylr196KIJ
	jz0kceQDmmrKNj8drsXeHhw=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jw1rh4tgbzpSvr;
	Thu, 24 Dec 2026 16:15:32 +0800 (CST)
Received: from dggpemr100002.china.huawei.com (unknown [7.185.36.245])
	by mail.maildlp.com (Postfix) with ESMTPS id 99C7840561;
	Thu, 24 Dec 2026 16:17:26 +0800 (CST)
Received: from localhost.localdomain (10.50.85.180) by
 dggpemr100002.china.huawei.com (7.185.36.245) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 24 Dec 2026 16:17:26 +0800
From: Fanhao Meng <mengfanhao3@huawei.com>
To: <richardcochran@gmail.com>
CC: <vdronov@redhat.com>, <davem@davemloft.net>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <liuyongqiang13@huawei.com>,
	<mengfanhao3@huawei.com>
Subject: [PATCH] posix-clock: initialize clk->dev and cdev.owner before publishing
Date: Thu, 24 Dec 2026 16:33:42 +0800
Message-ID: <20261224083342.579711-1-mengfanhao3@huawei.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 dggpemr100002.china.huawei.com (7.185.36.245)

posix_clock_register() calls cdev_device_add() before filling in
clk->cdev.owner and clk->dev.  As soon as the cdev is visible, another
task can open the device through chrdev_open() and enter
posix_clock_open().  That path tests clk->zombie and then calls
get_device(clk->dev), which is still NULL at that point.  get_device(NULL)
is a no-op, but the open succeeds and later posix_clock_release() runs
put_device(clk->dev) after registration has completed, dropping a device
reference that this open never acquired.

When the device is a dynamically removed PTP virtual clock, the bogus
put_device() can release the ptp_clock containing the embedded cdev
inside posix_clock_release(), before __fput() calls cdev_put() on the
same cdev.  This produces the KASAN slab-use-after-free in cdev_put
(or, depending on timing, chrdev_open).

The cdev.owner assignment has the same publish-before-initialize
problem: cdev_get() may observe owner == NULL and skip try_module_get(),
while cdev_put() later sees the owner and calls module_put().

Initialize both fields before cdev_device_add() publishes the clock.

Link: https://syzkaller.appspot.com/bug?id=dd35e38993f9b65c42db9314a5072ea01f21d47f
Fixes: a33121e5487b ("ptp: fix the race between the release of ptp_clock and cdev")
Signed-off-by: Fanhao Meng <mengfanhao3@huawei.com>
---
 kernel/time/posix-clock.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/time/posix-clock.c b/kernel/time/posix-clock.c
index dab37295c8c26..27da013dbb799 100644
--- a/kernel/time/posix-clock.c
+++ b/kernel/time/posix-clock.c
@@ -164,14 +164,15 @@ int posix_clock_register(struct posix_clock *clk, struct device *dev)
 	init_rwsem(&clk->rwsem);
 
 	cdev_init(&clk->cdev, &posix_clock_file_operations);
+	clk->cdev.owner = clk->ops.owner;
+	clk->dev = dev;
+
 	err = cdev_device_add(&clk->cdev, dev);
 	if (err) {
 		pr_err("%s unable to add device %d:%d\n",
 			dev_name(dev), MAJOR(dev->devt), MINOR(dev->devt));
 		return err;
 	}
-	clk->cdev.owner = clk->ops.owner;
-	clk->dev = dev;
 
 	return 0;
 }
-- 
2.43.0

