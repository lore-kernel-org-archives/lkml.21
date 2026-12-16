Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384620;
	b=iqpjpdgGrj/lTMxNMpBXhQ6l4jnKHFn+SO1P82HwK02NAPmC5tHR3VJ3S23T7RyQfoUh
	 vzsqRbXbUjjfkvroDdbvhFUpYNCTyLU4doTn05zcnEtiuNnwcUks8Yyfg0cVgF0PBpA5G
	 qkzrLE43bBmYMCULZBi60hH//N00V4ig2mQdSvqzwph7YdD1i9OmkNFuQ9nydT7/36uNK
	 RZwwqwaDqzIpmXgqhuu4jJIHITjdIDoa40kAp+7W/gdzDLFSaH8loS1OMf+/XX7K0dyHC
	 gSBj7M5dIjd7Co8bBkkwLFsvaz9v9N/PsFD8nKK79q/3pP4GgL4D4EtJ0YA9DNMslsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Tk7MNiLpbQocZ7eooU7U/tGnw1+45gI1Y45o6Dw3V/s=;
	b=x0ZLFKEROvTg8kpd8//AHa0UMfih3mkUkLW/6rfH5fqt2TLlvdxgfxTINN4rlMvviLge
	 zZbPtNlHXWKvy3EmrFK/7rByoNDxG3vTQtiR011ObJMlIBWWlYWY1JSLxn+ldgP2dQ/X2
	 0xanZrPZ2CQKzIXU+5mZfxMwBgmcNbC/QVwkSyEsM9fL34CMsIBd/lgIZx1RF4QKGW/nj
	 Ufe3Lh5G1byCV1GJtmuPFXG8vLDx0C18OAtLJEDMUx4C8KONCvpuCptpbiV8AjQkHZz8u
	 +nmjMUPP09aJtqHWBTaDFfwBhxxaYpZWsdfKb0PITl8pB0JlN0hiCKZG/ld2/nDBc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYDJs9R+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F5C606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYDJs9R+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0F51F01562;
	Wed, 16 Dec 2026 01:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384619;
	bh=Tk7MNiLpbQocZ7eooU7U/tGnw1+45gI1Y45o6Dw3V/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JYDJs9R+1Qryw+aTIBB+epXY1LJI55XWyFaQNhSeJolHIevkbhywbgM7QBiOVf5lY
	 j34YDauh9WDHRPK+dQusaSAQpBcA+de22CTVEKgL/FHBaE3NjUbJf79lOloW/epmYJ
	 8218GZ2x1OiVKak8deWDpQC+Ar2VP/Y691crUyjnJoFVp8D2sthA/CF/iqYoLkTnxl
	 tkzLgPSeImbOFARksGzzyo9wr40MdJKD/b3jYSZ+pyB/EAVChGbQGtGPOU22Vt5nPg
	 jCt+St1NthE/eGCvR59rodg0oQzm+Aul/NUAPn1zVBpDq/v3Fy58xFczSLS7o/YMgK
	 Sf50AARkAKAOg==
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
Subject: [PATCH 6/8] char: misc: add ioctl support to struct misc_ops
Date: Wed, 16 Dec 2026 02:29:47 +0100
Message-ID: <20261216012953.2904373-7-dakr@kernel.org>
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

Allow misc drivers implementing ioctls to make use of the
synchronization provided by struct misc_ops.

Since the misc core has no knowledge of the individual drivers' ioctl
ABIs, leave compat handling to the driver. Provide
misc_compat_ptr_ioctl() as the equivalent of compat_ptr_ioctl() for
struct misc_ops.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/char/misc.c        | 54 ++++++++++++++++++++++++++++++++++++++
 include/linux/miscdevice.h | 20 +++++++++++++-
 2 files changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index d1f6f3c1f869..4939cc7db55c 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -36,6 +36,7 @@
 
 #include <linux/module.h>
 
+#include <linux/compat.h>
 #include <linux/fs.h>
 #include <linux/errno.h>
 #include <linux/miscdevice.h>
@@ -191,9 +192,62 @@ static int misc_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
+static long misc_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct misc_file *mfile = file->private_data;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_return(&mfile->mdev->revocable, misc);
+	if (!misc->ops->ioctl)
+		return -ENOTTY;
+
+	return misc->ops->ioctl(misc, mfile, cmd, arg);
+}
+
+#ifdef CONFIG_COMPAT
+/**
+ * misc_compat_ptr_ioctl - forward a compat ioctl to the native ioctl callback
+ * @misc: registration descriptor
+ * @file: per-open file context
+ * @cmd: ioctl command
+ * @arg: userspace argument
+ *
+ * Set &struct misc_ops.compat_ioctl to this helper if the command numbers
+ * match for 32-bit and 64-bit userspace and all commands either ignore
+ * @arg or take a pointer to a type with the same layout in both ABIs.
+ *
+ * Return: The result of the native ioctl callback or -ENOIOCTLCMD if absent.
+ */
+long misc_compat_ptr_ioctl(struct miscdevice *misc, struct misc_file *file,
+			   unsigned int cmd, unsigned long arg)
+{
+	if (!misc->ops->ioctl)
+		return -ENOIOCTLCMD;
+
+	return misc->ops->ioctl(misc, file, cmd, (unsigned long)compat_ptr(arg));
+}
+EXPORT_SYMBOL(misc_compat_ptr_ioctl);
+
+static long misc_compat_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct misc_file *mfile = file->private_data;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_return(&mfile->mdev->revocable, misc);
+	if (!misc->ops->compat_ioctl)
+		return -ENOTTY;
+
+	return misc->ops->compat_ioctl(misc, mfile, cmd, arg);
+}
+#endif
+
 static const struct file_operations misc_file_fops = {
 	.owner		= THIS_MODULE,
 	.release	= misc_release,
+	.unlocked_ioctl	= misc_ioctl,
+#ifdef CONFIG_COMPAT
+	.compat_ioctl	= misc_compat_ioctl,
+#endif
 };
 
 static int __misc_open_legacy(struct inode *inode, struct file *file,
diff --git a/include/linux/miscdevice.h b/include/linux/miscdevice.h
index d8eaf0096740..fe93b0c50709 100644
--- a/include/linux/miscdevice.h
+++ b/include/linux/miscdevice.h
@@ -101,7 +101,8 @@ struct miscdevice {
 
 /**
  * struct misc_file - core-owned per-open context for misc_ops
- * @file: Borrowed VFS file, valid during open and always %NULL during close.
+ * @file: Borrowed VFS file, valid during open, ioctl and compat_ioctl.
+ *	Always %NULL during close.
  * @driver_priv: Per-open driver data, initialized by open and released by close.
  * @mdev: Core-owned reference to the misc class device.
  *
@@ -129,6 +130,12 @@ struct misc_file {
  *	@open succeeds, or if @open is omitted, on final file release or device
  *	deregistration, whichever happens first. The VFS file may already
  *	have been released.
+ * @ioctl: Optional callback for native ioctl commands.
+ * @compat_ioctl: Optional callback for 32-bit userspace on a 64-bit kernel.
+ *	See misc_compat_ptr_ioctl() for compatible pointer arguments.
+ *
+ * The core returns -ENOTTY for a missing ioctl callback and -ENODEV once
+ * access has been revoked.
  *
  * The driver must keep the registration descriptor valid at least until
  * misc_deregister() returns. No driver callbacks run after it returns.
@@ -141,8 +148,19 @@ struct misc_file {
 struct misc_ops {
 	int (*open)(struct miscdevice *reg_desc, struct misc_file *file);
 	void (*close)(struct miscdevice *reg_desc, struct misc_file *file);
+	long (*ioctl)(struct miscdevice *reg_desc, struct misc_file *file,
+		      unsigned int cmd, unsigned long arg);
+	long (*compat_ioctl)(struct miscdevice *reg_desc, struct misc_file *file,
+			     unsigned int cmd, unsigned long arg);
 };
 
+#ifdef CONFIG_COMPAT
+long misc_compat_ptr_ioctl(struct miscdevice *misc, struct misc_file *file,
+			   unsigned int cmd, unsigned long arg);
+#else
+#define misc_compat_ptr_ioctl NULL
+#endif
+
 extern int misc_register(struct miscdevice *misc);
 extern void misc_deregister(struct miscdevice *misc);
 
-- 
2.56.1

