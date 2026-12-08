Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754251;
	b=NO+txp7UFaLCO9goMGU61PsXbgLy/1wRd3Kjh8ja/w9sndA17t/3voLupW9xc205TYmW
	 nah+Pa/SZCSbiuij49OE0OLbsM2KAUKtkUQoTQuKcv3x/inQaLwYxYIM8OOnXPeq1pnvY
	 prhzsE0am7DLh/vZA97UvpGi+ZZTBAmSdmKyX9kAHMsLp8Y2M4UcrzC0+Ru7OgewsqUiT
	 y9+iJ55xDv+eTtpgfJBcirEfv9/6WPO9COmqhnhAHCviOSetue6R81ERjZkc1oaEPPExf
	 uG3+wUVYpm38xpaEfQ2I6fbm2vRNv4jZjleP0bUr2G87tbPaoF4zaq9vq4X2eY8iVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dU315mrLVRdRxx+gsX54fjBz4oLo+BEPxCexkx9IyZY=;
	b=KMxVrbOY8w50h2Va1n1FBGbGcy2EIPP5Jj9sN3Vus4ubw2jMTuGftF8OCkyKe7nEm0dg
	 aMJiy8Krh0JI57FZAnHVCnrEDBMH2xcPv04Yd1ZOgs6R03Ik/hg1rCk329mhPEJOGNvlX
	 hjAWDKSGA3+SV7m36ly4bgYA/vrvWzzS0NLv6+xjFFc1nqz+hAQ1R81pNue69soAZyevY
	 0M2+757Va5kxR3vaBJEJJplr9qGodUqRDn+O1DiHH4fZPu7L3oe7ZkhsU7Q/ZbM+rBRdM
	 hAfueiB1LPa1ahjFV6FsTlYI7JAPwqPmCz6ckGTCpd4WBSz8RlzRNoepn/N96BmhB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ivRrSDj1;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF45606A69A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF45606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ivRrSDj1
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso72264b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754250; x=1797359050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU315mrLVRdRxx+gsX54fjBz4oLo+BEPxCexkx9IyZY=;
        b=ivRrSDj1/91ZkWlrV3HBHnq/2j6KmqsZOjzrXnjdon4DOFCpJPJT7iMozXpfgXeBpT
         r4OClu1qctT1EKmtUVDtv0QF1mMO5BjZcVsFcDTPK85SVzTDH8adDtx2sFz92jauGIrk
         tH8yCOg+l6h0Inye7SyRJwe1A7gooWCJxbPIxNpBmOUGKBL+nG5459jQXA71rQ3L/FlL
         KH3i05hovPjfw6mJPQVLrHwMVNj8rgX9eB1x5b11/Y3vOwydN4Nn9H2QNb+4Jk6jv9NK
         clEqplnDuF/dTvKIbTeJo9GCPKCJfutvo9wOzf+jaY6zYsMYHHFu14F7zRXdY08kcDbR
         I+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754250; x=1797359050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dU315mrLVRdRxx+gsX54fjBz4oLo+BEPxCexkx9IyZY=;
        b=nQFkeuAJQ01A44AglY6tISpowd5qXkff5DnkHm4D8rwYneHM1/LmQ9I2IMGkc5Sme4
         bhWdyxdGLOKEvkBFIIi8HfoiX/RDexCBXE7wY+V0vv7B02XXaCh6YYINbNzGek29OFOn
         orevWEUZ+YYnIeU3b8nSUYfoDlQhm/E3E+tw+KgkcuruLhMYg01luvKw/LjB2SxtwDA5
         E9W6S9aonvpU5lEoFDkED/nRrOwOlpyCH7FM+D7u2xCNtwNLmUWQVlYIDWTsjax3ze5h
         CYJzBUxFNpd3u0N9Mafx/jiRjjxmsd5JE1NCsVugsmUe4i5ig2OjP/P/GglmHFKcHoTM
         i08g==
X-Forwarded-Encrypted: i=1; AL+hErGgQhgoSU/KoBuiSnSCKYUaJtu9DhViojcwgtXql/XIK3E95VMH8oqjPy+AsPYgxwZr8PebXby4bBxG6W8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3IjjXpL/y5BTVwmCXR3Ll5mHwCScCw9i9vEUirQ8G8XWmrKuI
	oSJocwvux9G3rVwmGF4n08pkOgyQChb7ivpK8sTc5fJ18CCH1G4w5rXtW2d0yQg0ukU=
X-Gm-Gg: AZFdTZcRLpunVIaOY/7IQ3auiL5TZP3QZrfSFbSo41MrCaMbkEytoexdxWpQ1nb63Fu
	7k9kS/njE88bf3Zq6mtc9+qfOwLwoCXlBM5Iq4Lf+QNvGSh9WvYMmzwWmZEWSKjAwQBMohAQUZo
	nSCC6SF/zs6p0E11nA+Vn3dEyQnIIpGE+f8Vb2wWZ7riCYJhRZGbc0bfybP+T8FFs2Y1jC74pcP
	IDC/jW2zIPtNhCaBk183WyAebEso/ZZWOeJ7mPGl6tpVjjEzvKf4DyjzBUB7PG4rWSZuD7Gf+n9
	47PSx933BsgWiXPGTiGUT8nGtfN624+woGoRxs8wnjBopJJA41g1Qf4zYsWd3Xwg11lpqYD8V8R
	sp7Xs63u8sLpYHjSHd7Aw5C4OGTfL06SXTPubxaDmwR6jCtTpmk5owhrKZfJPESKI+ncjmmfNdv
	tW6+fkriC2fHcuz6QWkVITx967saFVVFJ3n20FDoPzwHQMOZL+aAHIImUngN1M+j/ryqXGgvUc8
	bpYhkLNX9jE0VfIUorGqgGhV1GdIUjLYgtpOaqkObC3JptUFM2Fin9/40nRfvGtlCT1L0EWz7gQ
	RuS2Lph0RA2CA5C3s3BJTfxdXVYe9EoFnFrMO+C5CK3ANx75mOjaWqcS4jaSyg99gO4xn43bC6d
	ibIyU7dMLJiR9AaOMD5m/AsLzQmFn1zouepM=
X-Received: by 2002:a05:6a00:13a2:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8e50088fb1fmr357355b3a.57.1796754249989;
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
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
Subject: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
Date: Tue,  8 Dec 2026 18:24:04 +0000
Message-ID: <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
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
kcs_bmc->client ownership to peer clients such as kcs_bmc_serio. On
removal, wake blocked readers and pollers, return -ENODEV from read(),
write(), and ioctl(), and report EPOLLHUP | EPOLLERR from poll().

Fixes: d4e7ac68f771 ("ipmi: kcs_bmc: Strip private client data from struct kcs_bmc")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
 1 file changed, 130 insertions(+), 27 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
index b303d5929..345c8099a 100644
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
@@ -86,6 +89,8 @@ struct kcs_bmc_ipmi {
 	u8  *data_out;
 
 	struct mutex mutex;
+	/* Serializes open/release/remove hardware detach without sleeping I/O */
+	struct mutex dev_mutex;
 	u8 *kbuffer;
 
 	struct miscdevice miscdev;
@@ -268,6 +273,10 @@ static irqreturn_t kcs_bmc_ipmi_event(struct kcs_bmc_client *client)
 		return IRQ_NONE;
 
 	spin_lock(&priv->lock);
+	if (!priv->active) {
+		spin_unlock(&priv->lock);
+		return IRQ_NONE;
+	}
 
 	status = kcs_bmc_read_status(client->dev);
 	if (status & KCS_STATUS_IBF) {
@@ -290,6 +299,19 @@ static const struct kcs_bmc_client_ops kcs_bmc_ipmi_client_ops = {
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
@@ -298,8 +320,29 @@ static inline struct kcs_bmc_ipmi *to_kcs_bmc(struct file *filp)
 static int kcs_bmc_ipmi_open(struct inode *inode, struct file *filp)
 {
 	struct kcs_bmc_ipmi *priv = to_kcs_bmc(filp);
+	int rc;
+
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
 
-	return kcs_bmc_enable_device(priv->client.dev, &priv->client);
+	return rc;
 }
 
 static __poll_t kcs_bmc_ipmi_poll(struct file *filp, poll_table *wait)
@@ -310,13 +353,26 @@ static __poll_t kcs_bmc_ipmi_poll(struct file *filp, poll_table *wait)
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
@@ -325,13 +381,21 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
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
@@ -345,14 +409,22 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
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
+			pr_err("channel=%u with too large data : %zu\n",
+			       channel, data_len);
+
 		goto out_unlock;
 	}
 
@@ -364,7 +436,9 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	ret = data_len;
 
 	spin_lock_irq(&priv->lock);
-	if (priv->phase == KCS_PHASE_WRITE_DONE) {
+	if (!priv->client.dev) {
+		ret = -ENODEV;
+	} else if (priv->phase == KCS_PHASE_WRITE_DONE) {
 		priv->phase = KCS_PHASE_WAIT_READ;
 		priv->data_in_avail = false;
 		priv->data_in_idx = 0;
@@ -397,7 +471,9 @@ static ssize_t kcs_bmc_ipmi_write(struct file *filp, const char __user *buf,
 	}
 
 	spin_lock_irq(&priv->lock);
-	if (priv->phase == KCS_PHASE_WAIT_READ) {
+	if (!priv->client.dev) {
+		ret = -ENODEV;
+	} else if (priv->phase == KCS_PHASE_WAIT_READ) {
 		priv->phase = KCS_PHASE_READ;
 		priv->data_out_idx = 1;
 		priv->data_out_len = count;
@@ -422,6 +498,10 @@ static long kcs_bmc_ipmi_ioctl(struct file *filp, unsigned int cmd,
 	long ret = 0;
 
 	spin_lock_irq(&priv->lock);
+	if (!priv->client.dev) {
+		spin_unlock_irq(&priv->lock);
+		return -ENODEV;
+	}
 
 	switch (cmd) {
 	case IPMI_BMC_IOCTL_SET_SMS_ATN:
@@ -450,8 +530,17 @@ static int kcs_bmc_ipmi_release(struct inode *inode, struct file *filp)
 {
 	struct kcs_bmc_ipmi *priv = to_kcs_bmc(filp);
 
-	kcs_bmc_ipmi_force_abort(priv);
-	kcs_bmc_disable_device(priv->client.dev, &priv->client);
+	mutex_lock(&priv->dev_mutex);
+	if (priv->client.dev) {
+		spin_lock_irq(&priv->lock);
+		priv->active = false;
+		kcs_bmc_ipmi_force_abort(priv);
+		spin_unlock_irq(&priv->lock);
+		kcs_bmc_disable_device(priv->client.dev, &priv->client);
+	}
+	mutex_unlock(&priv->dev_mutex);
+
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
 
 	return 0;
 }
@@ -474,33 +563,37 @@ static int kcs_bmc_ipmi_add_device(struct kcs_bmc_device *kcs_bmc)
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
@@ -510,6 +603,10 @@ static int kcs_bmc_ipmi_add_device(struct kcs_bmc_device *kcs_bmc)
 	dev_info(kcs_bmc->dev, "Initialised IPMI client for channel %d", kcs_bmc->channel);
 
 	return 0;
+
+err_put:
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
+	return rc;
 }
 
 static int kcs_bmc_ipmi_remove_device(struct kcs_bmc_device *kcs_bmc)
@@ -530,11 +627,17 @@ static int kcs_bmc_ipmi_remove_device(struct kcs_bmc_device *kcs_bmc)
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
+	priv->active = false;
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

