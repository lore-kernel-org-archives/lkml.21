Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300180;
	b=YNwyy19dKxO2Z0GtZ/Aiu9zxAw/Wkw71Sy9ca3URT1QejUvGVD8WklWbtRvnuhna4Kvx
	 +u1MK6REWMbq2Gq6eflY6rwFDDrFk4wYW97v9lw9dQDsvS+dEJqxCXdXGGBNSMFmoDvCg
	 WIvzI20ZwnTTI35hs3deVtm2a91nQLr1nPpKcc8kMbLh3f02zly4tz70E+ypUFWUVrm5h
	 7J0nnMhxmmQQwkfoStO2FTLNYArNac3vGMOePaxup/bXcnUAT3tMzAqB82TOwM6Kb9KxT
	 1kKs/+dLT3VYJe11vcYgo1bAqmFEQA7EhZ6xS84sALR/Smosr6jQ+4ckrDCQ3H+HG7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsjT/lPOYdSINJM4CvagOJaJ02DVgUBJxNRI/T1I8uY=;
	b=B/H7DTosvtcXmnzA4D3paDJn26+299fPi2lN/sN4JZN5jWTLS9dMg/QMh42jXah0vkVG
	 W+SR3sfFcySBF0lUdYNf0CCUT16uMAh3fEi26UgQMnr6NydY4baWW+2Dn4CyGmXILZbDH
	 CJde1gzGSx0hQe7+BoHStRuI7r5SmiH7MgIUmSyU90wFz5dlljFXi2yavY1xhSwt405TG
	 0QpPm/zFT6pUHqutBuyzn4Mgkcpba38EfTq7XOuHH2huih+w+Vn5iZl37VaWzEL1/chMi
	 mgrj4P1SswRD/SDUSe16TedMpGNwiIYBsQjvaSku4C1ukBnDY4MBAIZ5ye9B4uULMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0p9Dd/Py";
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2B1606A696
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2B1606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0p9Dd/Py
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bb5b21feccso29349775e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300175; x=1796904975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsjT/lPOYdSINJM4CvagOJaJ02DVgUBJxNRI/T1I8uY=;
        b=0p9Dd/Pyk1qCazTbtgpdfxc7ThnjBLLMIQhAGEbSthlVj4byjESc3b6TxC0zQbJaRY
         NUyUwIRHmsQLhDZHUN1B++9vpnlHqxEOJ5RCdYI6iIxvfdc4MhmM34NSQRQpIMB3yG1g
         rSAMHg9SzBFPpodSPYvd+RB7+w6zCXOT5SQRGtTaWmRy2D6Rr7peSH1ctQF6QPqzyQ31
         o5hHUSOQMoV/vEi10xWF1stq08lTRKfHkj2y4N7+sswvnxsjXHgpjQ9tMzE3+ktiHy5o
         ekLQa91g/lyAhgXjclbnA/KYKO5Ouve/GtVzAMYbTaBtMcYO/0CjLTKm71OVT3QQSGzF
         UADg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300175; x=1796904975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsjT/lPOYdSINJM4CvagOJaJ02DVgUBJxNRI/T1I8uY=;
        b=Mhaa14/geIrF70k1NfrLuqFD9Fh3YGIdEQGZRi4t+AnVc2tzLDycehO4+gr4g2taJE
         P8y1Ww6Rv/1AuZ93TfHdDyJlfgOVm7xtfKxr9/+DqZyhZfBsZbeC01Kksw16uNuHYS0l
         N5nG1GAKNUOFVOzV+r7ZaK7MK2dWys+BoNPsCgdHZcpoTWk0opzeeNaSHJx7HY5uPcIL
         z9IAeDv3esQIw2MtNdmib3dYimlikYksqtJiSld9k4uaKfHK4oFLALJu2w0QCQHTlPAA
         gI0e8dOlKZBvv+MWU9K0DeYYmLduP/xXw/bI7mHrLDpmyk3YMRY+jibiCSIwm4KHkz7A
         22Jg==
X-Forwarded-Encrypted: i=1; AL+hErG7sJh1lG1WL4S29muW4HiZ27ZKe8D3/G+QaekT9+z7NeQaaq/7mdH7ooYSWh4bYRury0EW9MAM6YvNBQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WLXl8mXTQdYFLiaDzN5e8sK+JR9AUuBig9faS2eg561MDj/tB
	2Yh9NAieSFzIm2k6BJC+VIJJBMeNGq+sHkMUxXsUT7tJfdp7U5NdsCav
X-Gm-Gg: AZFdTZf4/AamX6x3f3wdcj+pNZmcox6ptDDasFxlN6xeOhwy+yUwO/xHzv4ch2Us8eQ
	buJ+kitW1C2HJe4xU5PrkvBcTNJAuP02uXs3/ZPpiS7jDyLt/oQMYH3pQgYE/JXiODpBaGfNJel
	N3HBbChZA0mXjgUqdPx9jG5uuIqOWtA5X5Vcs9VdqfqkvZkrY+sjfk9mqTgeoAcKa6bE9q3j85t
	9jpYUMD+SjNUJkR+kbmwdOp+MB1HNnwhIe6lHFdBCNTBQByAbyy1cnK+LGoy9t1CIZbvbM79cj0
	ANEqeB1L0khG60QUg/Ljgi4InuOzQxojxomYYCvtipOyFB7LdTeOCXxSPe7Apwi8PmmkrVxwbRj
	OeRsjKg/0I21w9Zm74imUdh+tI3cIaWawRRibWAPB1ldQ3GrxJqChxoxNYC9Kfxsg26mNvLeIe7
	2rv2cQODm2Pm/iazL8+Svv25XGs26RjtiSrbdj4DdRF1Smt4srfGRSGDM8PdUlAeDJNrrbRMrBn
	qpZlf8phyDJn9aXZh9QCKweCcK8t5WADK5mijjdC2jKVgBydLYzi2oBWSmS5+5ZgOe2acDb+Hu8
	bvTr1R9UvktXXvyc7C0iEoxH+Zmg5KA=
X-Received: by 2002:a05:600c:6296:b0:4bb:c0b7:6caa with SMTP id 5b1f17b1804b1-4bbc0b76d2emr265741505e9.7.1796300175043;
        Thu, 03 Dec 2026 04:16:15 -0800 (PST)
Received: from fedora41 ([2a01:e0a:1058:7c30:e315:b955:cb8b:b86b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm288847515e9.1.2026.12.03.04.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:16:14 -0800 (PST)
From: Timo Joannin <timo.joannin@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>
Cc: =?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	Greg Suarez <gpsuarez2512@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Timo Joannin <timo.joannin@gmail.com>,
	syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
Subject: [PATCH v2] usb: cdc-wdm: fix double submission of URB
Date: Thu,  3 Dec 2026 13:15:57 +0100
Message-ID: <20261203121557.249197-1-timo.joannin@gmail.com>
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
because wdm_int_callback() left WDM_RESPONDING stuck at 1
and service_outstanding_interrupt() decremented desc->resp_count
before checking the bit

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
Changes in v2:
- Add comment in service_outstanding_interrupt()
explaining that we're protected by the desc->iuspin
spinlock for the test_bit(), desc->resp_count decrement
and set_bit() sequence.

Compile tested only, there is no C reproducer
for this issue, and #syz test is still down.

 drivers/usb/class/cdc-wdm.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/class/cdc-wdm.c b/drivers/usb/class/cdc-wdm.c
index 7556c0dac908..d49cb8d74128 100644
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
@@ -491,6 +490,13 @@ static int service_outstanding_interrupt(struct wdm_device *desc)
 {
 	int rv = 0;
 
+	/* Don't submit or consume interrupt if URB already active
+	 * Safe to separate test_bit() and set_bit() because
+	 * we're protected by the desc->iuspin spinlock
+	 */
+	if (test_bit(WDM_RESPONDING, &desc->flags))
+		goto out;
+
 	/* submit read urb only if the device is waiting for it */
 	if (!desc->resp_count || !--desc->resp_count)
 		goto out;
-- 
2.56.1

