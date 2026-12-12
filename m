Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112982;
	b=rx9SOZ7e6ljj1shf3M5WOJVrskJAkG2imvfkYtSKyvsau6PjIjim2xk7m1hZYA4e3sAs
	 DTwFc8gbnhbW18N7XR9MKT+11rOZqOtUoIlYIICrc+WVVSp5TVfieWP5WXbxKsLjTc7lG
	 ujXVeFQ0X0rIeXdPxdLCkkZ8wv5hTwwdfCIl28YyUM7dT+GwopHsZjULfLWv/TRi42b28
	 SwHFuJoCHe/WPx3g3rxshcO7Mp6kjNZrrVNKs3Cu8jn6TYxpg5bJBZMPH7AIiqv82VTpo
	 G0/kirwA8J33LRx1ItAZnHy7Nu2+vxqYM2p2v12t1FVyuVHr1kM3nehv3nkUiuT7+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
	b=DVoHnII9FUVug4Onz/nMEkfn14OZY3s2/Mz4GUpFmcMSalbxNY0sY2or5j3Bk7yJKN/n
	 YIfQyH9JgnxfJ8oT68EZ89ev0rKRKLhoNdo1tVNYU3dUxUiU25XCE3C8pst++LYCJT3xA
	 iPSgDxzmF3GOkQYP3n5UcSeGPsjidor7blcKutrYqYoP4RrFOxRTKfOf7/wgJ1MhcfwcV
	 W9sMAM4w953XFrucpNng0O9AfB9LalsAGaX69sLaNgr+nuPUDwjXGmSS0QwtvrAUz24sn
	 QsQ1CXTseIAAGri6A5NuJE4aEamK7hXpfwKVbwYC3rDubHgFwZABTeX5UNe6YtY8XNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2077060A2637
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2077060A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUu0rdM6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1259184f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112980; x=1797717780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=wUu0rdM6YHf5e5+kSn1TELuVyFyTPFQuVhqyTa0W8WzNG8DjB1ycdZUlxG6LtT7IKg
         MrUYJ/a8YftMr8vQsJ2mX2ERqaDAE50aNMcEKIYi9K9TGkOXfL7L24sacHvYmtGmeq1B
         VS0WOOpJ80J9uAMSZJ7tG4kcRsp0XlvtIw7KZtgp2EGkUPuZ2D0A4RgVR+Ha31QToVUb
         5l6Rr7JVu0k2pt0hS1ob6wE/Lz8FLUq4xdR7gTBpEzztPgS7ZJW97/XCxQ8xJQDzUNzh
         tniG7D06jXHd9HNLuxtgf7g+5/ptTH9neiB9UxOU9Dr/xZ6aaiC7Zk7z4rMieNTq3bYj
         Gz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112980; x=1797717780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPBKyc7DV1zZYEd7qSwd11jAlxQWaGFeHO68anUhyxg=;
        b=t6kEJYqKDn4DNSA5hapgG7ycRNEd4GwXem3YQNDXGPZEjJ7Hoa8a0WulYaQ+Ex8+1D
         m+zp34MAcJjiIIUDvkRyprp6iusRYwtTfNx6h4+Iy3Y+2A+6GTuat+GTQRmpiK4zyiaW
         yPR7eR1/2gkUu4BLxSC79S6D50nayBYUyGoXjPymgG8ZP4Do0AJT12rrp7AZ/T1UTLV8
         BhELHLLC2h9tWV4pMTVziAgnr5E49WWVCJvjJVqWscBO7DGBcqZ0oOgh9KhC4qHsytdf
         lpnhVL8t0xSj04Zgz7F8tuCLXTKUYX4guSsxQCUg04LVdODNBYIAiwhFyQnuwmmm1xN3
         vrMg==
X-Forwarded-Encrypted: i=1; AL+hErEQv9+hTKkgWoGYzIQl4wUZt0iVbn4gobOnwx3I8al6X37nW7qxI7xM2449pRNt1XhKN6mYzaZ0d6f3xxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Zx04CsvnJozoyd0aBNfku3PqaYV+wNr096KswCl2FEMDwZjV
	4kFDw8PHwRYpVyMmAScvGwYSxtwESZfeRTG564KuYiD5WrJ6ygX38mZE
X-Gm-Gg: AZFdTZeOo62nxEXC7JEEW8O/uFpikhi9g+6+FPRIK1WR4FVv/S4I58k0iw204kT7P1Q
	gaRDLi1Zq/S3wICgbBAPLO4pjR8rlx9LMgXWZNHb0AvawrSvqDbEZ2uVoJ1792xhpzN76lgAA04
	eQlzVzmI0RheZfdBIUXbumq0c0F5eTr32WjMlFD0fiUteb08dglIVwI5GvVwl8Dd4hLN5+Uxryj
	uuX9TgLEQ1S2P/kIeeMxUQaZ7jFtBrW2ha34MSQAlYEK882tXIjLrTcvHCnRSC/pYvSQSMITIdx
	0GbXgUZtr/Aiz8W7CLNwdMGPS08p5VovEvJgTcY9/cN0c+oc7ipNAK7Fs1vc7eAVipVwNZYQsVN
	s1Yc/U8LiYiqM8Kv4wUSy9aIhaQOm6G/qfjjDbXPWveBpg19+uKg7NQzc/ooyMMYhqQF8EEgCGp
	wdGCSv89OBtf7EAfVG9LtlI1eFMDopx2qRY8BG9293DuAu5K3qmZSOqGoLOD6GN9FPDTOTbiss4
	HlcVZgpMEAouBvRW6qj4ZbDYVttM6BvUoXBmIxljcd1NrOOpDg7IPz13v3uyz5RBtY+YlJMqUpF
	8GIHnJdite708cWf/2Z5tQMV9TxE26E3/4VhfYfiHXYSBTVcUw==
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr3213959f8f.29.1797112980509;
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:03:00 -0800 (PST)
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
Subject: [PATCH v5 14/16] HID: ft260: i2c: fix i2c_reset sysfs store return value
Date: Sun, 13 Dec 2026 00:02:20 +0200
Message-ID: <20261212220222.26874-15-michael.zaidman@gmail.com>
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

A sysfs store must return the number of bytes it consumed. kernfs
hands that value straight to write(2). i2c_reset_store() returns
whatever ft260_i2c_reset() returns, which is the length of the
feature report it sent, 2, not 0. The "return count" below it never
runs, so every write to i2c_reset returns 2 whatever its size.

A write of two bytes is right by coincidence, because the report is
two bytes long. A caller that leaves out the newline, as C and Python
code usually does, writes one byte and gets 2 back, which is more
than it asked for:

  echo -n 1 > i2c_reset   1 byte, write() returns 2, bash ignores it
  printf 1  > i2c_reset   1 byte, dash reports an I/O error
  echo 1    > i2c_reset   2 bytes, correct by coincidence

Return 0 from ft260_i2c_reset() on success. The value is discarded by
its other callers, ft260_hid_output_report_check_status(),
ft260_i2c_probe() and ft260_i2c_abort(), whose own four callers
discard it as well.

Fixes: 6a82582d9fa4 ("HID: ft260: add usb hid to i2c host bridge driver")
Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index ab6cf2539ee5..67b56e7c1273 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -595,7 +595,7 @@ static int ft260_i2c_reset(struct hid_device *hdev)
 	}
 
 	ft260_dbg("done\n");
-	return ret;
+	return 0;
 }
 
 static int ft260_hid_output_report(struct hid_device *hdev, u8 *data,
-- 
2.43.0

