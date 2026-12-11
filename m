Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000419;
	b=iCQCnSy0G+6Gf5zmnOe9dhgtS0jX3ttWNd6FPBMc5BXT+sVOIpuHa6GMfWKumdSXpsyM
	 6nfMc5veIM1N0VCIMWUNlzAHwIT+kioXOJXgqMNe0XM63ZRgKUi7lMAfXpCg8Sf9GbjST
	 OG4WFS+k8ECmPO/E7rj3ugqc5nDK3HbT96+JmyEM4HI7cszNlXu3rQtEaEZTMy+n9QFS1
	 66gkilHQtimm8+bmkuR3YNb8+JdPsM1RWKczDDober/WhjoBXLlZiDFBmo/CQo/3JLcQD
	 vSUkPDAOrEEDFx28VOnKCjPBKeuEATQXbdaEEmA6JUJCS2/tUIoBu64/n8IVb+Tn5SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
	b=4yItrY/hICK3NfjyzLd8wbnmVTYlZklBZshpNu++iCOwRQK+HGyNX1yB4sX+bE5gN4wK
	 HfCN1h/5Li3pnVWK4PHYa1Tu8snGtQG1HwWbQxXQSCLLkkgBSDR95+M6qpbSn7l9xIJJ1
	 3MpRKcW3cR1SyUZREvajpnHVbN8Bm4/lTfJwPb8WfFE9I+9DKfpC4YOEWQDiWy6dGyen3
	 KmNg8lV3U/WV5k2nBsOR18METg4NQP7/UUhHrUnMF4i7fbdDw5gVszwHpRdi3qHsFPr2r
	 MP3tQSHFEpZPvCxDHXr8LDTg/jXdMbTc+Dj+3P055VYQFx4ICElfZeLDLd2eKLHyeyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kvSZvXSs;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D616D606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D616D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kvSZvXSs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa5103so592913f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000417; x=1797605217; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
        b=kvSZvXSsYgFZhLJbGKMu5Qan/flOLPjmRY+buB7hD2Lsxg9ktqoNXduzZdKro0IshA
         hgyhCCrBxOUhgCMvIQHgRe3Ahj0rUQrZ/J26k+ykIF8n8K9eMTrHu3jA80nzBFiaYzb0
         m/J8iFCbReXIRUpXkH4v0UjeXyKPmjw1VGFBe45sfPr9QFkaGQ+Cva/n4vKJyKbXWv2B
         XgeVw1C2HDrIli+okRX2kxGF8rIQxMu+6SmUrnhVEIEOFveQ4m7Ekrw/pTq08c8SkNfY
         tyJpkK2nL0u2dAYyYojciw+LYmqYa+vG9i3lq1qXwRt2pYRhW2whAUY/g6v6HTgLfLvJ
         h8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000417; x=1797605217;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
        b=btzv6Ikkhwj7qPMVaWpFGk89rIvUCV7QvANzmyxO6o9VSuTEyeJDibqLJj8jM96jn/
         8kIAcErxC6Znmk3sKlPGacIRoPBuW+Qiqvu2SvE0Y1mUOVeAzpSkl4RFFJH1ftZEoVYS
         yDdzQ+GrJ6/JwzLiT1rJhUZx9m1SmODm05i5i9Xf8Vol4Z/gJD1yI6EWyeTcI5hh/7AA
         BmqFstMUwDmX96CC3CwJksGnPTHpDXpbstdC8JQGsm0W/LbXxbCE50GNijzNEPbf+0Zr
         N9AmYi5BI5jRhdmKpubt9UsVJU6fmWdginwODi3RtGgAT3mQS0lxdpSv5vwG+ZKcjRx6
         4WgA==
X-Forwarded-Encrypted: i=1; AL+hErFQi2QNbdnq7NIEaIdFvPo+5jbJEP/npV+Hj33QwUiooBWli2JKgNPKMk8jj0qGSBVK+88gNm50W6UK7vk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvc8CBaBTA/PHqtB0o8tcwOnI2uwLncUpIgtSM6WzotIdpkVAg
	RwRTYEXfBUrNR/Z3m5ZV2i0YXZ1jxLF02dFXl3lwApUc+ZkKLkUAYQ000+lO/0qhEtE=
X-Gm-Gg: AZFdTZcE5R/N8NuiMcIBn8LLrBZC1DU1saL17keCFwCUaYFMIIQeBuj5cz63dQx9X48
	3EIbNgrMc6szGzDYYqdBCyubf0W8gRmHQl6HIpgNXYNvr11qH5C/AbnGatw4cq20kTwM9P3QCSc
	9MFVRu6fpXIZl5D85755TU1jCBhgOAoDgib6SuLPazZX314yOI5cApl/HJKo2DDY8RrkQD06ZDf
	D4q3Wl0x4gOdtoiitIio9ZIRZVPp1o7In1LnxclWGca0iv8EL3a8hWGsVF/UcNl24xoif9PzByT
	kjTGipJxVM5Mxpoh5DCSsQxqbWmJqL2gTRsrWahHidTvHtD8JDXOFgbDh1m5DTI7Mnlit0vNT1z
	tXbJvo7wUwyxJ7pb/fwdcsvn9OiST3XZFmZRMKVw1vyeQZexgvJ7+X7vlO6Y+1mcLItWKMYQZIA
	Ojo5FHnqdPt8t2j1SCUWdvZkkXqDFKkVu1HNOdb4JIdgQHFSA96BUf8rcukfcjrZrXGICs9A8cm
	lIonIOTezp53h7ARFtY9cYshU/rUKs1Xabs4SsyZ1IJGl5bSDfNOE3VMVhrMmoJPeS4nEVL2bkJ
	0YEyeVccAgIHQRaRHMVbRXlKEm4x7QlNE/cF8qKUgaBpqWPto7gOLnMTK5GFFEwjBIGqe+u1jSt
	DqjCId7PRvGVl
X-Received: by 2002:a05:6000:1786:b0:4a8:714:7ad4 with SMTP id ffacd0b85a97d-4e33f5f9620mr5200562f8f.32.1797000417313;
        Fri, 11 Dec 2026 06:46:57 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:56 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:54 +0100
Subject: [PATCH 4/5] drbd: Fix double put_ldev in receive_SyncParam on
 fifo_alloc failure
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-4-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Wentao Liang <vulab@iscas.ac.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Wentao Liang <vulab@iscas.ac.cn>

In receive_SyncParam(), when the fifo_alloc() call for the resync
plan buffer fails, the error path executes put_ldev(device) at line
3790 and then jumps to the disconnect label. The disconnect label
also calls put_ldev(device) when new_disk_conf is non-NULL, which
is always the case by this point (get_ldev succeeded and
new_disk_conf was allocated).

This results in a double put_ldev, causing the ldev reference count
to underflow. All other goto disconnect sites in the same function
correctly rely solely on the disconnect label to perform the single
put_ldev — the fifo_alloc failure path was the only one to
prematurely release the reference.

Remove the spurious put_ldev(device) call before goto disconnect
to fix the double put.

Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Fixes: 813472ced7fa ("drbd: RCU for rs_plan_s")
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index c6185f563dde..ead4ce1b0952 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3794,7 +3794,6 @@ static int receive_SyncParam(struct drbd_connection *connection, struct packet_i
 				new_plan = fifo_alloc(fifo_size);
 				if (!new_plan) {
 					drbd_err(device, "kmalloc of fifo_buffer failed");
-					put_ldev(device);
 					goto disconnect;
 				}
 			}

-- 
2.56.0

