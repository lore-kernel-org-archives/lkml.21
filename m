Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861292;
	b=zMwqsOsk0ZWOcgMYNZJ/Qzlv8WYVYo/QX/ezybS/Sq+bGWxyouF33NIvp5CWw7bNMpO/
	 YzirjZbqWN1wloz0rUzcIsb5I3RQpvjGf9S7vqQmDKiGiNL+vQ23hRS1hYrrGNgKij74I
	 gFA0hsKWxyiOXlPfIPfeuUm+Ym3JdcVfdspuhycD7ChcwvTMjBZe5dVC90YtJKMHASBFq
	 N+PiQRLEZhtLQ7m5t2UaKvqaI7uS0rZ5jSCHT5/8KDAbMrsGLwhAgzpMXplRQhFxz1LIZ
	 xYMSTCMQysr7e9ZU7tnzxJUv0VaX8EAeprKLTMbzKhIbhkAZ6jpUZRttPUxrUyQxwCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MtyzaitSw/ZEUKLCjANzKh+SNYj030uXXlP+crWoXo4=;
	b=KSBRgGxFIFsa9jG9xABRJbL81Dy9DfdDF6/KQ+vNHbi3JINoMrIo+KnphBHcyE66wmkn
	 kYInzzsWHG0sbtKUC+sclYDF7C3XlNnYUNcPN8nKs5ugHA/f50mY6q09zlvhGVhbiyByG
	 QCuFJwyED7iSOTwk5xcLCxFF6TX0w7b4qooITAzM33bO1LG3VCDBnHngOhBhrvlWlTKgk
	 g2sVLIgS9bG73FkCdOhDENxrGuXOJl+mgjXlsTGIfvRp1YZ7RvIYtxbKqRLaS8xJDheKj
	 4dUMELBtHIIY/yzzs1pJs/RNUE8B34PSyb6IchXFZHi8DljE0p1q5vvScs4rTsQH7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJnJ3jTW;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9033D606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9033D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJnJ3jTW
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so6348735e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861290; x=1798466090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MtyzaitSw/ZEUKLCjANzKh+SNYj030uXXlP+crWoXo4=;
        b=YJnJ3jTWrKOY0c78zlbSzvK98wlYx/BhWv8ugUozNHJbNJ9gw8tsmMGOhWzHatHBub
         mIJnjlr1azmMprIbVP6EdMamb7osA+X32aZMfHXEDqMhrTQBnmMGRZEcKMiUmyM9B54d
         St5vkr8ZOe+pSdmuztqYuJHOAbHnCTtsh0sFOenIq9/8+mpWkYmC0vOPTV4Ehe8DkYEg
         dNg2m6s4gvfZ70XGNy/Vmv/Pj2o7A4RYUDzjgFVEj0Ngit8+b/9q4HW/rasDgcmzYKUF
         FB7sjkIgUbTRIMFCs4alq0jIZRP+cJ0fUpbbAONL/oB9i2cgzseqlSvdhfPgkLmvV5zw
         WKGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861290; x=1798466090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MtyzaitSw/ZEUKLCjANzKh+SNYj030uXXlP+crWoXo4=;
        b=ACOtS4IcTDP3McUyXO21/2jD8cXUTArdWV0t0NzR7aRYiwwYv7yMVrMt2T5OmgSokw
         JNU2ygRLFC1Q2zhFOrc35OoNBeV7gxwmvMxj1WHjk8aeOw2moDjKo+7HZ6+9x3/FhNtZ
         o3U/i1jzan+F92Nybmolomkw8re26k2Pta7bl/vFqw4nED/EjunxB7WI3yPjdIVNuqVW
         gULaVeCO4Wna2ML9qGZwpuuISBUSE4U1JCCsNYRWsaPrPRgY4UbkEDzZoCREzao5m1JW
         PjBU+NMyPinMZ1PBdFErabVsb1AL0NAAj7ANOB0Qwjv7C6WRvWl/f0xsZtu7UB8nTZHr
         kDHg==
X-Forwarded-Encrypted: i=1; AL+hErHhYty4//EYsafTmmToLFd7x66AWhDCVRpq+yqiJqFQZRJbjHNGYrwLVBID0CMn4zN/j9ldSJ9atDHCbAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFauHgqmMpGxSNceC8qEeceFkQ2qGVByqmaiqrf66UynuMohf8y
	Z8q4mLdH0MyCCbaufrMtETJtc3+/SWFFeoe27RT9YG/mBpbaZpU6t1W1
X-Gm-Gg: AZFdTZe4kRQQkrOK6CveqiUId+PUjpyIIxyOSNpXPxvBRLK2FvuP8qmktauoucQRwcI
	TSFdQeWS8nnBiSWWvygBqTDh+mCWU6t4Q/Um2CLILUzN4IGm0ZCghDHD4jG2TDxIQ+wir3bWH0F
	FJyri0rALWeejUPc7l/CPZXmoV9C82l2njjGq4R2dFPDQ+hVbEf4THXG1nXIsp0rcYd52yN+OMH
	TKW3msPtAlMCAkzCAuSk9TC7VXu+kBxzzWnqD7D/45es/M52DoZTWYNiPIUxmjC1g4fJHz0c9Mi
	Ygh2LwCqRwjTJCBMW5ncGP/3KCUgCPEmd9s83j82/sFs0CBCpJlxX0uqWFAPgRvnW6/x+JCSixy
	eU4elRD+UMnSro5AfBPI9z34G3kewdDXPc2e2A14OqsNfhYwa/6/+KyRz3kjPahjbCv5UopAdCZ
	dWJTCL4IO/pM9ANrr4PivoYucm4eJQ/NcjCm4l4bH/csf6iFp6Kxgxbxo5mKQ45pTAMmjSVTBRM
	8pt03TDPtPgYi4nVvNbU+aQOmHxrBt+f9vnnjGwLA1z+u5Fs6mPpmlOIAHNTXQh0V3WR/IM9QBM
	DyyilF8E+t3UH/lm/Yh1K8CHLIVUquiWX/cEGIi0W/jU6dFwfC7cG7PUO0EDxbSlXy50GCfkgg+
	7PTMWplkKv028zK8pFkHOBqDexXTwABT1YdmhRfc6
X-Received: by 2002:a05:6000:4545:b0:4e9:bad8:ace2 with SMTP id ffacd0b85a97d-4eee33e8312mr7784193f8f.4.1797861289833;
        Mon, 21 Dec 2026 05:54:49 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm5811812f8f.42.2026.12.21.05.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:54:49 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Puneet Gupta <puneet.gupta@amd.com>,
	Tarak Reddy <tarak.reddy@amd.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] cdx: mcdi: add missing read barrier in cdx_mcdi_rpc_sync()
Date: Mon, 21 Dec 2026 14:48:03 +0100
Message-ID: <20261221134807.75961-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

cdx_mcdi_rpc_completer() fills rc, outlen_actual and the response
buffer, then issues smp_wmb() before setting wait_data->done. If the
waiter times out but the check of wait_data->done succeeds afterwards,
then no read synchronization is performed, because of speculative
execution, the wait_data dereference may read the values before
cdx_mcdi_rpc_completer() updates have been propagated.

Add the smp_rmb() pairing with the completer's smp_wmb().

Fixes: eb96b740192b ("cdx: add MCDI protocol interface for firmware interaction")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/cdx/controller/mcdi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/cdx/controller/mcdi.c b/drivers/cdx/controller/mcdi.c
index 34a07d6f41a0..603f5586436b 100644
--- a/drivers/cdx/controller/mcdi.c
+++ b/drivers/cdx/controller/mcdi.c
@@ -500,6 +500,9 @@ static int cdx_mcdi_rpc_sync(struct cdx_mcdi *cdx, unsigned int cmd,
 		wait_data->outlen_actual = 0;
 	}
 
+	/* Pairs with smp_wmb() in cdx_mcdi_rpc_completer() */
+	smp_rmb();
+
 	if (outlen_actual)
 		*outlen_actual = wait_data->outlen_actual;
 	rc = wait_data->rc;
-- 
2.53.0

