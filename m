Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780926;
	b=d+G2ijd4kCGoqoyT3/DD3kQC7IlDKkCBcAf7lYy3sTSlKkhCwRDVhdlJycWFvCtyIuWG
	 9qT35TTYHJ4zAw48C6e0PDi+HquZemMK6mIRHSHHgXzu18rxuEgXwac1QS/fPT0JrYlZZ
	 f6NDsE2g4n372/m0Ioaezv7xi4jSbddiNqYHQCB2dMIxg9oNijOqoM/whJCJiPrjwF7sh
	 HKUpodEYLNclhjb7ILNEAYbgsH4FfLIlRII2D6/1EgnPXsgBhQETiOX5vtbwK91P1YFD1
	 1XBhJWzfkp1ReegYNoEQEmfH9ZAV7NgbfPssZlaygdtBtH3RkhhwYr6cfRfhxem+r5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rkHpGSBWYzxx5FMiN2jh4ji3fdg5RHlVMZVhcK9uvgo=;
	b=PUVnUdJp4BO0Q4JXmgMSLq3qcoa5XR1bPMS/MU10qEi6wO7ENyDXlbfvvJbYWFBbugOh
	 Is8Qgh9RnySb4e8r428Z8+v2gKRhz9ayAI9xFF98jMXW9mMOEMTavbXcUABHyUWkG/0wv
	 xso8YInENPDt7HfIJYyy4kgtKhjBYY7sWl4RKeDno01S+KBltWSGkg6U6GqTaIS/ACXlF
	 ci4wGJf7Ad7zMP5vaYHgbaKW01nbcdgkAxjvT5HjZZ0nF3NcDbPZVyebuGdczQSMo7rBD
	 6X8wqiuhODEAxE8TCEWbPXAvoLlKSw4o0CgEw3TZoWXt2UG3gT5BnyQERKr9ctX56ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOhVaqcO;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEB7606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEB7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOhVaqcO
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso200269eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780925; x=1797385725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkHpGSBWYzxx5FMiN2jh4ji3fdg5RHlVMZVhcK9uvgo=;
        b=KOhVaqcOqRss6Ft0gKuQVd1G6Z9aLMkzMSO8hJ+4Bsox6p/psE9WPlCb1l2Og6YAeD
         4mrrXgFO5nxdOc17EmaMx6JozfFy8lOk8RaVEkNetNdc9goiPsIhaSUO+sqRj15oRqT5
         2KgTyFuV0N8W/fqklFckbfjj4B5HWOoRpln00RrzCe+y1L5BQEdnifCsSFiP4kXKrR+M
         fU9gZ2jYx4fyYM1y1XBkCzG+ks44xqMfGtGmU6DxT3F/uIVRiRLuwSuOdmjN80+wwf6m
         Gs/8ZL/PxuROjgOMg6DLyW3A14NqzdA1H9g3h1eD4z7YEjV+qT2s5OZSSN6RRB7UsTu8
         ZRAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780925; x=1797385725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkHpGSBWYzxx5FMiN2jh4ji3fdg5RHlVMZVhcK9uvgo=;
        b=KweoWuGndGHa7EmBNxtLhJdsrJsoiZqa0aclNQUrCr95PYkX/tL0GjGgurQGZvfVuj
         Bbp/nfDYxmNyHVl/sA8gzqndRml2UHS/+zRIeVdBuv+B1jEiRzt5J5j4c8EowHPjr0+M
         /2QFnqwEPeOLgHq2xeU0Zl7xVZVlA46B4M/OGHaWscxynU4Sh3r/w8MufX4041V7qX1R
         OM+RzaInu01H6mF9kZ6xiXCs7TTYgJ5/6XrTd32q3aDrfv90kCfI90vCw5VBhTCpCpgG
         2dlNzAuT6tE/7O2OvJL6w51ZyAfCxk+71qoJx4tgeoYbImxe+trUZbVTtVm/KeDrtNnP
         vY4g==
X-Forwarded-Encrypted: i=1; AL+hErGn6uxTfibXFRu34shv/IPEEyj3HIlfs5XEzGuM/MdQsSuY6cdh4Bf2KdLaKYJMpFSERnIesayzF/2rlLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlPK1kE6LeUE9iOBdd69RlFu0ZJ5XvDzr0DSd8dNCaINH0cwc+
	emIxkoudytXz+Jk86tBj6OBOX4nTJkYvU9zhcm4zrM2OvUwIs/seLS9R
X-Gm-Gg: AZFdTZfLsspeSFZ9p5IcgKcRgwOX/KUrqHqB2Yzd3d2zYRb+GjPWExi/gshAJNqtMPj
	I46yUxqWSi9Wlf+cb0rwPdkcxfur31oxi2ftqdx1oNVGM5CVQ48R0dXXP5b/68dsSOR5H3JQi3r
	8Es6c/TePD9wduozKJEq2uUQJksdHQdfHfTFh62FCiz3F0UAuB9m43gXpe4t2TymF62MTg0i3jP
	xCgJaBZW5rSaFTMdsFtacfx729QKI2jegyWyznW8L97g+tMCPA9Q9/mqM05fdc54SNrnHIht3wY
	Jp3IUJMlu9KNHOhENAErDylvUuYrPVHg6C66AxB5I5nR2UxfOx3Q13C71VCveliCnoNFf4U3vAn
	kReIncn+obYG9ZvzUGXG57Fs+1/EncENkV7KACumI53qlRr125LtiozSUW6xgi2Km8rReTe4vos
	c1eQPifYw+FSRBV51xx9oaBzcNMI2YT9K1j5pNjhI2/SR7mekcLwM7daAVM6rHVkT8KIvtn64N/
	HPsbbeohm9rKtPS+i9sCvmkF9wLRwUbj4+f/ZkW9nu8oDCx+as3Ka4sr6PLaFnuDRshRz+HOK8q
	ONocrIJfIPskYh2uSlp5dyyqHFX4dWDuOhOyjrwfaw1+HRfK6qe4gKBNyuzz0Yk0L30TNkkVC+6
	zZnEL359aEJrN
X-Received: by 2002:a05:7301:144c:b0:375:50d9:474e with SMTP id 5a478bee46e88-389bc408bdcmr1332386eec.4.1796780925045;
        Tue, 08 Dec 2026 17:48:45 -0800 (PST)
Received: from Stonking ([2401:4900:ca93:75cb:d7fa:f02a:4c73:f9b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm2057995eec.16.2026.12.08.17.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:48:44 -0800 (PST)
From: Rohinthan P <rokinthanp03@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: dw2102: validate I2C message lengths across all xfer handlers
Date: Wed,  9 Dec 2026 07:18:37 +0530
Message-ID: <20261209014837.14087-1-rokinthanp03@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Several I2C transfer handlers in dw2102 read or write msg[].buf[0..1]
without checking msg[].len first, which can cause slab out-of-bounds
reads or writes when called with short or zero-length I2C messages:

  - Check msg[].len before accessing msg[].buf in
    dw2102_serit_i2c_transfer(), dw2102_earda_i2c_transfer(),
    dw2104_i2c_transfer(), dw3101_i2c_transfer(), s6x0_i2c_transfer(),
    and su3000_i2c_transfer().
  - Fix two warning messages in dw2102_earda_i2c_transfer() case 1 that
    printed msg[1].len instead of msg[0].len, reading past a single-msg
    array.

Signed-off-by: Rohinthan P <rokinthanp03@gmail.com>
---
 drivers/media/usb/dvb-usb/dw2102.c | 61 +++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 5 deletions(-)

diff --git a/drivers/media/usb/dvb-usb/dw2102.c b/drivers/media/usb/dvb-usb/dw2102.c
index 4fecf2f..8c24479 100644
--- a/drivers/media/usb/dvb-usb/dw2102.c
+++ b/drivers/media/usb/dvb-usb/dw2102.c
@@ -265,12 +265,20 @@ static int dw2102_serit_i2c_transfer(struct i2c_adapter *adap,
 				     msg[0].len + 2, DW210X_WRITE_MSG);
 			break;
 		case(DW2102_RC_QUERY):
+			if (msg[0].len < 2) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     buf6, 2, DW210X_READ_MSG);
 			msg[0].buf[0] = buf6[0];
 			msg[0].buf[1] = buf6[1];
 			break;
 		case(DW2102_VOLTAGE_CTRL):
+			if (msg[0].len < 1) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			buf6[0] = 0x30;
 			buf6[1] = msg[0].buf[0];
 			dw210x_op_rw(d->udev, 0xb2, 0, 0,
@@ -334,7 +342,7 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
 
 			if (2 + msg[0].len > sizeof(obuf)) {
 				warn("i2c wr: len=%d is too big!\n",
-				     msg[1].len);
+				     msg[0].len);
 				ret = -EOPNOTSUPP;
 				goto unlock;
 			}
@@ -352,7 +360,7 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
 
 			if (2 + msg[0].len > sizeof(obuf)) {
 				warn("i2c wr: len=%d is too big!\n",
-				     msg[1].len);
+				     msg[0].len);
 				ret = -EOPNOTSUPP;
 				goto unlock;
 			}
@@ -367,6 +375,10 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
 		case(DW2102_RC_QUERY): {
 			u8 ibuf[2];
 
+			if (msg[0].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     ibuf, 2, DW210X_READ_MSG);
 			memcpy(msg[0].buf, ibuf, 2);
@@ -375,6 +387,10 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
 		case(DW2102_VOLTAGE_CTRL): {
 			u8 obuf[2];
 
+			if (msg[0].len < 1) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			obuf[0] = 0x30;
 			obuf[1] = msg[0].buf[0];
 			dw210x_op_rw(d->udev, 0xb2, 0, 0,
@@ -407,6 +423,10 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
 		case(DW2102_RC_QUERY): {
 			u8 ibuf[2];
 
+			if (msg[j].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     ibuf, 2, DW210X_READ_MSG);
 			memcpy(msg[j].buf, ibuf, 2);
@@ -415,6 +435,10 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
 		case(DW2102_VOLTAGE_CTRL): {
 			u8 obuf[2];
 
+			if (msg[j].len < 1) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			obuf[0] = 0x30;
 			obuf[1] = msg[j].buf[0];
 			dw210x_op_rw(d->udev, 0xb2, 0, 0,
@@ -444,8 +468,9 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
 					     DW210X_READ_MSG);
 				memcpy(msg[j].buf, ibuf + 2, msg[j].len);
 				mdelay(10);
-			} else if (((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) ||
-				   ((msg[j].buf[0] == 0xf7) && (msg[j].addr == 0x55))) {
+			} else if (msg[j].len > 0 &&
+				   (((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) ||
+				    ((msg[j].buf[0] == 0xf7) && (msg[j].addr == 0x55)))) {
 				/* write firmware */
 				u8 obuf[19];
 
@@ -557,6 +582,10 @@ static int dw3101_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 		case(DW2102_RC_QUERY): {
 			u8 ibuf[2];
 
+			if (msg[0].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     ibuf, 2, DW210X_READ_MSG);
 			memcpy(msg[0].buf, ibuf, 2);
@@ -597,6 +626,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 		case (DW2102_RC_QUERY): {
 			u8 ibuf[5];
 
+			if (msg[j].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     ibuf, 5, DW210X_READ_MSG);
 			memcpy(msg[j].buf, ibuf + 3, 2);
@@ -605,6 +638,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 		case (DW2102_VOLTAGE_CTRL): {
 			u8 obuf[2];
 
+			if (msg[j].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			obuf[0] = 1;
 			obuf[1] = msg[j].buf[1];/* off-on */
 			dw210x_op_rw(d->udev, 0x8a, 0, 0,
@@ -618,6 +655,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 		case (DW2102_LED_CTRL): {
 			u8 obuf[2];
 
+			if (msg[j].len < 1) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			obuf[0] = 5;
 			obuf[1] = msg[j].buf[0];
 			dw210x_op_rw(d->udev, 0x8a, 0, 0,
@@ -647,7 +688,9 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 						DW210X_READ_MSG);
 				memcpy(msg[j].buf, ibuf, msg[j].len);
 				break;
-			} else if ((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) {
+			} else if (msg[j].len > 0 &&
+				   (msg[j].buf[0] == 0xb0) &&
+				   (msg[j].addr == 0x68)) {
 				/* write firmware */
 				u8 obuf[19];
 
@@ -737,6 +780,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 	while (j < num) {
 		switch (msg[j].addr) {
 		case SU3000_STREAM_CTRL:
+			if (msg[j].len < 1) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = msg[j].buf[0] + 0x36;
 			state->data[1] = 3;
 			state->data[2] = 0;
@@ -745,6 +792,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 				err("i2c transfer failed.");
 			break;
 		case DW2102_RC_QUERY:
+			if (msg[j].len < 2) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = 0x10;
 			if (dvb_usb_generic_rw(d, state->data, 1,
 					       state->data, 2, 0) < 0)
-- 
2.55.0

