Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112980;
	b=wEnwbh7RbMquFPgeaOsyRDv7BPjV5NFTj8k8M4k+SfAJP8FmLHMeD/8zPobeD8Hwri8E
	 79jCZzd+z1n0Oz3MI9j5Tnz75J3oxxxnYB7MJPjfG3Rm6LZxLGtV4XIQYTI4FbSEpF4HT
	 pRMwiXYnwtXjrlMhEZfpukkDpQH0och/dNq3GW9ZUKrR9Omw+a4k9DYB/I0Yl6Wwle6JU
	 /UM5Qz6xdmNyVc4msN7Cqe5RALAR2SYNIleFVcuapcgj5RUQnjfQp7jLqKS2OQsIbJi4Q
	 WLGfIYtr3HSSAytfiWYnlORmE8eVW/sdm/e3MIMRA6THMl6ak7JuLUyTsnXqeo9eFDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
	b=22ZkVaOcJgZ6+pUL7y5drQVygtvegWdw+ClD3B+F8qNTVph5fLsXMPn2+2uylodnmM/4
	 kwz9xtwnBZxGqRQ3QbZ+fpkuArb66XXl3AIgcsdlwh+WmmYviyYLFnk/pomjgiSv8UMRw
	 ynX2mf4appp5CS0VfRAOTf9GRx8u+sEYR7Qs6ynpW+59w9d8p6paLro7jKo/ypnc4ysYT
	 odHAU9IYRAWndapECWuXCSK2Wxsu6iS8LPFoJXu5bWOmAllGklvJeJmn7IcFveUkINioE
	 UKZ5M6Dj+o3B3QTvba45/lRztOP3EFb+DRMO9zzsyg7/7CBwSsXiUkAylX6mqrYV6/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVrhs51z;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38499606A682
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38499606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVrhs51z
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a32576da88so1207001f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112979; x=1797717779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
        b=vVrhs51z9XYPMO+KClJN++gll3Mrr/K/o1ZXFAACEypPUBECzynKCescBOn12IGvbb
         cMcap+mSQ3CqmVw2D9S1o+L4QGd471g4qsEmsDUOq7XZMvBOf4Ew6jQXFyEOzd3nHH+Q
         ruvTk+uUpR1+CC9FeltTz9zIs1uypaLeaj7FBfD8RdmeJgYlpk7U4bvnQZ1iAIltjzR6
         2m7ErBb6tXfk4DfLMNOZeewdSMPADFNt2Dw82v1feMZzIUPagJF/iO2dLzINDLuyxIqz
         9tY5sFm9EbRd/LcZuQcmdazTRaE3TQRFIDi8XXypl40Uh2eZ3Bv/CxWmXzvpew5d9I3y
         p0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112979; x=1797717779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Piw0p/ilb3PzocBnInxDYYD7ofSvxwoRzpq/apjK8ZM=;
        b=s9CoX+kdUBwO6dkHjdJzxYrlf4m4DzMDS/U1hUglKKzcTgqGylp1GJgITqiTHzSu3W
         fJf+xf0VhDPqvaarZQXWw9zmHZ1CIKN9rdMO3qjSdsblwhQsFlE+40bm1RE0SGCytB9n
         0CVAZc62zKU/tA0V20U+EI4kS0M3U0vJHAngtVUcoHYm4Pju8UD/qJlrjqK0rZIlx/9J
         e7t/4CXL1M4rE25Q+b+bqwrBQtGttqFqrT315k65wT3oBr9LSPpEt4x6fpr43zrx5met
         g9f66J70uru4cYYQIxzH+S9tSMV/RZkroBZpoCoH374rOVv8FFKPrEBy+sq1IqgyyAwg
         eYvQ==
X-Forwarded-Encrypted: i=1; AL+hErFUtofefiL+LMTAOZ+5UAT373EmBuO1IDYlnzgWlzY5Zd3WymIOWe/QZxmkd6L5j1pb4GX67ErC6ZDaqvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfJsNRiJDaPTSP7hr7/rbbvdIv0mqaawqL+mVXlGU80O4vXpIT
	4e0Hdi6EAlczmtUcqRiq1eQF20ltFY1hp+CNi2fC9wZii0vKzAzVbNl3
X-Gm-Gg: AZFdTZfAeUsPpygB/EK3jQDbOKn7M7fz+vFbJaEe71IxBJ6kjCuRr/xQpl3O0oZ+UaE
	Z6U3mZfgJ2luMSZ5k3O5ZZeG4ObsMvSO8FTsreff6Q4amMJjwzecu0gSzVBbvQv7/t8i0wQ27F/
	bpBYXRjgV5O+v2zOLv6+rgIolWMyz7/8L/ZqtPdPptT7rDMr2+Sr6EthPGmHyyK7x9tJ9pgoyvi
	974cACNiApn6XYqmbuWoz9cChTs5tfax21VIguMySiIeh7GSSJtpT8Ffbq++My1JeEL9RnpqErU
	NQ9ULgpUtQcwJCwLkMcdxuWFVy9HZGTE3bV8SkZAaViL766equef6rCPQMF3Exet6TI0dWHuV0g
	Id3SIdSzolcKJWXpWQNSL4dFyui49XoQASxZMWhdd8laTwIbktaRpgVrGhLiUzN+RtResDUlLAs
	Hw3L2s/j0JDV7GWQHlcRyTESewqBuftAfgBK0rA4BDH9ZlT2dNETbuDVA/5cqsZzOYaSjoBIE7v
	SKRJdyzUQipG4KKBk58LwEo+BPamvqYKZWL42MsmMG+BqJhztCO+LeAeYAUkf6oTLfKUc0MBWBo
	ZMTb8Cf/OTPuRGMuhwIhB5y42Dy118FaFlxRESY+tfIGKzt43zjAL6g+5IwZ0PMKHh/f2Zk=
X-Received: by 2002:a05:6000:1acb:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e55ad99808mr3187622f8f.21.1797112978571;
        Sat, 12 Dec 2026 14:02:58 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:58 -0800 (PST)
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
Subject: [PATCH v5 13/16] HID: ft260: i2c: reject an I2C clock outside the supported range
Date: Sun, 13 Dec 2026 00:02:19 +0200
Message-ID: <20261212220222.26874-14-michael.zaidman@gmail.com>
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

The clock sysfs attribute passes any 16-bit value to the chip. The chip
accepts it, reports it back in the I2C status report that clock_show
reads, and runs the bus at the 100 kHz default. A read of 2048 bytes
takes the same 0.298 s after writing 50, 3500 or 65535 as it does after
writing 100, while 60 and 3400 give 0.387 s and 0.058 s. Userspace has
no way to see that the value was not applied.

Refuse a value outside the 60-3400 kHz range named in the datasheet
section 4.4.16. ft260_uart_change_speed() checks the baud rate against
FT260_UART_CFG_BAUD_MIN and FT260_UART_CFG_BAUD_MAX, but termios has no
error return, so it falls back to 9600. A sysfs store can return an
error, so the clock store refuses the value.

FT260_WORD_ATTR_STORE() takes the parse function as a parameter now, so
a word attribute with no range of its own keeps passing kstrtou16.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 597ab6fe21a5..ab6cf2539ee5 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -85,6 +85,11 @@ MODULE_PARM_DESC(debug, "Toggle FT260 debugging messages");
 
 #define FT260_WR_I2C_DATA_MAX 60
 #define FT260_WR_UART_DATA_MAX 60
+
+/* I2C bus clock range in kHz, see the FT260 datasheet section 4.4.16 */
+#define FT260_I2C_CLOCK_MIN 60
+#define FT260_I2C_CLOCK_MAX 3400
+
 #define FT260_GPIO_0_5_COUNT 6
 #define FT260_GPIO_A_H_COUNT 8
 #define FT260_GPIO_TOTAL (FT260_GPIO_0_5_COUNT + FT260_GPIO_A_H_COUNT)
@@ -1546,6 +1551,25 @@ static void ft260_attr_dummy_func(struct hid_device *hdev, u8 req, u16 value)
 {
 }
 
+/*
+ * The chip takes any 16-bit value and reports it back in the I2C status
+ * report, but runs the bus at the 100 kHz default when the value is
+ * outside the documented range. The report gives no way to tell the two
+ * cases apart, so refuse the value here.
+ */
+static int ft260_i2c_clock_parse(const char *buf, unsigned int base, u16 *clock)
+{
+	int ret = kstrtou16(buf, base, clock);
+
+	if (ret)
+		return ret;
+
+	if (*clock < FT260_I2C_CLOCK_MIN || *clock > FT260_I2C_CLOCK_MAX)
+		return -EINVAL;
+
+	return 0;
+}
+
 #define FT260_ATTR_SHOW(name, reptype, id, type, func)			       \
 	static ssize_t name##_show(struct device *kdev,			       \
 				   struct device_attribute *attr, char *buf)   \
@@ -1603,9 +1627,9 @@ static void ft260_attr_dummy_func(struct hid_device *hdev, u8 req, u16 value)
 		FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, req,    \
 				 u8, kstrtou8, func, FT260_STORE_NATIVE)
 
-#define FT260_WORD_ATTR_STORE(name, reptype, req, func)			       \
+#define FT260_WORD_ATTR_STORE(name, reptype, req, strtou, func)		       \
 		FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, req,    \
-				 u16, kstrtou16, func, cpu_to_le16)
+				 u16, strtou, func, cpu_to_le16)
 
 FT260_SSTAT_ATTR_SHOW(chip_mode);
 static DEVICE_ATTR_RO(chip_mode);
@@ -1639,7 +1663,8 @@ static DEVICE_ATTR_RW(clock_ctl);
 
 FT260_I2CST_ATTR_SHOW(clock);
 FT260_WORD_ATTR_STORE(clock, ft260_set_i2c_speed_report,
-		      FT260_SET_I2C_CLOCK_SPEED, ft260_attr_dummy_func);
+		      FT260_SET_I2C_CLOCK_SPEED, ft260_i2c_clock_parse,
+		      ft260_attr_dummy_func);
 static DEVICE_ATTR_RW(clock);
 
 static ssize_t i2c_reset_store(struct device *kdev,
-- 
2.43.0

