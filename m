Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962262;
	b=pkJkIT5XN7/1KA/NO61QQHsEbapsPtdc6bZ3h9RdgoJEor43D10VIUyFLS0TwFoZ6sev
	 HWsX24+r8doEE+1sUZdY2KWZbfpjrChiwXPFueURcSykNaKshxqwiP19NENj3NF+122h0
	 EPt9UW1zbAo2szqfDbtLJapgvkVYPjizd136JmxR2I6zbD6lCLJDomc9Bsmm8hSdYtVWB
	 VLLSWTibIHzrEAWdIRtSoh2V6Uhk4sHcgpdMjd4QNTVN/QCsGRq55oMTT1VGUPDTOvdzj
	 d06X/gZeZmz9ZsqdOmVeoWUECnS3psr3hfw265nNTX78RPyeoFQH/qesCMqkiZ/Jw4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xe92A/fM/hbBR0jUl5e0jYKJ9cAmqKnqsSgpPD05sCU=;
	b=iHWzIonOPF9+tIuc77fqmsYcceBuNtUhu8ix2aQZgAZAHMMAtG8iqPt588Xtmby0j4F0
	 1vQ3yGwnatior9L/qecGmmBLyslMUwtyEtxMuXbWWUT1r7EmHKRehVeivtZZrhfLPDR8d
	 wcSlFQ9scq1oJjxSl/RQ7KdzmLOpKeR2bBSHmRnK00Tv/vqL8LNH1wpyuJIt25JjUn2jo
	 Px2bnxu37G36sO6+8Lu0LE+aK1BcOS/YUR4RPqT2EFl6FLQWV/w0Ma01soFz/JNgZ8lTO
	 XpeBCgqcpbNkekTL3zr2b+cKXgZgMVCw9GyRugxeIN1gBAvO29JxxQPL1p5awQTc0YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyWKK5fS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715B5606A6B4
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715B5606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyWKK5fS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso501160f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962261; x=1798567061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xe92A/fM/hbBR0jUl5e0jYKJ9cAmqKnqsSgpPD05sCU=;
        b=MyWKK5fSKeNzuM+q3/nBOGmkUAB3mWDXcvdoYWZptJHIOvEiGkBof13/Od1SMUd/RU
         YtAA/TIqx8f2gmbKuJemnP7txt8Si3czIAmGu6zKwVH/BJwIpIp8ULH3WB0rf1jZMHbu
         lhfYLSjFRnNLAVUDaEg3s8hBvUDfY0KpqtLEz34K8rPkDa9ar1YJ0jaLR6BPpQKfcLVk
         sfzS9XmBhUd3fdOaEAXAaHdMR2WTjLH6lIY+VJp8NYkxC1wiSZIv2Ea00GIVNexYDIgZ
         JRl/NEi3eMGNW8PjloaENKdcqZ2h/9zFiRgxEo9i8QPcoPUoCI1jKOU8bdzFLJl4P12M
         QjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962261; x=1798567061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xe92A/fM/hbBR0jUl5e0jYKJ9cAmqKnqsSgpPD05sCU=;
        b=EHcDt3mGnpNUrJvI62pWuD8Jch3c9QR+LoCymRPsqEW1E57xA5YD+0ky+1Das+aF7t
         PVVF1hKDBYsIS5o8Pf1ZH6F4HAE45HBB2m8YGEVzi/G+XYXP696snEpOv1Jsh6xsEdB6
         qCDxYhDM3DK7tMMiPEqxWQyOX9js4/F1XovcB+3UXor0nmCeSurLuWhF8LDpLjPEGW4n
         6UrVNf0/dOOyE9RKwNpoSvGN23d0HoG8F49Alt5UesmylRUrGR/U25xIybEGdLvsIBQC
         HiI6uZNIYy1OSJ4atYPRO8/8xjAXLFJJn52zqseZiFTo198h1RJApUsdzhZswh7Ebdev
         +reg==
X-Forwarded-Encrypted: i=1; AL+hErGjQtrxwPv/8KtNCm2nqbQ1kXcsNk8nR45tVcy1ySlvTX8OPYBNeY1+ksNXDgtL5fZR+AHT3ROIYrcKFEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFXohO/Kw4ob0wBZvr7K/KDONy7Izok0v9dAhzKSQgFCSZXYOl
	sOWPlqgRBV2er5DBY2d+oIYUdDcAyRMZ5AcoyrfHTQKYaNx8LUC1L06u
X-Gm-Gg: AZFdTZcDQy7XTcj0h454EapPkDfhIKPBG6qVGrI6Bg+kt6nmqyAQ5Zb0HdVW6d7POtf
	D3XuwR274R5nsHtwwi3ZIQ8f9XUGcxCqWopZYM1661CyHlgSla2bQwQh73yf+4X6erxbTAal552
	AIuHU517hSAClukIx0wiDdQ8yFL77fWarW2B347Qo2onFZ50s4nMPd70DjQeaQcSHJDYeX3B0LR
	f85F+0/yszlXoTWfriGTK6kgDE04/Ozpg/bL32qaE3cMFxrPRACaDCaWDBXn6aJ0hVeJvIAAwrF
	FNUiKPqtWLPwPD50YnNB01MLhW5ca8dBBWBH9icAKmMLteJl8t/Kal0LJ36fiz5nkp8JHnAAglX
	JVISlWijGOl855pVsBPWvdgpTpzxU4Dk0dFARWXq3jP1rU5IwQROTXjmWlDOVgJmI56RhPsttrN
	HMklUq9Y9nMB/BkQr4BpSqPGZTq1U9DJJkl/FkLoW339HjYd6CqUgKAQyOm8wEkREpp1J1YtJxp
	VXxgS/2rSMHUWm0IB7YCQ+xu1iCYNzaqrHp2a2nl7mjhWA6ie4DW6duYBpyRrx/tYkLU0ycFJdG
	oiGXsQDYGYihVIXup3jQ7idOCH1RuGINQXiP68wLc4wq3t+arzqsFVn8EDqzr4vaHwdVzl3Ocye
	+ujZIFfx4NikNBBI91px+VlYBIYG2GGJ2+1DVi8NfAi8gau8Cv/ws7W0tN/GdB1G+btgVimkr8F
	mN10esyzrktuGLKDlQd36Z40LI709vjnCA8oHKC2SkAitl73V2COm5q5z/1uV+
X-Received: by 2002:a5d:5f86:0:b0:4ef:eee0:245e with SMTP id ffacd0b85a97d-4effe7bc613mr5683413f8f.37.1797962260924;
        Tue, 22 Dec 2026 09:57:40 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:40 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 6/7] USB: serial: ch341: do not log -EPERM on interrupt urb resubmission
Date: Tue, 22 Dec 2026 18:57:31 +0100
Message-ID: <20261222175732.58496-7-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

ch341_read_int_callback() logs every error from resubmitting the
interrupt urb, including the -EPERM that usb_submit_urb() returns when
the urb is being killed or poisoned, as on close and on suspend:

  usb 1-1: ch341_read_int_callback - usb_submit_urb failed: -1

That is not an error; cdc-acm and cypress_m8 do not log it either.

It is logged when the interrupt urb completes with data just as it is
being killed. That has always happened now and then, and it tends to
happen more often with 32 read urbs (as ch341 will use), though it
varies a lot between boots: opening a CH340 while it kept receiving at
921600 baud, reading for 0.3 s and closing it logged the error in 2 and
0 of 60 closes in two boots with two read urbs, and in 12, 1 and 0 of
60 in three boots with 32 read urbs. With nothing being received, none
of the 60 closes in any of these boots logged it.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/ch341.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/serial/ch341.c b/drivers/usb/serial/ch341.c
index 569f4aede..e1b417c80 100644
--- a/drivers/usb/serial/ch341.c
+++ b/drivers/usb/serial/ch341.c
@@ -799,7 +799,7 @@ static void ch341_read_int_callback(struct urb *urb)
 	ch341_update_status(port, data, len);
 exit:
 	status = usb_submit_urb(urb, GFP_ATOMIC);
-	if (status) {
+	if (status && status != -EPERM) {
 		dev_err(&urb->dev->dev, "%s - usb_submit_urb failed: %d\n",
 			__func__, status);
 	}
-- 
2.54.0 (Apple Git-157)

