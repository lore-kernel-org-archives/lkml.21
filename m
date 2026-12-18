Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591983;
	b=ArObrERyBsENSQhYFtoKwPys3oQFTNlSZMIrsLxIrEnRyg55hpfpWbI199nMRUxBAXV0
	 Bko1Yzyc/jBazBwp/SaUda8wjcrX3yxHM/UyXX7k7Oi0TEbeZa0VDu4d0FPOPldIZ2G3V
	 W/e8InMFFTp/sbkJUxSJDATeOSSwDKq9KE+USkV0UAwvrtG3r3DPpQQrvyfMwgVRBe8oX
	 vJZqNo2QSSJpUAeHEklnlPt1DIh6BGmf7/5WuxXji/YQqX3WYmK5mSktnEAUbTID4hmvO
	 sW8zYdOptttjUgEqYTHOSodQ1EMm8d3sRcOv8aCgTkU5UbLSq50j/b2IvQPgqkMPAzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
	b=IctgmF2u3IkSGXPg/evYq6Ml0J4LEMbc07eQwPutXZTU/XAfmr+cr3zslna5+MtFt/fb
	 LcM23+pDBaL7XbNdlhyqKmfq1xEht51+KGiMvzVW8yYF16NhvJUDeqdub/uA9rd7C0Lef
	 tSaduYC/l2J8EqBduu0GpFUpN2yCww6BRWk2oF8XRoCZoMEriLDYQE5hgGh6tRzCv+36a
	 F+drtdrpaCuTJoeYQwIfdi0OvcPBC7Bdvgidw1AH5zRTDgnw/ZltzxRnUvPUoF3F9KnXp
	 4bCKxTae5Wgcyc7QUKGzs/RyrOEjSwUEOXaYSy+zoeKTE9mD2CYQZToz8UzKWRDWHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SjFPb1y5;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADA0606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADA0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SjFPb1y5
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso2580276eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797591982; x=1798196782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
        b=SjFPb1y5a4cr62Rp0sIpoL0MtPdu6uHTXBG7ZIrYKsDyxsmxBqSRTbg8/DSSb7Zh2p
         TynrnQno1tmLE0KXdT66tAt41YaOO4K4U7Y7nvqBfhkQSIS4GyDL2NFiMauDtCW53lkl
         /Uzj8phmFhJGhK424/TG4jvtH6KHht20ZShs0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591982; x=1798196782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
        b=MXP2ZabjvKQgy+KHNWXjq0Fl9luwL2Noc9KlbXvP0CXl8WK2Qwvb8JI5bD/0oWPZCB
         8h9lXFycsyfDlpC79txcf0dCl/30uAAKAHWOADinABwkGQpubcL9yXhcLSGZm2Hxfx+c
         1vMICNe8+wge6djMULg2cBmVRpOtsHw9oJATuEbExW28kAMgX5gNd9Gc5BAMNY8sWKlJ
         vkPSLypXaW5GcGGBUJfBAvC4RAvAWQi3KJd9ySR+paBy9VJ4K+AlL6gragg8cLhPh3hx
         QbwcuTByl+nr4bVe+eod6DPpdgGOB/2ujEK4pio/NMb3xhVytCCSxPiFa98VVyBkhMdf
         xiIg==
X-Forwarded-Encrypted: i=1; AL+hErEps41Z1iK++QL0Iyf/LNYWteTEdk4j6k/LewJvgAZa1Y30F2n2fGzY6bmbFxv6Bm5l0FIgnCDLlffJyVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKKlEm+q34U8SKnF4M9mfmESYBMMIOlgJAjF/4e9WlsZL/yvAX
	8L9qN4RMSci3Z32q1d/RkC1IDv+u2bIlN8ZHchXo+97Z5PGwZ9z9VfJjjdkPJMuJBQ==
X-Gm-Gg: AZFdTZePoIwpD6Ok4OToxBwaTH2YOANMF5vlHgeXJ2PPQpov8u0tRlzfw1qTK45HCVW
	66xozbJioVr++mzJ3vZsDv/B4NKWnTg3hjWKRlQV4ELj9wfNP7SOu7z3R7MgBrdvXL6Tq5q4n7V
	7x8O6Fo1Oz9thR2Bq0cy5jradmoARSjcWCJaS2NBuNyq6GjZX6+xVv/Khh9R7zTg20GvywXAo67
	woAWTJn+1gY6Jw9uwqqIT7bm9VlpbFachdwMm7DQG5LypDVRC12mMVdrKsuqL8ZdXXr0aYGm5gd
	DdM81p/sdHfZMi29NylUPK/2So+D9W8ikMdtGi34tPiVtNgUnn7zis1knPCWKESalnbOAekocHQ
	rS7yWxVN67hNB19k1dWZPG6Ob0FbihLCThCaba0HP+KTEnFewYxLN5JkPPFqq48QUwGw3C/XrY1
	6LLTXKQovxMOZ/HqOyjY13/8wSEj/l0juIIkrgRGzxO00PH5qCtKLcFuYPdI62vNh/j3ckyBN4U
	isMJrbxmka144vyc/L/cXYDvwHAr44G4etLlEhwr82i9JMuM9lQHPAt3Z2Zzy1UjKLH5XDDdHBv
	Lxw+0eiOF1KdmIC9MeDHdsC6dilCoXhh5naeOeZPn7Rv92ffNpV0rzWVRH/RvSYuD8ixN77gxPu
	cIHiV5/MNnfVDyYPL+b07gFaZVA==
X-Received: by 2002:a05:7300:748e:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a84d4fabbmr2358983eec.5.1797591982052;
        Fri, 18 Dec 2026 03:06:22 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a41a682d0sm30879382eec.27.2026.12.18.03.06.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:06:21 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	stable@vger.kernel.org
Subject: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device lock is interrupted
Date: Fri, 18 Dec 2026 11:06:15 +0000
Message-ID: <20261218110615.3324913-1-shivakumarmar@chromium.org>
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

Fixes: 7dd9cba5bb90f ("usb: sysfs: make locking interruptible")
Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_read()")
Cc: stable@vger.kernel.org

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
 drivers/usb/core/sysfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
index cf4ef7fccbe18..9afea42726fe0 100644
--- a/drivers/usb/core/sysfs.c
+++ b/drivers/usb/core/sysfs.c
@@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	rc = usb_lock_device_interruptible(udev);			\
 	if (rc < 0)							\
-		return -ERESTARTSYS;						\
+		return -ERESTARTSYS;					\
 	actconfig = udev->actconfig;					\
 	if (actconfig)							\
 		rc = sysfs_emit(buf, format_string,			\
@@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	retval = usb_lock_device_interruptible(udev);			\
 	if (retval < 0)							\
-		return -ERESTARTSYS;						\
+		return -ERESTARTSYS;					\
 	retval = sysfs_emit(buf, "%s\n", udev->name);			\
 	usb_unlock_device(udev);					\
 	return retval;							\
-- 
2.98.0.rc1.299.g237ac43ce3-goog

