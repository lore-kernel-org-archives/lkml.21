Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101314;
	b=1nQeErlIXUGsCxlW35NztXZU4yatlAICB175/WxYs7Is8ADL/mmWfiUiA8K3LmevJyOb
	 sYhQnH9TxsX6ReT5MxYMjNauD7QNicnz8CnyhuNhhVhr7UgDLwnykNuvHfJ8O6LOG9EFe
	 sKp7AjXJ11kxl5wczGMVbbaalr6LAy+KLrw8/w8fgen9VxeYUJmSCXYNI9fKHeZNkdbeH
	 mX9xs/tT+BYMOsAWZFz0AUn16U//xOWxKJ9y2BdXQR/GwBx8vsHSAGNtc9ZuCj6MfAN9A
	 0RH+UE0/+X0JaYry1SHLmZjv59l/gUQ6aSW5RvOp0VNmz2TpWIve1aK0vDCjqyYN4/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=7qfNSGmaa3tcIcp9eAlbv4lcIvaIhv1JmLPcmgZvC8Y=;
	b=Z3nuIuGInEEca/Vg7bZmy7/evEx64e1XrdpN9iysGEG9Axz1v0abc14UAduqBG3kjWue
	 1NzWi/E9Uns13iwH/hPOqloAIYa621vxlueZ370qrMIOGKXfLlPwAPcn4ienLqo+JXEB2
	 3pSqcBPD6K/VYkoJPWuCRsnDKIhKd5Y1nRG+ei8+gaeqoIqSJWtVd5CaDMxc2OPS2g/i4
	 KMBdrYh5IOEsydENj1XLBgb6k+lEIJLeJ5swd4ASLaGRaJrudnJhxanapydG3bmji6Jtp
	 uBLli3XnxCaGvNPXZPAIJHmjo92lEYo3Dv3VKxe8r0Xu9ZxqTxtG+AHA+qxrY4GiiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vSBbMQR4;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3947C606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3947C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vSBbMQR4
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1583894a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101312; x=1798706112; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qfNSGmaa3tcIcp9eAlbv4lcIvaIhv1JmLPcmgZvC8Y=;
        b=vSBbMQR4mTq28AAi/J60PDufveJnVGfvi5Yccu2jyqqMqkGUOKXuaf9589fb14e5I0
         IeO4knarcEIj24FNlaO0cIUv5gXxYoSzF3NhdT/TG0XprGkzTWNWoYG1xYIn5yOihFkS
         sL8P0e9TC+sybiKdcrc2IyI24j8c2hNx6p1vSa1qd1crLUdfuy57ilhCdoyH4MX12lab
         uaBV1DGdQZjowxP9GzYmO124cmZN+zE5lMsPl+rjcvja2XconakdSlKu62KsJr/hK2zQ
         ks3XLZ7E1JxMmi0bQGDilHgu086RoeuGydjKw+EicsMsshCPs+DIhu4S//QZFPsG57Hm
         Bv/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101312; x=1798706112;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7qfNSGmaa3tcIcp9eAlbv4lcIvaIhv1JmLPcmgZvC8Y=;
        b=OweRvtDVe5AkyKvsk4NdcarGqs1RqAoMTguddnfF4KtDDndHG1eSe4XMsioqniKMC5
         rW6bCG/clkPQc8J6L1CD4FO1npWuiqiXE4HFtmb6fo0RrSiVRKx8kug4iqL5g4gtn1eR
         YL0CbGaoHa0pqwPH98sblbzPG114+GUupElsUzY5F65l5bv1XPQctjIsvAY2c49LgdcE
         F9AMdYnI6jr1LcP1ydBX/ESg9nfrt6iNqOJJ/1aAKUpT/5V272MmJfjAk2FidxcyqCca
         Sn1JkT9DH9IoWCV6ybgxs1PY4Tdg1trs55zRlkO938oW88IwKOMEJgLlijehstETZgOU
         hF0w==
X-Forwarded-Encrypted: i=1; AL+hErHXNRJ6c1iBpCA0Cf41OStC14gfWE3tyO+rEjW/bnOXWOaktvN4z5P6tir9w0yOz69Ft+2wzJhkOvCYtCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm8kiazoPfd02Shja/OZX1pLfN6xyizFv0eyYsV4vOaxH7nj1J
	rehmqMWUE1oZiQMDJU2jRQrqO/oGNCw/GdA6S6UxiWGYYgZ6r9Uer3AIXE4G0CBB
X-Gm-Gg: AZFdTZfAnvGYKgPCLYrJRnH8rZfcYP9BOh+APNVWTnjFcdadaLpY0Rjd5uv9GtvXcuC
	9zoCqe3KRFqot2hgn5AWD5iN5Bv1orIAwMoSEUDa3ZW9mA+rvXXd6QqByg2J8lKL18MqwyeWGM+
	3C780H1f0DiS/ZMi2lkNsXV7CZr4pO1zFwaFzpqDK7t0/CKlRqxFbqGb+YCj202GjiuTEQ5vcdg
	jWzzYe3CjAPXmt/751NQtyvdQdCjLE9EKX5jRSWvVNu3HqHULIDO0lmj9ibZVIEoKkZyOaJVbKD
	3niit3ND+YBcW1/a8Ta1UFi8wi075kMuxza9NqquhaCI0iqjPNVBkutI1C8UIbSOsIt6UT2HMZe
	h6Mzv2waNEGpzvAKOAh3UudYTQfgCKFoHejOi8qc9m1PwICzhmVEGf6UtU/HAFp/p43+ixQ+IJ7
	TRfcPzfi2zTXtKTvC4Q5tolY9+0DAPBR/we5U144GKa0C4VKh4N+SSBAkrU2wgUKZYe2SucTGSY
	Oee3mHpDHs1xIaht4i+akDv4mSDxoKWTZHDfums+nSjGQCZwu7uAcMeWXJ09lEP4MpuOtHafB3d
	dW+4yFT+uaCvzAy7YeKHBprbBC+Lv0H1k02fFFTpHVnAkmvFccxYDnaenhqYaA==
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr6505570a91.34.1798101312456;
        Thu, 24 Dec 2026 00:35:12 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26535159a91.1.2026.12.24.00.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:35:12 -0800 (PST)
Subject: [PATCH] i2c: algo: pca: Reset the controller after a transfer timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:35:07 +0000
Message-ID: <179810130797.3851008.2987742061596346944@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

pca_xfer() drives the PCA9564/PCA9665 state machine and checks the
result of pca_wait() after each step. When the wait times out, it just
does "goto out" and returns an error. By then a START, slave address,
data byte or ACK command has already been written, and no STOP or reset
is issued, so the controller is left in the middle of the transfer.

This happens when the SI flag is not set within adap->timeout, e.g. a
slave stretches SCL for too long, holds the bus, or an interrupt is
lost. The next pca_xfer() only waits for the idle state 0xf8 and then
returns -EBUSY, and pca_reset() is otherwise only called at init and for
bus error states, so the bus stays unusable until the next probe.

Call pca_reset() on the timeout path, as the bus error cases of the
same state machine already do.

Fixes: 2378bc09b91b ("i2c-algo-pca: Use timeout for checking the state machine")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - i2c_transfer() -> pca_xfer() (drivers/i2c/algos/i2c-algo-pca.c:182)
      -> state step, e.g. pca_start()/pca_address()/pca_tx_byte()/pca_rx_ack()
      (:71-75, :126-129, :143-146, :173-179) -> pca_wait() returns 0
      -> "if (!completed) goto out" (:344-345) -> return -EIO with no STOP and
      no reset.
    - pca_wait() = adap->wait_for_completion_cb: i2c-pca-platform.c:83-98 and
      i2c-pca-isa.c:65-80 return 0 when SI is not set within adap.timeout
      (HZ by default).
    - Next transfer: pca_xfer() polls for 0xf8 (:195) and returns -EBUSY
      (:201); pca_reset() is only called for bus error states (:329, :334,
      :338) and from pca_init().
    
    Similar fixes:
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): same bug, the timeout path of an I2C master did not end
      the transfer, so SCL stayed low and the bus was blocked.
    - In the same driver, the "SCL stuck low" (0x78/0x90) and bus error
      states call pca_reset(); the timeout is handled the same way here.

    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/algos/i2c-algo-pca.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/algos/i2c-algo-pca.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/algos/i2c-algo-pca.c b/drivers/i2c/algos/i2c-algo-pca.c
index ee86df4cff4b..98133fb50568 100644
--- a/drivers/i2c/algos/i2c-algo-pca.c
+++ b/drivers/i2c/algos/i2c-algo-pca.c
@@ -342,8 +342,10 @@ static int pca_xfer(struct i2c_adapter *i2c_adap,
 			break;
 		}
 
-		if (!completed)
+		if (!completed) {
+			pca_reset(adap);
 			goto out;
+		}
 	}
 
 	ret = curmsg;
-- 
2.43.0

