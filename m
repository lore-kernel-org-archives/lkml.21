Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899067;
	b=LDFPur23rlLUB+24k8k4WO65pKYP5d8Q2VdliZOpeH0oGAjr/OM99fCHCwA+liO0wDgs
	 wfXP9ix/nIrBUGC77p64H5Cz+JMKlpMd3UZ9pDQk0qHBmouVMX5j/SbjU7tMPBsMymJF4
	 ipLOL8Top7720satO4GEeVoO0eKV2zlYbyYfDA0SBpmYy3Suj7C5L9XXBT7tenL++rdoi
	 Fu4xDhpC0uAsa+iGFcRga05ZRfBDeRKznupPRtOCmYIxibbbVaQSwHwgN92QaOeG5Xiir
	 r3FUwDf4LnV0cngPySSUfh3qKH4wyw/ai2XKu5iH5v2WGKYluB9v0PuBO7DbPciaFYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
	b=JMaKICaHOkMih9RzYiHV5+X37nyMjffLk7ayrhdCB/ri1gaQnhmiojEoHu8l4v4eag/c
	 qUVkdVCg5bZj59nuB4kj2UROb0skN799VyZcCFDZEALt5BXz4J2oqARM6Ze3i6UC3sQo1
	 Bp7SUy0rev0l2yBKbuZLBHBFDNC40K6YjA95ONgx/L9SsLR5MPASSTY41soNn+4d+RcgA
	 7yvS5+HgUdOYwCO+6rJZw+VwAxzxy7WZWgzxkeRkiOnGd2dm3Ti3dXcNAPPNSrwNj/sHQ
	 9PddlVrotqsT1CN41tzN7cTXhyZzJ5yEz5x4QRK0aDukjN/MPyvDJEBcsvyEZ2dPLPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPVYpnBK;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D79606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D79606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPVYpnBK
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8451a619da7so327186a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899063; x=1797503863; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=yPVYpnBK/5kFqBR+nOTrnQVQMLkSLls48t1sQH8Eq9FNIhon4hneudHt/Qy1OUz2K4
         HwcXLlU3qp7mQg7C+CxmxpMtM0b9cJH5562MqwJmvXoosvKUOopso+Emo/2ko8AOPkYT
         Rp9xQ9BBhSqUmm8cbT+q/Qr+PmXfmbkW5Hl+jIMjC0xWQ6MLlbk5ZEPFpRQPDEfyJm6n
         6kC6rUn44BrizShqEcqogvK9UBuQ1RVwk2TjNiTxprDTvmdvJj0ssNtpxhZQoinLFrO/
         eEjDl1o1bUZByZMPMrLBLYgddpimevv5r/r72eBOK7ai8K4o5QDG9RcArl0KFM9Xn93Z
         ScZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899063; x=1797503863;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xansr4tZ8rlEqAgY5GAjFteiMVrDZ0w/XPUKY57mhek=;
        b=YTPikRqla/XlqQ5uIRTp+AHefP41uCstNvEZ7Xprt5qIM/HgvvngEopBmp1/7sY/Pq
         xiICdx6krtO+g+xDZZ9YWE9DROuNBgOCqke0RcliytpqykaBl3K95vIpEg++uJIqR25G
         vzkdkrjJO/LNtm0NUTZ3ESujlthXSw6WKepB9bwbsedccWxf1e5pkSL637XBRhqQceWn
         2QdCIxv4SWitK3rS18lOKazlqeVTxCPK/Ihk7jqMdaKIwnlGWOpJejum/WVvqPbSG2Yw
         qi/5ohTiBzQsyYCpUISg5MnC7tp+apSAkjExbB26HqHNlmfJcSKfYnmx2K23vBBfrnBY
         dbzA==
X-Forwarded-Encrypted: i=1; AL+hErFkHEb/58R7xaU36fhpF2tDZ4OHYs/IuEkbQqec9AphGHcFkOCtFBPEi7ZGs+mMMsgKQ7di7d+BGilra10=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8tbghiIYB8bSqCb28jhqzW+UJPQEVkfQnuX1RueJY1bGgBvi4
	0Y2IjCJd4YGNnGRJScP42kGGo1E3u4WdjNllkoq7HvrH/PhoVvVcs0aS
X-Gm-Gg: AZFdTZdAYgBbMaQJtwfluJkk0XGFiB43Ha8twsNxcGOS6IvOEX52rLU2et+OirbN6oP
	A0VcvV4jszOuIWfLBZnIB2z+NGmbdq1COx1kWQn8qGEaD09mSwMADg8j2oFK+d0x4XEwDxoUjbJ
	mh9KtLcI4Wnl+Dh4hRCQGmOBOGbxzx5KZL5nh/NzLFN0Mq3rIf4XaxBTSm2ruxbzvoY3a060G1a
	9vE0bkBskykxZkk/frmJ1v0D5a5YnLembzNmCR99jKfo0P8/+yQEZcNVfe/sQBr6JU0oigDUnek
	vgwIaJYmRDFx6JCmypARbQz3clE+CmnQ0Y7FacvQDHOV4f73hZaKgCojlfgUV6UoZkAsVKk3Mfb
	EsZoD83E1RalmgN3U54GynHgfeNsY7TJJb/8NXUXTeNsqfXVMxX0v983vE4gefSRP6hnvZtYWCb
	Cfx7s5pChLoiDs7pCoFnSLt99nl+jENB2TLKC4CFfrGcfdBbwMUkZ2R/Vn/kHGmgb0CofA2Vh48
	PtiR7K+MpvrPlF6NhFIZlvX59TO04fT6pbyTUc6qVDIawtvldhtQGoaSJBZrkY+gyQZ3v8CbQqv
	NcN0dRra9+zslj9TCBZdBjMHCNgaCvTv2cUIv56OJDOFo2nTgm51eQVeSrx+B87R/rp4g78eyGX
	UMCxnP/UVNLp6omwLUTJ9VkzVR7jI2W6i+n4YpCvHoUR5IqGAr3Qrzkuc1Kug/uZbdteYX74gdF
	rR3FtFKxo0hGomJfJtfDbniiQ9VxyO60OM5xiVXcxHnEIzVNq6/oXO8p0PwitpbH0rT/LQrqCML
	X6pgs6lfsEqKIuedbtyJjGY
X-Received: by 2002:a05:6830:3149:b0:864:5334:70e7 with SMTP id 46e09a7af769-864533474bcmr762936a34.21.1796899063305;
        Thu, 10 Dec 2026 02:37:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:35 -0700
Subject: [PATCH v5 1/7] nvmem: disconnect published devices before
 registration rollback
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
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-1-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A consumer can acquire an NVMEM device as soon as device_add()
succeeds. If sysfs setup then fails, registration can tear down the
layout while a cell read is still running its post-processing callback.
Normal unregister disconnects the provider and drains I/O first.

Use the unregister path if layout or sysfs setup fails after the device
has been published. Clear the layout pointer if adding the layout
device failed, and send a removal notification only if registration
sent the matching add event.

Draining I/O protects callbacks in progress. It does not pin the layout
device for a consumer that releases a retained cell after unbind.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c           | 21 ++++++++++++---------
 drivers/nvmem/layouts.c        |  1 +
 include/linux/nvmem-provider.h |  3 +++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 1b09f5ee27ca..0ac27a13b43e 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -26,6 +26,7 @@
 #define to_nvmem_device(d) container_of(d, struct nvmem_device, dev)
 
 #define FLAG_COMPAT		BIT(0)
+#define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	const char		*name;
 	int			offset;
@@ -1096,7 +1097,7 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
-		goto err_remove_dev;
+		goto err_unregister;
 
 	/* If the device has WP GPIO, default to read-only */
 	if (nvmem->wp_gpio)
@@ -1105,19 +1106,17 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 #ifdef CONFIG_NVMEM_SYSFS
 	rval = nvmem_populate_sysfs_cells(nvmem);
 	if (rval)
-		goto err_destroy_layout;
+		goto err_unregister;
 #endif
 
+	nvmem->flags |= FLAG_REGISTERED;
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
 
 	return nvmem;
 
-#ifdef CONFIG_NVMEM_SYSFS
-err_destroy_layout:
-	nvmem_destroy_layout(nvmem);
-#endif
-err_remove_dev:
-	device_del(&nvmem->dev);
+err_unregister:
+	nvmem_unregister(nvmem);
+	return ERR_PTR(rval);
 err_remove_compat:
 	nvmem_sysfs_remove_compat(nvmem);
 err_put_device:
@@ -1132,6 +1131,9 @@ EXPORT_SYMBOL_GPL(nvmem_register);
  * nvmem_unregister() - Unregister previously registered nvmem device
  *
  * @nvmem: Pointer to previously registered nvmem device.
+ *
+ * Disconnect the provider and wait for in-flight I/O, including cell
+ * post-processing, to finish before tearing down the layout.
  */
 void nvmem_unregister(struct nvmem_device *nvmem)
 {
@@ -1139,7 +1141,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 		return;
 
 	nvmem_disconnect(nvmem);
-	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
+	if (nvmem->flags & FLAG_REGISTERED)
+		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
diff --git a/drivers/nvmem/layouts.c b/drivers/nvmem/layouts.c
index 409909e3244f..74cb4e59760d 100644
--- a/drivers/nvmem/layouts.c
+++ b/drivers/nvmem/layouts.c
@@ -118,6 +118,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	ret = device_add(dev);
 	if (ret) {
+		nvmem->layout = NULL;
 		put_device(dev);
 		return ret;
 	}
diff --git a/include/linux/nvmem-provider.h b/include/linux/nvmem-provider.h
index 6063fe5b7784..dcf4c52b62c6 100644
--- a/include/linux/nvmem-provider.h
+++ b/include/linux/nvmem-provider.h
@@ -107,6 +107,9 @@ struct nvmem_cell_info {
  *
  * Note: Specifying name and setting id to -1 implies a unique device
  * whose name is provided as-is (kept unaltered).
+ *
+ * Provider callbacks and @priv must remain valid until nvmem_unregister()
+ * returns, or until a failed nvmem_register() returns.
  */
 struct nvmem_config {
 	struct device		*dev;

-- 
2.53.0

