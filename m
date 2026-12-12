Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112964;
	b=mjJPqsKQDhrOjFWUTs2xONJp3yV+DLLlxVwaB1ffWJo7qi4SXOBUGCbbBYi/ouBve+n2
	 c6oxFCtA1iT1t6aJt+G+9Dui4HTD6Pzv0bXwxBhL/pQCYPSKkQeMUnLf+qA78N3pJ22vr
	 nemO3xhY5lDjFQtzwnbyfPNeA2fwWx5T84Gj2XY68Rc9P+KrG2h++6jXU1Hgzt19kHRsU
	 g0DDMoqLC7/SGPwdrTcKEiMFjoV2Q3ZkFLPJK1Zej+/HIoiQ3ZJpRgWgfqlFX3v2me6qA
	 lg08q3Nd0NvPChGHteiys05G6NVqV1IQX23smTPVcNnhr/gIvfInGU9w/EplVm6918w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ctPQhBPs2eN8+QiQrLZN+8/1YNK8bHkDi8GMk1/DQG8=;
	b=kRT0TQS2RWcM+0cQsvDloJUvMhqIbIwiQjEoSYGfucLs7zyO5BV6yJHSd1zhkKvV9cGa
	 MNCq9+qDF8LY/WpZz5lKw6FdgvoNwKGgR5RqX5H37IN3AKNPwB77N5OIU4ZH/K1HFznTs
	 eFA0C4IS+3pMpE6hSLbT05867LH2wbiuE1Xg/i1viJyyzY+FqfTNwwFYSXW1N64lL1L3h
	 QBmgxAGDmR+dgbReVEgTEKbRpPsSPl57kkHtq1uSBoaWYXL9N7kZaxONcoMZY3a76ty0Z
	 ITV8c77u1HibX6C8vxjVsQXV8s0v7GRCK1iYohczZ7TjHzh2esVJVynJhKCYgp7l0/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndWNuWGP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3016C606A689
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3016C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndWNuWGP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so20841765e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112963; x=1797717763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ctPQhBPs2eN8+QiQrLZN+8/1YNK8bHkDi8GMk1/DQG8=;
        b=ndWNuWGPV7vUJAm41jUdhKa+6Gj9QLWoSObjZTXpIrtvqULI9pzOCyhDAWF79pulLE
         u7zqkB2mVGr9RzJiDcF5Y54CIvl/j/e27q0e1mRJ+7OYo9289Kfxb2MrFnvwjBx8Qv6R
         IcalgGvUnQkACHal7qesz0dhXG0Z0UOrGCVh46eO/WNlcFhTvj31IVRAecITPTi3AG0Z
         8tbh6mLlnDYS/QqV3Pc7ZUATZHA6LmEd9IuTrzxocLvjT0CaPkI5c6Q4H2FSgCsAfy2k
         ZZztwkMYdY3e6PxfTZymgP/6D3Nw1ze+NBait5MjDXQi7QGiVc+qIopNBcrrlUgLLIFW
         7yig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112963; x=1797717763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ctPQhBPs2eN8+QiQrLZN+8/1YNK8bHkDi8GMk1/DQG8=;
        b=SY0bqARjIdKu1miA+AIiiDCQImdF804tS5h0rofZg6Xi2azOZZOG3dzZOSfpa8NV5q
         xgz+GSjW4EGeIqV7lduazfZJG3yBXlACePA9+dUSLr/HY8WH7FA7yQbr8e5M8cN9lfJy
         rLrGwoyWc1jb/mYGx0+CwbuKHozMvRbLVP8xGVcqEK2Ht8JN57o+Mkd8Vi8IFLBm4stM
         au37IRt5PWeQznKrfcuM5qx8yobKDo8Q0Dn/qGat9d7aolPpa/+yhQQxfoV3Uc+2Kk99
         TnrWyH/GCZ27u8D+aHIHW/bSJP5KpAh54SW9Q+akTESWszauJNl+dfdoLmXWF/Xm0zg8
         y4yQ==
X-Forwarded-Encrypted: i=1; AL+hErGT3YoCQCW0Ug9Ofpqjnn4QxSpdyb1YZvEkunO+NZ7KKIgU0l4qmylJMYJ4Ns5OODYD9z92FyMJhzjL8TA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IXCs8paouU+FfRFkiby5jhT5o/+XwlbuQKi/go+Rs1vIe6aNF
	qbxDuQOt+zOByr0LpFwfzHR8bEapj/4zW5zmHEFn6uZsNFCU+wHS3mft
X-Gm-Gg: AZFdTZeQnAZLKPqja/BoXroHrpnHqe2rZsfMgobHaKO0wTnljPdJ0tSLAxweSGqdoqu
	cmfv2NySVoW3dff/soeymJjYy9vZapSfY5M4Kch56CMMTbw5uEfuWd3+leKK1sjXeel2RE4IZpT
	lZ2dfz89fQrN0mGYLOVt1r+w+cFbzn9Xc2fU7GJz+FvHcYmU9Kvj6pkj9bCCSRXyUAHtPEfpdHq
	tdKwDP/dTXcyktinfwrIwtJBhvkbx/GfaiOK/Bds4vvD0yFWiHAxkWyUkhhMYn+jrubV0GWTpT3
	m3lVHj42looOnpcDZdrfJYqHMB/FkgsWkZ7b4CiBz3+To5rr2INjOT8+IRCXSohx4Ye+6VQm7qo
	3jilNgc6TaXBcRF75V976X1e5Qf3J9ad5IfBmbj7VY5xJymRbGGbfEO+0tfqkeTn/BzX66DqSCX
	fAf1YVJBBxNznrYrto+otGJ2tC42KQvd9JnSGBcMOqPyn4VrPAAS6rrMj6JLxnCbjzqqsx8WyMN
	QeWL8CJJKd1unPxI8gwMKdITjTeilh3U/6VijTpo8H/P/hO+EJuhJUWCeqbgReuoBHhwsh3c6qk
	+lkXG61gjKB6OQXPNkOzxn5IKRi2Vitza2Q72sUk2RQCSBjEr7wfdoBCempAP6Hh4K+GhR4=
X-Received: by 2002:a05:600d:82c5:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc36887537mr43917885e9.13.1797112962620;
        Sat, 12 Dec 2026 14:02:42 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:42 -0800 (PST)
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
Subject: [PATCH v5 05/16] HID: ft260: fix sysfs store failure notice for big numbers
Date: Sun, 13 Dec 2026 00:02:11 +0200
Message-ID: <20261212220222.26874-6-michael.zaidman@gmail.com>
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

FT260_ATTR_STORE returned the feature-report transfer length from
ft260_hid_feature_report_set() instead of the sysfs write size. For
values like 1000, userspace writes more bytes than the HID report
length, so the VFS retries the remainder and reports "Invalid argument"
even though the attribute was applied correctly:

  $ echo 1000 > .../clock
  bash: line 1: echo: write error: Invalid argument
  $ cat .../clock
  1000

Return count when the feature report succeeds, so the full write is
consumed, and the error when it fails.

Parse a 16-bit attribute, such as clock, into a u16 and convert it with
cpu_to_le16(), because the report field is little endian. Before, the
value was parsed straight into the __le16 field, which is wrong on a
big-endian CPU.

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>

---
v2:
Fixes for the issues reported by Sashiko:
- A failed feature report is not reported as success.
- A 16-bit attribute is converted with cpu_to_le16(), so it is correct
  on a big-endian CPU.

v3:
Subject reworded after the original out-of-tree commit, "Get rid of
sysfs store big numbers failure notice". The v2 subject read as if the
patch hid big values. No i2c: prefix, because FT260_ATTR_STORE serves
all store attributes, not only the I2C ones.
---
 drivers/hid/hid-ft260.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index b12ddf4f82bd..3faf2ce7f681 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -1439,56 +1439,60 @@ static void ft260_attr_dummy_func(struct hid_device *hdev, u8 req, u16 value)
 	}
 
 #define FT260_SSTAT_ATTR_SHOW(name)					       \
 		FT260_ATTR_SHOW(name, ft260_get_system_status_report,	       \
 				FT260_SYSTEM_SETTINGS, u8, ft260_byte_show)
 
 #define FT260_I2CST_ATTR_SHOW(name)					       \
 		FT260_ATTR_SHOW(name, ft260_get_i2c_status_report,	       \
 				FT260_I2C_STATUS, __le16, ft260_word_show)
 
-#define FT260_ATTR_STORE(name, reptype, id, req, type, ctype, strtou, func)    \
+#define FT260_STORE_NATIVE(v) (v)
+
+#define FT260_ATTR_STORE(name, reptype, id, req, type, strtou, func, conv)     \
 	static ssize_t name##_store(struct device *kdev,		       \
 				    struct device_attribute *attr,	       \
 				    const char *buf, size_t count)	       \
 	{								       \
 		struct reptype rep;					       \
 		struct hid_device *hdev = to_hid_device(kdev);		       \
 		struct ft260_device *dev = hid_get_drvdata(hdev);	       \
 		type name;						       \
 		int ret;						       \
 									       \
-		if (!strtou(buf, 10, (ctype *)&name)) {			       \
-			rep.name = name;				       \
+		if (!strtou(buf, 10, &name)) {				       \
+			rep.name = conv(name);				       \
 			rep.report = id;				       \
 			rep.request = req;				       \
 			mutex_lock(&dev->lock);				       \
 			ret = ft260_hid_feature_report_set(hdev, (u8 *)&rep,   \
 							   sizeof(rep));       \
 			if (ret < 0)					       \
 				hid_err(hdev, "%s: failed!\n", __func__);      \
-			else						       \
+			else {						       \
 				func(hdev, req, name);			       \
+				ret = count;				       \
+			}						       \
 			mutex_unlock(&dev->lock);			       \
 		} else {						       \
 			ret = -EINVAL;					       \
 		}							       \
 		return ret;						       \
 	}
 
 #define FT260_BYTE_ATTR_STORE(name, reptype, req, func)			       \
 		FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, req,    \
-				 u8, u8, kstrtou8, func)
+				 u8, kstrtou8, func, FT260_STORE_NATIVE)
 
 #define FT260_WORD_ATTR_STORE(name, reptype, req, func)			       \
 		FT260_ATTR_STORE(name, reptype, FT260_SYSTEM_SETTINGS, req,    \
-				 __le16, u16, kstrtou16, func)
+				 u16, kstrtou16, func, cpu_to_le16)
 
 FT260_SSTAT_ATTR_SHOW(chip_mode);
 static DEVICE_ATTR_RO(chip_mode);
 
 FT260_SSTAT_ATTR_SHOW(pwren_status);
 static DEVICE_ATTR_RO(pwren_status);
 
 FT260_SSTAT_ATTR_SHOW(suspend_status);
 static DEVICE_ATTR_RO(suspend_status);
 
-- 
2.43.0

