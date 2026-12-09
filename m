Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791270;
	b=iRasQaDBZkmpRLci96AID6GCdlfsDHRNOFvGvahrSHo8yGjwxzcUS/WIOCd7pH0UnWPX
	 XgQmDhUR1Zxjd6sb1M3Fcvdj5zL9TifRPVZegcvqSg1gCttZlkHVdbIPSU+WKzkyPyoEt
	 wI9r/7i2lBr3qT5dMPaiA8OyUVDe/iv5GpHrgBM4L8NVky/VvIH0+TWs9G/P5CCTZaLlq
	 mHLEHhug2bS5/6Vnw1jAciuoAdsWR6a8UTvzPRuFc7c+mXi+Jbb0FA4SUP74rTp3VhhcH
	 3p3RN5ADanaI7EoDSOdFZHey+UwRFuGhUCwpAKPyrtLUCyi7MeUJwEqXNpQZJhAt3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qru+f3PH8XkuaM9Q4O4BlDe8MHdQ6SGzW3k99o65qWM=;
	b=vrQbwxxFpPVygnJVxolLBsmdvWwS0ZchUL/VTRg/tMo9qPMpi9FXmSdNktExrXJT2hzQ
	 PpKwyq2QDZegJdQxnj8u0bbelHQRBjvhIjhkDvrT0ssR2Up660ERI8N6cZv87npZhoHJE
	 kRHc/Oi/iXwt6hRApYVoa7sbA6J+2RS95UHKkPJcsa7O0DEr0SpH5+Qs6Q15Dgf3unb9N
	 /yBLrnjLM54Dba0wbgAAT3HK2/3mHYtqWUb9OwcX0tmoK86JjhhdA2/Bg9IL+4xT+hQK6
	 D2Ea+0cVVy5kU7jT//MvqXqoqVa2tRLkqwEiqzOBLd2/AmpnmIS+me3xnJrfNEszKnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2oxJdgY;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88C3606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C88C3606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2oxJdgY
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48ed188ee81so268850fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791269; x=1797396069; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qru+f3PH8XkuaM9Q4O4BlDe8MHdQ6SGzW3k99o65qWM=;
        b=t2oxJdgYZzrwNNjyqDbiLnpV/CaO2ppS9RD2SY6VSGt9ZFeSYMmNm7ebaG4nwg+u+d
         yTNTXiMucv9+qyHn4zDy1XwHKh/ELnhIfuc2j4Q0s/rIl13+n43PmVJUx6CI4/Kh4PIm
         x7A3eC4MQFW9f9dqvN7C/ZvbZ5n/3JpGyeAsT4EzBYRdED6BEHcdJwEuktKipIgIv79C
         TuXIO2q49D79Op5TPX6KiHppYgKRExHB/OBpL3KQuPTwwECfhj9yvHhdqBfOuTbS8h5T
         wW2akLo3x9d3zZCzgNwMTY1Lk/pwTEB9lrqSNJ/te0+gxRZ8u3rtA03Jp8PwxbEexjms
         EDcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791269; x=1797396069;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qru+f3PH8XkuaM9Q4O4BlDe8MHdQ6SGzW3k99o65qWM=;
        b=im9jywZuCQgMXyjZ4Nm74a9SPFh/P2qfiED+YO0pe1czh2jzEwy3C1KM6RG7D4fCJ8
         JrqiA0hR+p8HxVTtOlczW9zd8uMa3bdE5baI4wAZpvBa6XU8bmjIj/8tv3l2duIUwNL6
         Aqsw1lZ5UukWNtMVZ3TOZCQT4AXkFbnwwqElq0SxUA3hnIWY2AAePqP8HgSzrsYFSnEb
         Cl+dCHCsRfFSrMPfDsV2Kb+gR5om8Gff82C/syrjv2ec/kmPxyqXNZQi7mjgHVc2/ZUs
         58EA57+tlZV4fzHeDvBRBzRQwQVhNNnApgQfkarvmFS6vWM+QRMx260mOWwhKI8A0VDs
         OWAg==
X-Forwarded-Encrypted: i=1; AL+hErELRJyj2lmVybwBh8u4suN459Y9MpJL+2/OtrOwRQtR3XaVPGJZbe7CIE+LQdhJwVnjUVp59aHuBbmHTiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFav3ouWijOknk1spu69M2M5VUQeXVBVPM/fZHzED2w1v7xJodL
	0urjx1yVObLsGOg/NyKZBTP/lBHo2Q2Mz4bpBmgzsIwumI1D0wRt1GeR
X-Gm-Gg: AZFdTZcCTNhCUUeEwICsaWt1UdxwcjfZ76xRJ8OAYP0XRowijK43PucIpy6OpjVjnXM
	J1ZdpCe/ZZga2/my/H8q5cXddxhoR9UcontnemkW4L+2fofyJbDnvkMfOB6TZNXK2spquXbyyhW
	7/8gQrkafESfeMlvsIi/S5gmMxve9TrBrZjoDEoXA4qeImqHTbvQLJeaJzx6JUikN4lFuRM6tu5
	3h08yqwb8T57W7S5wjXVKTi7bjWCIo3thuYO3w/X1TT+HC5EWuWOpYkJGFjfnH6ONI55Wd335d2
	g7eg0EejpSrVxluObVtUXEk8eZzxFIEFKBX5DeKZ6DyWb4T/UlPy0+f1O9FjcZySy57ZolCJSvp
	+9JnKZ3KXF7ENXrLqFU15hgqCS7RnSkWOSK22gSWOESGoLwWLrqPcKMguAbL9yYw8Uq+OggZaPT
	nI4BZ9QmA3y1yaKLAyWyUtde72fpYPyYheFVe17u1cHgUd3ngRru/dzeiVbsR1zAwT9qLVWQJA2
	2eiKvpQnq/h9DtDvlM42jmMEc0zlu045CYM7vXgy2R/waDnsdeIhaZU3goMSlitGjMd7U2M+UDg
	8agv/lgzEAp9d8V3040iGLVoTUxyK0CY8M59ve8mD94NwWZsHYdP3DoGEjuQcOcvbZjDdHVyPIR
	3lOnYYKTe5z8/gOsaenLtbQhnIpzSwuDYOt27WdHY9dBFS0BOdYLW7Y6IQH691xLKDvboL0iI9G
	nAWgu9rovVw2auVv6mDF5nUtsNyVu5g6HxcDusfdmN4Cbo+pfvh18sQHQ=
X-Received: by 2002:a05:6870:7192:b0:493:5dc4:e58e with SMTP id 586e51a60fabf-4f514871180mr876473fac.37.1796791268728;
        Tue, 08 Dec 2026 20:41:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 21:40:59 -0700
Subject: [PATCH v4 1/3] mtd: serialize dynamic partition registration with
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
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If a BLKPG partition update runs while the flash driver is being
removed, a new partition can stay registered after the driver frees the
master, or removal can free it while the ioctl is still adding its sysfs
files.

mtd_add_partition() links the partition into the master's list before
registering it and adding those files. Removal can unlink it before it
is registered, leaving the ioctl to register it afterwards, or delete
it before the files are added. An update that starts after removal has
deleted the existing partitions is not refused either. With
CONFIG_MTD_PARTITIONED_MASTER, a partition added while the master's
partitions are still being parsed can be left behind in the same way
if registration then fails.

Accept BLKPG updates only after mtd_device_parse_register() has
succeeded and until mtd_device_unregister() starts. The native and
compat ioctls hold the master's chrdev_lock across BLKPG and every other
command, so removal takes that lock to wait for an ioctl in progress on
the master or its partitions, then refuses new updates with -ENODEV.

Fixes: 5daa7b21496a ("mtd: prepare partition add and del functions for ioctl requests")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c   | 5 +++++
 drivers/mtd/mtdcore.c   | 9 +++++++++
 include/linux/mtd/mtd.h | 4 ++++
 3 files changed, 18 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac7293..5bde1973559c 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -541,6 +541,7 @@ static int get_oobinfo(struct mtd_info *mtd, struct nand_oobinfo *to)
 static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 			       struct blkpg_ioctl_arg *arg)
 {
+	struct mtd_info *master = mtd_get_master(mtd);
 	struct blkpg_partition p;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -549,6 +550,10 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 	if (copy_from_user(&p, arg->data, sizeof(p)))
 		return -EFAULT;
 
+	lockdep_assert_held(&master->master.chrdev_lock);
+	if (!master->master.partition_updates_allowed)
+		return -ENODEV;
+
 	switch (arg->op) {
 	case BLKPG_ADD_PARTITION:
 
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8..3033e19ae35a 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1180,6 +1180,10 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 		register_reboot_notifier(&mtd->reboot_notifier);
 	}
 
+	mutex_lock(&mtd->master.chrdev_lock);
+	mtd->master.partition_updates_allowed = true;
+	mutex_unlock(&mtd->master.chrdev_lock);
+
 out:
 	if (ret) {
 		nvmem_unregister(mtd->otp_user_nvmem);
@@ -1206,6 +1210,11 @@ int mtd_device_unregister(struct mtd_info *master)
 {
 	int err;
 
+	/* BLKPG runs under chrdev_lock: let it finish and refuse new updates */
+	mutex_lock(&master->master.chrdev_lock);
+	master->master.partition_updates_allowed = false;
+	mutex_unlock(&master->master.chrdev_lock);
+
 	if (master->_reboot) {
 		unregister_reboot_notifier(&master->reboot_notifier);
 		memset(&master->reboot_notifier, 0, sizeof(master->reboot_notifier));
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 8d10d9d2e830..f08cc9d5497e 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,9 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @partition_updates_allowed: set while BLKPG may add or delete partitions,
+ *			       from successful registration until removal
+ *			       starts. Protected by chrdev_lock.
  *
  * This struct is embedded in mtd_info and contains master-specific
  * properties/fields. The master is the root MTD device from the MTD partition
@@ -233,6 +236,7 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	bool partition_updates_allowed;
 };
 
 struct mtd_info {

-- 
2.53.0

