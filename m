Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363886;
	b=ozJFWCKHoZJ7gE2ro3MneF7FegJi7pkp2wSAM9i2psQYhF9wupz9EU44qCwySe62D0k/
	 ysNAq+AtFpNxJx5SQtPssqwFrM5BedNyXPIIiG8WELAiLGWM3CnxnU/F2/bIjWYqSB3Z5
	 6sXFOz2YIql+Ptm5d4QlXFMq1e6JMKJFuVpu2T21mpqw+SmHaSB0pXsZvZ3FchdJh+U0H
	 SOtcx3ahxJCJXqRwP+BqyzZSK2lxZYKXliA8y6qB/mQOGsdfc65OcpY7KeRQZx56ebG9X
	 P4psfjKET31uv2dNDXcQjh2lSH1sm38Y5OugTAIaG3krnoqwjw4yEH9BkXzYhU8mKQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I0Ob81HIZAd5wtklpN5OCEDVbPyThQ+ZVRmdHw99YuA=;
	b=EsEfCAaYQ7xA1UMdmTF2OaB7Xi389CA3AxSgDWAnEY2lIe+H19DA8+qfnNx+LnYQSTze
	 tPMXyvciffGlbyAePIl+GqeQEzQpEU/txwoOSLkAONYegjcPMFjzHg2VsdlHoMy7VU/uD
	 hWYHHBQPwtPaMln2ZYF/T0IDbLgda5M/1H064A1jivDKHWAAUyU4SsfxNhOs68uAMi8e3
	 PCNtTf94A4bx6crCD3nTvORWPZqLV6VoJJAGlbZtDrAEh51RtP9D+ZOCQP+dl3s9AfEQ1
	 nMrbIlI0aSUH7E48z8xWWa8I6aEVyinCWI4/6jJGc+C0J0XSz/VTy+xrK//3ZSNNtwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwsPVrKs;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5789606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5789606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwsPVrKs
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so256729a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363885; x=1798968685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0Ob81HIZAd5wtklpN5OCEDVbPyThQ+ZVRmdHw99YuA=;
        b=NwsPVrKsGVg7+TxgXGpFIlT6HRB7yhoYMDD5IHQHQrtmEZ3KMtqqk/yW7iTSzTe+IV
         yJzkMqhWcYOZIOf0Y14hqtoxawFHi3Nlr19G8D1YeRF1bmtqgHRXnPHLW6sdgMQjPI3z
         lZ9AkcirolOJWg5phKXXt2OwhpVsNkU1sL4pjV6lIeJLZFnA1uxG7vNo7X7AIVtZLfAk
         gsRC6QArkL6ADxgrWcRJxIQiU4jrn/lEHUBA64pirFUZMBVPYcEs0f9Sb2rs4Z6XtbKV
         LRJUL/r4uBcP7aJLuredr7k7S2g4KSw3UumUxQzoNW/wKDfzd5esX5azhA9+nBrjF98y
         0Gbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363885; x=1798968685;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I0Ob81HIZAd5wtklpN5OCEDVbPyThQ+ZVRmdHw99YuA=;
        b=Np0FfbKq5S+mwBIcGwk6gWk3SN1tBH7yVRCJ8cTKOWJCXbL+JDldXVBNpJNhMkWFUn
         EVVPSL6TGOChRyIo372hzQzu2KZoCyZZH51nakuObRryCdkjER99ZzAcUahcoqRLynGY
         rqN9RLo6EzSGHqk1rAHwkc6QnqzuG0XW6BznQAgtMW/pW+Ui6Rfrcv/g27HvQZBEaEBi
         Y1LocIOt9nO6zDPElRCt2VwJDaQFhZ6DL7+DU29LjfHNqTqNBokN32zZ6JWONLWkq2pq
         qHq0jcm4hnLYnpJxXaJaeWRjeajffmqQrW08zwrdn0LcziIy2viu5ASvb9elCskYvTOX
         KCsQ==
X-Forwarded-Encrypted: i=1; AL+hErGQEwB1afYzhPOE+oiKJgQ6Qy6a4ATW5BMVgpg9mov7sKOySvfyKGrBLUNASzMFlP1jSMnyFzsGYSJ/Rhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF15rsOTsSgXm/YbunYr+LssFdMsTK0eDBOv5P/yx/4POjmoaCX
	yHrt/Z4PhlIdsxGgW8N0c8f4MThT/i8gPOPo/duxpBN3RAPNV23CVwdu
X-Gm-Gg: AZFdTZfAl/3lLYJzIpW+Gyk95h/XGTJxlqq0vpg9WODvMQnlLBZliZIjFRUnphlKSuJ
	4Uzz88XXovUB4GMUxljyTCXuXho3ESPLvdIZ2U4ezE4BoJ1d/LbigutQ/VsV72Szp0IUIB2kdal
	ZWqViJrXJWSMjtTvyIN208pz2kl0EZKkYrnAfz/JvGW672JZDKLaZ9WNlGNdKzwZeHSphCBIOxZ
	nN+EecqDTiqZW9232fgd3vJZYHwqKCS0YyKXjjes33yuxy0wXWZ9cW1UFJBKBg7mhoVY9PgMFV4
	aABRPkJJDUItLHc3CyyIFUG2MQi/EG8MYfCZf54uQPPqWbKsVMROq/NWBTyPmEyH5vavXO1uw2g
	4gDdgGyeV1Zh2JRyho4AcSCeb6wjCD8JBAU50H6izN6zhua1quOUmCxxWFQpC2UGEXq++nzetmu
	llKj+0mfMsZtUNawYLz+iy3Xdr8nf47Mg+9BXwLOvA1A5GSj1x3UEmUL5JJFi1+lMVJ1J8wETI8
	m8LdgTmwpO9oLZVrAPVt/WjbGSbqLk3t1m9goULCfe3YFf/5LbZ2XB5R714uOIoEw4X+tjkYuF0
	ORsWouVZrTyLV6BPfN4OT/YLmYS3h3abvGld3tTCPlpxv6ZCsWKadrRpuw==
X-Received: by 2002:a17:90b:54cb:b0:3bc:5add:4db4 with SMTP id 98e67ed59e1d1-3bc5add5698mr2844045a91.29.1798363884824;
        Sun, 27 Dec 2026 01:31:24 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm17232621a91.9.2026.12.27.01.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:31:24 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: =?UTF-8?Q?Bence_Cs=C3=B3k=C3=A1s?= <bence98@sch.bme.hu>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+d64bae125494a928c0d3@syzkaller.appspotmail.com
Subject: [PATCH] i2c: cp2615: validate IOP response length in
 cp2615_i2c_recv()
Date: Sun, 27 Dec 2026 17:31:10 +0800
Message-ID: <179836387029.23876.919982508418025366@gmail.com>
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

cp2615_i2c_recv() passes NULL for actual_length to usb_bulk_msg() and
unconditionally copies i2c_r->read_len bytes from i2c_r->data into the
caller's buffer without validating either the received USB packet length
or the reported read length against the expected transfer size.

A short response leaves trailing bytes of the caller's read buffer
uninitialized, triggering a KMSAN kernel-infoleak in
i2cdev_ioctl_smbus(). A truncated response shorter than the IOP and I2C
result headers causes msg->msg, i2c_r->tag, and i2c_r->status to be read
from zero-filled padding instead of device data, and an oversized
i2c_r->read_len overflows both i2c_r->data and the caller's buffer.

Pass actual_len to usb_bulk_msg(), verify actual_len covers the IOP and
I2C transfer result headers before inspecting the message fields, and
on success require i2c_r->read_len to match the requested read_len with
actual_len covering the payload before copying read_len bytes (guarded
by read_len > 0).

Fixes: 4a7695429ead ("i2c: cp2615: add i2c driver for Silicon Labs' CP2615 Digital Audio Bridge")
Reported-by: syzbot+d64bae125494a928c0d3@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2ce0bd.a70a0220.23e4d7.001e.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the short-read and oversized-read bugs in QEMU x86_64 with
usb_raw_gadget and dummy_hcd, writing the fix and changelog, and
verifying the patch before and after the change.

 drivers/i2c/busses/i2c-cp2615.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cp2615.c b/drivers/i2c/busses/i2c-cp2615.c
index 5032198ae..a5a5a62aa 100644
--- a/drivers/i2c/busses/i2c-cp2615.c
+++ b/drivers/i2c/busses/i2c-cp2615.c
@@ -136,11 +136,15 @@ cp2615_i2c_send(struct usb_interface *usbif, struct cp2615_i2c_transfer *i2c_w)
 }
 
 static int
-cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf)
+cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf,
+		u8 read_len)
 {
 	struct usb_device *usbdev = interface_to_usbdev(usbif);
 	struct cp2615_iop_msg *msg;
 	struct cp2615_i2c_transfer_result *i2c_r;
+	const int header_len = offsetof(struct cp2615_iop_msg, data) +
+			       offsetof(struct cp2615_i2c_transfer_result, data);
+	int actual_len;
 	int res;
 
 	msg = kzalloc_obj(*msg);
@@ -148,12 +152,17 @@ cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf)
 		return -ENOMEM;
 
 	res = usb_bulk_msg(usbdev, usb_rcvbulkpipe(usbdev, IOP_EP_IN), msg,
-			   sizeof(struct cp2615_iop_msg), NULL, 0);
+			   sizeof(struct cp2615_iop_msg), &actual_len, 0);
 	if (res < 0) {
 		kfree(msg);
 		return res;
 	}
 
+	if (actual_len < header_len) {
+		kfree(msg);
+		return -EIO;
+	}
+
 	i2c_r = (struct cp2615_i2c_transfer_result *)&msg->data;
 	if (msg->msg != htons(iop_I2cTransferResult) || i2c_r->tag != tag) {
 		kfree(msg);
@@ -161,8 +170,15 @@ cp2615_i2c_recv(struct usb_interface *usbif, unsigned char tag, void *buf)
 	}
 
 	res = cp2615_check_status(i2c_r->status);
-	if (!res)
-		memcpy(buf, &i2c_r->data, i2c_r->read_len);
+	if (!res) {
+		if (i2c_r->read_len != read_len ||
+		    actual_len < header_len + read_len) {
+			kfree(msg);
+			return -EIO;
+		}
+		if (read_len)
+			memcpy(buf, &i2c_r->data, read_len);
+	}
 
 	kfree(msg);
 	return res;
@@ -236,7 +252,7 @@ cp2615_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 		ret = cp2615_i2c_send(usbif, &i2c_w);
 		if (ret)
 			break;
-		ret = cp2615_i2c_recv(usbif, i2c_w.tag, msg->buf);
+		ret = cp2615_i2c_recv(usbif, i2c_w.tag, msg->buf, i2c_w.read_len);
 	}
 	if (ret < 0)
 		return ret;

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

