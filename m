Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101363;
	b=a+c9opW643U7s5cv8MMoA+0zvEoa6kDP3IWjzTYWxOeWQkQ5IyuYRrQoZDMkEQrxCE0Q
	 bvvcnXdFc+q5ifzKkocxYZJPYzN5J2Vw1V4Sa4xHYZZ82g0lTSdBzavHaGt6e5PkER6GP
	 h9NKpJqw2QNg0WVdcy7/k7a50MUVxlXVySvzU3ttfOgl4ZYN7T2K71RsfgpOKY+lrgldJ
	 q4M7XRCeSOSUvaRtp5Ox1oPkRO/vw8PtPADTvwv0JUCKPmlAwzjIHaHt++2wn62QkLeOM
	 ZH4NFep1ofYX+rrLT2D+DRVwMsfFkJp6DnuhJtGaTZYwMoZ0iebredgpF07zww4u0Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
	b=Puw9lpsmVe4caNIR2mcFN+Zo2j7SafY8f/ucU1UhzzpPXTV55yEAdUnZ6GntKl7QazYf
	 /YEpdfCk8v/zMmbCP8wsEa4FZDS1h8EnDMcVkIdn6rOwIL0zu09cKi3/9+xzucgte5SgQ
	 KMBTf2+rp5vMGQmbW6xHxp1xNPlEa+DeyLdvfSAOZwjwijWH6SC9clQpoyr4kS1jki7c+
	 z47hTSd6TtK0oM9Qv2SgHYy89uPuoUoYJuRLlQmy92zIXXtuFW7Sw09BysV9Oq3qnOrFA
	 JKN7I8V8k2WI9l4+iJvpj2Eqdc1lNto1wIxZ6BuXDqvmWXvsvvv7Qk/Q8df9iL7Iz+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sC/y6O6V";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBB0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC/y6O6V
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so1554452a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101362; x=1798706162; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
        b=sC/y6O6Ve3pYkauG5bbNA51qSSqEUVxZI+6gqdvLCs5Ps6i2T0gf6/qZC/uketCIrw
         mC4qcuwrYjpIpVTyQgTKxYNNFPfuWu8VpDe1myebRht9cIUIRcdjGlO011ixImhZnKtw
         C4TXC+L76fJ/Cxjtf/Bf5vSxnG59o3Ih7FJm7CrGuSVGDRHGMjj1xkvwlCuG/K3iVCVN
         lU9mqOZ9xDlrEd/Hn0coqUbD4MXP7KJ9zLS6MF6jcnA0mg2c5j0L3FtYwvpJYER5bgut
         4Eev48NWSqGYsmGBnqXwGcIXvqxNzriTwkjbu/wF9rhIzCv9B8AmbnN7P1ZeA7aUR1yI
         UMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101362; x=1798706162;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
        b=kvfFFdtU/g7q0L0FaKgkeiAT/g+a1I8irFbGEwWEMk37Ih/fLpNUMIKLHMcQrA8P3U
         L03qWkZw+VIlWFeo+YV692mhu53Z8mUA3sEx56B1vzmxBVmRyMUpn3u0AZXkSBNrM+ib
         g+9vufDxssifyU1N2rp3RnRIrEa8J08PMC2O4G+JI8c6Ugd5yNvNpTbo9bcTX0nYN9YL
         PcAVCGz8Z+oTZUK5Jv5VLk0gOD8814A7iLPjGUFd1XdwqnH92yjWgBfG9HlfmzDqeQMm
         wHbLXvKPd610pw6LOw+98FKRG6Yug7A0CjTSuYL1msV6kEeJnhd5zELN6QaIuUjISe8W
         gdfw==
X-Forwarded-Encrypted: i=1; AL+hErGIVATAtKROC+7qtJtdRCio8SEdjHOZ9eogG2AzawrSHXui5/oUF26oYkeqvW0RPlUjevvTPgfMb0Faels=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbti3sBAQw4o/0b9MEZEdDWpcGZkFigCLBm6IzRjxUvtq9nms1
	q1DlNJ6xbK0qhW5C2PcOMmGGvft//Nbf7rzTCUVTKEtGkXJfYzUvWIdL
X-Gm-Gg: AZFdTZdiL8YLDLBD+ZCv2qInhejyFoVIoa+lsdQvjdm5UDdazgGASLgt9eEgkBCy6bi
	9+DQci4eVAJX6LIiZSUsQbin+79s2kHL3UDTDAg9tPmpwg7q0ielGsq5LW1F1NA16wtN0h6SXDs
	R9DubMQk/FRIw9HcM89d1Vp5vujjElMlOQxWJt5VTmSlirCr1+Ybso/6tFb+1cZtk4NHYkNUBp/
	9BS96zLE9MCBgu73p745ERaK/WHoR5mpFQu28QegL26ftfMkEXu9cBQ9IiTKyY9JmiPDPa37Yym
	8W7GFm4YK9omBQuQ3O6Cey8N2J24ftiN+X+rJXhbESxzc6kwJSVelKpqC4UXQgbLjHHNq7yUkNY
	YP34iavfb+MN8dRFc9se5MWnptAR2+Y08YtE0tF3qkb11iZuQoc7rn0agnvlHVEGOUZyMle64xf
	2p33hh7LZdq4KlzpgO96gxOFSE+Yq6dNs6cdjBx0kdtEEJYfBTubpAKbCpzx355dGRWgG7Xx0NS
	BIvrCNNsOdKytZAuN9Hzt73tXj9Zowyy3m0ZyYdMzNCUGaARTT+uKzmbeEd/cC3T2OhCJsUnlo6
	nFB805okNkMn96KlQOedsvq01nRbr7bD+x7zPZHySgcVUARG9CkW5DOJzgLHWQ==
X-Received: by 2002:a17:90b:390d:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3bbbaebaecamr7778874a91.5.1798101361940;
        Thu, 24 Dec 2026 00:36:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26539327a91.1.2026.12.24.00.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:36:01 -0800 (PST)
Subject: [PATCH] i2c: mxs: do not lose the PIO write timeout error
From: Alex Guo <alexguo1023@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: linux-i2c@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:35:46 +0000
Message-ID: <179810134672.3851652.11375953707023840426@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

In the PIO write loop of mxs_i2c_pio_setup_xfer(), a failure of
mxs_i2c_pio_wait_xfer_end() only breaks out of the loop. The code after
the loop then sets ret = mxs_i2c_pio_check_error_state(), which returns
i2c->cmd_err. For a plain timeout (CTRL0_RUN still set after one
second, e.g. a target stretching SCL or a stuck bus) no error IRQ bit
is set, cmd_err is still 0, and the -ETIMEDOUT is replaced by 0.

mxs_i2c_xfer_msg() then reports the failed write as successful and
skips the mxs_i2c_reset() it does for PIO errors, so the next message
is started on a controller that is still running the old command.

Jump to the cleanup label instead, as the PIO read path already does
for the same failure, so that the error is returned and the controller
is reset.

Fixes: 29faeb388a1a ("i2c: mxs: Rework the PIO mode operation")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout in polling-mode transfer path left the
      controller/bus in the transfer state.
    - In this driver the PIO read path (:428, :440) already uses
      "goto cleanup" on the same wait_xfer_end() failure.

    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-mxs.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-mxs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
index 0e634c23919b..e3bb12dcee35 100644
--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -533,7 +533,7 @@ static int mxs_i2c_pio_setup_xfer(struct i2c_adapter *adap,
 			if (ret) {
 				dev_dbg(i2c->dev,
 					"PIO: Failed to finish WRITE cmd!\n");
-				break;
+				goto cleanup;
 			}
 
 			/* Check NAK here. */
-- 
2.43.0

