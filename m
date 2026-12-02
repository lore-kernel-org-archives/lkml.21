Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245482;
	b=b+ec6xPJ6djIqVgfQ+huubDBIs4Oz4nNTOWlJvJ0DLyT9Yx7pDXqz3gDejXJ2xsXc8s2
	 LI9hLpcbCWZvd1qijHbPJuzuwhpXsRw7BijoDEmaC77YhVnjdVxlmTbPQ4zThsATKA4ou
	 7zlUlsoRrSHliaxTKoLvNB/HruX3YlEEhQqLf8TY4H6/1VsYsHlA9D6vNxmY2MP8CX4DA
	 F0PpcMEehNah6KDxPGDaOZohrxP6YiaeOjo03DGLuayCVQwApM/1d0ybuZF5OxPnz4NDn
	 IG/IO9ieFJNLpE0TjtKxIubl5WFrDH/tnDwYUPKhKWuoMVbHTWCUm8xcP7QLiM/Iteg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4XYRFmB3aM4IEEMS+C6Qjyy0Zds56tcsF6ict1geDT4=;
	b=QonnDbq/kOnNH+YyjHRmpuQNpxp2ykoyqpVdihfHWVHrEk6FCiwQ8B+XM08t+EmkAXZb
	 +Fssdm67fpPn6oV1A2NO6Piweh+XWqizx1wL5csIQcdP5n1L8Mc3CeYq/0GU9xM2CdhYb
	 dXqKsgTIYrQWC4xf4h7ZjFacTSRNOkypSOeT8RVXuGnROvddv0L3xZkgGOy6AYFpnT8AH
	 G6fWejDa8qC8qoxyhb9ySZ9JX2KzLEEQL12fiaAaYinyRoab3s7n0TTvuuJ5+xritwPEm
	 3zIAsjKVDZJDdp/K3b0YiSD1ZAQaL0Bu3X4UJ0AI7wqknl9VWRC0DY/xIpkB8bsdYmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5zg1Qp6;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F7D60A382C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F7D60A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5zg1Qp6
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4ad5d6045d4so51800625e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245480; x=1796850280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XYRFmB3aM4IEEMS+C6Qjyy0Zds56tcsF6ict1geDT4=;
        b=h5zg1Qp6zbX0kcCHujRQ7kXny1MBu9amdEV392ZXEtFfpfx2juVAGi1ge1QQww67IB
         j+YhUyaJR11MuG/9YLU5PyoDhq9Y1/SD0ZhOXA25uH5XoK9Ge6503a607YO+69s4qL/G
         ELl0JIUSFqf7IxxswbByrphibwT9AGo4hTDc9mfcMSgJfoMhvQZFwCOyUtGu+6dKp6S/
         qb3vhSSJQaI7mk++/zh2YAf/3dkNOx+UPbaXHF3QEgZa5sZTuvTWem/mjExN/vkxO0tm
         P+8FZZnHDqWC48ngUMETC+qaFt9LDq0NRYjAg4mq18sYfVY4N5W3UlYy/1YOu+seGXj6
         MLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245480; x=1796850280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XYRFmB3aM4IEEMS+C6Qjyy0Zds56tcsF6ict1geDT4=;
        b=klegUxAZBMMUZrMf/KbJfPVbLCtVU8NjUkFPZvYpwwz0kn+JVZH5XIHvRDK77EX2gr
         WnDZgo/3ZVbXZi5SPa7wqKCjiYuw1O3oGvpDF+4k5ti6ovijplJRqVpC7xdh2bD0aftE
         OyGoA1O9EKJrth5ejkAyTfBmNgA/ima+4LeCoFUooPZxUWmPFullDzOWfYxpyPerImBx
         ppXskswx14Fyf9dEBIJY6yUX4noKbKzpPc/+36w67D2fuREOFS8klWVZeNPtxgRdsBOG
         4nGi+FvLA3Y8Y7qAF84kQ5TS/Qgr24VX+KRMCkNDuWtGSK3Tbg/2sGjkzOD9GLyGhEMJ
         AfeQ==
X-Forwarded-Encrypted: i=1; AL+hErE1XkY2OP2Rmb9+qXwH81I/TSFyIzTkv6kuigvoFXlyH0gwHEvZ2lbKbMhi+hI8g6zocNB5oPjfTQUxICw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o4ABszI0h9Lu7TG+Xx/LQztH5GPZqLdEdrfsw+eHTUwDGXdVD
	a/+id0JdhNDv5C+/EjZ5cOTTLRz4+Pq7JOE18iWzpaO1i2IhXUUfPr0O
X-Gm-Gg: AZFdTZc3Yq6P4UqqEaMKW0E6MyUF0ogK3wwJ330hrsWdRzMmzhsYBpt7yxb9Yg32zhA
	51gYwqoWpnGv9doEMSfQ3hpLZGMxf+QD9JlQ5mKL/Gkw9sIeMtXdHOxufdvy0Ziv/n4McfWieEH
	YG8DraaIAVEntL/WpDo92OygrwGKVPS6BeS5WTte0P+/CmXdhJ/Lp99IjIWxuLt9p+aEh4supqg
	YaO0ClZ5moMTgklLYw93mhyNoZeW4HkotivvkKvlhmJVfG7qRXk+7dofMh3OOFY0N4Zv3gC6FIT
	GTKBZjXLOpCZgzBNhWI80w/Q3fRVOEXNIRLUlLGpXIiv6bKDzbAUlB3qITyLZE9wyHYR0UMTuBg
	VeLhKaVBqstV7Zps/1kc8SlAM4/cy7DfDLOT0S7xL2hetnNzuBJmGQYaVvvi8/illtiUeDUH4EF
	0QxYOIuLsWo0gOoUcaDKFUUEXEp5m3fNMCx7awaoSOzdOxYD9waFig+aA3CcVKy8GLztPPIFNEL
	opT1y75qQ/sBuNVvXOX7vClmfDjeW2ESA32shW9KtS+WGdwlyG705goVCuTXfJ0fpnitSNwYRt4
	BMH800jBkC7kZaPz7tO0aq9v0mWFKAc=
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bba60ea355mr414083845e9.12.1796245480087;
        Wed, 02 Dec 2026 13:04:40 -0800 (PST)
Received: from fedora41 ([2a01:e0a:1058:7c30:e315:b955:cb8b:b86b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm14796775e9.12.2026.12.02.13.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:04:39 -0800 (PST)
From: Timo Joannin <timo.joannin@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	=?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	Greg Suarez <gpsuarez2512@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Timo Joannin <timo.joannin@gmail.com>,
	syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
Subject: [PATCH] usb: cdc-wdm: fix double submission of URB
Date: Wed,  2 Dec 2026 22:04:31 +0100
Message-ID: <20261202210431.242596-1-timo.joannin@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Syzbot found a bug where "URB submitted while active".
This is because service_outstanding_interrupt() doesn't check whether
WDM_RESPONDING is already set and allows it to resubmit an already
active URB triggering the warning.

An earlier attempt to check responding in service_outstanding_interrupt()
was reverted in commit 1607830dadee
("Revert "usb: cdc-wdm: close race between read and workqueue""),
because wdm_int_callback() left WDM_RESPONDING stuck at 1 while
the driver wasn't responding,
and service_outstanding_interrupt() decremented desc->resp_count
before checking the WDM_RESPONDING bit.

In wdm_int_callback check the desc->resp_count before setting
the WDM_RESPONDING bit so that when desc->resp_count >= 1,
we leave WDM_RESPONDING unchanged.
In service_outstanding_interrupt() bail if WDM_RESPONDING is set
before decrementing desc->resp_count.

Reported-by: syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=eb8f169da355a394fe04
Fixes: 73e06865ead1 ("USB: cdc-wdm: support back-to-back USB_CDC_NOTIFY_RESPONSE_AVAILABLE notifications")
Signed-off-by: Timo Joannin <timo.joannin@gmail.com>
---
Compile tested only, there is no C reproducer
for this issue, and #syz test is still down.

 drivers/usb/class/cdc-wdm.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 7556c0dac908..87de4e7e0196 100644
--- a/drivers/usb/class/cdc-wdm.c
+++ b/drivers/usb/class/cdc-wdm.c
@@ -252,7 +252,6 @@ static void wdm_int_callback(struct urb *urb)
 {
 	unsigned long flags;
 	int rv = 0;
-	int responding;
 	int status = urb->status;
 	struct wdm_device *desc;
 	struct usb_cdc_notification *dr;
@@ -311,10 +310,10 @@ static void wdm_int_callback(struct urb *urb)
 	}
 
 	spin_lock_irqsave(&desc->iuspin, flags);
-	responding = test_and_set_bit(WDM_RESPONDING, &desc->flags);
-	if (!desc->resp_count++ && !responding
+	if (!desc->resp_count++
 		&& !test_bit(WDM_DISCONNECTING, &desc->flags)
-		&& !test_bit(WDM_SUSPENDING, &desc->flags)) {
+		&& !test_bit(WDM_SUSPENDING, &desc->flags)
+		&& !test_and_set_bit(WDM_RESPONDING, &desc->flags)) {
 		rv = usb_submit_urb(desc->response, GFP_ATOMIC);
 		dev_dbg(&desc->intf->dev, "submit response URB %d\n", rv);
 	}
@@ -491,6 +490,10 @@ static int service_outstanding_interrupt(struct wdm_device *desc)
 {
 	int rv = 0;
 
+	/* don't submit or consume interrupt if URB already active */
+	if (test_bit(WDM_RESPONDING, &desc->flags))
+		goto out;
+
 	/* submit read urb only if the device is waiting for it */
 	if (!desc->resp_count || !--desc->resp_count)
 		goto out;
-- 
2.56.1

