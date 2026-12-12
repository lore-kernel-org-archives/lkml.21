Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072980;
	b=r8hkZl4QiSTnS1wHq+syEABhkUs1aavP2blEl7WqPsYnEYaK7/7nu4KCJbgzm1v7OtRv
	 NfqVlRV96q5AjFxFmJactBOzzxFwc8odVr97dCnj9p2lSmKR2UeQVJXlo5QS5q0O2qIHr
	 USCUgIJgoSK80BXvAfovungWVxWxaDwK86u8/4UxwGqzx4bGN2Tk6smpiHz45WpLzVgwD
	 KX+HtcO384gsdAUzvT8odgwcXVGsF1SMTXQjHtD/Ec52VlIK+lJmsY2FjOe6vdJstv/9W
	 KszLknFL37BccVxtETfMrJy36LzTgEz4uMzxW2SXWTnzsANFbMHjSdRKPhLO9SEICdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
	b=0tmJPoOXMSzlw7Z/eYuTSC8Dw5J7OWdyJCdjFHk5mcssgkzX601cxdy1hCFh+nTf+6HH
	 bMvuwXbcHuHC2xR9esfewl4e4rqW7YkHXEcCHPqk0ibg1QgFpdcZd1Ea6PfebyeVDWNYW
	 MUPaM4kfltfdpma046FOzkQhALgULeik3NISQOjTmGiHeX5SbBd9WiambxwYZi5QuqiXo
	 T/XgtIZGBF1kK5p2b7CM8Fasdr3QyketPNjRJEgRlyWPACGk06sGz/24qOmwCQ9f5WDGk
	 ymHCFmAsnl8kecJDpjD2ftJHYJi6t4GRw1LigPB4J4OiFxWZSYVTQcuNEzQ0hRBhcog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRR4kVVo;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352B1606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRR4kVVo
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so3643522c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072978; x=1797677778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
        b=CRR4kVVo/YsRHtzpj+DoI279IS+NShK09ybNWoJpxzoLtenpy6eKfcVkT8SY6hc89O
         IIh2wO/oZkfCTz1JaM4F83qgJQJ051wgocvYd3goDqNGbgj4glRFHoN0EuRb8mtR/CM1
         tKsTLX+RYVlNy7XPkPqS/CYHZO6NmwVmFWa7wtH+3f2A8pxJ9mvI7SJ8xhoLVjtB9ZEk
         zuPHGZZyxnP/3og0ULsgO7EnqGpmnzN0VSCm2/fPepq8ty751H0ukungPgb9wMCLTOC1
         z8Jq+alOySu4WG51j3kPZ+4b1OAjcaxEp7vhbjSMEzDE4EETzGxjUAQyT8/1+MuvPIZj
         J3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072978; x=1797677778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
        b=jKoYYEBZBLKkSlEjiM58ibPtLdKx8KLRqFiH+pmTIPgRnwUrH9QoFCLaFVLNEJqUT0
         V0WIPfK7yNHFYHqCyr5knhkdmsdsl3NkosOQ4OgN2BfvsWFpU0UGgRYjVpgq27+N2Hw5
         bgpR6huXIDyYRFwe2DJPX3Hxm7YSenfjJF7imIBb3rdhI7IvtV3iTce/6DEhGAB3IbtW
         PVtKPUP3FNtLDrP2Yu6hQ/K2eoDHHhN/P8/OrHkAuSwg/4qSB30qfzh5KCgk3djO+Ai3
         7NCOTuQX7kspCQmVZI4nkmSxdJNIQQFn2A+EX3x2fPxbKuYRTJDW/hMuU4KW+kZJ+Bjp
         3cfA==
X-Forwarded-Encrypted: i=1; AL+hErGHB5KrQ8oYZQdAGMjAO/hJHLYUUPeT8xAXT4SQXrqQyjiZd9BwVEn7C+BVYfAxAo7anr7b6a8uTpP6BrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BB9QSRsIRZGwkD1TCqZNfMDZ40f7Jso6cbkc5LDHpl4tcgsyE
	pBgtW/dKdQJj77DY1QN9CAnUiNJOMUPrteWverpv5JXGktgeLV+btsnq
X-Gm-Gg: AZFdTZePwXxJDPdtsC28Dr0UhT9cFVVow7jHpZosn5dXgvXaOQ15VEt6EzFnj72fv+9
	WCQNbz3wSDCpniTv2OnVmFfbHE8AtZDx4RDZfxhB8YsZtd8y1ZVIsJEKF1X/BnzCqeB0TRk1+0l
	mINe1gQMCmJqJQCsXYYaMrZSGPG0Ywco8AzIWMmxe7xsJGwkq5J0ig7Sdq4A+vl4FHDbWG9yPT1
	cNJ91AsWG9eRHZUIvZUlBsw5IfUL6pOzY1LoWcAVskDEyHRlXm65Q3RuyrTsvFWdaPb6J+GEq/S
	7dyK4dsP9dYBJfRYpfalw8LyD3KVgSDh+su+zmxWGLYKPIlY2q+cvIilKuk9leK6QU9hTZxMQ6K
	eq094NNv8/0q1YcHS2CMB7nmBCAEP2aMorAsM7b5wmET2kigas+R2KWiLbtOjdTRhzRCKpq9kfa
	pmz2G19LFAfdlkxNKSoNIwGvOYLZMw9x2LBR67sCAkHBtegCYBj1FdJbSwlPmGLBsFZ3127bhaH
	4p3V7wvNLhNu33j2zKQOAVxahSLsV2oNhevnLGX/JtiSxJNrRr92BxXoegYxQzw5g8gQuF30GLf
	O8/6vln44FIGIewPw303sgXH9Pgs1wlg3i9T6zW5xwUEcXgUHn4=
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr382052c88.3.1797072978272;
        Sat, 12 Dec 2026 02:56:18 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm5591730c88.2.2026.12.12.02.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:56:17 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Sat, 12 Dec 2026 07:54:55 -0300
Message-ID: <20261212105538.1061143-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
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

On 2026-11-18 22:16 +0800, Guangshuo Li wrote:
> +		dma_free_coherent(ctrl->dev,
> +				  (QCOM_SLIM_NGD_DESC_NUM + 1) * SLIM_MSGQ_BUF_LEN,
> +				  ctrl->tx_base, ctrl->tx_phys_base);
> +		ctrl->tx_base = NULL;

This came up in the review of a driver that is not in mainline yet
[2], and I then ran it. The NULL dereference the Sashiko review of this
patch describes [1] happens at an ADSP crash during playback:

  1. qcom_slim_ngd_runtime_suspend() calls qcom_slim_ngd_exit_dma():
     tx_base is NULL while the controller is suspended.
  2. The ADSP goes down: qcom_slim_ngd_enable(ctrl, false) calls
     qcom_slim_qmi_exit(), then slim_unregister_controller().
  3. A device's remove() disables its stream, which sends a message.
  4. qcom_slim_ngd_runtime_resume() returns at !ctrl->qmi.handle, so
     the buffers are not allocated again.
  5. qcom_slim_ngd_tx_msg_get() returns tx_base + offset, and
     qcom_slim_ngd_xfer_msg() writes to it.

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000000a0
  pc : qcom_slim_ngd_xfer_msg+0x290/0x5f8 [slim_qcom_ngd_ctrl]
   qcom_slim_ngd_xfer_msg_sync+0x68/0xf0 [slim_qcom_ngd_ctrl]
   qcom_slim_ngd_disable_stream+0x158/0x268 [slim_qcom_ngd_ctrl]
   slim_stream_disable+0x98/0x1bc [slimbus]
   madera_slim_stop+0x7c/0x208 [snd_soc_madera_slimbus]
   madera_slim_remove+0x84/0xdc [snd_soc_madera_slimbus]
   slim_device_remove+0x44/0x58 [slimbus]
   ...
   slim_unregister_controller+0x34/0x60 [slimbus]
   qcom_slim_ngd_ssr_pdr_notify+0xc4/0x124 [slim_qcom_ngd_ctrl]

Seen on a Motorola Moto X4 (SDM630), 7.3 with this patch applied. The
device driver in the trace is the one under review [2]. I can change it
to send nothing once the controller is down, but the two paths the
review of this patch gives do not depend on a device's remove().
Without this patch the same message fails with -EINVAL.

[1] https://lore.kernel.org/r/sashiko-outbox-221213@kernel.org
[2] https://lore.kernel.org/r/20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com

Thanks,
Fabricio
