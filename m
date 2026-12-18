Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609631;
	b=qPPvD9MP7iOtxS86vQFcK4ObxLthVplt4+GW6rZCy1FvrMxBZyP0YAj1KcbP8GEZvUVB
	 iYXxM1LlEuV0/A6MqXX2SVutBAlFx/SfjuGr2NoWv+ElcxpZxsQFqii4hdm8QR3m1P5PO
	 13EW38/PuMj0n3K0mgskFSKVbPXkfsKchpWcuWxcaO2f9brEl8zWAMhista2hW/T4HJLb
	 e17HIMngphFE/En4eoyTebnEWhxIOH1o+DJoQFi77Jg1+tDkEBIkuESRL2yxeQNF7tmJo
	 afXjMjTZUB+8nAMTLzp3qkwct9qr+x20Hmt4PazKzW6d7kjF5MUqsZ22TkxTlh/BVhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
	b=vK9tX9gRCnl0rvO1IfmcZK5KvfcU2C5TiV3DV5t/pDluZdvnb8g0cUX8CC+UfplImpiu
	 3whhAllazoWLrZgkUx1ZeVbUe8tpxokSYX1yWNREPx1/4JafKP64QDm0qMWyGlNXu5MxL
	 cBeJoYj96bLB1wbOuzS3CRedM4KnF1BEXB4/LrBmmyVDejcHAHpiOaJ6lXeTqmbXY2YhD
	 4cIwjuDvhTeaOo4n1LnHxSQ4vFyN8UAE910+DVip2v9C4QPWL/Pj4sQdemAUDTttRtHQQ
	 AH6ZjQyOqw8eduVAv5DYSmQCNdndPoAv2tuYWZxJAaFxubCiQ9uvtCyLfOfDpgO9v2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCkUTwis;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52491606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52491606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCkUTwis
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1111257a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609631; x=1798214431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
        b=eCkUTwisjsVvswdNep6uTZsENZ2Zfgpee8T4K5VNO+Phgpv02txK1jz68Qhq2lWkz/
         xDPDaM9tmwbd8tKKbjEX1AtdXtDMYXbTeHy2WG/kujYslkwoc8TSf6hnTNj2xZ/lDdtf
         GNrkpZHnwZGTsGA2ijWI/cY1zB42fJpUxJ4fzIHKxezncFocry5fkowBZF2LTPiGg/r+
         Z3M5BZZSIITv/+JzRV6amvagte/tY2O/J6KY0YgfrRJai8Pc8m1t6mSN87O7jUu/wToB
         pdvRBqYxLDFhWG6NyBXfL3MC5Fk/pvnMwvvmt3zAuwaTmxhCZz7Z6tCwaI9BVvxN3C4t
         yM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609631; x=1798214431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
        b=eEE4THUSqpXZzlo4FJBMrUTzqCJu5MWSe50aFJGx/yFlAlhYLruekE0PEIspgybYtK
         7+K7XOJJgQWiXL5JsCS2a2dHIjorINS+aYg07kKwKU7+NUmMZ5sg9Nj/smLa3pXl4rf7
         8N+hXQNNDhHJSYx9VJgXDYty2mVJp8EN10tLBFD9KmEfMadW6HfneWNAe0vwQbk6gCVf
         7WyRTfCiseRrm3YwIKk6p3W0FuUEP5IEJIdouJCgGCZiuP/69npEMHSH0GRX4eu+JFaR
         dJ6gbIoBTwOH6NSvXb7vIuQG+5I0EU1RUiTOctbJMQ0kSTElrk0LQxQtDQW/g1IsOb4d
         IWhg==
X-Forwarded-Encrypted: i=1; AL+hErFguVJ9xAFhY8mbwOUDhVQ/dNq9yJwLW9DzHSUbfITwnt1GOe3RhBUxkg7NSAaO1WpsSpiGhd4bKHw7f9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCy1faLLH75WsY4yFy5GrCrRVeEgvcqiN+AeWSFENqIzzfKiWd
	gL3A1+57oqJA6y9Zp1U89RD0D899zbC56VtBCvpGTkUQUWCSJODNF9aZ
X-Gm-Gg: AZFdTZec02vpFXIzN6YEEXyJtNf2MIwKRKsIzpzJNL254KjvRGjGWweZtMDTgNRUSgX
	M0k7GESIdW5/3DhjSxP7ZEVizNRcbzR4wt+ERILB6Ko73unhhHCZD/UuNjWbC1Tj2JCZQWSqND1
	sfV7FoMAZ3Xjx02ekDofqorBhOJ5LMkD/tDQMPamSHWB+oTOECPiCEA92n8rHJKxEo+xdjm04Tg
	MT9xqiV+54DjZB5h0Q6tbUXPUUT8EvBMYqB+dH5OBOKKFyGIeMWJxPcUo+DNTwfrKbKjbG2yj1e
	xCMQmlJ4A3jiSdhUdmLuXBartpOc1LZa6yv9Stv8Mg45ErEU9HlQkCYMY6ScamogTNS+ifgZM97
	TYLvBifs4N9bC8Of8zWTS0E9q8nq7IO/kElxrONH9dM5l5b2D5vCfRBvf8EWYN5ZOtbqkVV6mUM
	/5oJ4VpiKwVY6YXv0Ax3s0PokCk0/ofvDR02plXaurLw6RTG9Q/3tDeQojF1kh8FGMMIHTonojS
	0rVFeKJ3bMpzOlBVnSsKSoTp5OIOMXGmVe8F9FshwkIvGizbaUZ4gz6RCK7nlukXcB5fbV+PdOZ
	uU39/UBKFpQb+ayTNS0Q7u8IgSQYjbIrmlmujfqM+W8ycS3vrsR0XHifgWzPd7GEJ2GfCoQ20nr
	HU7Uc
X-Received: by 2002:a05:6a20:a105:b0:423:e406:8b1c with SMTP id adf61e73a8af0-429e97aa69dmr6186557637.18.1797609630164;
        Fri, 18 Dec 2026 08:00:30 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f239ef0fd9sm1435654b3a.25.2026.12.18.08.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:00:29 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH v2] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock
Date: Sat, 19 Dec 2026 00:00:16 +0800
Message-Id: <20261218160016.250254-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

wcd_mbhc_deinit() holds mbhc->lock across
cancel_work_sync(&mbhc->mbhc_plug_detect_work), while the work callback
mbhc_plug_detect_fn() unconditionally acquires mbhc->lock, causing a
deadlock whenever plug-detection work is running during teardown.

All MBHC interrupts have already been freed via free_irq() prior to this
point, so the interrupt handler can no longer schedule
mbhc_plug_detect_work. Cancel mbhc_plug_detect_work before acquiring
mbhc->lock (and before wcd_mbhc_cancel_pending_work(), since
mbhc_plug_detect_fn() can schedule correct_plug_swch).

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
v2:
- Rebase onto ASoC for-next (wcd_mbhc_cancel_pending_work() in
  wcd_mbhc_deinit()).

 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 6bd7cf1..2235c13 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_mbhc_cancel_pending_work(mbhc);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.34.1


