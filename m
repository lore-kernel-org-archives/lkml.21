Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972988;
	b=Gh1vjubPAG0KfYFEJKrpF5mPrGzhJw7R3RJVt5mVgq7RmDkJof32lKkoJL242r/fDao/
	 mJoqhZ3Fy7W/BFXLrLLBCPNOlw0Y4SX0Doii3bHbv4F9MClQQw5EuQdRbXtDc1AQ4Cju0
	 P81vryT9YD0k7DCQca8tSJjjsm5RlNwORIE9Vv7of5OK2mIR62Lg96nTeWYv1BoUvjehp
	 jLh97GtpvDnV5y16Pa2YYRNUjMAiifP57a5T2tN7zLAmWQOEs2oIOaqb+ka1SGnCeF9Jg
	 xsaHUBK8bqjHhjgh6+IcMG729PsYpyI81TeTYQ9ZrXV63o6SsoP9NDcEavbHnSIOEzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=b9/Nt+s1rtOws5eYfZT7JMgRJ5Sad+gYH0nxL/Id1ro=;
	b=vbl+URWfXyF1No0gAGmb2e91E7fjcmN6BcGN1r5jGu8tF8aqZelOZ1FIRAHXkjQXyHZs
	 FSVXuyYXR400ENbQaZsZ5+XJmc1IAmuBNfK7ZiZpY+NdyEu9YftdbSO9kQHUDyBuWKs2p
	 HWWccerpVo0KZiY5iVBZ2QSzMhSJHh3p+a1eYLV6qpF3yzE1eTLa33mJY0Txhv5s/bdLn
	 wg5b3VSHSyw183SN4igypTAf19wtFw6jT+KKiuXEodErxGIY1KQrPz8o1j7mOk+J99wn8
	 WZpHAvLO3cSbUKS84OP3yEjgx0GDtaq4uhEKudLdBHHPGMBgTA8fOsrPazoBcjEcAjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFnIaDdW;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A8A606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A8A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFnIaDdW
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862b76e3c8cso4244442a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972986; x=1796577786; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b9/Nt+s1rtOws5eYfZT7JMgRJ5Sad+gYH0nxL/Id1ro=;
        b=aFnIaDdWjiFVD69p3ecggizLaUI44YKq7nUBxo13TykbLyZzxwH2r1O3VQ9Gl6cYgX
         ZPeDrTbnhGu7fLXGMozBTtvLD72LU2z+HcCu89YKI3rwqX5w+GcvY93dc9cNvq2r0sCd
         dazuyS1YJ22XpAQulP+WAkoSKJJHam34IsJDOH5DIaFe2ZximNSELzX6dXzbIq9E79Lk
         byXQsi6AsQjjcOkfQZw4SvCYRSiQsnmKm2lQD2hn8hujU68eRaZbgi6Gjga4NrT2vhmi
         OYrp5ar5qjzVMQ1ETL4btUUikIUA67Ow1WZuVAj93XTr7dZkCJFjFOtg5XLTfojCCaYA
         7WEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972986; x=1796577786;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b9/Nt+s1rtOws5eYfZT7JMgRJ5Sad+gYH0nxL/Id1ro=;
        b=G/wrMCkHEwPYMGKgXSS/XHHpTO0CvHx4vzhM0ugWSDbh2n7KvHndSzAay6BwkLqPip
         YoGQU5NHdlQYoff2oJw/MLonHiymh25JtDe1Pda7gprH0h5HawNIfGAGN2M/SoY59f5O
         4iJNyGmwVO1ljM1QlLO5EoH91Zrc1ePmHbje7r5+7Z6Z3Ff5Fo00NSvSbZg7OKPNgbDD
         dVs/0BTdSLXVGEhcmKCGp23xn2y04ZFM/MlvS4W6CL4SSdCsaWxWSsou1k6VEvieeoQx
         3/8i1CgPKYdI+3G7/uttS8C0FFp5OPMKtRTn+PS32+hh7SpsFnaNRXHRjzG/0t4rpkrM
         ME4g==
X-Forwarded-Encrypted: i=1; AL+hErGntMh+rcprOecLmX+Fi90rz5oOtRROfTVVIWbSIZkW9gCb6Dr770/Gh42+1lKHYF+Y1yL20qVY27XtIdI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rH0MFcB4pMvGrzlOHMzCuj7t19um7bQVaEz0fCilzc8vbh1IG
	chwOAsgfMdZ9Kys4+9wXZ0ymThVUW6vX26UEMc7ZbRBlMiwjkJD1hYZP
X-Gm-Gg: AZFdTZfNx4FicpkYToA+DoMjPHTlnBlzfU3hZ1uiho+iK3ZwsT2VcHw7gPohtsv/dcS
	xKLl0usTLihMJGgmXGNlWVF5nCDasrzZvULxI+6XVj8He4R6ctFh6gYERCeeLjk+VOti6xzbWJ3
	a1S6kr4XViQAbsspi1oT+/gEfSD3ad1fJmL9pqOvnn6lcpg5STbM8QXBwpYYkxmtFtClkBrDbj8
	CjATFAQ/JuDMYsm1KgkRt9DMt0aI6m3ZJxQWmuLBZrWsTMjzZiTqjPZONbX8CwH9DJg2XbuzdZO
	tg8xkNaIfb60ZQFoZsIwpvpyKIeWMCcjdRDBf/FEpMUaAp8Ge1xdWqHF+2GtAZGxGjv/jB9rD0B
	6MX1sN+MBTDoBqrnQOnqf+H9Rb5yftrhOq76olJr6AdVtxuhrC3FwMG89KtTndXFTtmrIfEDnsr
	/WCuJhuIrpbdlW/Hvs48+9SHnqOzYpC2/dmG2JMgpDXJE+MyP3IF4vk/OkRmpzccBORbt+ZMfMP
	cQDoQo8nH1pjZ4JO81lkIzglvytWjQ4YsOZOF2YdyJ5Xs+XBMzuWO8dF+0hI6JsfP2Hv/0sbjZ0
	grkcqM9FdYhMtLKvsUbG9scllFJ4dRWGDEpycmF5wrTFahY35PpM8//kpzNP+Lr7RM2NWt5NdRO
	s3VahvFQM8rT/G1jfsHlOplfVzy/jQQEhLcmIkHRilTsKZgKnm0k83yFXGJ6PVKvKDkMjVIt5UH
	peuk0qx3WHkLvTmFF9lcB927QyjZ7jNXCGRDdkeTCyP+H1SnoQjYHZGd8=
X-Received: by 2002:a05:6830:2692:b0:862:c6cb:2e09 with SMTP id 46e09a7af769-8631561b926mr31158194a34.13.1795972986259;
        Sun, 29 Nov 2026 09:23:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316822ad4sm20924445a34.3.2026.11.29.09.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:23:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 29 Nov 2026 10:22:54 -0700
Subject: [PATCH v3] mtd: serialize dynamic partition registration with
 removal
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
Message-Id: <20261129-submit-mtd-partition-publication-v1-v3-1-add0dd55fbc8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOSQ7CMAxFr4KyJhCnpbSsuAdikaQuNaKDklCBU
 O+OUzYsQbIlfw/P/yUCesIgDquX8DhRoKFnka1XwrWmv6CkmrXQShcAqpThbjuKsou1HI2PFPl
 Ajnd7I2eWegKZF7qyWOX1HgvBpNFjQ4/ly+n80Yy5oosJnTasCSitN71rU4vp25SfK563FOLgn
 4vNCRLnP0ccIJ1tGq0sZDvA46UzdNu4oRPJ0aS/mFr9xtTMLFVVuhoVVAV8M+d5fgM4JPpuXAE
 AAA==
X-Change-ID: 20261108-submit-mtd-partition-publication-v1-4629be94d7e6
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If a flash driver is unbound during BLKPG_ADD_PARTITION, removal can
find a new partition before its device is registered or while the ioctl
is creating its sysfs files. An open master can also accept a new
partition after teardown. With CONFIG_MTD_PARTITIONED_MASTER, the same
race is possible if partition parsing fails after the master is visible.

Allow dynamic partition updates only after registration succeeds. Use
the master's ioctl mutex to finish any active update and close admission
before teardown, without holding the partition-list mutex across the
bad-block scan or add notifiers. Both native and compat BLKPG already
hold the ioctl mutex; direct callers take it in the exported helpers.

Virtual concat registers a master directly, without partition parsing.
Initialize and open the update gate in the direct registration path, and
drain updates and remove its partitions before deleting that master.
The parsed-registration path keeps the gate closed until parsing and
publication finish.

plat-ram can register the same master a second time to expose the whole
device. Keep its existing partition list and locks, and reject an
already published partitioned master before starting error cleanup.

Fixes: 5daa7b21496a ("mtd: prepare partition add and del functions for ioctl requests")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Use chrdev_lock to serialize BLKPG and direct partition updates with
  unregister. Keep the existing partition-list lock scopes.
- Open dynamic updates only after registration succeeds, including on
  masters exposed before parsing. Preserve the locks on a second call.
- Handle the virtual concat master's direct registration and teardown
  through the shared MTD publication paths.
- Link to v2: https://patch.msgid.link/20261120-submit-mtd-partition-publication-v1-v2-1-8098cde01961@gmail.com

Changes in v2:
- Use mutex guards to keep publication and teardown lock scopes explicit.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-partition-publication-v1-v1-1-cbff20b1351e@gmail.com
---
 drivers/mtd/mtdchar.c   |  4 +--
 drivers/mtd/mtdcore.c   | 93 +++++++++++++++++++++++++++++++++++++++----------
 drivers/mtd/mtdcore.h   |  3 ++
 drivers/mtd/mtdpart.c   | 31 +++++++++++++++--
 include/linux/mtd/mtd.h |  6 ++++
 5 files changed, 114 insertions(+), 23 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac7293..ec79cf68b90d 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -559,14 +559,14 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 		/* Sanitize user input */
 		p.devname[BLKPG_DEVNAMELTH - 1] = '\0';
 
-		return mtd_add_partition(mtd, p.devname, p.start, p.length);
+		return mtd_add_partition_locked(mtd, p.devname, p.start, p.length);
 
 	case BLKPG_DEL_PARTITION:
 
 		if (p.pno < 0)
 			return -EINVAL;
 
-		return mtd_del_partition(mtd, p.pno);
+		return mtd_del_partition_locked(mtd, p.pno);
 
 	default:
 		return -EINVAL;
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8..db11fb05c4c4 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -692,7 +692,7 @@ static void mtd_check_of_node(struct mtd_info *mtd)
 }
 
 /**
- *	add_mtd_device - register an MTD device
+ *	__add_mtd_device - register an MTD device
  *	@mtd: pointer to new MTD device info structure
  *
  *	Add a device to the list of MTD devices present in the system, and
@@ -700,7 +700,7 @@ static void mtd_check_of_node(struct mtd_info *mtd)
  *	zero on success or non-zero on failure.
  */
 
-int add_mtd_device(struct mtd_info *mtd)
+static int __add_mtd_device(struct mtd_info *mtd)
 {
 	struct device_node *np = mtd_get_of_node(mtd);
 	struct mtd_info *master = mtd_get_master(mtd);
@@ -866,7 +866,7 @@ int add_mtd_device(struct mtd_info *mtd)
 }
 
 /**
- *	del_mtd_device - unregister an MTD device
+ *	__del_mtd_device - unregister an MTD device
  *	@mtd: pointer to MTD device info structure
  *
  *	Remove a device from the list of MTD devices present in the system,
@@ -875,7 +875,7 @@ int add_mtd_device(struct mtd_info *mtd)
  *	if the requested device does not appear to be present in the list.
  */
 
-int del_mtd_device(struct mtd_info *mtd)
+static int __del_mtd_device(struct mtd_info *mtd)
 {
 	int ret;
 	struct mtd_notifier *not;
@@ -914,10 +914,64 @@ static void mtd_set_dev_defaults(struct mtd_info *mtd)
 	} else {
 		pr_debug("mtd device won't show a device symlink in sysfs\n");
 	}
+}
+
+static void mtd_set_partition_updates(struct mtd_info *master, bool allowed)
+{
+	guard(mutex)(&master->master.chrdev_lock);
+	master->master.partition_updates_allowed = allowed;
+}
+
+static void mtd_init_partition_updates(struct mtd_info *master)
+{
+	if (!master->master.partitions_initialized) {
+		INIT_LIST_HEAD(&master->partitions);
+		mutex_init(&master->master.partitions_lock);
+		mutex_init(&master->master.chrdev_lock);
+		master->master.partitions_initialized = true;
+	}
+	mtd_set_partition_updates(master, false);
+}
+
+/* A directly registered master has no partition parser to wait for. */
+int add_mtd_device(struct mtd_info *mtd)
+{
+	int ret;
+
+	if (mtd_is_partition(mtd))
+		return __add_mtd_device(mtd);
+	if (device_is_registered(&mtd->dev))
+		return -EEXIST;
+
+	mtd_init_partition_updates(mtd);
+	ret = __add_mtd_device(mtd);
+	if (!ret)
+		mtd_set_partition_updates(mtd, true);
+
+	return ret;
+}
+
+static int mtd_del_master(struct mtd_info *master)
+{
+	int ret;
+
+	ret = del_mtd_partitions(master);
+	if (ret || !device_is_registered(&master->dev))
+		return ret;
+
+	return __del_mtd_device(master);
+}
+
+int del_mtd_device(struct mtd_info *mtd)
+{
+	if (mtd_is_partition(mtd))
+		return __del_mtd_device(mtd);
+
+	if (!device_is_registered(&mtd->dev))
+		return -ENODEV;
 
-	INIT_LIST_HEAD(&mtd->partitions);
-	mutex_init(&mtd->master.partitions_lock);
-	mutex_init(&mtd->master.chrdev_lock);
+	mtd_set_partition_updates(mtd, false);
+	return mtd_del_master(mtd);
 }
 
 static ssize_t mtd_otp_size(struct mtd_info *mtd, bool is_user)
@@ -1125,14 +1179,18 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 {
 	int ret, err;
 
+	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER) && device_is_registered(&mtd->dev))
+		return -EEXIST;
+
 	mtd_set_dev_defaults(mtd);
+	mtd_init_partition_updates(mtd);
 
 	ret = mtd_otp_nvmem_add(mtd);
 	if (ret)
 		goto out;
 
 	if (IS_ENABLED(CONFIG_MTD_PARTITIONED_MASTER)) {
-		ret = add_mtd_device(mtd);
+		ret = __add_mtd_device(mtd);
 		if (ret)
 			goto out;
 	}
@@ -1153,7 +1211,7 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 	else if (nr_parts)
 		ret = add_mtd_partitions(mtd, parts, nr_parts);
 	else if (!device_is_registered(&mtd->dev))
-		ret = add_mtd_device(mtd);
+		ret = __add_mtd_device(mtd);
 	else
 		ret = 0;
 
@@ -1180,6 +1238,7 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 		register_reboot_notifier(&mtd->reboot_notifier);
 	}
 
+	mtd_set_partition_updates(mtd, true);
 out:
 	if (ret) {
 		nvmem_unregister(mtd->otp_user_nvmem);
@@ -1187,7 +1246,7 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 	}
 
 	if (ret && device_is_registered(&mtd->dev)) {
-		err = del_mtd_device(mtd);
+		err = __del_mtd_device(mtd);
 		if (err)
 			pr_err("Error when deleting MTD device (%d)\n", err);
 	}
@@ -1206,6 +1265,11 @@ int mtd_device_unregister(struct mtd_info *master)
 {
 	int err;
 
+	if (!master->master.partitions_initialized)
+		return 0;
+
+	mtd_set_partition_updates(master, false);
+
 	if (master->_reboot) {
 		unregister_reboot_notifier(&master->reboot_notifier);
 		memset(&master->reboot_notifier, 0, sizeof(master->reboot_notifier));
@@ -1219,14 +1283,7 @@ int mtd_device_unregister(struct mtd_info *master)
 		if (err)
 			return err;
 	}
-	err = del_mtd_partitions(master);
-	if (err)
-		return err;
-
-	if (!device_is_registered(&master->dev))
-		return 0;
-
-	return del_mtd_device(master);
+	return mtd_del_master(master);
 }
 EXPORT_SYMBOL_GPL(mtd_device_unregister);
 
diff --git a/drivers/mtd/mtdcore.h b/drivers/mtd/mtdcore.h
index b014861a06a6..caf359f8c21d 100644
--- a/drivers/mtd/mtdcore.h
+++ b/drivers/mtd/mtdcore.h
@@ -12,6 +12,9 @@ int __must_check add_mtd_device(struct mtd_info *mtd);
 int del_mtd_device(struct mtd_info *mtd);
 int add_mtd_partitions(struct mtd_info *, const struct mtd_partition *, int);
 int del_mtd_partitions(struct mtd_info *);
+int mtd_add_partition_locked(struct mtd_info *parent, const char *name,
+			     long long offset, long long length);
+int mtd_del_partition_locked(struct mtd_info *mtd, int partno);
 void release_mtd_partition(struct mtd_info *mtd);
 
 struct mtd_partitions;
diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index ddded0dbe77e..3810740f783c 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -246,8 +246,8 @@ static int mtd_add_partition_attrs(struct mtd_info *new)
 	return ret;
 }
 
-int mtd_add_partition(struct mtd_info *parent, const char *name,
-		      long long offset, long long length)
+int mtd_add_partition_locked(struct mtd_info *parent, const char *name,
+			     long long offset, long long length)
 {
 	struct mtd_info *master = mtd_get_master(parent);
 	u64 parent_size = mtd_is_partition(parent) ?
@@ -256,6 +256,10 @@ int mtd_add_partition(struct mtd_info *parent, const char *name,
 	struct mtd_info *child;
 	int ret = 0;
 
+	lockdep_assert_held(&master->master.chrdev_lock);
+	if (!master->master.partition_updates_allowed)
+		return -ENODEV;
+
 	/* the direct offset is expected */
 	if (offset == MTDPART_OFS_APPEND ||
 	    offset == MTDPART_OFS_NXTBLK ||
@@ -303,6 +307,15 @@ int mtd_add_partition(struct mtd_info *parent, const char *name,
 
 	return ret;
 }
+
+int mtd_add_partition(struct mtd_info *parent, const char *name,
+		      long long offset, long long length)
+{
+	struct mtd_info *master = mtd_get_master(parent);
+
+	guard(mutex)(&master->master.chrdev_lock);
+	return mtd_add_partition_locked(parent, name, offset, length);
+}
 EXPORT_SYMBOL_GPL(mtd_add_partition);
 
 /**
@@ -374,11 +387,15 @@ int del_mtd_partitions(struct mtd_info *mtd)
 	return ret;
 }
 
-int mtd_del_partition(struct mtd_info *mtd, int partno)
+int mtd_del_partition_locked(struct mtd_info *mtd, int partno)
 {
 	struct mtd_info *child, *master = mtd_get_master(mtd);
 	int ret = -EINVAL;
 
+	lockdep_assert_held(&master->master.chrdev_lock);
+	if (!master->master.partition_updates_allowed)
+		return -ENODEV;
+
 	mutex_lock(&master->master.partitions_lock);
 	list_for_each_entry(child, &mtd->partitions, part.node) {
 		if (child->index == partno) {
@@ -390,6 +407,14 @@ int mtd_del_partition(struct mtd_info *mtd, int partno)
 
 	return ret;
 }
+
+int mtd_del_partition(struct mtd_info *mtd, int partno)
+{
+	struct mtd_info *master = mtd_get_master(mtd);
+
+	guard(mutex)(&master->master.chrdev_lock);
+	return mtd_del_partition_locked(mtd, partno);
+}
 EXPORT_SYMBOL_GPL(mtd_del_partition);
 
 /*
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 8d10d9d2e830..29ea70e76de0 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -223,7 +223,11 @@ struct mtd_part {
  * @partitions_lock: lock protecting accesses to the partition list. Protects
  *		     not only the master partition list, but also all
  *		     sub-partitions.
+ * @chrdev_lock: serializes character-device ioctls and dynamic partition updates
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @partitions_initialized: the partition list and its locks have been initialized
+ * @partition_updates_allowed: dynamic updates are allowed after registration;
+ *			       protected by chrdev_lock
  *
  * This struct is embedded in mtd_info and contains master-specific
  * properties/fields. The master is the root MTD device from the MTD partition
@@ -233,6 +237,8 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	bool partitions_initialized;
+	bool partition_updates_allowed;
 };
 
 struct mtd_info {

---
base-commit: 14b6830335eb6d70dec7a235094d66c22d38eb07
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/fixes
change-id: 20261108-submit-mtd-partition-publication-v1-4629be94d7e6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

