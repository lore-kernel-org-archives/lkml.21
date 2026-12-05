Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470043;
	b=ITCYP/EqlYkEwUYVeyZ35szyv3siEyOw7OGWKcJeHUXgZqWCnf45B7B9MLdEpCW5m2ql
	 0EamOjRo8C3bfes4z9tXsvBmmjH3SrB+7BJUXHnI0z5Me9xkSA0+Q05+6tiMWfRS5VXlC
	 J/V3DnpmZflm6COIGY8lc7O5qhhIG+OxeOxO29q8FpbNQyANFa8VRwdOmO+WZUpo820DW
	 /k3MvH6TRx/0wqYS8/7f/v0w6pwPJIGuqE6gXbDeGQoJCT2o676oFg2WV8KiuYLGEZSIT
	 kLoMOIcC74gOYwQ+cbDmM+XsetpOnCJg8x2FrMkp2Nv0hE907adrPd2r5XV0ZC9mJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=js1OAmP4Na0gtqg5kT+Q7US8w22Xwwx0af3JUF7f+bM=;
	b=BNcy1n14St1HMdYSzN4jmS11K5bct9rygYNPn9pZjBv5NoR++LZFRZzgp2+j0LWHnfY3
	 pBpVtoV3P77Vp5mRvLkTU3IEvpW14qUJR+CfoCj91u6bh/jSnKBr70W0IG2zMn/3q+TRg
	 KhTDhsxLUQi5LHRymgHRD172f39zzQVAm0YOnEowsDhgfdqSANPoZeiaSWn9Yg7qGZDRq
	 PrbMpYv3VJA80i7aOt8ameW0QOLR85ign5dyQAzT37PpooPINJEKfcw4+chrO8KE2Whsy
	 7Zg9wI5cHk3XhYd+SNx8ZFOnD8pfqqCerUQvFszJlnC43BnoOh3Ni4rNVN75o4OyLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYHtOwg8;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B272606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B272606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYHtOwg8
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b271e573adso847538b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 03:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796470043; x=1797074843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=js1OAmP4Na0gtqg5kT+Q7US8w22Xwwx0af3JUF7f+bM=;
        b=gYHtOwg8GyBXDux3eKpIX7iFPeGCSMD7gMLg0D25jGefOLH16T5G+Yrb5/ZUwIu6mu
         PYUR9ekuinTAyDdlwsP3b3c3MEGqxVDzAbMA+JQVFmn6tAnTrmSaYgKOpR04X52jyhXY
         7mbprNp/yHUig16WrJBrqOPq4HmliPbS704BbfngYIgBwQ2L5zCAFWjyGlW2thL1ExtM
         FdehWTtW0JGCqi0guEewVPxp13WEaGVPoqVYVdTvhUX8NBA+o/brZxkcgwJIJFPOkncD
         91ah5vDjg7dWkH5oUmVfou9TmZnJmBBxdg0K2IVh94aN0RMsHgfUADgiphSCMMZevk+N
         AR7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796470043; x=1797074843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=js1OAmP4Na0gtqg5kT+Q7US8w22Xwwx0af3JUF7f+bM=;
        b=TYO6wgYOCAneABgWGJMJPOwagfG8xNUjuo1CDnIDmcPVDRa+DzjSVaKdVK/AfGLhJc
         mnyz6ITuSF4jxg6whsK1SC1w7YXwMYzRBz+2RzTJjJPqI35DL5di2OGMbBEi2JoqHjXk
         PE23O4WI9VqAAmz2cYQiWwjSbY+7Eth7sObAnoyXTCTMh5LNHvN5J8WcOgRFCCx9NlcB
         wN5u7GnLNa05t0YSiCpDEPytPljwgOy2nrNGQmzBOA8xtDPGEqA8rC27Yhu9FKX6k4Jg
         hHXHdkeu5OdGrFHL+10/CLFJyTUcDlE9gJoov5CeSFSGxsK/ICamdPBVS0LCFZkpYr5K
         8YhA==
X-Forwarded-Encrypted: i=1; AL+hErHhPYgLaiH2BDJAlMnv7CcVHy0pUms8YcNYSsYjQ1Rb5GXuax5YFV746yz1ETO/QD2yq5mqxIx3+5pbYug=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb48oiI3Rgl2+JU9Ah2XJnbJP6Ppp0ir7j7VCAScXMFUEUW+ME
	OvOidKuhG0VJHRMsZihx1If7Ue0qLVHSTT30NfQqNvzekEpr5FeCqtwc
X-Gm-Gg: AZFdTZeUJttgRw3Omb4x3J80Rp4WBo3SGP3VniyZ3laefvuvK7A2It4pwdLn3HgMrhx
	oBclS2kviw525cNn0BR+gEZ1q2v99w6naHRAQL3x3zWxKz+9uMb7HOoCFOBj7lIJQIRS9W3BNzV
	J7K48UJdUTsL61KTGPx6f5zicWqQfZmRs6NAwoag0BideS/lhFgMgdVBbhR2Cd3iEZPXpEVtbgs
	kAPJ3XNzxUMSKfKS0nOFJy040W+jBRMR9aafT/K/f1i5P/h8zU2yQc33mhVg0HoPc6yjBtXUd/U
	uk5Ii2w+khW1xRCWj5cvw40TvI4WcjGr/ayMOtl2n02P1kB89FouP6woa6XUSLHlNbr8bTmWe6F
	868KehOipdhb9w0cdG9VWY7U3EkFfNuiToExVdqzpF8BBR75TFtVcty7n8e9IoPRRIZw7AHp0Ld
	YG2jMbP73PUvX1d6jOnVTeTQFYFMr9wNX+AEDro+cY+wbQZD0CKjzBSSVhkwXlyOEd5dVyt6zyv
	4j4lgscTx0l3ue2g/Q3TS0UY/YMQ5kIvxDXSy3xpfpi8R56xKu5bkxEI8Qb1SZFzcQ1e52dthrR
	wTCNVVoDZ7c3lAekVONy33zEHslC7Q==
X-Received: by 2002:a17:90b:4f88:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b5e0605411mr4439773a91.30.1796470042702;
        Sat, 05 Dec 2026 03:27:22 -0800 (PST)
Received: from archterra ([123.201.215.116])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm738836a91.0.2026.12.05.03.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:27:22 -0800 (PST)
From: Arihan Bhor <dogestad24@gmail.com>
To: gregkh@linuxfoundation.org
Cc: ovidiu.panait.oss@gmail.com,
	error27@gmail.com,
	gustavopiazdasilva2102@gmail.com,
	singhigeet1729@gmail.com,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Arihan Bhor <dogestad24@gmail.com>
Subject: [PATCH] drivers/staging/axis-fifo: fix formatting issue
Date: Sat,  5 Dec 2026 16:57:09 +0530
Message-ID: <20261205112709.106964-1-dogestad24@gmail.com>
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

The issue as reported by checkpatch -

	CHECK: Alignment should match open parenthesis

	#249: FILE: drivers/staging/axis-fifo/axis-fifo.c:249:
	+		ret = wait_event_interruptible(fifo->write_queue,
	+			ioread32(fifo->base_addr + XLLF_TDFV_OFFSET) >= words_to_write);

Signed-off-by: Arihan Bhor <dogestad24@gmail.com>
---
 drivers/staging/axis-fifo/axis-fifo.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/axis-fifo/axis-fifo.c b/drivers/staging/axis-fifo/axis-fifo.c
index 3aa2aa870ea9..13a4f329a2e3 100644
--- a/drivers/staging/axis-fifo/axis-fifo.c
+++ b/drivers/staging/axis-fifo/axis-fifo.c
@@ -246,7 +246,8 @@ static ssize_t axis_fifo_write(struct file *f, const char __user *buf,
 		mutex_lock(&fifo->write_lock);
 
 		ret = wait_event_interruptible(fifo->write_queue,
-			ioread32(fifo->base_addr + XLLF_TDFV_OFFSET) >= words_to_write);
+					       ioread32(fifo->base_addr +
+							XLLF_TDFV_OFFSET) >= words_to_write);
 		if (ret)
 			goto end_unlock;
 	}
-- 
2.56.1

