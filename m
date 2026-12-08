Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758598;
	b=aaR0svfhqG6HByBU3sxyO763YsEExQMDcamjFPtHDWWf26zXYmni9KDdfZAD8ruKVO22
	 ItUskGRvVZA0kRTtdran51EgT9BY22dAXsN+oyzGU5EOjbZocNq7J/J7EoYYlTYrOQTgN
	 NH6KpW92Vu0syyDbMlVHMs+kYr5xirfBOtuLQIngFEIdvQC4edrukLXfRHTCme1zn7X25
	 YOueh2orsqFw91xF3/ThMcZigv7NP9wg0CQg9pBLOa4DBYOLrSk+aKWqXHgL7WyhcPeuT
	 PhBXX4eJOHojG4uDswYkBJAZGEf1GMc2Q3cvoJBFrIoPCqxDIlZhHbFWXK8OjsboXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HIJh8kGjg2wNufP02wCDVpPUbfn7suzU5k3/qrtDJkE=;
	b=dwYt1tOo38dtMMYhTwMEvRARaCa5NrmxPMo/UNLPYPAHT9Sq/B+ugvODLoHQR7qpaxGI
	 bebDglHS4H6+qkVqYnON0h0ROudY5Y0/WBtg9has9m2gs5KRuR4PvnwAJF+BJ6t/foM0j
	 AMzqBu49/9czytRnViXEUMfZnV81TVkLmT4gj9n91DdIzqtRWONv3uUK7L/YRgTIjPoh0
	 nKCibgspMhnm8g/WoHrvOIK76EEGVBOSbR2CQsjG7T6M75Mi0FrgsblT8KUgBwE3yhyQY
	 5+dMSoxOh7nKsrMvDctXShu662xptksIFEKMc4l9bUJqtDQjs6AmXunzAuNsFC8+C4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0G1Ukyr;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D8A606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D8A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0G1Ukyr
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso254655eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758596; x=1797363396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIJh8kGjg2wNufP02wCDVpPUbfn7suzU5k3/qrtDJkE=;
        b=e0G1Ukyr1+biqVR7Xbn6GXLRf+ubxOTXXlItVA2yI01+JUJHejSuksMSsuvWXmq3vc
         fx1g+FNJ1uxlNR6FQda6WZ+EMVxNuk/xhXFwTOyFNFNh0nKwX4qOIuqsL5mOEodwyayW
         4vzVdN8aWxIGy3dj0n2xOtAIgaiKIZmvVXfAamyivdFwKZk3bgNtQWg5lGCPnc0qN5Qi
         r8LevvD6BuWRsrVd1JhGZ7gkd2aaBWJNl7b4bP8E76RtygkklqXi3NI+qVoLhrdK+TiT
         yw+0X0fQ0ri3k8vfN/HTadoDuWYTbyHvpnkt/InvOVHvISXNXa2EG1Fp+44Imfmhu6lK
         hOKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758596; x=1797363396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIJh8kGjg2wNufP02wCDVpPUbfn7suzU5k3/qrtDJkE=;
        b=GAhAQYrt43i/2b/wWTtaYvrKSocWwx5pWb/x5uA9yO29T4NSc2iUULPYJYbFqFEYzU
         NtE59W7qf3cxG5MmsfJkgKFFq1QMleD6o0+9JKL8Rv3kJLBJFUymoZSAS7UJJ3AUxJRN
         RwrtSg2pbkswTBmtSNFKcvyz3nxE0eT0aG4yTvLaxmd0aqQBTi0P5voHULp9fHU/uiuU
         ufmdP2RCKIYJoGLuUuLEI4U6pTATpbb6jUYE8hUUxe432cJuVs0HC/IwPKKKdXV/YiRs
         JVPRSahsa7+cgDfVTLIkbp2kklIbt9jKC8HweyWSnf9J/lf5Fw3ClK+d/8kaHnZFucs6
         iBQw==
X-Forwarded-Encrypted: i=1; AL+hErHGc2r+su7HOAtNZX7O+GsTeQGcxNEhmUXAA3Sam51iYdDrs/2mRhSVGII5z3nGZ3ghMQ5M+RLmZD1C62U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fvgmW0Ukyy9J+2hrt3Kald97p6KuZAs4z1lG3Kv9HUcCsqEOr
	HFSA2eVCw8Jv0mj09GR1AA/GH1d4A6iVGV82/RzupxCjyLDCyP8xRf++
X-Gm-Gg: AZFdTZep8SJ50SxgpEXiXrJANYlGHYzIngyqgJfY12Z2vUJQfrdIiax6B3zp/ezCkQL
	tvFclc6lBEyC0BRZhYv9chkuu+wfdYi6WXoi+ZpJwEepTaXLPikzumjVHINYknljv9loYZW4cvN
	6A9yhWXdMN6iz6/tlyNyj6IEI/gWPHxoWOW4WBtGgxk+spy1RW3dvqyYOzj4GeSR/IAHOIdowQg
	w1Vfe/jzJTvdYvxb65r/b4TkLyivRffiAiY1WTq/oNFrkzymP7wE6aljtkBXOU9A8wjBVl08vXq
	sLFOx/29ImsSQa6sNQ6JHLhXRUYK5HBoU1wfW31ddoqejItAfp/l3+z4tfSKSNgNV4HaTqJKeFg
	n8U1vWPMVem6CREvXE6b2KLIOgxl1Tyhdsvm3vsnFA+0/MlFODPtlNUMjMUtpDmbzU17BED9xrL
	qsYaYqvKLBgAY/wH5zS5BAwaG77jqh8yHbYzUoFf9wr1k4k0JxTgoFEoleNAfWuAG4wc9jNqEGW
	JatS5UCXwD2BfRiqc0/2nKFfRGRfBt2biyhK1eWQ8fsbEkBXbQtnU9ANm7rgT2P69f2fpBX/SPl
	BOrYEQ5cKvadl4hMc1Q9QIzDy2u+KxDiKW621WUe
X-Received: by 2002:a05:701a:cccd:10b0:1b5:39fb:c684 with SMTP id a92af1059eb24-1b5fe88c78fmr128278c88.37.1796758596143;
        Tue, 08 Dec 2026 11:36:36 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm493953c88.14.2026.12.08.11.36.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:36:35 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v4 2/2] USB: sisusbvga: fail probe on early init error and drop open retry
Date: Wed,  9 Dec 2026 01:05:49 +0530
Message-ID: <20261208193549.463204-3-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208193549.463204-1-ayush37735@gmail.com>
References: <20261208165550.446651-1-ayush37735@gmail.com>
 <20261208193549.463204-1-ayush37735@gmail.com>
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

The USB core holds minor_rwsem while invoking a USB character device's
open callback. Avoid retrying graphics-device initialization from
sisusb_open(), reject unsupported USB speeds, and complete early
graphics-device initialization in sisusb_probe() before registering the
character device. Kill any in-flight URBs on initialization failure
before freeing resources.

Fixes: d4ead16f50f9 ("USB: prevent char device open/deregister race")
Reported-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3bc656a9271e7c8a5c6b
Tested-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
---
 drivers/usb/misc/sisusbvga/sisusbvga.c | 91 ++++++++++++--------------
 1 file changed, 43 insertions(+), 48 deletions(-)

diff --git a/drivers/usb/misc/sisusbvga/sisusbvga.c b/drivers/usb/misc/sisusbvga/sisusbvga.c
index 9e9443b52c27..1e4d7c9f21be 100644
--- a/drivers/usb/misc/sisusbvga/sisusbvga.c
+++ b/drivers/usb/misc/sisusbvga/sisusbvga.c
@@ -2271,20 +2271,10 @@ static int sisusb_open(struct inode *inode, struct file *file)
 	}
 
 	if (!sisusb->devinit) {
-		if (sisusb->sisusb_dev->speed == USB_SPEED_HIGH ||
-				sisusb->sisusb_dev->speed >= USB_SPEED_SUPER) {
-			if (sisusb_init_gfxdevice(sisusb, 0)) {
-				mutex_unlock(&sisusb->lock);
-				dev_err(&sisusb->sisusb_dev->dev,
-						"Failed to initialize device\n");
-				return -EIO;
-			}
-		} else {
-			mutex_unlock(&sisusb->lock);
-			dev_err(&sisusb->sisusb_dev->dev,
-					"Device not attached to USB 2.0 hub\n");
-			return -EIO;
-		}
+		mutex_unlock(&sisusb->lock);
+		dev_err(&sisusb->sisusb_dev->dev,
+			"Device not initialized\n");
+		return -EIO;
 	}
 
 	/* Increment usage count for our sisusb */
@@ -2841,6 +2831,11 @@ static int sisusb_probe(struct usb_interface *intf,
 		return -EINVAL;
 	}
 
+	if (dev->speed != USB_SPEED_HIGH && dev->speed < USB_SPEED_SUPER) {
+		dev_err(&intf->dev, "Not attached to USB 2.0 hub\n");
+		return -ENODEV;
+	}
+
 	dev_info(&dev->dev, "USB2VGA dongle found at address %d\n",
 			dev->devnum);
 
@@ -2860,24 +2855,12 @@ static int sisusb_probe(struct usb_interface *intf,
 	sisusb->ioportbase = SISUSB_PCI_IOPORTBASE;
 	/* Everything else is zero */
 
-	/* Register device */
-	retval = usb_register_dev(intf, &usb_sisusb_class);
-	if (retval) {
-		dev_err(&sisusb->sisusb_dev->dev,
-				"Failed to get a minor for device %d\n",
-				dev->devnum);
-		retval = -ENODEV;
-		goto error_1;
-	}
-
-	sisusb->minor = intf->minor;
-
 	/* Allocate buffers */
 	sisusb->ibufsize = SISUSB_IBUF_SIZE;
 	sisusb->ibuf = kmalloc(SISUSB_IBUF_SIZE, GFP_KERNEL);
 	if (!sisusb->ibuf) {
 		retval = -ENOMEM;
-		goto error_2;
+		goto error_1;
 	}
 
 	sisusb->numobufs = 0;
@@ -2887,7 +2870,7 @@ static int sisusb_probe(struct usb_interface *intf,
 		if (!sisusb->obuf[i]) {
 			if (i == 0) {
 				retval = -ENOMEM;
-				goto error_3;
+				goto error_2;
 			}
 			break;
 		}
@@ -2898,7 +2881,7 @@ static int sisusb_probe(struct usb_interface *intf,
 	sisusb->sisurbin = usb_alloc_urb(0, GFP_KERNEL);
 	if (!sisusb->sisurbin) {
 		retval = -ENOMEM;
-		goto error_3;
+		goto error_2;
 	}
 	sisusb->completein = 1;
 
@@ -2906,7 +2889,7 @@ static int sisusb_probe(struct usb_interface *intf,
 		sisusb->sisurbout[i] = usb_alloc_urb(0, GFP_KERNEL);
 		if (!sisusb->sisurbout[i]) {
 			retval = -ENOMEM;
-			goto error_4;
+			goto error_3;
 		}
 		sisusb->urbout_context[i].sisusb = (void *)sisusb;
 		sisusb->urbout_context[i].urbindex = i;
@@ -2917,27 +2900,41 @@ static int sisusb_probe(struct usb_interface *intf,
 			sisusb->numobufs);
 
 	/* Do remaining init stuff */
-
 	init_waitqueue_head(&sisusb->wait_q);
 
-	usb_set_intfdata(intf, sisusb);
-
-	usb_get_dev(sisusb->sisusb_dev);
-
 	sisusb->present = 1;
 
-	if (dev->speed == USB_SPEED_HIGH || dev->speed >= USB_SPEED_SUPER) {
-		int initscreen = 1;
-		if (sisusb_init_gfxdevice(sisusb, initscreen))
-			dev_err(&sisusb->sisusb_dev->dev,
-					"Failed to early initialize device\n");
-
-	} else
-		dev_info(&sisusb->sisusb_dev->dev,
-				"Not attached to USB 2.0 hub, deferring init\n");
+	if (sisusb_init_gfxdevice(sisusb, 1)) {
+		dev_err(&sisusb->sisusb_dev->dev,
+			"Failed to early initialize device\n");
+		sisusb->present = 0;
+		usb_kill_urb(sisusb->sisurbin);
+		for (i = 0; i < sisusb->numobufs; i++)
+			usb_kill_urb(sisusb->sisurbout[i]);
+		retval = -EIO;
+		goto error_3;
+	}
 
+	usb_set_intfdata(intf, sisusb);
+	usb_get_dev(sisusb->sisusb_dev);
 	sisusb->ready = 1;
 
+	/* Register device */
+	retval = usb_register_dev(intf, &usb_sisusb_class);
+	if (retval) {
+		dev_err(&sisusb->sisusb_dev->dev,
+			"Failed to get a minor for device %d\n",
+			dev->devnum);
+		sisusb->present = 0;
+		sisusb->ready = 0;
+		usb_set_intfdata(intf, NULL);
+		usb_put_dev(sisusb->sisusb_dev);
+		retval = -ENODEV;
+		goto error_3;
+	}
+
+	sisusb->minor = intf->minor;
+
 #ifdef SISUSBENDIANTEST
 	dev_dbg(&sisusb->sisusb_dev->dev, "*** RWTEST ***\n");
 	sisusb_testreadwrite(sisusb);
@@ -2946,12 +2943,10 @@ static int sisusb_probe(struct usb_interface *intf,
 
 	return 0;
 
-error_4:
-	sisusb_free_urbs(sisusb);
 error_3:
-	sisusb_free_buffers(sisusb);
+	sisusb_free_urbs(sisusb);
 error_2:
-	usb_deregister_dev(intf, &usb_sisusb_class);
+	sisusb_free_buffers(sisusb);
 error_1:
 	kfree(sisusb);
 	return retval;
-- 
2.53.0

