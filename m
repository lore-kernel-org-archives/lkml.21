Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112963;
	b=Jcxz6AtBExu07l/cbyv+JA513zWaJwRsEA+hZCRmVl6iZXWFl7EXxtOB8Udx0f11DV7i
	 hL8xtS2q7FkeCxWTTvQfRTvmiHI+Xes1qgU1I90Kz4WCZUHRF3tCzSOzbL6byQzpZ8Rcs
	 cY/z90SE+jSaQ5e/HFYIi9WSbzIqIKO41etShDDOFMypzH6evFfESqptseKjqfG37GFS3
	 xE3B0nCaFU3ckaKeJVO6fttGGrlErCvZKhSEgUIcwenWy6F2vXwO+HUVw27/iaIJAOf7Z
	 b6MtmKcqV95yF8AUsivqd62rE0TEuCcIqnJNNfkJq6h2ZP0bC5GlQ18utY9WaUXUjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
	b=BN+Y07OVBtYrtAK24u7QDR2QxUl5CofsRiRm0Qlp11GNme4SFSkyFbWsAFzg12hIFZ5N
	 ysFyh/92w0jlpOF3wi9sPn9F/zhO1UfjrVPeMGuOvuWLeSdjKBWpcRZfQLp7M0O4KQDOB
	 5U0DXYuNeSRB/G7Ynk5VqAMvJLLccHIKt0o0RAws0RILUP+L037ihlK9remHQ15dHSy8f
	 +Nz4BKyCRuBlUczKJjd16eeAReGk3XS6jmq7/re561F9PDrlztyQ8OQRqKFj0aKu+CeYh
	 x3D1PCMT9QXeukjKdRkPgi9rlYjner2n/mLNZO53PZpE5fd2No7kY09+NE0i6QQAY1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UgVaUI/p";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD16606A696
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD16606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgVaUI/p
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so20841535e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112961; x=1797717761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=UgVaUI/p+kOJiTl3xUNFLWszrvaYp8PwXYkEVECazroG3mvBAc8+7bgF7qS1wdRkD5
         3+mSocauMVu5c/cT+eT0A/23q4pKOv1UIo42K5crDto1UipD0wmhouJrxbOjE1Z9ZqjR
         YfOj0tY6yQ6yQuF+j2xOmbQv3wJgxexIYfURkuU81JNWB016e8ASOWDCWlarOWypTMv5
         1/vD4Wqa1Sp67er6ZN/SednqYPkEbPzNEzRjM+ly0AZylhP+lI04tY4NkYUG+bD/mVgb
         EiKKL4yly70QDeiLdjF8Skuttv7Lk6CFCrql/usnM93a/kPLONKIKm1XGqzGtngKl1YH
         Ngzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112961; x=1797717761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOq1Luyw+XgCtnfYo4XlhayR3UhvchfX6hsbJodk7oE=;
        b=VdD/CoMhVBU/ONzBBYvsxeNRaV/RFPzvgPneYYzVinuejLK49EAERiWZ/5CrwLB4rt
         7ryqgfp6VRin5HqFysYq6hGluBChKDoIYqPe6cblYNDGmdutOwo7SnNLuVJ/qFwiwNuB
         m4+PQfh2UfURILAC2lZ4TMhwU0D3tHRLIe6luBpSPEQD67kCSzjdJy8f8igUl4DB0mYi
         s4G974WMo5FlFHkJJrn+3Dk7BNXPmCKtWf0ZWJjDL5fwkDzx6hsZYVZzWfbDi91+Ll1G
         5CX5MB9ptETovCXSeel2ie3keeeq1c3dNGe9ykP9ZUj7bviYqEwSXF1SqgpweYHHvnC3
         3i2w==
X-Forwarded-Encrypted: i=1; AL+hErE1d4r0ZBATaysRr0gmgZxgK7L4nE5pKoDqU4FfbRb7dXqLcA1ZJej5A5X/Xzt0RzcOf5ivWhFlClmbPcA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rBJ3Z+q8sXr6ND3v3DJNKG6T/8sc489KffJRjE1peh25xaipZ
	KFQlmQYfZD0Py1a559daUFqjcG6RARF8Ugi3tRavW6LGf9uYze2Pme9n
X-Gm-Gg: AZFdTZe/zZ4KZiimaRqmZuPQFanXYZPcfezzkMTDizBzrPeJhm+H6NzIu1wrw9cJJ+W
	eODWRxYjwlvYR0qgfWTs/rIPNgiCkQd3cbAACvolSpVxdBIIBnxEaBGWpLnm3LSeh6nf8rLl3AJ
	XUBD6jnDdNcf05Oyt30BojmtxunPz0Gb/hiNuhHL5XTdn9e9dKB5dHn6HESeFW2H4oCUl+nSnSM
	LMHbAGapgrwNcV9HX8lI260uMQOkstgOQDBweVwerQPZcr/qm/6Lk+wX/ZR4YT51v3PqnZf7Sdb
	yNV/91pGsqFYKFgeo9g5iDUr5OIL6NngG/zKSxnwNJKaKAKVCMhq+cMLoQru76BeRSG13ZE4paK
	hJsrsZYSqjCHX/ZkkS/CQqm86joS+Vcjw+rWrQqvpZ0swUuvCWZwsJGZ45PJkOeWno3VHfD8I0S
	svj0mJkHSR2O5HjfErezv9qgBrwvx6Enw7xVXkPJBRsAkBli4E9bMDcZkf07B4Bdtorj2mXAQ4o
	uhPM9zcBRiF57zdP4EkYtV13N9UIcaT5nieU+YpUyRbVmRtLJdrOPjlN+d5+o5vOsU0lLQsmSaa
	GRWu2kvOIChbGQw/NpigPgrBoF5x+L40OEALPTGCbuTiJ3qSHg==
X-Received: by 2002:a05:600c:474f:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc368b5f11mr40086195e9.25.1797112960613;
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:40 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 04/16] HID: ft260: i2c: reduce driver module loading time
Date: Sun, 13 Dec 2026 00:02:10 +0200
Message-ID: <20261212220222.26874-5-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

The HWMON class I2C client drivers register the address range to scan
during the I2C master module probing. For example, the lm75 module
registers eight bus addresses scanned during the ft260 module loading.

In the case of ft260, the bus is scanned by ft260_i2c_read, but due to
an excessive read completion timeout, it took about 40 seconds for the
ft260 driver to scan the lm75 address range before exiting the probe
function.

Adjust the i2c_read timeout so it depends on the amount of data to
read, reducing the lm75 address range scan time to about 200ms.

The 25 ms per-report budget was checked on a UMFT260EV1A with a 24LC512
EEPROM by shrinking the timeout until reads began to fail: a 60-byte
read still completes at 9 ms and times out at 7 ms, against 5.4 ms of
wire time at 100 kHz, so the fixed USB, HID and scheduling overhead
costs a few milliseconds. At the chip's slowest 60 kHz clock that chunk
needs about 9 ms on the wire and a 180-byte chunk about 27 ms. Scale
the wait by 25 ms per 60-byte HID payload so a last chunk of 61..180
bytes gets 50..75 ms, not the single-report 25 ms budget.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fix for the issue reported by Sashiko: the timeout of the last I2C
read chunk is computed from rd_len, so a chunk of 61..180 bytes gets
50..75 ms, not 25 ms.
---
 drivers/hid/hid-ft260.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 0ee56a9605d9..b12ddf4f82bd 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -19,6 +19,7 @@
 #include <linux/i2c.h>
 #include <linux/jiffies.h>
 #include <linux/kfifo.h>
+#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -65,14 +66,20 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
  * The ft260 input report format defines 62 bytes for the data payload, but
  * when requested 62 bytes, the controller returns 60 and 2 in separate input
  * reports. To achieve better performance with the multi-report read data
- * transfers, we set the maximum read payload length to a multiple of 60.
+ * transfers, we set the maximum read payload length to a multiple of
+ * FT260_RD_ONE_REPORT_MAX.
  * With a 100 kHz I2C clock, one 240 bytes read takes about 1/27 second,
  * which is excessive; On the other hand, some higher layer drivers like at24
  * or optoe limit the i2c reads to 128 bytes. To not block other drivers out
  * of I2C for potentially troublesome amounts of time, we select the maximum
  * read payload length to be 180 bytes.
  */
+#define FT260_RD_ONE_REPORT_MAX 60
 #define FT260_RD_DATA_MAX 180
+
+/* Time in ms to wait for a single HID input report at ONE_REPORT_MAX */
+#define FT260_RD_ONE_REPORT_TO 25
+
 #define FT260_WR_I2C_DATA_MAX 60
 #define FT260_WR_UART_DATA_MAX 60
 #define FT260_GPIO_0_5_COUNT 6
@@ -704,8 +711,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			  u16 len, u8 flag)
 {
 	u16 rd_len;
-	u16 rd_data_max = 60;
-	int timeout, ret = 0;
+	u16 rd_data_max = FT260_RD_ONE_REPORT_MAX;
+	int timeout, timeout_jiffies, ret = 0;
 	struct ft260_i2c_read_request_report rep;
 	struct hid_device *hdev = dev->hdev;
 	unsigned long irqflags;
@@ -730,6 +737,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 		} else {
 			rd_len = rd_data_max;
 		}
+		timeout = FT260_RD_ONE_REPORT_TO *
+			  DIV_ROUND_UP(rd_len, FT260_RD_ONE_REPORT_MAX);
 		rd_data_max = FT260_RD_DATA_MAX;
 
 		rep.report = FT260_I2C_READ_REQ;
@@ -754,8 +763,8 @@ static int ft260_i2c_read(struct ft260_device *dev, u8 addr, u8 *data,
 			goto ft260_i2c_read_exit;
 		}
 
-		timeout = msecs_to_jiffies(5000);
-		if (!wait_for_completion_timeout(&dev->wait, timeout)) {
+		timeout_jiffies = msecs_to_jiffies(timeout);
+		if (!wait_for_completion_timeout(&dev->wait, timeout_jiffies)) {
 			ret = -ETIMEDOUT;
 			ft260_i2c_reset(hdev);
 			goto ft260_i2c_read_exit;
-- 
2.43.0

