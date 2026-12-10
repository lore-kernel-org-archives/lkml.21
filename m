Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946575;
	b=oPtQgaygaP/WmBt5oJJfTRCfTHUmI4kgIAb/VtRhhgaVY+sVGKV2zC4LBbuOu2QkhVXA
	 5LEH5njOZHSogkxxOwT+XB1/ByFCINV08wfDZCL1QxqIk/e63u0htBduCvbGa+D42yFRY
	 Tj4xAYYCPm+TvWNewfVQdenknM6yEdIGIzlIuAoFBk0/ujoafzzhngyKXzq3l24kGz0Kt
	 k8AvQJnV/lWCN+LlsQ2X2ps78kfJKzFKggJpkPmmr6I4976nMPXleAI1qVKc0617JOtQH
	 e+BPYCPhP9Q27wo8RgqgkQArYVM0x7P75MxcCtURkCQQ4Pd3th0T+a6MKB+Kb8LVpCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
	b=PrQfLuu2/AkqGW5Dtbx5XDxTXu6g7rc0o/hUgZ9aKBDuLb/o1yrd3Gp1zOaVp5nC+v8s
	 VhYfZNksWa1kFi+EuzkOn/zM2Q/TMyxs0xfI1mp/YjmlVIf/vncgYCbZUxnWGjZtaHsZe
	 lJSkb9sGXV9upy0eh36bV/nYe9odDobrEdWsrjLGbfM12V37tdet8W0gk/rF74wJYptNi
	 Cg9/eSdn6NQm4D/Qqj0wySx51F6ctkmVMBtcz5ulIYkD9oFwNwYuQCxcEUIm/BAdr492j
	 /PbjzY4Tgge5v63AZbsI2HOp+BEMeKCngqthfv8CqQPk4UP1B/9DfaF9cI3zLzqHixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFWkB9kf;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E05B606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E05B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFWkB9kf
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862bb0a189aso184190a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946574; x=1797551374; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
        b=MFWkB9kfj7dB9QydTUXVeH2G3rD3Ge2JX85Mu1XEdDLwOkYPjQVOi2yPBcetWj3TOT
         DIHXq8d/zoqDLh0u4kmDZ0dlrjEoeDqAIoMJnFtY3quWbHTILza1diJxA7Xb2Nf0apYh
         NfqmXMXdPfJ75SuM3jZcpdmBlNyIR+AGRVSyTcSlUOuxtugT3l5k3tTGWnK9uKZ9Z+F7
         OGHdxZcc8pHw5I+DZaiCN6WJftwN2npOU8jvxGcTHFMM3F6ZoXBKZFnxgKOpwjncYLz3
         yITDyOnyGTl+1B244AbHI5lj8czHe02QR/iB3O7FO6P4Dvs2XrrWCbERhH/n3J1APaYN
         EzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946574; x=1797551374;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hXLnXbRfPrYTxM0XjCUrrUdEHTbzuFKbEO3foxOvOeY=;
        b=W1wELRLQU+NcrSsA/REk/pBD09olNDpidpIiXXDAcHK998GP3p3mL7MsqmFFe44oGR
         bkDI7VkIB4LMrJPU4IAJFFlv5nkiszwnl5iO9rv56m/8Q5MJ9Z5WLtoZYiYVxTuD++5A
         NiV2ccCHxKfunkrxwW3p/1tNjcrCOSCIb1jkN/lEpRYMroYNGo2JwGyLrF219Uhwf/MI
         0W/447Mf6atdHYwVuzcD/QUEsfrn8LbPDzeIQNR0zgZau1lFkWSf2bWjgpKBdeYlMGGZ
         tBC0mkASMuv0Ge3vjcw7uZ2SGqSerTGeIt/JsoJoU0QDnXLjCJSEdoTTkHKuzpx+mwmu
         1cKw==
X-Gm-Message-State: APuU4Z+kEE6bb12LKeoMrRQ0NKuNbiAcfBPfnhyjjA1zUsrQF0J7WS3t
	iC8Qh8GJwQ4+JiX4UOjjDM1KEd0fx9K6VT7TPOU3EdUu5Tgb9MGa3tBr
X-Gm-Gg: AZFdTZc8UuNQaIjCjYwSdmuXmJY1OGgJY1+5b4XpaSxMzDmZgMH9MD/XUfOVIEwQeFG
	YqnbOvSWRORspZOQTk2YEX+RiaHpkjOGYPvW5jn84Cx2/x1sokvm2SbxceCcnC9bCwyYsOuPHaL
	Y5GySGvM/jGxUKDE/qDWW2yZVSBhjh3PlA0itLfglVfwhjnUrVpVhnGYIRiZBDP7XxwzklGqUSR
	tfjEXKVw3vWqqxugnvRgbIASKxmP88gSGi1NXnBCwPzOnUoPicvZBYX3eFJjIBCm8uxf8RjHUfJ
	+O6LUUwAUu0udvYPL+IHEaJzy2RH5hx7TzR+hTv1SLGIFRT2AMLUddI0qmALe6HAqoqtgQ7JmBS
	C9tgMr4sfu+F2IHHrHX4EMNMdHQC5FLBXhyv9gpq1vBu8lpkFuREzjmeE8zs2cv6h/vcLE9xxI4
	kT/2EQfV+lY3DnJXLKe25A1U/MVHou3/hMGiTl8IZJMruI93VQJVsqnz3Aj8u8sdLO1wiKTzDdb
	gFBe3oxb9MnXaNmOic7iuMCTTb7PfS7oCXRC/L47GKimYMVm4fitV0EJ6OQ53yAMya40zXSBqfo
	JrnqnSC7aWKqzUr4HING61Kaccj6w4NN2sfLDLJIfLflC5ZNTdIJm8ZAeodjREgdARFnUGmW/PO
	x7YhDAUzBd2yaVLqCYtbPAdzROPCo9u8l2GNeJAe1hndMIDD/m87UsfNeznUKY3d1dUVZGk4XCx
	m/CXu0xVMhQgFRxvJICBr4C7pD1pj03Sf/xz0HrmV4gWfrYJuwnssreVz/3K8B1TYjLV0FRdiRb
	SU=
X-Received: by 2002:a05:6830:3e03:b0:85e:f43c:48ac with SMTP id 46e09a7af769-8645bf51cf7mr1350707a34.17.1796946574141;
        Thu, 10 Dec 2026 15:49:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/2] serial: 8250: match peripheral-controlled TX DMA to
 the UART block
Date: Thu, 10 Dec 2026 16:49:04 -0700
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRwXKDIBCGX8XhXETX1GhOfY9ODogr0igmsDpmM
 nn3QpxpMz2lAxx+dvfjn58b8+gMenZIbszhYryZbBC7t4SpXlqN3LRBM8igzDMA7udmNMTjmBx
 4Be8Zb0fJaeUDWk09X3LedCXsYV/lUEsWSGeHnVkfr3weNx0wX6goomNHIz3yxkmr+nhFdBXhc
 IsrxXJvPE3u+nC55BHzP0Nhh1UpVKqqZVbXH3qUZkjVNLJoaIFnZvEaEwJTFXlWYrdroe3+Mot
 fJmS715hFYO5lGYp1DU1bPjPvW3IOL3P4Jtri3JIjh3hIeqKzPwihDaUndBaHdHJanOdGeDWKw
 dh5FVsh9gjtUJ/6GHQaZPIT+PF+/wbUortSGAIAAA==
X-Change-ID: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 UART supplies the end-of-block handshake for TX DMA.
Program it with the length of the transfer about to start, and split a
wrapped FIFO into transfers that each fit a single DMA block.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Keep the reviewed length-ordering fix as patch 1.
- Limit peripheral-controlled TX to one contiguous block per handshake.
- Link to v3: https://patch.msgid.link/20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com

Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com

---
James Hilliard (2):
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block

 drivers/tty/serial/8250/8250_dma.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)
---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

