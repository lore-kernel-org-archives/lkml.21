Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143393;
	b=bFDq4BIVYmhy8rQusD6E5PfgSXzWr9NUD13c6rWc5TtyoEGP5elfzXXuwJiiiC+0k7WE
	 GD4Fb3e/x9z0+WRNfRUKM8MUwTtuUd9sWsuq2NfTOIPX20pV4fOqdlJ7E5exEHS8rHDrD
	 B6TQ9xgw2rhXPFfb1jg7wYhOPYSw1j24UKrJZQg1rYEDOsOW8/saa6zIVa/msx1E5Asox
	 fbv2D2BlufuA9ErjVuDVebB1+tFbAYCK/rs1cV8wMcE5eJnTMioCUIfZBHwse49mobJZk
	 97bT/JMT3H7cITPILcmGEVXD9DS17u8r1+VKjXU5yLbj55xyiKLP/iT2PvctYgDQkWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ereQcmZx4B+vpQElcVPMNICoMI1HMtQxvh02HkzCUOU=;
	b=sUJgvb1utWpOz8DsamfT364IwPmHBHglCDOL1KINmW/ftB8jvhvhYlQLA2o0DQ47FA4a
	 nzRCeGZMVhXC6LhgjQzcfdOLZBEh+oPlj4efvqtALLMuuIHeSKyap5VDKyILDwHE9vGav
	 zvjJd1ISY1eSrVMaEwPivpi8YcXuIrxLj6f8b8xHLfaph/8G1YORbKSVofJC9RiqnRnjk
	 PQ8zPjdodbI5+nDyewBqQ6741QogCuHuR3JErJwHOr2XvvTYReHmmcXr17dc5eNx/9vFT
	 kY1Q51yGTlyL9LbC/c/ap7TiSdhlm/QljaUQ6NMB6355NTach1ik4WuKsCkMoePxe0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XmGc/3eG";
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E70606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmGc/3eG
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924848d319bso26851276d6.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 12:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798143391; x=1798748191; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ereQcmZx4B+vpQElcVPMNICoMI1HMtQxvh02HkzCUOU=;
        b=XmGc/3eGUSKq/rGiCUoKREVB17tc2NtI7xJNnLNNXnoPhnZ5gmRfn8JGpKSxFCR5C8
         /E+fiO1ntTudFZj9+eWjYO/ejNWIYCLLu2nbr5zUHeZCuKspnkszXqLiKdsQfxpHs2b9
         0Dgx5rJb3sb7bL0e9derBQaFdhhlHwLqE6eybko7njauJVLMTEPmNwSZ+sQdp3lH6fSs
         9Yz4e4sqyZylW00tyM3isjhKkz0a90NSfL2a/J2VC2LiQaV3lpGwbaKogOtABZ9d0pL0
         WOi4yZhDPI6kau6KRQb7ePDzV7L9DQ8kL+Cm9NjxHuR/6PemuS3/AffjEziIb74qptoR
         jQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798143391; x=1798748191;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ereQcmZx4B+vpQElcVPMNICoMI1HMtQxvh02HkzCUOU=;
        b=x1O7TDS493sqL8FYn4maGJYVDm5Hz3FsVCr/yU/4eej+j3rpUzAhqwIlfEHzQmdphu
         W+rFfJmEQ7PiQepDslCrStNXeHSrQ5PRE1eXXv9LPEYxFM2ABP2I2iAczPMJg6G9UZn3
         7OBESZmob7mNqmWxaktq6A5iPsaJeu3dm3Ezuo7KNNG/4Q0K/kzjvRKUH9WlfuzglnqT
         QsKJl8/qveQPcJTFR/dPLCPsdC+OyA9UMVCSQvXxutI8TAnZPHd4iMw6WHj/xaJvBrpA
         hJGMxSiuaK22F1X5SlJ7YSt29ONBGYFP6VG7dJfr7CYyyG7tT1Ap04WbLJxURuCECfwt
         q2aQ==
X-Gm-Message-State: AB4q+uFfnLuPMZas/y03rQF3ePp3Km7iJsnHx+eCLMpkI6y2aK7bpUDF
	0DglFkXaXhvHNuTtkaNDjGeNetDaan4AEiLC+NLwvy8cqL3VyY8Cw26z
X-Gm-Gg: AZFdTZd23cA2aSZTMBhBdEq00hSUeaIhPwYLbExACBCzB6PbPu/Xm7xm3ykHyW/qZe/
	TEsTIG3VwpRdvz0B0Oaf4lFeBfDXIstoYqzpiQS7C55RB38XLCvrqFjgSO7Sp8MmCfTm2N9op19
	0s7hk7N+XDJDF2gSqcW1JnaP9h1kgvfQFqmcwwGLt/MthVlgI5oYHN1gR2Ppu2pSRY3KJXlL6kA
	S3TqRgWYWBmWmNsOubA7DAHov85pWAF8XP4MafM5kf1BDOeBhubVdMAsOCfK6eiqoaed62nbudr
	10mwaGSJFD9EIy81p2b6w9zRKMiCypOoTv6pjbt+jsTHoM4h7OzrBoYBfgmUvGVEz//3PVVhqv1
	Wd1CY/WokE5Mg12Z/qHosc1tfZbgytOxMDgMr8lxLx9LsBks+Y1SZBQ2jGTouN5N5rP46+2nBEz
	QcAVI2Xfo0YUfyezFpGGSWdDOQIaHGCMRrGtIRGBovBh4MOAJySghbvHAm3xiF7lumC+YwFQgRP
	5cIeACCVCsknGuQNahmRBa2oXyXJ/ZUc6V09eS9mZBEntxH4jxh03GrE21rQeji09eVQWtI90Po
	GY01ulTwTZd246h2mQmCjb13gyxvoDwkmFi7bsYnGmaPzRCD0nFpb+8OjeQo3chGBM26nqOhN73
	ryrE=
X-Received: by 2002:a05:6214:29ea:b0:926:5983:d77a with SMTP id 6a1803df08f44-9265983d960mr65786366d6.44.1798143391468;
        Thu, 24 Dec 2026 12:16:31 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm141485276d6.5.2026.12.24.12.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:16:31 -0800 (PST)
From: Felix Huang <akafelixab@gmail.com>
Date: Thu, 24 Dec 2026 15:18:46 -0500
Subject: [PATCH] nvmem: m24lr: fix big-endian register value reading
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-m24lr-endian-fix-v1-1-2451ddd31dd9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrE2ik8bCVcRC28EIJS0iEXdXL
 L+XvP+CyEE4QpVdEPiQKItPUHkGdmh9zyguGaigUhFpnElPAdk7aT12ciIpcpas0UZpSLc1cJq
 /ZN38jrsZ2W5vB+77AWwqwpV0AAAA
X-Change-ID: 20261224-m24lr-endian-fix-212dc2cb4b14
To: Srinivas Kandagatla <srini@kernel.org>, 
 Abd-Alrhman Masalkhi <abd.masalkhi@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798143545; l=2008;
 i=akafelixab@gmail.com; s=20261128; h=from:subject:message-id;
 bh=5t8FKv/7bX8SglbjsyNiTAgwcP0vM86s56iUz/fgI6Y=;
 b=m/1RM7HryWiThNSiCI2dor3Tt2sT0sH3jU0PKDdQ57r8JId0IqYal3nXqQI3N8Z/FnbWjcfny
 JguVZDxU0/ADqDyDRX7AGMPymGwxEXSQHvruX41EhcUnCNkS73JSozF
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=Axl3BM1UWa+m0/AWcEhRIdIk/WY9FnY4wZkyQn64uVY=

m24lr_read_reg_le() extracts 2- and 4-byte register values by
casting the __le64 input buffer to __le16/__le32. That truncates
the integer value instead of reading the first bytes from memory.
On little-endian machines the data happens to sit in the low bits,
so the result is correct by accident. On big-endian machines the
data sits in the high bits and the truncation returns zero padding,
so register values are read incorrectly.

Use get_unaligned_le16/32/64() to read the value from memory by
byte position, which is correct regardless of CPU endianness. The 8-byte
case was already correct and is converted for consistency.

Fixes: cd5c5e0231c5 ("eeprom: add driver for ST M24LR series RFID/NFC EEPROM chips")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261202123040.QucVF99z-lkp@intel.com/
Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
 drivers/nvmem/m24lr.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvmem/m24lr.c b/drivers/nvmem/m24lr.c
index 04bec3a5b138..6c0728d9ce54 100644
--- a/drivers/nvmem/m24lr.c
+++ b/drivers/nvmem/m24lr.c
@@ -18,6 +18,7 @@
 #include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/regmap.h>
+#include <linux/unaligned.h>
 
 #define M24LR_WRITE_TIMEOUT	  25u
 #define M24LR_READ_TIMEOUT	  (M24LR_WRITE_TIMEOUT)
@@ -340,13 +341,13 @@ static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
 		*val = *(u8 *)&input;
 		break;
 	case 2:
-		*val = le16_to_cpu((__le16)input);
+		*val = get_unaligned_le16(&input);
 		break;
 	case 4:
-		*val = le32_to_cpu((__le32)input);
+		*val = get_unaligned_le32(&input);
 		break;
 	case 8:
-		*val = le64_to_cpu((__le64)input);
+		*val = get_unaligned_le64(&input);
 		break;
 	default:
 		return -EINVAL;

---
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
change-id: 20261224-m24lr-endian-fix-212dc2cb4b14

Best regards,
--  
Felix Huang <akafelixab@gmail.com>

