Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202523;
	b=nSoMs8WFW/w4IoExF3NrVErDw5MWBkRA3Rjj4bB9vfzrAAI0XNoWOO6nxOB3xwqSnKCf
	 FK8m2jmXjR+s8sNFwcw7NkP3JDpRC/IAyipUWlhFw/suaDG/6iiEzAuRbMgxvNlzbR6Ko
	 dqhIgG+BhZUjK7VTXRub6irAebw7iAmEpbpPh4I9PoshRyT68jB1upTtpVN5rJyYML1pN
	 aDGo2UnIZsFDvahu1dyrABW5f3uEW2Ni2MzISgBGIhOoryXTSgSYKe61cIK4uT55jaHMk
	 9kCkvI0eadSNQnT4lRc2Txe3IJB1655ZIX3LYk2NJFLz7/mH6RwcdAs8ryiqAY3Ob1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QowEAVZrJZnkjFIkc81x9ildO5JRw7YvMQIaBSY9aNM=;
	b=lza21QhtW7WgSJ5f+w7RCCtvfYOJklVcK90OCCiLFn6LjxyHVY0mmRjEb/4ynBne2jKx
	 Hl9HvIgFPJb0FIaGkwezTMrdTIMdCmpyuxyVAgupUCDIrm9DptdyiZluzSWn1gj/3rwoX
	 kRojLqH6tC+f84RMIZyYCx+hzU/cvGoOIduYn2DtOV+yy+aajxjceoJ6U+C6yYajMdAxw
	 3AphCQkCoWLUfK9aixDK1QYr1ZrXMuPAaGTwO2M5x+TxZzc7iPvr/8gvfQjL3ljXNLRO5
	 +dvf00lZX/O2RjsaChHp3vxFO5MWnl/gvl7p14pDkpd6lwJPdCqGH1RDbGfZJIwooyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XawnReuu;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B2E606A32A;
	Wed,  2 Dec 2026 09:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B2E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XawnReuu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796202523; x=1827738523;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QowEAVZrJZnkjFIkc81x9ildO5JRw7YvMQIaBSY9aNM=;
  b=XawnReuuw4boD5o4JBBvSwkIVO8JyEIlUFElrprOz7O5pubvvzjSmoH0
   +0UoJct4/kn03jRwXHV/VS6PXzhKkGWcqzOYwChCm/Yq5pPDgYxdz6uAu
   HAnjQdZKFYqlsk34BxG70cCRpll1jRLzsPq6Jxd3u897qPg89PXBgTJvQ
   nkMinZgl3Hoz4e4ZfHBTHVrHLvqmzJ1Q4FhBNk2S6Sv3p1VpymX9iPQ3r
   V2nqOtRweVU/aw6B7pDii1XSRvVw9Z8OR4yJ5GOeaR5YF/0VOjo3j/F0B
   NFVRt7WyCIAiHDRzR7t7r/b+JxoZTEOkC/QBpIzU+MLFK0I+qH1RKIZcZ
   g==;
X-CSE-ConnectionGUID: 5mppAl+fRXu5ZluA5MLtXQ==
X-CSE-MsgGUID: rExtr5MgQIyc3RPDNMtM2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5133601"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5133601"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 01:08:43 -0800
X-CSE-ConnectionGUID: jsLczdyQQaiCSCl8NZuxMQ==
X-CSE-MsgGUID: jNnOBP6kSKa8O7HR7PPh9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13989184"
Received: from faizal-nuc12wski7.png.intel.com ([10.107.255.69])
  by fmviesa001.fm.intel.com with ESMTP; 02 Dec 2026 01:08:40 -0800
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
To: Rodolfo Giometti <giometti@enneenne.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	david.zage@intel.com,
	weifeng.voon@intel.com,
	hong.aun.looi@intel.com,
	christopher.s.hall@intel.com,
	khai.wen.tan@intel.com,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 1/4] pps: generators: synchronize sysfs and registration failure
Date: Thu,  3 Dec 2026 01:21:55 +0800
Message-ID: <20261202172254.1188109-2-khai.wen.tan@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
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

From: Voon Weifeng <weifeng.voon@intel.com>

Serialize sysfs callbacks with ioctls and source removal using the
existing info lock. Reject opens and report a hangup after removal.

If cdev_device_add() fails after making the character device available,
stop the generator, invalidate its driver info and wake event readers
before releasing the device.

Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
---
 drivers/pps/generators/pps_gen.c | 20 ++++++++++++++++++--
 drivers/pps/generators/sysfs.c   | 27 +++++++++++++++++++++++----
 2 files changed, 41 insertions(+), 6 deletions(-)

diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
index 474e17c36458..8f68061b8698 100644
--- a/drivers/pps/generators/pps_gen.c
+++ b/drivers/pps/generators/pps_gen.c
@@ -42,6 +42,8 @@ static __poll_t pps_gen_cdev_poll(struct file *file, poll_table *wait)
 	struct pps_gen_device *pps_gen = file->private_data;
 
 	poll_wait(file, &pps_gen->queue, wait);
+	if (!READ_ONCE(pps_gen->info))
+		return EPOLLHUP | EPOLLERR;
 	return EPOLLIN | EPOLLRDNORM;
 }
 
@@ -134,10 +136,18 @@ static int pps_gen_cdev_open(struct inode *inode, struct file *file)
 {
 	struct pps_gen_device *pps_gen = container_of(inode->i_cdev,
 				struct pps_gen_device, cdev);
+	int ret = 0;
 
 	get_device(&pps_gen->dev);
-	file->private_data = pps_gen;
-	return 0;
+	mutex_lock(&pps_gen->info_lock);
+	if (pps_gen->info)
+		file->private_data = pps_gen;
+	else
+		ret = -ENODEV;
+	mutex_unlock(&pps_gen->info_lock);
+	if (ret)
+		put_device(&pps_gen->dev);
+	return ret;
 }
 
 static int pps_gen_cdev_release(struct inode *inode, struct file *file)
@@ -209,6 +219,12 @@ static int pps_gen_register_cdev(struct pps_gen_device *pps_gen)
 	if (err) {
 		pr_err("failed to add char device %d:%d\n",
 				MAJOR(pps_gen_devt), pps_gen->id);
+		mutex_lock(&pps_gen->info_lock);
+		if (pps_gen->enabled)
+			pps_gen->info->enable(pps_gen, false);
+		WRITE_ONCE(pps_gen->info, NULL);
+		mutex_unlock(&pps_gen->info_lock);
+		wake_up_interruptible_all(&pps_gen->queue);
 		goto put_dev;
 	}
 
diff --git a/drivers/pps/generators/sysfs.c b/drivers/pps/generators/sysfs.c
index 6d6bc0006fea..43d833383fe9 100644
--- a/drivers/pps/generators/sysfs.c
+++ b/drivers/pps/generators/sysfs.c
@@ -18,8 +18,15 @@ static ssize_t system_show(struct device *dev, struct device_attribute *attr,
 				char *buf)
 {
 	struct pps_gen_device *pps_gen = dev_get_drvdata(dev);
+	ssize_t ret;
 
-	return sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
+	mutex_lock(&pps_gen->info_lock);
+	if (pps_gen->info)
+		ret = sysfs_emit(buf, "%d\n", pps_gen->info->use_system_clock);
+	else
+		ret = -ENODEV;
+	mutex_unlock(&pps_gen->info_lock);
+	return ret;
 }
 static DEVICE_ATTR_RO(system);
 
@@ -30,7 +37,12 @@ static ssize_t time_show(struct device *dev, struct device_attribute *attr,
 	struct timespec64 time;
 	int ret;
 
-	ret = pps_gen->info->get_time(pps_gen, &time);
+	mutex_lock(&pps_gen->info_lock);
+	if (pps_gen->info)
+		ret = pps_gen->info->get_time(pps_gen, &time);
+	else
+		ret = -ENODEV;
+	mutex_unlock(&pps_gen->info_lock);
 	if (ret)
 		return ret;
 
@@ -49,10 +61,17 @@ static ssize_t enable_store(struct device *dev, struct device_attribute *attr,
 	if (ret)
 		return ret;
 
-	ret = pps_gen->info->enable(pps_gen, status);
+	mutex_lock(&pps_gen->info_lock);
+	if (pps_gen->info) {
+		ret = pps_gen->info->enable(pps_gen, status);
+		if (!ret)
+			pps_gen->enabled = status;
+	} else {
+		ret = -ENODEV;
+	}
+	mutex_unlock(&pps_gen->info_lock);
 	if (ret)
 		return ret;
-	pps_gen->enabled = status;
 
 	return count;
 }
-- 
2.43.0

