Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544370;
	b=1HZU3iHZM5gzurIFdHX57oBy9XCcQ0v2AUDKMIhbEqKb5UaPLofgk4g3phDNkKZUFr6Z
	 HHXtAJrhgPSTTutn01V310OMztrZ1EUb9EQBaYTYo7P3/oYrBTaJLhKEFc55EmIWvutYX
	 5i5W1Supeg81GR6sIVD93qK0KmXsOnsT8zNsd0n8X/gMAgh6YLVj9fv99HcPAikJji1Gm
	 ox01D4adHlU6zaCrx2BW40qQCzlUbHwFvg5VGcdcxf1K946KETDlkEhLdM9XOV8SeYf3g
	 0inUjGAj9Rubs03bB0bvQwuNlKv1ZmJenlDRTUP7gxosZxT/VOdO8j0+1XyhIN+9eqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544370;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HTq0jLYKc5zZrbZsfKJoM2RygLxX+92FKcYjUAT19vc=;
	b=5tpJFI7UjtJi4DNqb5M1jclcWDeWOnkVXGH/Ajav+uSsY/vBGi9RkruJgdJqLV/QWD4R
	 8/UMF7N/6yqVhGGRBHjLPew+2DTyZ4yCqaygAhNEC/xIj5a2UJQWBbF+O+g1NcZkmassu
	 ZSVxdG8l8KrATPFr1iAZiS8/WJxfqC8a3JO3NSeA++fZErNVu6dN8EWv7TpWAfZGHD0Ql
	 E1dgF+Afj1fR5RW1uV96rJuZd9fnE2tLIvcfnxCFbqqBHH6WfY1eSQkCGGiOxbl+VWw4N
	 knbc0E/XWL8ekDQkFjLqncEbb7hU5lhrG42eGBwQm/eO1wo9mUrwmVThuKRAS8sgJvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Qibojwrj;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E4D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Qibojwrj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=HT
	q0jLYKc5zZrbZsfKJoM2RygLxX+92FKcYjUAT19vc=; b=Qibojwrjxt+aJ0zr8F
	LloN8MHjvZh0vdITzLOKZXQlxZBjLnT2YS717wrtMqlyeMVKzusZtG3Rh+jDNX5i
	C5QWaIVF67GP1dQN8rN/EJ0MgtsFSQmHg8PKOormOGPGhv9906bO9LDhbYvGBVcb
	9/8CUve5T7uR0O3V6bjx6r1Bw=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3h2HZmzNrT4UzRg--.42046S2;
	Tue, 29 Dec 2026 19:39:05 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: andy@kernel.org
Cc: geert@linux-m68k.org,
	lhfff@tju.edu.cn,
	linux-kernel@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] auxdisplay: line-display: serialize concurrent message updates
Date: Tue, 29 Dec 2026 11:39:05 +0000
Message-Id: <20261229113905.943432-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3h2HZmzNrT4UzRg--.42046S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuFWrWr48Gr43tryUWry3Arb_yoW7Gw43pF
	4UtF98KrW8JFs7Zry5Cw1UWF1Ygw18KFyUAw4rKa4ay3W8JFW3tF12qa45Cr4rJFyUC34x
	tF4jgr4DCF4rJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piID7cUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RrE0mszm9rukAAA3a

Concurrent writes to the message attribute can race in
linedisp_set_message(). Each call stops the scroll timer, but that does not
serialize two writers; both can free the same message, and message_show()
can read the string while another writer frees it.

Serialize message updates and reads with a mutex. Use the same mutex when
changing or reading the scroll rate so message and timer state stay
consistent.

Fixes: 7e76aece6f03 ("auxdisplay: Extract character line display core support")
---

Tested: KASAN x86_64: the baseline reported a double-free in linedisp_set_message() during 30,000 concurrent message store/read iterations. The patched driver completed all iterations without a KASAN report.
Reproduction: https://gist.github.com/shaos26/73ec247aae7586b92d0f4cad9346bf0a

 drivers/auxdisplay/line-display.c | 32 +++++++++++++++++++++++++-------
 drivers/auxdisplay/line-display.h |  3 +++
 2 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/auxdisplay/line-display.c b/drivers/auxdisplay/line-display.c
index 8bedf4214b6e..8c881507b19e 100644
--- a/drivers/auxdisplay/line-display.c
+++ b/drivers/auxdisplay/line-display.c
@@ -219,13 +219,13 @@ static int linedisp_display(struct linedisp *linedisp, const char *msg, ssize_t
 {
 	int err;
 
+	mutex_lock(&linedisp->mutex);
 	err = linedisp_set_message(linedisp, msg, count);
-	if (err)
-		return err;
-
-	linedisp_update(linedisp);
+	if (!err)
+		linedisp_update(linedisp);
+	mutex_unlock(&linedisp->mutex);
 
-	return 0;
+	return err;
 }
 
 /**
@@ -243,8 +243,13 @@ static ssize_t message_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
 	struct linedisp *linedisp = to_linedisp(dev);
+	ssize_t ret;
 
-	return sysfs_emit(buf, "%s\n", linedisp->message);
+	mutex_lock(&linedisp->mutex);
+	ret = sysfs_emit(buf, "%s\n", linedisp->message);
+	mutex_unlock(&linedisp->mutex);
+
+	return ret;
 }
 
 /**
@@ -284,8 +289,13 @@ static ssize_t scroll_step_ms_show(struct device *dev,
 				   struct device_attribute *attr, char *buf)
 {
 	struct linedisp *linedisp = to_linedisp(dev);
+	ssize_t ret;
+
+	mutex_lock(&linedisp->mutex);
+	ret = sysfs_emit(buf, "%u\n", jiffies_to_msecs(linedisp->scroll_rate));
+	mutex_unlock(&linedisp->mutex);
 
-	return sysfs_emit(buf, "%u\n", jiffies_to_msecs(linedisp->scroll_rate));
+	return ret;
 }
 
 static ssize_t scroll_step_ms_store(struct device *dev,
@@ -300,12 +310,14 @@ static ssize_t scroll_step_ms_store(struct device *dev,
 	if (err)
 		return err;
 
+	mutex_lock(&linedisp->mutex);
 	timer_delete_sync(&linedisp->timer);
 
 	linedisp->scroll_rate = msecs_to_jiffies(ms);
 
 	if (should_scroll(linedisp))
 		linedisp_scroll(&linedisp->timer);
+	mutex_unlock(&linedisp->mutex);
 
 	return count;
 }
@@ -459,6 +471,7 @@ int linedisp_attach(struct linedisp *linedisp, struct device *dev,
 	int err;
 
 	memset(linedisp, 0, sizeof(*linedisp));
+	mutex_init(&linedisp->mutex);
 	linedisp->ops = ops;
 	linedisp->num_chars = num_chars;
 	linedisp->scroll_rate = DEFAULT_SCROLL_RATE;
@@ -489,7 +502,9 @@ int linedisp_attach(struct linedisp *linedisp, struct device *dev,
 		goto out_del_attach;
 
 	/* display the prepared default message */
+	mutex_lock(&linedisp->mutex);
 	linedisp_update(linedisp);
+	mutex_unlock(&linedisp->mutex);
 
 	return 0;
 
@@ -546,6 +561,7 @@ int linedisp_register(struct linedisp *linedisp, struct device *parent,
 	int err;
 
 	memset(linedisp, 0, sizeof(*linedisp));
+	mutex_init(&linedisp->mutex);
 	linedisp->dev.parent = parent;
 	linedisp->dev.type = &linedisp_type;
 	linedisp->ops = ops;
@@ -586,7 +602,9 @@ int linedisp_register(struct linedisp *linedisp, struct device *parent,
 		goto out_del_attach;
 
 	/* display the prepared default message */
+	mutex_lock(&linedisp->mutex);
 	linedisp_update(linedisp);
+	mutex_unlock(&linedisp->mutex);
 
 	return 0;
 
diff --git a/drivers/auxdisplay/line-display.h b/drivers/auxdisplay/line-display.h
index 36853b639711..18aa92172f8d 100644
--- a/drivers/auxdisplay/line-display.h
+++ b/drivers/auxdisplay/line-display.h
@@ -13,6 +13,7 @@
 #define _LINEDISP_H
 
 #include <linux/device.h>
+#include <linux/mutex.h>
 #include <linux/timer_types.h>
 
 #include <linux/map_to_7segment.h>
@@ -59,6 +60,7 @@ struct linedisp_ops {
  * struct linedisp - character line display private data structure
  * @dev: the line display device
  * @timer: timer used to implement scrolling
+ * @mutex: serializes sysfs access to the message and scroll settings
  * @ops: character line display operations
  * @buf: pointer to the buffer for the string currently displayed
  * @message: the full message to display or scroll on the display
@@ -71,6 +73,7 @@ struct linedisp_ops {
 struct linedisp {
 	struct device dev;
 	struct timer_list timer;
+	struct mutex mutex; /* serializes message and scroll state */
 	const struct linedisp_ops *ops;
 	struct linedisp_map *map;
 	char *buf;

