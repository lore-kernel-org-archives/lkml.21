Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112081;
	b=RRBZMkSwkGE78BLaeo8K5KFkV1K8ezfVMkYwMg5zaBVrc7I35Z65TcRrL6aaKRPrOCY7
	 8P36w0/ncBfP+A3btkPhLFynJ44A8hL2yFU1ldiq22Lv3T2iTePFIiIiV5z1hr7YDUN2T
	 VWrvf8BZJiNWxSU9CjSwpezdB+s64m4sCC7G9UvTOzs/voHTT2Odv9kgNxO6DPgF4frZQ
	 QlZ3CFK+p9l80bEp68YjgPIDB9Mbswe6BT5Jij1euDjthQmTTrZN+1SANTnv6/IKiFAxH
	 a4gtNnROxd4Tn8MPQN8FCHyeLDLieYt2xlyo6+fU9HdYa4qZcsIURBaj9bW9FMH7UOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=2LC6TTooKlHi3nKT43E03mCPSyP8OE5OkCaivvfmv1U=;
	b=lAVNIZKAhdhaQKnfgGolXyii0WGWJXkXCQ/iOmltdJqIkOSpIFOcfmE/2b69tBoCevXX
	 4kZxD9apkPocpiIB71U7652TZkzCtK6ieXwieu6JYWEggaQhO7DxW3d3g5nAE1q8aKcK0
	 wyeUzS3gwnDpWmSXoW3ebv1Z3vNKH6FaroI1TXJzSqi2j7Q6bJHeizjF0PLDW+2k2qBUE
	 DxIzm+w/AXXkYiIHDNta78SWLc9uOAWD56NuqLXU8kt0m/ORXmhs0J7PxHULqKGp8pcTi
	 T6/S7Ux2UjCqQzKEOOgwvecs4WAMa46UWV2+WqeVLz8nH7fXMOMLcgsN0bmpqMXHTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lqy8EjU9;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6412A606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6412A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lqy8EjU9
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso1250877a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112081; x=1798716881; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LC6TTooKlHi3nKT43E03mCPSyP8OE5OkCaivvfmv1U=;
        b=Lqy8EjU97F7EMe4KCQPoo9kflmwKz4r2GYnwEbtu3jdZvD4JlGIy9Rfm05kXzLExW/
         BQVHWr2HUDc4LV5B+4O9aAill2ldTgCGLSV2NX7GV/hfESJsbIm4W+vV+cAAb97quMZU
         BKMelYWy8X8Dtt/XAWTzsKa0zi8LDmpTVL3BrL5v4kSvCLVyTDsGb12lNZDDgfxecoQU
         24oVzF4ykL1W5W69+NC9MN/iLMnfV9PT6WhDlrMLh5im4ITO22TR7Fx8kSt8uFHxpfiO
         3WCBPFPZtFvQFHpM28Bsg1kh82irY3GxLOVom7lXglwu1OEjv51JeGpe9gFANEEofBlY
         y1dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112081; x=1798716881;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LC6TTooKlHi3nKT43E03mCPSyP8OE5OkCaivvfmv1U=;
        b=JSsUSETMdZHAhWAe1Tg7egfz3V1ezX4TEBlXBCueqXP5napl20eOlzGL3ZNfBSIKbs
         IoJcNP1IZH+Pz0bA1XUCEZkCx+4OvvQdTFHOgAuKB3VfPlNgNoA/EuV/GE05MMznmsBa
         aatu0I4t947RrU9LS7M8jHm6pHngQ4USK4vYjjpK7EpitL71BO+fNqw+hISGcfkKueZi
         v8+ZGAugKSRXvKasI1AGckI6ghoGpfpLlszU/mteNNK0rBssdXO6TLc+DKUztrUXfh/U
         ZMscKzrA3DbHgAZVYPpOzbVsmrvDb+ey+uiSDqSpbew1FKEs6+lmBVnQl4qtWgmg+5RR
         2yLg==
X-Forwarded-Encrypted: i=1; AL+hErEP5c5bQw/jvyWzNO7I7J1k9n0C1lnKNjtIkcvdVDYOF4R0/lx6/oBmYJuoSlSig6YxA3YWo+CpTIee/VY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmB9rXiVVcXwJOGMrJTS6KcMm+iekJidQYwTeUdRFZghgfsoYu
	K6Bze5dbkihOiUcS9Bgd5X/3kG1ygM28DFPgKWTjwXuxuKOLoKQdXAFW
X-Gm-Gg: AZFdTZfpPbFQdM0ZpZnGDFW8C7M0A+nl3Q+2Z5T77Ew8DlLP7z6gneoaSdhEGQX+p3H
	pTj/hFQtt6TiGEj4DSguHbTTfkiwA3Mv3UnEbDUnhc/OZiPe5FvkR/JIqc/ehtTaAKV9ovYYVdh
	3iWcfDrrePEHQFsTinLkETbiTfSlMcCzg5LG+2i7hpmvVQF3rt82tVpBpnPXJtahv6hv3qc/S1U
	9wh7A+P2B7u4DLQeIjyLbU/PFHyaDzrVI0IefNRH3OztdzVzO2/QVv+GBHParJOxdbJxha06b8S
	T+yz9hbqO/Cfjv0d3TfBfQPVHYNJVdVb+I8kcCFFA5RWIxaA3LxsTnrWEGlkxMvEj2dPn3SbcgZ
	qsKUogHvzenEWwJPxtBWrKrSPbaB+fI+9+ufgqjjnnXiHqTQCedVSDsziypRlWOSFH4NtpQInre
	Rg2hhw1BqT3uPMUR72S47VhStZ1fxYbig8sweofkF5XKNFhIqAlDc4/4kr+KpXIP+bZS9QQrjJP
	pjW1KjPfVMZkvzseQdGjCPoTyRKjt3IXPeILqCH2wdWFO0ZZOJIOiKiyF37F1WOIlLJoj6trhkw
	sfgwBAKcG+sA0tsRWWefKWULjCI92B1Qtd3crEXthocl7SpdOcg42h77j1uYg04=
X-Received: by 2002:a17:90b:48:b0:3bb:ac6f:48bc with SMTP id 98e67ed59e1d1-3bbbae070c2mr6320855a91.0.1798112080617;
        Thu, 24 Dec 2026 03:34:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm26092905a91.10.2026.12.24.03.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:34:39 -0800 (PST)
Subject: [PATCH] i2c: microchip-corei2c: reset the controller after a transfer
 timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
 Daire McNamara <daire.mcnamara@microchip.com>,
 Andi Shyti <andi.shyti@kernel.org>
Cc: linux-riscv@lists.infradead.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:34:33 +0000
Message-ID: <179811207303.3892554.12145876467182055640@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

mchp_corei2c_xfer() sets CTRL_STA to start a transfer and then waits
for the ISR to complete it. If the wait times out, the function just
returns -ETIMEDOUT. No STOP is generated and the controller is not
reset, so it stays in the state of the aborted transfer.

The ISR ignores STATUS_BUS_ERROR (0x00) and STATUS_S_SCL_LOW_TIMEOUT
(0xD8) in its default case, so a bus error caused by noise or a slave
holding SCL low leads exactly to this timeout. The next transfer only
sets ENS1 and STA again on a controller that is still stuck, so it can
fail as well, and SCL/SDA may stay held low.

Reset the controller (clear and set ENS1) on timeout, which aborts the
transfer and releases the bus, as the driver already does at probe time.

Fixes: 64a6f1c4987e ("i2c: add support for microchip fpga i2c controllers")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - fee465150b45 ("i2c: aspeed: Reset the i2c controller when timeout
      occurs"): reset the controller on the transfer timeout path.
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout path left SCL low and blocked the bus.
    - 98f2e9e6d6f9 ("i2c: iproc: reset bus after timeout if START_BUSY is
      stuck"): subsequent transfers failed after one timeout until reset.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-microchip-corei2c.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-microchip-corei2c.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-microchip-corei2c.c b/drivers/i2c/busses/i2c-microchip-corei2c.c
index e5fa28f20228..110b95a6aa2a 100644
--- a/drivers/i2c/busses/i2c-microchip-corei2c.c
+++ b/drivers/i2c/busses/i2c-microchip-corei2c.c
@@ -412,8 +412,15 @@ static int mchp_corei2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 
 	time_left = wait_for_completion_timeout(&idev->msg_complete,
 						idev->adapter.timeout);
-	if (!time_left)
+	if (!time_left) {
+		/*
+		 * The transfer is stuck, e.g. after a bus error or an SCL low
+		 * timeout. Reset the controller so that it releases the bus
+		 * and the next transfer starts from a clean state.
+		 */
+		mchp_corei2c_reset(idev);
 		return -ETIMEDOUT;
+	}
 
 	if (idev->msg_err)
 		return idev->msg_err;
-- 
2.43.0

