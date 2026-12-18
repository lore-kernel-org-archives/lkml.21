Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593327;
	b=nU2dAYfdLzYZQy75spKHI6PbX6fxSEuPa+pxxVSKFTxoi7HgL/quyqVoogyeLJtE2Ksm
	 egMTU9B/SvJcuFHC2d3ivrYVmpMpqnHq8A+wDg0U4PkADTTr7mbSDCBoMlTZFqAkNddbn
	 fuu9ivRYo0xqbVJCKwn6ZP33xe8HRKZOaoRGo6Qf0xKz4NvOURn4Ds2123tzl/K6NIJ0z
	 gAFRvxUHxiYzgQHo1YndKt50sge5oRUGTw0xAatcRiWk6kIkprWHh1laHMq1/mP4dF7tj
	 6PHTZnl5zbGrn5TlCvaI9VRH7s9E7We+r1i+X7ZEFfRv53U+Zn+lOfhw0rnnKxdrpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GMxHQspQ512ERBNl2ciRmiUljyEuOo07EVIqEg9zU50=;
	b=YqQsLQJ+nrOkLuQ/4hqAs3jKl4A3dXlsKIb2ctZya6111a80Pk4TEdipRMESFWuLjN5A
	 Z4MA4vikONFff0JyHcNwkfkHSFVHrxty9mPGzwCgn2jZv1uP+LSOkZFlKuc0hcIXQoq5U
	 Lhawi9v25+Vnpz+qpyx4PO8jE1+j58kTCuA2BfkRfkZCfk5ytbSin7n7n7ABC8oFelbug
	 N0w+M4lRitVGcFgw/NN/no1/unY3BGK3Q7BnswSGk6LqaJzAltCrzrxwVTN6KaRbQVn2M
	 ewG4bRgBBQFH6m652NNrccyUC6yCn/QuYhsabOm00pS7gggj3TcJbxHNiIGHe3nEp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lDuIAyQ3;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF1B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF1B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lDuIAyQ3
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so5209943eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797593325; x=1798198125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GMxHQspQ512ERBNl2ciRmiUljyEuOo07EVIqEg9zU50=;
        b=lDuIAyQ3Vk3DPRCd3lsRmo2yy0t1a32+tW6upgidSYpTPbixP44t1BJqQVJipuIMuv
         qy36z8QrsTiIs6uPHXEijr8zUXJP/+lvjkDh4FTXMlETrGPtJlPs1EfYcp9uPV3dnIYl
         eF3vTiTcwlF3JVN1G71j+wez+XIJRTHYRVaS8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593325; x=1798198125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMxHQspQ512ERBNl2ciRmiUljyEuOo07EVIqEg9zU50=;
        b=TcOVGFJhq10e5RyCR3cST2veS7LbofdTLB34sIaKYCgsa1PO3kzrvj1Agst9K2y+SM
         RmqBqR3PlaULsaHXrtnP6mknT4mxFFG7Vs+GRyGPB8E2TQPk+NAc1YqhHJThd3MBlZae
         G70+JqtlokWorEfqKJARuCugGSydEjEzFRqwECitoZOWZSkvM0S6QjzruVGoPBH3cmL8
         Ux487sWa8bmFaYJd1nUbezx7mGZgo9V1uUKXkctR+2x3Aar2ZTFBLoIKBoAze5CA8HHt
         yvhsFoLTftK5fpvVH3Mduuu+0GP1/WDPzKrJ/n/DolWNpNjfTuByVivU7o5s/piRoS+1
         HWIQ==
X-Forwarded-Encrypted: i=1; AL+hErH4JbAAAEuACX1BRW9BCadV/GUmChDEqbvfeCgqPP7IYGXsWTcMVZCw9VbWFxXkl6oPrpcxGpc6DVecfKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyoEEsQNC4k3OCKLfiruDpgAfr/GyYS3bzrEGPunE0Vi5TvD77
	sX/wRxouCGsbw5Tpwd5PyPygDPrNPna4tUpwdBZxfl694dUvgcIbFKmaxKmwsT40HQ==
X-Gm-Gg: AZFdTZfLVnP1++TDqmSWB8bRvdEQe+sgsr6ckbLPK/1ZVn8+Aan9t5r6C+dMDLwuMhD
	PMrEDWDKivRqkYzddGKIA2hgLXWZpeyi/Xg0GxmlF/AOGk/U+yJ9MIuV1iKzZdtqu0ZrF4NY/uz
	rxLt5BBikpYGaNh9M7um/R3SB+iSTw/M6JfOidIlrzVOWVOf7Ita+z467eKYYXh14XSWj2MWE3w
	abrGy+rIjRpmOqWZ6lv6eZbvWuU+aXE/Ae3ZVmMrDRnwvRu1ok2fPE9A1hIY7FPiheUxW0LgjnF
	bpZc3gqDq1Gv7Y+bd1Pdd4iRp+R200JcvPAeZRM+L2pjk+iW37CSBTopJARFIxP+VzyISo/VUa/
	KZDYxvnCdfLcQjjkPN2UTmej6iSqPCogPwAAtkX+UM2cwjHIUWScUAnNsEFhqaC/bWQmq8H1khC
	cYMLFUHCtqbJNESDkSrfEdCBeY70CXsr8cvA3SpmGUf7zj9kV7aqvpfleNmtAkpSxBGyUuTGjy0
	xQGhWAhj8G+qnR3i0m4sc3h42gqkTOMj/ep42Mp2sh05QSKH5J09N00T7BEpK1AQ1AQnHz1RA0U
	2SRTfNimnIuSi+nAHse9NVUAz7PHwoRD5FhUWgqJoNS8chYITBX9c2nHDabyHR8KK4HKi9OwCFY
	irGuyL4GNW4m23LoUtS4ynTBSo2KGG7FNimVuSCqFErg=
X-Received: by 2002:a05:7300:a286:b0:387:4975:eb1a with SMTP id 5a478bee46e88-38a7266475dmr6622348eec.29.1797593325021;
        Fri, 18 Dec 2026 03:28:45 -0800 (PST)
Received: from localhost (224.57.158.34.bc.googleusercontent.com. [34.158.57.224])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b7841d8409sm24393273c88.12.2026.12.18.03.28.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:28:44 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] usb: core: sysfs: return -ERESTARTSYS when device lock is interrupted
Date: Fri, 18 Dec 2026 11:28:38 +0000
Message-ID: <20261218112838.3341286-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

USB sysfs attribute callbacks that acquire the device lock via
usb_lock_device_interruptible() or device_lock_interruptible()
currently return -EINTR when interrupted.

When a userspace process (such as usbguard-daemon) is blocked waiting
for the device lock while another thread (such as hub_event()) holds
it, entering suspend freezes userspace and interrupts
mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
restarting the syscall after resume, causing userspace to fail with
EINTR instead of transparently retrying on thaw.

Return -ERESTARTSYS so interrupted sysfs reads and writes can be
restarted automatically on resume (or converted to -EINTR on syscall
exit if an un-restarted user signal is pending).

Fixes: 7dd9cba5bb90 ("usb: sysfs: make locking interruptible")
Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_read()")
Cc: stable@vger.kernel.org
Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
v1 -> v2:
- Include all 13 -EINTR -> -ERESTARTSYS changes (v1 accidentally only
  exported the follow-up macro backslash alignment commit).
  
 drivers/usb/core/sysfs.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
index d22dc78457d79..9afea42726fe0 100644
--- a/drivers/usb/core/sysfs.c
+++ b/drivers/usb/core/sysfs.c
@@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	rc = usb_lock_device_interruptible(udev);			\
 	if (rc < 0)							\
-		return -EINTR;						\
+		return -ERESTARTSYS;					\
 	actconfig = udev->actconfig;					\
 	if (actconfig)							\
 		rc = sysfs_emit(buf, format_string,			\
@@ -59,7 +59,7 @@ static ssize_t bMaxPower_show(struct device *dev,
 	udev = to_usb_device(dev);
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	actconfig = udev->actconfig;
 	if (actconfig)
 		rc = sysfs_emit(buf, "%dmA\n", usb_get_max_power(udev, actconfig));
@@ -78,7 +78,7 @@ static ssize_t configuration_show(struct device *dev,
 	udev = to_usb_device(dev);
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	actconfig = udev->actconfig;
 	if (actconfig && actconfig->string)
 		rc = sysfs_emit(buf, "%s\n", actconfig->string);
@@ -101,7 +101,7 @@ static ssize_t bConfigurationValue_store(struct device *dev,
 		return -EINVAL;
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	value = usb_set_configuration(udev, config);
 	usb_unlock_device(udev);
 	return (value < 0) ? value : count;
@@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	retval = usb_lock_device_interruptible(udev);			\
 	if (retval < 0)							\
-		return -EINTR;						\
+		return -ERESTARTSYS;					\
 	retval = sysfs_emit(buf, "%s\n", udev->name);			\
 	usb_unlock_device(udev);					\
 	return retval;							\
@@ -280,7 +280,7 @@ static ssize_t avoid_reset_quirk_store(struct device *dev,
 		return -EINVAL;
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	if (val)
 		udev->quirks |= USB_QUIRK_RESET;
 	else
@@ -335,7 +335,7 @@ static ssize_t persist_store(struct device *dev, struct device_attribute *attr,
 
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	udev->persist_enabled = !!value;
 	usb_unlock_device(udev);
 	return count;
@@ -461,7 +461,7 @@ static ssize_t level_store(struct device *dev, struct device_attribute *attr,
 
 	rv = usb_lock_device_interruptible(udev);
 	if (rv < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 
 	if (len == sizeof on_string - 1 &&
 			strncmp(buf, on_string, len) == 0)
@@ -503,7 +503,7 @@ static ssize_t usb2_hardware_lpm_store(struct device *dev,
 
 	ret = usb_lock_device_interruptible(udev);
 	if (ret < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 
 	ret = kstrtobool(buf, &value);
 
@@ -580,7 +580,7 @@ static ssize_t usb3_hardware_lpm_u1_show(struct device *dev,
 
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 
 	if (udev->usb3_lpm_u1_enabled)
 		p = "enabled";
@@ -602,7 +602,7 @@ static ssize_t usb3_hardware_lpm_u2_show(struct device *dev,
 
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 
 	if (udev->usb3_lpm_u2_enabled)
 		p = "enabled";
@@ -906,7 +906,7 @@ bos_descriptors_read(struct file *filp, struct kobject *kobj,
 
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	bos = udev->bos;
 	if (bos) {
 		desc = bos->desc;
@@ -1195,7 +1195,7 @@ static ssize_t supports_autosuspend_show(struct device *dev,
 
 	s = device_lock_interruptible(dev);
 	if (s < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	/* Devices will be autosuspended even when an interface isn't claimed */
 	s = (!dev->driver || to_usb_driver(dev->driver)->supports_autosuspend);
 	device_unlock(dev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

