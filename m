Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384609;
	b=t+A3HzPtxSXawenPeeqDOcltHLXJvnlNnJgrzWE+zajWqDZ6KH/7cRAu2UlV9Ufdoqch
	 beNdZXDK5SINcpqTFuAJD7GH6fRYl83sLJw0oNqEZlRiM/re8AiWF4IHGVrf4pBpKo/XN
	 0+WSKmSOjnN2Ytl643ZLzWgtcfhRbldn86MUAhszsXg/ihpr6DfxncEs8BhwUoCYnb6/N
	 l/3OGnvpkErxNR+sxIXfhn3nNJQfa8Q0lOO6T+5Yp93ZVUiZAhl0zhbIxasmfDugHJOWs
	 cPnwnq0dLL/12JUMSkqiXCxuRxFp8yjj18WnWe72ttClfAPFBcGYf7R8yZ4YCJ4icNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RgmKQcOOJiN16MvLioHXkb6II4Fo/7Jy+/B6Y/PKkf4=;
	b=ymPeEyfo5FYrPRAO1zgNSkbnKriD+K9WcSnuDZuF0ZWS8H9c6bccNfdYakMiBCyTAWM+
	 YQYrrqVHjI/KETYvRbEGCnW0cdAxHkJgQMqF3SQKCEth6PimS6WhWmec1+0Ysxduezgwl
	 g6j7f1UqsKwz+rFYp8WcIdgiay59yxVdE0cztKwHaDipfUwZGobcNkhtgcDPFKnmrykB0
	 XFdyDDd11Q4aJvYgdu8l+ZtuzI9Z2bFqqxsjHp4oW1V//931YmgLGyYMsZfmYsX7TBoex
	 suul2YYWamgXeXAJ+iFR8VWt55qEk3ELhBSzFd2PjNbocXh574wSmvpDIQt+GQ6qZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWwYPGSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAFC606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWwYPGSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C651F01562;
	Wed, 16 Dec 2026 01:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384609;
	bh=RgmKQcOOJiN16MvLioHXkb6II4Fo/7Jy+/B6Y/PKkf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eWwYPGSaOJKu4IbSM1mNX+R3TJ6tuhHrStk+FcLOVO8/g9QM3zGd2TUO1Rbidi5X+
	 iHDPdRrhUnvPsrzefaKtcJ1ns/3GikD6P2NVVpoRiflRZtiQs1UBWQQKhDvC9z8zBU
	 grCWqZuL9xisz1H3ekirNxxCCFzjyvGkmrFw4wFbzLQLQoovOGchlWeukzyDvLitut
	 WGGS+Vf+PBgAm1imjRvauYJ0BmwisQANqqRzru9fjzlsm/QMTARrKs6MeYphJCAyWP
	 1p4kqrciua1bfrMjZTFhXBMwZO06P7DTWmthrpG6nXpmouK+dZUtOrFAPCw2/JfC1+
	 Z/kMfPIwt6wVA==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	graf@amazon.com,
	aliceryhl@google.com
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	aws-nitro-enclaves-devel@amazon.com,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 2/8] char: misc: introduce a core-owned misc_device
Date: Wed, 16 Dec 2026 02:29:43 +0100
Message-ID: <20261216012953.2904373-3-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216012953.2904373-1-dakr@kernel.org>
References: <20261216012953.2904373-1-dakr@kernel.org>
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

struct miscdevice is driver-owned and serves as an object representation
of a misc device for registration purposes only, i.e. it is best
described as a registration descriptor. There is no guarantee about its
lifetime beyond the misc device being registered, and its existence does
not imply that the device is registered.

In order to synchronize file operations with misc_deregister(), we need
a place to store the corresponding synchronization primitives that
remain valid for as long as there are open files.

Introduce struct misc_device as the actual class device to provide that
storage. Its embedded struct device replaces the
device_create_with_groups() allocation referenced by
miscdevice->this_device.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/char/misc.c | 75 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 63 insertions(+), 12 deletions(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index 532bb93bd8c1..0d91539c11d5 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -50,6 +50,17 @@
 #include <linux/tty.h>
 #include <linux/kmod.h>
 #include <linux/gfp.h>
+#include <linux/slab.h>
+
+/*
+ * Core-owned class device. The driver owns the registration descriptor and
+ * keeps it valid until misc_deregister() returns. References to dev may keep
+ * this object alive beyond that point, but do not keep registration alive.
+ */
+struct misc_device {
+	struct device dev;
+	struct miscdevice *reg_desc;
+};
 
 /*
  * Head entry for the doubly linked miscdevice list
@@ -173,7 +184,8 @@ static int misc_open(struct inode *inode, struct file *file)
 
 static char *misc_devnode(const struct device *dev, umode_t *mode)
 {
-	const struct miscdevice *c = dev_get_drvdata(dev);
+	const struct misc_device *mdev = container_of_const(dev, struct misc_device, dev);
+	const struct miscdevice *c = mdev->reg_desc;
 
 	if (mode && c->mode)
 		*mode = c->mode;
@@ -187,6 +199,46 @@ static const struct class misc_class = {
 	.devnode	= misc_devnode,
 };
 
+static void misc_device_release(struct device *dev)
+{
+	struct misc_device *mdev = container_of(dev, struct misc_device, dev);
+
+	kfree(mdev);
+}
+
+static struct device *misc_device_create(struct miscdevice *misc)
+{
+	struct misc_device *mdev;
+	int err;
+
+	mdev = kzalloc_obj(*mdev);
+	if (!mdev)
+		return ERR_PTR(-ENOMEM);
+
+	mdev->reg_desc = misc;
+	device_initialize(&mdev->dev);
+	mdev->dev.devt = MKDEV(MISC_MAJOR, misc->minor);
+	mdev->dev.class = &misc_class;
+	mdev->dev.parent = misc->parent;
+	mdev->dev.groups = misc->groups;
+	mdev->dev.release = misc_device_release;
+	dev_set_drvdata(&mdev->dev, misc);
+
+	err = dev_set_name(&mdev->dev, "%s", misc->name);
+	if (err)
+		goto err_put_device;
+
+	err = device_add(&mdev->dev);
+	if (err)
+		goto err_put_device;
+
+	return &mdev->dev;
+
+err_put_device:
+	put_device(&mdev->dev);
+	return ERR_PTR(err);
+}
+
 static const struct file_operations misc_fops = {
 	.owner		= THIS_MODULE,
 	.open		= misc_open,
@@ -202,10 +254,14 @@ static const struct file_operations misc_fops = {
  *	and placed in the minor field of the structure. For other cases
  *	the minor number requested is used.
  *
- *	The structure passed is linked into the kernel and may not be
- *	destroyed until it has been unregistered. By default, an open()
- *	syscall to the device sets file->private_data to point to the
- *	structure. Drivers don't need open in fops for this.
+ *	The caller owns @misc, which is linked into the kernel and must
+ *	remain valid until misc_deregister() returns. The associated class
+ *	device is owned by misc core and may outlive the registration if
+ *	other references to it remain. Such references do not extend the
+ *	lifetime of @misc or the driver's resources.
+ *
+ *	By default, an open() syscall to the device sets file->private_data
+ *	to point to @misc. Drivers don't need open in fops for this.
  *
  *	A zero is returned on success and a negative errno code for
  *	failure.
@@ -213,7 +269,6 @@ static const struct file_operations misc_fops = {
 
 int misc_register(struct miscdevice *misc)
 {
-	dev_t dev;
 	int err = 0;
 	bool is_dynamic = (misc->minor == MISC_DYNAMIC_MINOR);
 
@@ -250,11 +305,7 @@ int misc_register(struct miscdevice *misc)
 		}
 	}
 
-	dev = MKDEV(MISC_MAJOR, misc->minor);
-
-	misc->this_device =
-		device_create_with_groups(&misc_class, misc->parent, dev,
-					  misc, misc->groups, "%s", misc->name);
+	misc->this_device = misc_device_create(misc);
 	if (IS_ERR(misc->this_device)) {
 		misc_minor_free(misc->minor);
 		if (is_dynamic) {
@@ -287,7 +338,7 @@ void misc_deregister(struct miscdevice *misc)
 {
 	mutex_lock(&misc_mtx);
 	list_del_init(&misc->list);
-	device_destroy(&misc_class, MKDEV(MISC_MAJOR, misc->minor));
+	device_unregister(misc->this_device);
 	misc_minor_free(misc->minor);
 	if (misc->minor > MISC_DYNAMIC_MINOR)
 		misc->minor = MISC_DYNAMIC_MINOR;
-- 
2.56.1

