Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018147;
	b=2XalvMMQkFb4yKhwZ2CrbDLcXR+1PnoAP2E4qoqF77Ur3wtNWBoChmKonkByaVmA2giW
	 WWXSUXnuSZ65jFYHLHo0fqlRYqDUvZcYs54b8f8sxhBzo4a9HJZU4vwjZxWiV4oodqI5G
	 SYpNspnV9CU0tnEjQK94PVoAW0Sp29MddZJ1HyhHElZHsfJvrkGXCvCd8KcYlzG6+6jz7
	 G5BXP9tQAqFrvs/B0clT/jJZY53BSDd5WrWpK1fqX+w7JP75Kyag7kdUQIWwrje17bQrg
	 v3XNxWhO3p8kNHOquZ7AEl3v8SjnSrfpWqY7Gmgdr2ObEKeMRWnzAwzdDDBMRuFtQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y0X6KcwSyMpkOJM+waUgt+4+FT7ZJUdgXYJ7UucF6Ek=;
	b=UUk+dQB7iW9CHF75J8v6eGsRjBrrrKL5lIjJoTB5Y3tNM5C4zIBQHMQ+NSgcEwTqXE0d
	 ndY3Ktl/PNyJEinW6UfLcBaggGAkbQXtyUhul5hVM1rqYuuZ8MLD2A0vTIoYEWE9HJLKr
	 E+kjIDWXnl+lwb7bwd8dzXnt1S19IlpSVYEDY3fJgZrDWKKfME7OtmwnGLAexRpyya320
	 x/GdRSPkWa3WcbQmyaZKikdcmikyf3HpixEtKQ3IX5EVQvtUw98KkZAapxkgtEOBMpEkF
	 7ZOqG9zoqNryCuF85hvKo4LTwBxEJMLQX9iMjBMiVz3kRl9DA1GlyRWZfPLijstNhgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xR1SOV/u";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D37A606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D37A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR1SOV/u
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so669055f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018146; x=1797622946; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0X6KcwSyMpkOJM+waUgt+4+FT7ZJUdgXYJ7UucF6Ek=;
        b=xR1SOV/u1lUeqw0ycYO8apzcJkT1jDUUAPfghxT3j+vXo3rYg2zT+DEQooPICccfBM
         9M8BlwcTt2nxD9wX7fZLYr06/yq2WnlS5d6UZyUWVig4slsyG2Olkd+oMBCDIaerhNur
         uZs5NM3SdUv3aCpRpbxU14Zw7EUYvVbta3BM+hZn5xYHH6ew3iB+6bEdH/+42Xj0rNc0
         5tyidqS3wlHgrykdOvqhq1HDzzvxPeKbwvKeS9kF/ZGjIj/+9YTu+h9Jqe9Ey4Y8Q6Mc
         A9TjVAq6bRC7H7V/yyuoh5/5Njl78fAApLiRfWsP0lcvIf1LxiDDjRAwsWU/1dmxCZfL
         pwhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018146; x=1797622946;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0X6KcwSyMpkOJM+waUgt+4+FT7ZJUdgXYJ7UucF6Ek=;
        b=BGky2H01k9UjXRfnYA/PJLePudjtQw8dDHpQJ0RR1amZgOJ+7bxv851Jk032j12dRN
         RnNr2Y2ugmCJKAYYIgaadqhkZI25clMwoVsjwQryDTTwWX5fcKhBxXNfX4nQIzGAhQHV
         u7pUSgoM004V3Sc6TTHjzvw5+YO7VyxmSiXLidp9TMiK4IGuPW7jzvZZGDNOIwAY/YB5
         p3Js8NJ7dymW6zk0OKcHyMbeaeyl73fr6Tua+4hC05yLrmIfO9QtXcn8Bidm6kR94w69
         A3/+PrHYu9aMr6dQWCgvtuPtVkw45COPqSDKcFi5+ysHjN6+sBx2QDuxJAksfUJsTxQg
         +8BQ==
X-Forwarded-Encrypted: i=1; AL+hErEFW5jy5aA3U46Xnq70AiMmwaq59jqH2pC/gk5tK7HVXkbmPOaHQlN8DIARHt7KIXfsIXpHwhXiiCaL038=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6la9gA+Y4L2MJ1cN/RLvRtR6tkHwK5DuZTzVkj4zZTqhXXD0u
	oulW4sudRCzP2TbBH/LZRDrl7lqjPErpwVdcSAZTR+uVhZ2p+ya/Qc7OUs1G7iXcg3wppkwF
X-Gm-Gg: AZFdTZetQa4U90zU713mh0+bKdVenpd8rstWQXDHnr6OuH/NLfDZl0KRtkObNEKB9jU
	vjOBnYa1w0nktYFWlLJZUzpfH2SE/eZl+ZXcRcpVUTwERo6tCT2wFHYI21AkEsPprwQXzAAv/X0
	+BQSMpXRx3hAVOAkQZpkvF1Rra8yl7pSmzn1pLX53q2vhEcGeQEufacXFe7zFpnQpbXbZ693iDa
	4WFoD/w93lUQrbB+xo5Eakbo7LD5fDV0I+zs8pndNUd2+32C9RVVeApuigK8Q+pysaX/KouGdQN
	Rrv47qopN0YjiOtOzSErEznazimt7ghBWchzVceAHmlD5xBUL11xUdiXKUSwfa2rUmQlpu4RUKZ
	dOYy2s/cM/X9duaAzLv6jmJKomvaD/pkmXK7A0gC9kOzyxwy+S1NCUi8R3hMqI7DtZ4mzkSDSSz
	er12DnbWVeN0gopxPwbxw1Se7/5GFef9ZiBClirak2A9zdgO1F3eqiDJE5QKCMjLinRv8NocQZS
	0PZBfy74q+JJh8xbVfQafHdHNX2x2d9ayiTBbHAbyv/MfHTF1lvJ3QkZCC8JQWzR0cRH73O7TZ8
	fKrUplu5dPD436kILj4VmWuOMEepGJsh6gjQ1LmyMEIovF0RFUH2iVDZequJK/urFdXdzIfR5L1
	oW7q/Q7UxrzeBGPaQepBxg9W9wyGhcw8O9qTGlM77qSWEmLl88D80+0ojuZWda3k3/NA6GEjzHD
	XPupNFs/HVTAi9xEFIFQCWByR2kVDTYxzBdbObIUcK6DYM1e6zPNa/3XOWAFEJU53G7Vo=
X-Received: by 2002:a5d:4087:0:b0:4a9:dcdb:2e23 with SMTP id ffacd0b85a97d-4e33e4ab1e2mr5573365f8f.56.1797018145637;
        Fri, 11 Dec 2026 11:42:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:25 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:08 +0100
Subject: [RFC PATCH 2/3] virtiofs: expose an inode budget for the mounted
 connection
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
Message-Id: <20261211-inode-budget-send-v1-2-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
X-Mailer: b4 0.16.0

Use inode_budget= on the first mount, or the module parameter when the
option is omitted. The device's inodes attribute reports live guest
inode objects. Its inode_budget attribute can change the watermark on
an existing connection. All three budget inputs use an unsigned 32-bit
value. Mounts that reuse a connection share the setting. Check explicit
values at repeated mount and reconfiguration time.

Hold a per-device mutex while a sysfs callback borrows the connection.
Publish it after successful setup and withdraw it when its last mount
is removed, before destroying the connection. Callbacks can thus finish
while device removal or probe unwind holds virtio_fs_mutex.

The budget is disabled by default.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 fs/fuse/fuse_i.h    |   2 ++
 fs/fuse/virtio_fs.c | 100 +++++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 101 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index 74a028864e5d..fbcf54605472 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -425,6 +425,8 @@ struct fuse_fs_context {
 	enum fuse_vdax_mode vdax_mode;
 	unsigned int max_read;
 	unsigned int blksize;
+	u32 inode_budget;
+	bool inode_budget_present:1;
 	const char *subtype;
 
 	/* Virtiofs DAX device, may be NULL */
diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index d247a02cdca9..a7cd6afe86a6 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -72,6 +72,10 @@ struct virtio_fs {
 	unsigned int num_request_queues; /* number of request queues */
 	struct dax_device *dax_dev;
 
+	/* Borrowed until the last mount releases the connection. */
+	struct mutex conn_mutex;
+	struct fuse_conn *mounted_fc;
+
 	unsigned int *mq_map; /* index = cpu id, value = request vq id */
 
 	/* DAX memory window where file contents are mapped */
@@ -111,11 +115,13 @@ static const struct constant_table dax_param_enums[] = {
 enum {
 	OPT_DAX,
 	OPT_DAX_ENUM,
+	OPT_INODE_BUDGET,
 };
 
 static const struct fs_parameter_spec virtio_fs_parameters[] = {
 	fsparam_flag("dax", OPT_DAX),
 	fsparam_enum("dax", OPT_DAX_ENUM, dax_param_enums),
+	fsparam_u32("inode_budget", OPT_INODE_BUDGET),
 	{}
 };
 
@@ -137,6 +143,10 @@ static int virtio_fs_parse_param(struct fs_context *fsc,
 	case OPT_DAX_ENUM:
 		ctx->vdax_mode = result.uint_32;
 		break;
+	case OPT_INODE_BUDGET:
+		ctx->inode_budget = result.uint_32;
+		ctx->inode_budget_present = true;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -173,6 +183,57 @@ static inline void dec_in_flight_req(struct virtio_fs_vq *fsvq)
 		complete(&fsvq->in_flight_zero);
 }
 
+static unsigned int inode_budget;
+module_param(inode_budget, uint, 0644);
+MODULE_PARM_DESC(inode_budget,
+		 "Default inode budget for mounts without inode_budget= (0: none)");
+
+/*
+ * Borrow mounted_fc under conn_mutex for the whole callback. Device
+ * removal drains sysfs while holding virtio_fs_mutex, so sysfs callbacks
+ * must remain independent of it.
+ */
+static ssize_t inodes_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
+{
+	struct virtio_fs *fs = container_of(kobj, struct virtio_fs, kobj);
+	struct fuse_conn *fc;
+
+	guard(mutex)(&fs->conn_mutex);
+	fc = fs->mounted_fc;
+	return sysfs_emit(buf, "%ld\n", fc ? atomic_long_read(&fc->num_inodes) : 0L);
+}
+
+static ssize_t inode_budget_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
+{
+	struct virtio_fs *fs = container_of(kobj, struct virtio_fs, kobj);
+	struct fuse_conn *fc;
+
+	guard(mutex)(&fs->conn_mutex);
+	fc = fs->mounted_fc;
+	return sysfs_emit(buf, "%u\n", fc ? READ_ONCE(fc->inode_budget) : 0);
+}
+
+static ssize_t inode_budget_store(struct kobject *kobj, struct kobj_attribute *attr,
+				  const char *buf, size_t count)
+{
+	struct virtio_fs *fs = container_of(kobj, struct virtio_fs, kobj);
+	struct fuse_conn *fc;
+	u32 budget;
+	int err = kstrtou32(buf, 0, &budget);
+
+	if (err)
+		return err;
+	guard(mutex)(&fs->conn_mutex);
+	fc = fs->mounted_fc;
+	if (!fc)
+		return -ENODEV;
+	fuse_set_inode_budget(fc, budget);
+	return count;
+}
+
+static struct kobj_attribute virtio_fs_inodes_attr = __ATTR_RO(inodes);
+static struct kobj_attribute virtio_fs_inode_budget_attr = __ATTR_RW(inode_budget);
+
 static ssize_t tag_show(struct kobject *kobj,
 		struct kobj_attribute *attr, char *buf)
 {
@@ -185,6 +246,8 @@ static struct kobj_attribute virtio_fs_tag_attr = __ATTR_RO(tag);
 
 static struct attribute *virtio_fs_attrs[] = {
 	&virtio_fs_tag_attr.attr,
+	&virtio_fs_inodes_attr.attr,
+	&virtio_fs_inode_budget_attr.attr,
 	NULL
 };
 ATTRIBUTE_GROUPS(virtio_fs);
@@ -193,6 +256,7 @@ static void virtio_fs_ktype_release(struct kobject *kobj)
 {
 	struct virtio_fs *vfs = container_of(kobj, struct virtio_fs, kobj);
 
+	mutex_destroy(&vfs->conn_mutex);
 	kfree(vfs->tag);
 	kfree(vfs->mq_map);
 	kfree(vfs->vqs);
@@ -1190,6 +1254,7 @@ static int virtio_fs_probe(struct virtio_device *vdev)
 	fs = kzalloc_obj(*fs);
 	if (!fs)
 		return -ENOMEM;
+	mutex_init(&fs->conn_mutex);
 	kobject_init(&fs->kobj, &virtio_fs_ktype);
 	vdev->priv = fs;
 
@@ -1665,6 +1730,10 @@ static int virtio_fs_fill_super(struct super_block *sb, struct fs_context *fsc)
 	/* Previous unmount will stop all queues. Start these again */
 	virtio_fs_start_all_queues(fs);
 	fuse_send_init(fm);
+	fuse_set_inode_budget(fc, ctx->inode_budget_present ? ctx->inode_budget :
+			      READ_ONCE(inode_budget));
+	scoped_guard(mutex, &fs->conn_mutex)
+		fs->mounted_fc = fc;
 	mutex_unlock(&virtio_fs_mutex);
 	return 0;
 
@@ -1712,9 +1781,16 @@ static void virtio_kill_sb(struct super_block *sb)
 
 	/* If mount failed, we can still be called without any fc */
 	if (sb->s_root) {
+		struct virtio_fs *vfs = fm->fc->chan->iq.priv;
+
 		last = fuse_mount_remove(fm);
-		if (last)
+		if (last) {
+			scoped_guard(mutex, &vfs->conn_mutex) {
+				if (vfs->mounted_fc == fm->fc)
+					vfs->mounted_fc = NULL;
+			}
 			virtio_fs_conn_destroy(fm);
+		}
 	}
 	kill_anon_super(sb);
 	fuse_mount_destroy(fm);
@@ -1729,6 +1805,21 @@ static int virtio_fs_test_super(struct super_block *sb,
 	return fsc_fm->fc->chan->iq.priv == sb_fm->fc->chan->iq.priv;
 }
 
+static int virtio_fs_validate_budget(struct fs_context *fsc, struct super_block *sb)
+{
+	struct fuse_fs_context *ctx = fsc->fs_private;
+	struct fuse_conn *fc = get_fuse_conn_super(sb);
+
+	if (ctx->inode_budget_present && ctx->inode_budget != READ_ONCE(fc->inode_budget))
+		return invalf(fsc, "Use sysfs to change the mounted inode budget");
+	return 0;
+}
+
+static int virtio_fs_reconfigure(struct fs_context *fsc)
+{
+	return virtio_fs_validate_budget(fsc, fsc->root->d_sb);
+}
+
 static int virtio_fs_get_tree(struct fs_context *fsc)
 {
 	struct virtio_fs *fs;
@@ -1800,6 +1891,12 @@ static int virtio_fs_get_tree(struct fs_context *fsc)
 		}
 
 		sb->s_flags |= SB_ACTIVE;
+	} else {
+		err = virtio_fs_validate_budget(fsc, sb);
+		if (err) {
+			deactivate_locked_super(sb);
+			return err;
+		}
 	}
 
 	WARN_ON(fsc->root);
@@ -1816,6 +1913,7 @@ static const struct fs_context_operations virtio_fs_context_ops = {
 	.free		= virtio_fs_free_fsc,
 	.parse_param	= virtio_fs_parse_param,
 	.get_tree	= virtio_fs_get_tree,
+	.reconfigure	= virtio_fs_reconfigure,
 };
 
 static int virtio_fs_init_fs_context(struct fs_context *fsc)

-- 
2.48.1

