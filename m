Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013852;
	b=S6dbw0IxsKvub+q/ASUtSNNV2XKTu+2RYyCe7G6vmsxzv+4t5So+vpGumTTpFYAfByc9
	 lRtYE7aMd6dOsXU16Xuo+hBsWRmeL2MjK6Y65Eoih6XE1sc4HAVbscd6FEhTxwcND4QIW
	 Z5GpNSrbfChp6njFEeJQasNfx1KE4Efn0KiDxomFADA4mRNLNEwCAASrGPvN5xZyeHv/z
	 BaDIfaNFuGudULsn3U2HCCXSTjLXxwS5PuNINoO5wkjJ2+szeJyTJ5+1/kBAVlfHlf7L1
	 o06P1CPrykqt+iVwh+TQoZVU5p1tMl71nh83fVnXmQBVTHqvypgrkCJrH8iKdUzJsAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=ezDtG820TKP76BeeL+OZEyCMOhy2hpQ6LFq/2YjSvIM=;
	b=yAmOo2mRCzx/cE12/iiCmC3sP33w0Nnr3V2fAxBDQ/XraGQFRe7tXgJWw2yCDHVHTn9z
	 QZwu8bnQ32g/6pxK/NruYr2GmWX9lbylVPni03DmjCWw19knCOjuthSiNJTNPYINBAqI0
	 AzK/DYV310jRLgWo5muQJzS+3ar1IdL5tfOYaJ/9y0VKdc9fMfMRUPAmwIARErp7EC3G0
	 LBwOJkOp1Rv5l7BbjFrtkFFpICkP1Soz6g6COPbT0uhEbMzeMM95guZl48Bab3ceeJ+Mz
	 zr7v2Bn0T2dkJiBu16b2VD4030xhQJT7IfUP0RGQUO11X6e0i9u7Zn138Nst0qEQEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkHDMTfh;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAD9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkHDMTfh
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso2707689eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013851; x=1798618651; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezDtG820TKP76BeeL+OZEyCMOhy2hpQ6LFq/2YjSvIM=;
        b=dkHDMTfhjfS92sgTxuT/P1lA4K4mZBR46STCqw+aoM7Ut39hwCUgkEFF1k14su8hw9
         BvfQgeDyZitXAJK/JGxthymPgB15rMk/Wlgi3eQ3sR+/w5kwT9D5SZP951/N15TyY40O
         bgTEctyzwaIp7EQHHweG3GmpC+ydKJW53YdN3UD80nwFOG93/qO+oR0IRY/0c0IzDuVG
         iiycpDHP5Lo1bnhFDiLT+/R155SLxFDgHRy7pku/5KS9BtvhftzJVoecrbalk0tdCtBD
         fsAvUVdAazG0bd6hwpisj+4bJpk4oj50NrVjv5e87J5izQXmnfkTTTOZuX+PnlBcwDYN
         kZjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013851; x=1798618651;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ezDtG820TKP76BeeL+OZEyCMOhy2hpQ6LFq/2YjSvIM=;
        b=E6tlejuYmkLklxsKWex1V1S3U2hQfTx2UmOUwH8ptCxG+hf3XmOA+yr2el/nI8zU6M
         TpcQblnhmXoP4kPrvT/9ArHqLhCLWKnwdJK4wvhMGo2QySb+5W1JY0jlXIWOsTO4Q2xe
         r0S670olgMPOdhBXtAD5OwWjAucBXoxNGVkxHJugFqseoCC8SRhxepweHuaHaCNoso4o
         f7d3V+bgT4diVMSz8OpJpFhwDGyOrJzD9Jqm4TM7UdZxmWeBuFuT/U/YNoOejXzaQRD+
         QI7ZHApjoR/Nau1bZJGfmLACbkRUBDuUici1TH5P7Xv56lIpEmc/6jqkil7nzN36y46c
         eeJw==
X-Forwarded-Encrypted: i=1; AL+hErHb2IJXQsS59gR4jZo4lPPoUW/Nsn27rbCdtA09OTp+hXHUkpT8gDB0WTvRoOnuBItG/Ngfsz4EwYbPDm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFN1WALmkF/HcHSnbxL9r7SO0HJ4tTW4xx4g4XHkkRIUFJ0V/n
	zFzqxmaTaExh9K8l82Bii2MHcOwW3eOWiBRr8RmRRg/aOlSPwYI4IbWhWB/rVSGb
X-Gm-Gg: AZFdTZdgFSPBAJhO/WqJdcMJ8bkBtbXuDGmks9MLJiF7o8j/DSxU0petG7y/rNBk5pi
	XHIKoZCGkdYv/NyF66d2Twg8R1S1mRlNPW4R2VTUyutmBeZxBidwKpljJc/IhKgypSQMRKK+zv2
	BNlHpiDCSC93Mz6fnmXlQX+57H9/0so3itqqeYGqovP6kcwWT24KxvMiLxxPtx/pNl9WqDgFDHp
	q60q/ZzJkTOgvrkwQ+gT63yWrXkN9SvwZJIOr2zx72HB46pNsMHxTjGvFhlhTLXRMGgfeOxDRQH
	8eji1oCHaLUcn1aYedkNGktTSbqAY25x6750BImZJ0Ucn09a6xpx+QZBqXaC1I5q0AsbOH32+GT
	10N2b6mcjwpJVsR+dpkF8o/n9yTEHX5OuvKK7c6H5iTery+j1uKu8B7t2Otmw+88jzsNYITSbOC
	EKJ7d6Ix0QSNS4/IO2/+iJvzhVoLTGUwZbLlpWFzqbN/KIIrh8OlmczW4sX30USljR0OsOkFWSU
	naseXP2qa/rREGv1oHu9qck3Hv4cC0cNRhLylWKy133dkiXiEO/QGhZbYtaPgoNciO4D7z9klgc
	goEJ0TiTlOKU2kZtei0CaweblwpK2+x7+yU3KdjzXTnYKfSyNE3LXwQPTe0ADuM=
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr5917326eec.22.1798013851323;
        Wed, 23 Dec 2026 00:17:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm43032689eec.6.2026.12.23.00.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:17:31 -0800 (PST)
Subject: [PATCH] usb: usb251xb: avoid a double regulator_disable() after
 failed resume
From: Alex Guo <alexguo1023@gmail.com>
To: Richard Leitner <richard.leitner@linux.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:17:26 +0000
Message-ID: <179801384646.3164863.6234678800608438363@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

usb251xb_probe() enables the vdd regulator and registers
usb251xb_regulator_disable_action() to disable it when the device is
unbound. usb251xb_suspend() also disables vdd by hand, and
usb251xb_resume() enables it again. If regulator_enable() fails during
resume, vdd stays disabled, and the devm action later calls
regulator_disable() a second time at unbind.

This is an unbalanced disable: the regulator core prints a warning and
returns an error, and the consumer's use count is wrong.

Remember in the driver data that vdd was disabled by suspend, clear it
once resume has enabled the regulator again, and skip the disable in the
devm action while it is set.

Fixes: f06947f275f1 ("usb: usb251xb: fix regulator probe and error handling")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - f06947f275f1 usb: usb251xb: fix regulator probe and error handling (introduced the devm disable action; the Fixes target)
    - No closer historical fix of the same shape found; the flag mirrors the usual 'suspended' state tracking in other drivers.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/usb/misc/usb251xb.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/misc/usb251xb.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/usb251xb.c b/drivers/usb/misc/usb251xb.c
index 81bba33e66a7..088bc31f7018 100644
--- a/drivers/usb/misc/usb251xb.c
+++ b/drivers/usb/misc/usb251xb.c
@@ -114,6 +114,7 @@ struct usb251xb {
 	struct device *dev;
 	struct i2c_client *i2c;
 	struct regulator *vdd;
+	bool vdd_suspended;
 	u8 skip_config;
 	struct gpio_desc *gpio_reset;
 	u16 vendor_id;
@@ -637,6 +638,10 @@ static void usb251xb_regulator_disable_action(void *data)
 {
 	struct usb251xb *hub = data;
 
+	/* A failed resume leaves vdd disabled by usb251xb_suspend() */
+	if (hub->vdd_suspended)
+		return;
+
 	regulator_disable(hub->vdd);
 }
 
@@ -713,7 +718,15 @@ static int usb251xb_i2c_probe(struct i2c_client *i2c)
 
 static int usb251xb_suspend(struct usb251xb *hub)
 {
-	return regulator_disable(hub->vdd);
+	int err;
+
+	err = regulator_disable(hub->vdd);
+	if (err)
+		return err;
+
+	hub->vdd_suspended = true;
+
+	return 0;
 }
 
 static int usb251xb_resume(struct usb251xb *hub)
@@ -724,6 +737,8 @@ static int usb251xb_resume(struct usb251xb *hub)
 	if (err)
 		return err;
 
+	hub->vdd_suspended = false;
+
 	return usb251xb_connect(hub);
 }
 
-- 
2.43.0

