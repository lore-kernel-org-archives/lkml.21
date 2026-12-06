Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525117;
	b=q/ViMkIgDkvXQHzaklJhdL/JjOG66nJvUIuSxiKTIZNCDaoFB6OBeZZTAVOqy3H5/Cr+
	 HI2ua90DNfHPah5JGW1xm/Fil9SzVOMdmbwv1e5gP28tZZaF2nZa7Py61O7E0NabcgMsp
	 ABfTl3A3chCuO1OVdD1anuX/UGo16VLRliLHV0ADMKHEqLonYh5UVvIp1mGgQBi72IGe1
	 zIssbOSkH3MB1SasIyVgndkcKBlHuLK/TotiqUAoEjr/oCs+hTdOxtsCbcAZEraysffKT
	 maLJkZ6pCcKmDqSDlWl5FAopZqLxAaEq3SwQCFVyZPrYURg4ZDDBzMf+wMn+BoGbAQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ucmCDXDCpXNa7/diA+jgeHl9vez0pEY3uaKK5ywrnsw=;
	b=UiDcwxemO6VmbPP1M5pDjMLPPmVgxADirSIx3cVNc9VZTfa/2iAN44XE5Mxrt6oAsaNR
	 MPGGIk9FURkSz2WTDbhKhW/JQpCrTdvJfr0yalee39ZJh1D1hRyTyaxBNrtzb/8AWQA+w
	 Q1wIFKTCtpzep7+S6J3o+0tXaGMSQlfkMwQei5JwwieQeBPOTsBIGTkb2ERb4+a96wcrV
	 8jJfWNSoh6ZQ4WiGmM/09e3L7i2xV6gd07m1uvZ3Xij1L1lfNicEEGThcgNRsnjwBkmOJ
	 1lJ9a4E61BG8PqkfqQmDdCQmL64FtYza0YpjAYPXkUS7qEKrWpiSKfMDAEI92K7w/cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8R10ZZL;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6659960A2625
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6659960A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8R10ZZL
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso3203844eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525116; x=1797129916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ucmCDXDCpXNa7/diA+jgeHl9vez0pEY3uaKK5ywrnsw=;
        b=s8R10ZZLfBXwaO6lAKGqZjfcj7GrPlyTx8x2aa2iz4NrnTOP/2rAdR199wOpQKRYYy
         btXGoaVyfU6OyeCEqjm/009vFgZv+3ubGwKbYRaaOYkEfVYsJQegljAQVu/8e9t9x1mZ
         3IOk4aPpgxRLYRI4+exBeGc01TErc5CxwyShjUWGFoog8lHTUegrAj5JF2tGOCTId39V
         uaF6zFlBx/FP6KHU/NwI5F3UcjDdMbtUJD2L9xIBovD4h+JyQJcKEESN2X0BMhXZmL6k
         a2UvVgd44fhEm+jINvJ9fVfQhFPlSSHFm5IomCB/ySZ9jTPtdLTdW5TH4rkruxur2LoF
         912w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525116; x=1797129916;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ucmCDXDCpXNa7/diA+jgeHl9vez0pEY3uaKK5ywrnsw=;
        b=Y0aqH8MJy+h0jBDkt+UFCFWzKSrBabHcAU24isJ9UkfTVvUT5puvgUM0hKKjFnfs8L
         hTeZ5QWU3fXEeDBktxr/ixHFLEzOpjf197uzg1ZdMCLeiiz1eUl7w9fJ7pOy3oWEVczK
         OLb0AffrfOnHIf8pbgKEX8AF2Sj4OHhMBWu0GjTdN1wn/zqjoZ25dJZVuEATXiJtoaC3
         mH0QjS3I5pcrEtR/2ChQn4+JtAm4smqXyq7zegb6C+6HRGWSPfm8vZPVJdXMssSaZkEq
         Z+s2W0DBDQnCfgGtnUWpCxtfZpav9Kua5KOUODh1EhhRqKns4SWEufpNRnPDUhTVWjMx
         8nRw==
X-Forwarded-Encrypted: i=1; AL+hErEg61NI49FnVkhyNZmW6BlSOM10NwxW2XK7LhGr4hfAGZcEaQ6Ov3xy3tevow8RJnBciW/VHNwAxMHA5fI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpgG2YIuzKins1B5bNbpeCVx/nL9AcgyBWW6zq6180wckS2yZt
	jpynmIyQ7QAbZLCtRC1ybP8uKJaVBEh6Mxn3WpLMarv17YXbVVbNQpHY
X-Gm-Gg: AZFdTZf7vmE/hfX385RcNXuyVCwm7orIRku3/gF4c4AA4PMxY+R/RBOLLobKo8hXc2G
	GMXUBWFK1Sbk5z4pdZZzStIYnLmrBzdz0xh5EIsZMflVPcQlISabXnzKHAKRappnvMsVpG+EX/l
	vIUphLYFjbfv1OMxFaYUhDTvC4WKxp8UKVRuIgJ5ZfUEOVRMOFqJVzYVy/bClMD28uKLIqDwHy8
	H2N14hVyog8PjcrzOBkm16Z2UHjocL0wvhzB755mStSHSfPLtSUatkUdk899p+Km0AKmRLTx25J
	yThh/jP2lCdd0nshoDuCuOFuLS7s3zk1Bnw2hs+wTByT8xFmB5JKXo38bevumqVS8RbkcRZoBJF
	n/aIyLDY/tkqzMEvzEkyUW/GfxnScsiQjbpB8pkz2KwSE0yQQYWwOj+k36dqvIx4vjiEYwwFpoy
	qYTnOhcEC8aU3nem7r3lBJ8CSSLmP6X/t/S5FUUnI67IZ3JWH8g93UTiQQZklCKGz+ssebjWsoz
	0yw40R4mPUUyFtHxiJU8zynB/J7E/5GvhJTLZ0Jz+yWnWzMIoLMn98QZqIXUd/GDcbtJmRm6LGn
	BiajQoKXUuZlv7hf+FmDHebpBe1klSQBH9MYMKRK8+kuFIeJiAlZ+WpwtEW27z6D87nkdaTpxR/
	0kjgeEthQpkPr86h3x22sWXWy14roY8A37GsnkbA7KMMcbg6PIddvk+sx1TuiDyANCvds9D5SuQ
	JHTXkQijA+28guPxo8Tkcf7ZY=
X-Received: by 2002:a05:7301:f23:b0:387:3e0c:daba with SMTP id 5a478bee46e88-3875216e46bmr6856987eec.29.1796525116545;
        Sat, 05 Dec 2026 18:45:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 07/12] usb: apple-mfi-fastcharge: Restore charge current on resume
Date: Sat,  5 Dec 2026 18:44:51 -0800
Message-ID: <b1b0b35337eac3affa7860ae9f74dd5fe5af93cb.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the device loses its charging state across suspend/resume, the
cached charge_type will diverge from the hardware. Add a resume
callback that reprograms the current if it was set to FAST.

If reprogramming fails, log the error, fall back to TRICKLE so a
later write of "Fast" is sent again, and still return 0: an error
from a usb_device_driver's resume makes the USB core skip resuming
the device's interfaces.

Refactor the USB control message into apple_mfi_fc_send_current()
to share the code between set_charge_type and resume.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 66 ++++++++++++++++++-------
 1 file changed, 47 insertions(+), 19 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 49644922c5b5..85cf970e5f5e 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -47,18 +47,28 @@ struct mfi_device {
 	struct power_supply_desc battery_desc;
 };
 
+static int apple_mfi_fc_send_current(struct mfi_device *mfi, int current_ma)
+{
+	int retval;
+
+	retval = usb_control_msg(mfi->udev, usb_sndctrlpipe(mfi->udev, 0),
+				 0x40, /* Vendor‐defined power request */
+				 USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_DEVICE,
+				 current_ma, /* wValue, current offset */
+				 current_ma, /* wIndex, current offset */
+				 NULL, 0, USB_CTRL_SET_TIMEOUT);
+	if (retval < 0)
+		dev_err(&mfi->udev->dev, "Failed to set charge current: %d\n", retval);
+
+	return retval;
+}
+
 static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
 					const union power_supply_propval *val)
 {
 	int current_ma;
-	int retval;
-	__u8 request_type;
-
-	if (mfi->charge_type == val->intval) {
-		dev_dbg(&mfi->udev->dev, "charge type %d already set\n",
-				mfi->charge_type);
-		return 0;
-	}
+	int old_type;
+	int ret;
 
 	switch (val->intval) {
 	case POWER_SUPPLY_CHARGE_TYPE_TRICKLE:
@@ -71,21 +81,20 @@ static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
 		return -EINVAL;
 	}
 
-	request_type = USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_DEVICE;
-	retval = usb_control_msg(mfi->udev, usb_sndctrlpipe(mfi->udev, 0),
-				 0x40, /* Vendor‐defined power request */
-				 request_type,
-				 current_ma, /* wValue, current offset */
-				 current_ma, /* wIndex, current offset */
-				 NULL, 0, USB_CTRL_SET_TIMEOUT);
-	if (retval < 0) {
-		dev_err(&mfi->udev->dev, "Failed to set charge type: %d\n", retval);
-		return retval;
+	if (mfi->charge_type == val->intval) {
+		dev_dbg(&mfi->udev->dev, "charge type %d already set\n",
+			mfi->charge_type);
+		return 0;
 	}
 
+	old_type = mfi->charge_type;
 	mfi->charge_type = val->intval;
 
-	return 0;
+	ret = apple_mfi_fc_send_current(mfi, current_ma);
+	if (ret < 0)
+		mfi->charge_type = old_type;
+
+	return ret;
 }
 
 static int apple_mfi_fc_get_property(struct power_supply *psy,
@@ -194,12 +203,31 @@ static int mfi_fc_probe(struct usb_device *udev)
 	if (IS_ERR(battery))
 		return PTR_ERR(battery);
 
+	dev_set_drvdata(&udev->dev, mfi);
+
+	return 0;
+}
+
+static int mfi_fc_resume(struct usb_device *udev, pm_message_t message)
+{
+	struct mfi_device *mfi = dev_get_drvdata(&udev->dev);
+
+	/*
+	 * A failure here must not fail the resume: the USB core would then
+	 * skip resuming the device's interfaces. Fall back to trickle so a
+	 * later write of "Fast" is sent to the device again.
+	 */
+	if (mfi->charge_type == POWER_SUPPLY_CHARGE_TYPE_FAST &&
+	    apple_mfi_fc_send_current(mfi, FAST_CURRENT_MA) < 0)
+		mfi->charge_type = POWER_SUPPLY_CHARGE_TYPE_TRICKLE;
+
 	return 0;
 }
 
 static struct usb_device_driver mfi_fc_driver = {
 	.name =		"apple-mfi-fastcharge",
 	.probe =	mfi_fc_probe,
+	.resume =	mfi_fc_resume,
 	.id_table =	mfi_fc_id_table,
 	.match =	mfi_fc_match,
 	.generic_subclass = 1,
-- 
2.56.1

