Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364824;
	b=qCynSGvJZST+L4nr8k8ZQXTk17T4Dl6v3pwoKi4GqA6pmO5PBqLNMdKDqe+NKZyOfmQV
	 Nw8/i+4a4XqCtKU6XBQ3Fo3v9S1mgPSiEJADRM1fsma/OlXZiCbYlCysAuJ/coZyRthSt
	 cuLOh1RuIrC3fvceNSmHBJRHL/nLq9gA/PrSujjvJsQIfaI8idie9pAnf7z/YpFm+WrfM
	 NRl2YGEWh7DbxUHah/r+fGQl8QIuWswElv+EYs1t0/7t9iKlZ4dkT6hufgfb9thGid9wN
	 ybJ4ylBgioKRy9cAoHeZQZbbSc6qwhmJTNv5Sl2BO9tuQXAAhIzi01bJenQd7BCSvWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
	b=xf8+9kMl3jlVskE1oUwfRt/gF/WZAT1ElI4So8j1V7wxtOXLOL/gpsc78I84z2AXJ5FK
	 PWnRJSvlkdnk3WdJ3WW6Onnx76lyceGNQdkSrnNUSfZ5/zJqOenG4bYS35BSOAZsrb3qu
	 c6s0Q5yNCt+xK6K+RRkSPwmSm+m+8zZHNZ/mem3FnWGDuu7pW+t62ImdNOj5TVfpaF+we
	 8o37XO8niCO1mUwXaW5CUrBhuFye8ZTU+ClCw2arqGtjWVEeocDjB4y6xDO45j4NVukE+
	 7XGmJnHmboMfJotA5+NX5BN+GN6jrbTS1p7ci9HToWjISWHd8xOG9ylWuUOHYJ7P8BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4eyl8n+;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC43606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4eyl8n+
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e717f7c9fso49132221cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364822; x=1798969622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:user-agent:mime-version:date:message-id:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
        b=v4eyl8n+r7LbjwHkfMliY9E/5I+tsjSDxR8FAdlAy+9ypxtArG8s9iuwnvhOyoQsPJ
         /G3FmM8qVdPk1zPvPfO/wUvI6FJ8BxKwCQ9Hm8ng6Y7g7/Vz4MhN8A2LINbfRjs+m1yd
         vqHB6sK8Tgb6kLoG02CjGi5HXSfMG/Evj71kvw4xAOJOceNAYL0/ZuaWIFJ/EwgWoRy7
         OF1i0ktZwgCnrQOeXqOamQ85LBsT6BBo1yoAGYkMpwNdNY0j5o5QHS/D8HS73nXxDWnB
         pSwAa28id/huMAkSxzuNnion4cVzPM/BZ16Z0jZBgOlKQhik42ZxpEU+mvNxOIq41Xj3
         w/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364822; x=1798969622;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:user-agent:mime-version:date:message-id:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
        b=B8BA8VwpheGGztYZPrjhaLv4YV7vW8osQGnbKbE07Le0DZWGtF/hqFtUXa4KIMBC3E
         SZ2qKQRqNWiFUMrARDl1QqFe3LE576+Z8KPTOyW3oqH61Cy6hINzuZbOWb0OG70jD/0V
         oh/y0eRe18m6YL/WNB6gdVkHA/YVS9GSwQ07DFT25LaAwezRnkJ/VxSNWtrTCB1SHAA1
         Dq5r5nG+dsX1NOV0/YY6Zy4t6PGJnCIRMum/MfAoFpFR/8ZtbsGyZU+xxjRZPSVEqRCf
         yCbqOIugopT13R2bCJfqS67nIc6Zbq8MJdxam9Gr3/esHJ3qkya7JVCJARWGWPNXjQrd
         8Y9w==
X-Forwarded-Encrypted: i=1; AL+hErG7IAnSYvCtP0HHBQMeLsTM4IVuHIPfc0AdHpJv0+KvTiUYUmWQJwDZobhWxsGvVYk7ZjCxM9lONh1bvmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcdXTdC4bkt9Q3xQ3YmA6WJSpTLp+mWMUxR/Cu6bYLvshhXxIV
	EV27FWGbTV6mtO0buoTh1Fj0oq5yGxOLHXrlKyg8l3AXm6oWBV0vRN0o
X-Gm-Gg: AZFdTZcOpRkaZ04bRR0mCU+xuNdoLpoMK++ITXm0RBv8eiIt7+EtMiMhMjDxBAN4jWX
	/xWL+zeLg+q8yW/PLKCNpLT+QrUVbUBPukKWf/rjq+MWZ2/OYXo1eooHvBAE8bDCVjPHgyKF3iE
	ySEHOswmZFKnMoQMi8xu9l8KIuNRnXETplC0TeVohbuvoaylcaN3MZKkekVEichn9IGQAw71IRS
	jmmgN6fAqWNutYgArJaGIp6mGNo1ukcX/GH9xrOC3ci/cUX8kHJJRDTnWu6/t00/wPaRowL+9a9
	y7dqpLeS81z3mr/g1SuaCW4wW7EtffCG7h4ytgIWcic7oi1I9jXEYV6gJ7m5BtJ0bbPKBVy7WZT
	f/KbDr/HwrjCE0WASATTLmZ06xc32r6hFEgk81O1JXM5CxpCr4m3Y1maZVl1G+o/OF56QLd4CoS
	qEEWPMj7zit4eANzdb2oEpPUZEZtZDJoWrsaUAIuMO3aZqaC5hDEnGHRIomNhwpm1RYWfssivkv
	OBcUCk7cqPz8tYtLSa9XST4sj8WDRFoGGE8rmJitO4bZ06yz8sZ9rtGaJKwL64c5eupmNpslM0y
	RHvqRbtNiatGcGIuRUF/KkAgehpmZjYOkvHT3ATsLdRpS9S9DZm1u2y0xGydkUbJLE0CNc8gaDq
	60vF2z+gMzhlFURmyzurMf1uP4nidJhrcjS+V4yz94yhs8Hixg0tjFzyqxv2HVqj7nTSG5upTIQ
	CeOT4kEAO85Y8dKpd0DY0ApQFV6kEFrysP697b/FPAjVwOyZ6CvZ7K
X-Received: by 2002:ac8:5992:0:b0:560:8147:230c with SMTP id d75a77b69052e-5608f42ee03mr260629351cf.4.1798364822121;
        Sun, 27 Dec 2026 01:47:02 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56088dd424fsm144018441cf.3.2026.12.27.01.47.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 01:47:01 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com>
Date: Sun, 27 Dec 2026 04:46:29 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH] rpmsg: qcom_smd: Make the bounce buffer as large as the FIFO
To: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A packet that wraps around the end of the rx FIFO is copied into the
bounce buffer as a whole, but that buffer is never larger than 4 KiB. A
wrapped packet of more than 4 KiB is written past its end.

Such packets exist: the modem of the Moto G6 Play (MSM8920) sends them on
its DIAG channel, which has an 8 KiB FIFO.

A packet is only copied once all of it is in the FIFO, so it is always
smaller than the FIFO. Allocate that much.

The bug was found and fixed with the help of Claude, an AI assistant.

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Cc: stable@vger.kernel.org
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
Tested on a Moto G6 Play (MSM8920), on 7.3-rc6 with this change and two
temporary prints. With DIAG streaming, the modem sent a 5106 byte packet
that wrapped in an 8192 byte FIFO, 1010 bytes more than the old buffer
could hold. It was received, and DIAG kept streaming. Wi-Fi, Bluetooth and
the audio and modem channels came up as before. I haven't captured a crash
or a KASAN report from the old code.

qcom_smd.c is the same in 7.3-rc6, mainline and rpmsg-next. On mainline
this is build-tested only (arm64, W=1).

I found two equivalent changes after writing this one. Neither seems to
have been posted here:
- Qualcomm's downstream kernels have "rpmsg: qcom_smd: increase bounce
  buffer size" by Arun Kumar Neelakantam.
- akbar_npj fixed it for OpenWrt on msm8916, after slub_debug showed about
  2 KiB of DIAG data written past the buffer:
  https://github.com/akbar-npj/msm8916-openwrt/commit/cc334b193766

Claude (claude-opus-5-6) found the bug while debugging the modem of this
phone for me. It wrote the change and the message, and ran the build and
the phone test. An earlier version grew the buffer in the interrupt
handler. A review with the Sashiko prompts suggested this simpler one.

 drivers/rpmsg/qcom_smd.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 7dbe1c6ef..78673fa26 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -816,14 +816,10 @@ static int qcom_smd_channel_open(struct qcom_smd_channel *channel,
 				 rpmsg_rx_cb_t cb)
 {
 	struct qcom_smd_edge *edge = channel->edge;
-	size_t bb_size;
 	int ret;
 
-	/*
-	 * Packets are maximum 4k, but reduce if the fifo is smaller
-	 */
-	bb_size = min(channel->fifo_size, SZ_4K);
-	channel->bounce_buffer = kmalloc(bb_size, GFP_KERNEL);
+	/* A packet is only copied out once all of it is in the fifo */
+	channel->bounce_buffer = kmalloc(channel->fifo_size, GFP_KERNEL);
 	if (!channel->bounce_buffer)
 		return -ENOMEM;
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

