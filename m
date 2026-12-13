Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123792;
	b=qGHTnHnD6i8Qyt0B76IY2eYLviXt3bifj18hapYVSpZqd9TVwESBNIAIuy+VakZreLlm
	 8004KWj/qZvLCY+F2hbZh+3DZUKZXdN8muqbccq0wQEvAdSUPyCMA8Bu/OK6mFVmcKxKG
	 rDwsUehYr76EQlVNN3kGEb/hxXpvRPSNkr6lv/W/CvXfh4rvZeqL+ClpIWP5gJRzljyMV
	 X0oCrgToMn0zJRvh1ki1CfNyq97PM3fcJlOgA9wFPzAjxtiqkclexRl7AVUGghsKQTcpy
	 pUT1WGXOVGodzZJx3PQsbx7kGujzQt3Qv9JQuNM3C8Ab9gfX6eII3tIY6yf1LMm6rTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=07lOWLTbHgMNamA0eJ/A7pjgAP7ePLc7gYht0kGtu2o=;
	b=OkluugRS1xvfay9nK3XD1Lmbo6sBh7OiWH+yR5OEEUbl+6cCNfJuN7mFPHKTHXwL+Lwn
	 aocWAqt4RJL4SC/tJ2UEs/VT3nAnSyChntr0IJskAExz+fzp9FPXkWErzW9BaJOOz+4N8
	 5wo4Gn1nlRVwidlUJIV+biIXTlCQ4UqQjm3XKP2rExW/69TAnKUC30bGXmjYm2NtzlPHD
	 6xSgzbPDGXuEPK3UTXr7tBBa8xb2blmxNpmzsHoAiKCTzJt4SMP/UP06ljaiSKGxZdn65
	 fhoGicj2YqPrPrEzM4bmlp4O/v0sfN5eU0U6h0nktQW2/YhKNzoLSL6uVE0NyG8yfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=IsxPAV0r;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB21606A335
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB21606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=IsxPAV0r
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f47a86637fso10618245ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123791; x=1797728591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07lOWLTbHgMNamA0eJ/A7pjgAP7ePLc7gYht0kGtu2o=;
        b=IsxPAV0r52GR5U6hVSQsapeavGioeME+JjCjZhUiJfv9jfKAsRw5zx9xg+l5DUU4aO
         uprN1L41n19D8+Hcj7zdtbc6G6WjhWUJNHFVOrrn2Pa+G5Ck4N4xzoIcpKQ1uJ4lW50t
         WLEfosQEmxUdgmbJGLXj+UP5RpFV1EM4O66UxN+sSA515vY+bJrlUyD9b0cG4DFXzDDR
         nKBaxklcYkx4SVh1d7ClVbteiBPbUlMPg2hlg6cFsA1F2tmWWmday+H9wqyCLoOEYp/V
         XJW6d//OlrLZo+DPQM62l0GtV4DJBvcIZdpHP2rnSmR+d7hs78izpZBIZrmxIdUmwUSw
         nCFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123791; x=1797728591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=07lOWLTbHgMNamA0eJ/A7pjgAP7ePLc7gYht0kGtu2o=;
        b=nlDNGyMRKghciiY5EBFEnEJT45LDgg1U5I7778PqnczotSVKMTJANIoFKKANDMkhuc
         AxupFpHK3wd36+VsLx/Ms0lu6PcC8QZnYcuCUJ0nux9tR3DaG/gyXEqAvfe4FZZC10gG
         z7RWVU7uQAzvsrm+lNZUNMi/n33rxnNpIbRSbs/yKD66SQeMl/gq8BLkT+yEG1e0L4Xa
         e37gTqwzmYiWmtRdsCtjEI5YCRHYqENNZTtI2b69qdz4BEz5px992KB/CMVBfd2WGwZF
         LrL83SZdLuZ5iMSYDJjNty0Ykvod4BC8yqfLmj8q6pLg60iCklBs1Mj3ODcue/iqMYrx
         b7xQ==
X-Forwarded-Encrypted: i=1; AL+hErERzsh7QZo5FjhonfaL+WHhLGujSJQpvLP1MPbDpP/u4pD+UZiVh5UoZ2q3u4xOTYkBDXvleoJK6V5WXPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYYGy3Z89fRORac7bCihUG76tmoGxOv25qrmfzHJJvwGPh3PK+
	EdJv0ksCYyhPuL6R+d4Erb4xy3E9ilWqzB2p7RT4qGo9HAs8tCSGTXXcq2XEFr0nNFk=
X-Gm-Gg: AZFdTZffBLAL4tYELeflFxdpy/U87+pUquz71JhEF/qf19tvJEqtjUPix1cdhgxhT8W
	qnaj5ulpmF2njo92808SOYBiW22SDYCaT4EQA/ebQOZ/zcNsHzwE+BvJo/9eeyhnxyYzorFuXxt
	tx3Xdd9tueiB1UG+NoyVJYtbppgPrDum5cSzepHxoMcLu/LoeGTftPdAa28qCLteXYhrrHHlroH
	0X0w2NjM8c2rCfHdydbT81FAYHxjljrcKF178I3C/KLhT1jQmx9zxC+L+jzaKFkJcVUjUR2fLj6
	GnavGvheIq0lsPVDmvoYATO4+GZtWuOstr2eCXv9nWaps4Y5qveXcZpK0qgdWuWJCOYoAUGINnB
	fOw7WnIFOCz6Ml+D6+5paWCTEa8irVRLN0L7p+ix8VdSW9U5gEqeg2PYsqE8Smz8iIsUxO1YZol
	FjaUJUIJdyZQ9e2rVgGrBZJrkffihQtOOX4uNz7rFkuUkcp80gYFYQ2MWozhiBZawT8uR9NBvF1
	mPYXWidGrdui4sFdTdiIE9GX+so5mSbIS7pAJ59tgJpbflxQkgmLUptDgouRuc/GKDqR2+044q/
	0qpk8sUWVcGvAwF8QpfAboVv+GoTAjkhpJnKPIB2DO8xqVkKoTNnVFDIrSW/RdVR4xoGM1VJEfo
	afLemiFqHdGC+g9I=
X-Received: by 2002:a17:902:f60b:b0:2f0:25ea:8fb9 with SMTP id d9443c01a7336-2f49f5797fcmr22760045ad.13.1797123791425;
        Sat, 12 Dec 2026 17:03:11 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:10 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH v2 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
Date: Sun, 13 Dec 2026 01:03:04 +0000
Message-ID: <4bc57c386d2d71ad98d7d5531a0df58c8eca8701.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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

kcs_bmc_ipmi_remove_device() calls misc_deregister() and immediately
frees priv and its buffers via devm_kfree(), even if userspace still
holds an open file descriptor. misc_deregister() does not wait for open
files, so subsequent read(), write(), poll(), ioctl(), or release()
calls use freed priv memory and a dangling kcs_bmc_device pointer.
kcs_bmc_ipmi_release() also calls kcs_bmc_ipmi_force_abort() without
priv->lock, racing with IRQ handling.

Move priv, its buffers, and miscdev.name off devres onto a struct kref
acquired in open() (serialized against misc_deregister() by misc_mtx)
and released in release(), add_device() error paths, and
remove_device(). Serialize open(), release(), and remove_device()
hardware teardown with a dedicated dev_mutex, and gate IRQ event
processing on priv->active under priv->lock so release() aborts under
priv->lock and remove_device() clears priv->active and priv->client.dev
under priv->lock before kcs_bmc_disable_device() releases exclusive
kcs_bmc->client ownership to peer clients such as kcs_bmc_serio. Mask
the device's IBF and OBE events under priv->lock before clearing
priv->active, so a level-triggered IBF interrupt cannot fire unserviced
between dropping priv->lock and kcs_bmc_disable_device(). On removal,
wake blocked readers and pollers, return -ENODEV from read(), write(),
and ioctl(), and report EPOLLHUP | EPOLLERR from poll().

Fixes: d4e7ac68f771 ("ipmi: kcs_bmc: Strip private client data from struct kcs_bmc")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 180 ++++++++++++++++++++++----
 1 file changed, 153 insertions(+), 27 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
index b303d5929..2e1d3e574 100644
--- a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
+++ b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
@@ -8,6 +8,7 @@
 #include <linux/errno.h>
 #include <linux/io.h>
 #include <linux/ipmi_bmc.h>
+#include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
@@ -68,10 +69,12 @@ enum kcs_ipmi_errors {
 
 struct kcs_bmc_ipmi {
 	struct list_head entry;
+	struct kref refcount;
 
 	struct kcs_bmc_client client;
 
 	spinlock_t lock;
+	bool active;
 
 	enum kcs_ipmi_phases phase;
 	enum kcs_ipmi_errors error;
@@ -86,6 +89,11 @@ struct kcs_bmc_ipmi {
 	u8  *data_out;
 
 	struct mutex mutex;
+	/*
+	 * Serializes open/release/remove ownership changes; unlike @mutex,
+	 * never held across user copies.
+	 */
+	struct mutex dev_mutex;
 	u8 *kbuffer;
 
 	struct miscdevice miscdev;
@@ -268,6 +276,10 @@ static irqreturn_t kcs_bmc_ipmi_event(struct kcs_bmc_client *client)
 		return IRQ_NONE;
 
 	spin_lock(&priv->lock);
+	if (!priv->active) {
+		spin_unlock(&priv->lock);
+		return IRQ_NONE;
+	}
 
 	status = kcs_bmc_read_status(client->dev);
 	if (status & KCS_STATUS_IBF) {
@@ -290,16 +302,69 @@ static const struct kcs_bmc_client_ops kcs_bmc_ipmi_client_ops = {
 	.event = kcs_bmc_ipmi_event,
 };
 
+static void kcs_bmc_ipmi_free(struct kref *ref)
+{
+	struct kcs_bmc_ipmi *priv = container_of(ref, struct kcs_bmc_ipmi, refcount);
+
+	mutex_destroy(&priv->dev_mutex);
+	mutex_destroy(&priv->mutex);
+	kfree(priv->miscdev.name);
+	kfree(priv->kbuffer);
+	kfree(priv->data_out);
+	kfree(priv->data_in);
+	kfree(priv);
+}
+
 static inline struct kcs_bmc_ipmi *to_kcs_bmc(struct file *filp)
 {
 	return container_of(filp->private_data, struct kcs_bmc_ipmi, miscdev);
 }
 
+/*
+ * Stop servicing events for a device this client currently owns. Mask the
+ * device's events before clearing priv->active: once it is clear,
+ * kcs_bmc_ipmi_event() no longer reads IDR, so a level-triggered IBF
+ * interrupt left enabled until kcs_bmc_disable_device() would fire
+ * unserviced. The caller holds priv->lock.
+ */
+static void kcs_bmc_ipmi_deactivate(struct kcs_bmc_ipmi *priv)
+{
+	kcs_bmc_update_event_mask(priv->client.dev,
+				  KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE, 0);
+	priv->active = false;
+}
+
 static int kcs_bmc_ipmi_open(struct inode *inode, struct file *filp)
 {
 	struct kcs_bmc_ipmi *priv = to_kcs_bmc(filp);
+	int rc;
 
-	return kcs_bmc_enable_device(priv->client.dev, &priv->client);
+	/*
+	 * misc_open() holds misc_mtx across ->open(), which serializes against
+	 * misc_deregister() in kcs_bmc_ipmi_remove_device(). The base reference
+	 * is therefore still held and priv->client.dev is still set here.
+	 */
+	mutex_lock(&priv->dev_mutex);
+	if (priv->active) {
+		mutex_unlock(&priv->dev_mutex);
+		return -EBUSY;
+	}
+
+	spin_lock_irq(&priv->lock);
+	priv->active = true;
+	spin_unlock_irq(&priv->lock);
+
+	rc = kcs_bmc_enable_device(priv->client.dev, &priv->client);
+	if (rc) {
+		spin_lock_irq(&priv->lock);
+		priv->active = false;
+		spin_unlock_irq(&priv->lock);
+	} else {
+		kref_get(&priv->refcount);
+	}
+	mutex_unlock(&priv->dev_mutex);
+
+	return rc;
 }
 
 static __poll_t kcs_bmc_ipmi_poll(struct file *filp, poll_table *wait)
@@ -310,13 +375,26 @@ static __poll_t kcs_bmc_ipmi_poll(struct file *filp, poll_table *wait)
 	poll_wait(filp, &priv->queue, wait);
 
 	spin_lock_irq(&priv->lock);
-	if (priv->data_in_avail)
+	if (!priv->client.dev)
+		mask |= EPOLLHUP | EPOLLERR;
+	else if (priv->data_in_avail)
 		mask |= EPOLLIN;
 	spin_unlock_irq(&priv->lock);
 
 	return mask;
 }
 
+static bool kcs_bmc_ipmi_read_ready(struct kcs_bmc_ipmi *priv)
+{
+	bool ready;
+
+	spin_lock_irq(&priv->lock);
+	ready = priv->data_in_avail || !priv->client.dev;
+	spin_unlock_irq(&priv->lock);
+
+	return ready;
+}
+
 static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 			    size_t count, loff_t *ppos)
 {
@@ -325,13 +403,21 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	size_t data_len;
 	ssize_t ret;
 
-	if (!(filp->f_flags & O_NONBLOCK))
-		wait_event_interruptible(priv->queue,
-					 priv->data_in_avail);
+	if (!(filp->f_flags & O_NONBLOCK)) {
+		ret = wait_event_interruptible(priv->queue,
+					       kcs_bmc_ipmi_read_ready(priv));
+		if (ret)
+			return ret;
+	}
 
 	mutex_lock(&priv->mutex);
 
 	spin_lock_irq(&priv->lock);
+	if (!priv->client.dev) {
+		spin_unlock_irq(&priv->lock);
+		ret = -ENODEV;
+		goto out_unlock;
+	}
 	data_avail = priv->data_in_avail;
 	if (data_avail) {
 		data_len = priv->data_in_idx;
@@ -345,14 +431,22 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	}
 
 	if (count < data_len) {
-		pr_err("channel=%u with too large data : %zu\n",
-			priv->client.dev->channel, data_len);
+		u32 channel = 0;
 
 		spin_lock_irq(&priv->lock);
-		kcs_bmc_ipmi_force_abort(priv);
+		if (priv->client.dev) {
+			channel = priv->client.dev->channel;
+			kcs_bmc_ipmi_force_abort(priv);
+			ret = -EOVERFLOW;
+		} else {
+			ret = -ENODEV;
+		}
 		spin_unlock_irq(&priv->lock);
 
-		ret = -EOVERFLOW;
+		if (ret == -EOVERFLOW)
+			pr_err_ratelimited("channel=%u with too large data : %zu\n",
+					   channel, data_len);
+
 		goto out_unlock;
 	}
 
@@ -364,7 +458,9 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	ret = data_len;
 
 	spin_lock_irq(&priv->lock);
-	if (priv->phase == KCS_PHASE_WRITE_DONE) {
+	if (!priv->client.dev) {
+		ret = -ENODEV;
+	} else if (priv->phase == KCS_PHASE_WRITE_DONE) {
 		priv->phase = KCS_PHASE_WAIT_READ;
 		priv->data_in_avail = false;
 		priv->data_in_idx = 0;
@@ -397,7 +493,9 @@ static ssize_t kcs_bmc_ipmi_write(struct file *filp, const char __user *buf,
 	}
 
 	spin_lock_irq(&priv->lock);
-	if (priv->phase == KCS_PHASE_WAIT_READ) {
+	if (!priv->client.dev) {
+		ret = -ENODEV;
+	} else if (priv->phase == KCS_PHASE_WAIT_READ) {
 		priv->phase = KCS_PHASE_READ;
 		priv->data_out_idx = 1;
 		priv->data_out_len = count;
@@ -422,6 +520,10 @@ static long kcs_bmc_ipmi_ioctl(struct file *filp, unsigned int cmd,
 	long ret = 0;
 
 	spin_lock_irq(&priv->lock);
+	if (!priv->client.dev) {
+		spin_unlock_irq(&priv->lock);
+		return -ENODEV;
+	}
 
 	switch (cmd) {
 	case IPMI_BMC_IOCTL_SET_SMS_ATN:
@@ -450,8 +552,17 @@ static int kcs_bmc_ipmi_release(struct inode *inode, struct file *filp)
 {
 	struct kcs_bmc_ipmi *priv = to_kcs_bmc(filp);
 
-	kcs_bmc_ipmi_force_abort(priv);
-	kcs_bmc_disable_device(priv->client.dev, &priv->client);
+	mutex_lock(&priv->dev_mutex);
+	if (priv->client.dev) {
+		spin_lock_irq(&priv->lock);
+		kcs_bmc_ipmi_deactivate(priv);
+		kcs_bmc_ipmi_force_abort(priv);
+		spin_unlock_irq(&priv->lock);
+		kcs_bmc_disable_device(priv->client.dev, &priv->client);
+	}
+	mutex_unlock(&priv->dev_mutex);
+
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
 
 	return 0;
 }
@@ -474,33 +585,37 @@ static int kcs_bmc_ipmi_add_device(struct kcs_bmc_device *kcs_bmc)
 	struct kcs_bmc_ipmi *priv;
 	int rc;
 
-	priv = devm_kzalloc_obj(kcs_bmc->dev, *priv);
+	priv = kzalloc_obj(*priv);
 	if (!priv)
 		return -ENOMEM;
 
+	kref_init(&priv->refcount);
 	spin_lock_init(&priv->lock);
 	mutex_init(&priv->mutex);
+	mutex_init(&priv->dev_mutex);
 
 	init_waitqueue_head(&priv->queue);
 
 	priv->client.dev = kcs_bmc;
 	priv->client.ops = &kcs_bmc_ipmi_client_ops;
-	priv->data_in = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
-	priv->data_out = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
-	priv->kbuffer = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->data_in = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->data_out = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->kbuffer = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
 
 	priv->miscdev.minor = MISC_DYNAMIC_MINOR;
-	priv->miscdev.name = devm_kasprintf(kcs_bmc->dev, GFP_KERNEL, "%s%u", DEVICE_NAME,
-					   kcs_bmc->channel);
-	if (!priv->data_in || !priv->data_out || !priv->kbuffer || !priv->miscdev.name)
-		return -EINVAL;
+	priv->miscdev.name = kasprintf(GFP_KERNEL, "%s%u", DEVICE_NAME,
+				       kcs_bmc->channel);
+	if (!priv->data_in || !priv->data_out || !priv->kbuffer || !priv->miscdev.name) {
+		rc = -ENOMEM;
+		goto err_put;
+	}
 
 	priv->miscdev.fops = &kcs_bmc_ipmi_fops;
 
 	rc = misc_register(&priv->miscdev);
 	if (rc) {
 		dev_err(kcs_bmc->dev, "Unable to register device: %d\n", rc);
-		return rc;
+		goto err_put;
 	}
 
 	spin_lock_irq(&kcs_bmc_ipmi_instances_lock);
@@ -510,6 +625,10 @@ static int kcs_bmc_ipmi_add_device(struct kcs_bmc_device *kcs_bmc)
 	dev_info(kcs_bmc->dev, "Initialised IPMI client for channel %d", kcs_bmc->channel);
 
 	return 0;
+
+err_put:
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
+	return rc;
 }
 
 static int kcs_bmc_ipmi_remove_device(struct kcs_bmc_device *kcs_bmc)
@@ -530,11 +649,18 @@ static int kcs_bmc_ipmi_remove_device(struct kcs_bmc_device *kcs_bmc)
 		return -ENODEV;
 
 	misc_deregister(&priv->miscdev);
-	kcs_bmc_disable_device(priv->client.dev, &priv->client);
-	devm_kfree(kcs_bmc->dev, priv->kbuffer);
-	devm_kfree(kcs_bmc->dev, priv->data_out);
-	devm_kfree(kcs_bmc->dev, priv->data_in);
-	devm_kfree(kcs_bmc->dev, priv);
+
+	mutex_lock(&priv->dev_mutex);
+	spin_lock_irq(&priv->lock);
+	if (priv->active)
+		kcs_bmc_ipmi_deactivate(priv);
+	priv->client.dev = NULL;
+	spin_unlock_irq(&priv->lock);
+	kcs_bmc_disable_device(kcs_bmc, &priv->client);
+	mutex_unlock(&priv->dev_mutex);
+
+	wake_up_all(&priv->queue);
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

