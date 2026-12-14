Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243930;
	b=v1ZLu+sG0ZG4xdZ44Q+op43GKeMHFWVHuTmQt+rUEE5pl1J8dGrmTIqJSJrtXc5mGmKs
	 attOHW/uU50295KeiDcp3mdIfgzp13aYoRK0ZoPDWJEUCQNE0ZSdkI/YHQBinrLXqrzcB
	 m60+tO0hSSQ+KngzNufq9BPKkJA6ZrwzJnuIpAvLBtGuX56+AIpoPtZChHOULR81L9Gun
	 Wwbahs78+sx0dzrbNTUFHm0tFO0ig6Lgsu6XEHeE2iqC7sOTgaBK9jGTsJx6fnKeVfp20
	 YahEaPatEQlOf4bG+R2+RSzpDvrtJqSC2IGoAa/vqzZHO0DcDQDUAMWPvyTOoL/qrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oSbM/7va9QPv0suPVeVNQQtNREvKhvPoXvm1Ac+qHoI=;
	b=S11BgfojOF653QDZaY5yvTVTpKxT5Qgh6xpGf3aOee9XOQc4UO96wRMrskNkSx7JLvpp
	 nsX6LVq1DVWGn1WQE6tqDqNC2DMYY6ZgD1YQWqctB0SNfpcjHYAAt37vHMUtKxPBUJP+w
	 ItdB76MRu4+FdTjT9h36BaAlNO+4IwL+Uht+QnGd6/B9BI3tnw9ladbWi861twtY452oe
	 lYEOkbCoaff6oYBVyZSJmbjRlUOaT84EBo4axnETB9YUHbIBghNVqI9aZm5NcRjdvQ6wL
	 KMEs97Wdd/MY75U9WYaxN610FIx341cReEjnfwqFycf7GsCeUXMeMI6kJMDQ9DW8O6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZAnSnoR;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F18606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZAnSnoR
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce150734d53so1501328a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243929; x=1797848729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oSbM/7va9QPv0suPVeVNQQtNREvKhvPoXvm1Ac+qHoI=;
        b=HZAnSnoR4nEpgInkwt5DMV0ASuMtat2L5G1SOet+Lvo/tWI4EIfTRSewe3yyaVmNfR
         KmLAG4IRL2Tm34czOcxJ+F/hxaKSGNbBTWmLIp7i1I8QuEYJyu/Ot+OPw3dHHl+rG77d
         IXEaRmF+AhDXWbhSeXgEQe6KMYJOq4j99GKSvFipH521kpcA3VJ5fLjWOnM7pY8MZKXh
         qfPDY/7+0ou0ZWkU5dw/zfDRXQEi1PNRmOiB9/CRl1B5HEuFp+o2OOpnEcYoiiiBqIcJ
         zqoiR425mhc4od1lbw0KvGfBDR8AvGHMfrZTVaGRLLKIJk6aVMec8g29CyxBQqlQrGy8
         d6Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243929; x=1797848729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oSbM/7va9QPv0suPVeVNQQtNREvKhvPoXvm1Ac+qHoI=;
        b=p8pMxwOfYvQfLdFgXNpnTFxS4IihkEgIysFYluJL0/yJIvOSg1xlJ8tmlpxzo/Hawb
         KyAQgaeHsv5rn19JIknAXXYFW3ABjU79h1T0nlEyNZ23CVhmHtO+2NCjB6+a6bur6QXw
         SNVe7kLkdr0j0W6Dk7qPjGIWflpP8zgFzHDAuYmKdNh3HaPj8MYJ1j01WIoEmQZhJTNP
         hFk2cmrkD9GWcSyUyaSWvMgDwdDvJpDfSqEypad+R7ogwvu0kog5/IUXgVvpz+Lv9H0p
         kS9/KwbAIObd8oyGQV6RbqmMRrAv5kAGW2/xHVhU/jzCpoFHmoDPcvv35XSXpZIEyQHe
         as4A==
X-Gm-Message-State: APuU4Z9gnE3mUVS9KX3BmoTreE/aJyY5D4yoBvOKHzaVBPmsIXL3s+St
	tjYwzx6OETfwj2dzLhmZTV9mB4ltr573T1Gcw5g4zmw2DxPEybA98ws1
X-Gm-Gg: AZFdTZfGjZCfSEq5aLe5YZYvCDVOikzylKLIGG73vH+6DrXYZ/Nir1ziTv7InHCOqmQ
	rhdhyKmmGWu4p66WtbgFebZ+ywFhIp3EydIvS6oX/RSvY/O7IsENpHX2CpX1EySgxHyd/kwzrL0
	rU9Cbk0NOvBl9dEUxYy1zZgBO7PvlYlf+3HisRrWR1fQ+YnlAHOcxutDk5TYu0s4u971E4DXn5J
	bbfg2YdDCgE3ptyFafhX+BM8yWg2/wZ2PTEnD32qWwr3oZYQCLEzKkmU8LEDFY7AEIEm7qWBYft
	gZWu+EkcY7cr9cZG5GbUtu0Bj1N+CDUPQqH9JNzLoJtQY02nkNZEe+Vc1+0UOdczk9t6PG0SzOi
	+c+5mHJP2cyTakmw1GPBHs/WRU9U0U/OZOhQaHE3FCFaY1x5PeJ3jxzzzu3bY072NpET1sQbKvm
	z9yRr9bq4kl9e6lAtO5gYmZrhzhEbi0HIB8UKNWOw+VJdkhvFX/GZGjqXw8Z3DPwqyworLAp0LS
	67l5LpuR/kRRHDFI+VeMCU6BBGs8t4UsY9OQAVOvX0oUS8DQsR1yY/RNXUhi4grIjpBgrljt8xH
	Y2PR0qzP6TraX+Zm6nEGV6+KBw==
X-Received: by 2002:a05:6a21:ed13:b0:3fa:285c:7567 with SMTP id adf61e73a8af0-423426f2558mr5310636637.27.1797243929111;
        Mon, 14 Dec 2026 02:25:29 -0800 (PST)
Received: from nixos ([103.176.18.218])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd93asm3212261a12.6.2026.12.14.02.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:25:28 -0800 (PST)
From: imlunex2011@gmail.com
To: Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	Samir <thisissamir04@gmail.com>
Subject: [PATCH] gpib: nec7210: honor timeout in nec7210_parallel_poll()
Date: Mon, 14 Dec 2026 16:25:17 +0600
Message-ID: <20261214102517.2075825-1-imlunex2011@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Samir <thisissamir04@gmail.com>

ibrpp() starts the board watchdog timer via os_start_timer() before
calling parallel_poll(), but nec7210_parallel_poll() waits only for
COMMAND_READY_BN and never checks TIMO_NUM. When the interrupt does not
arrive, the wait is unbounded and the configured timeout is ignored.

Wake up on TIMO_NUM and return -ETIMEDOUT when set, matching
nec7210_command() and pio_read().

Signed-off-by: Samir <thisissamir04@gmail.com>
---
 drivers/gpib/nec7210/nec7210.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpib/nec7210/nec7210.c b/drivers/gpib/nec7210/nec7210.c
index f15d38dfa4..934cb59147 100644
--- a/drivers/gpib/nec7210/nec7210.c
+++ b/drivers/gpib/nec7210/nec7210.c
@@ -52,12 +52,15 @@ int nec7210_parallel_poll(struct gpib_board *board, struct nec7210_priv *priv, u
 
 	// execute parallel poll
 	write_byte(priv, AUX_EPP, AUXMR);
-	// wait for result FIXME: support timeouts
-	ret = wait_event_interruptible(board->wait, test_bit(COMMAND_READY_BN, &priv->state));
+	ret = wait_event_interruptible(board->wait,
+				       test_bit(COMMAND_READY_BN, &priv->state) ||
+				       test_bit(TIMO_NUM, &board->status));
 	if (ret) {
 		dev_dbg(board->gpib_dev, "gpib: parallel poll interrupted\n");
 		return -ERESTARTSYS;
 	}
+	if (test_bit(TIMO_NUM, &board->status))
+		return -ETIMEDOUT;
 	*result = read_byte(priv, CPTR);
 
 	return 0;
-- 
2.54.0

