Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734339;
	b=f2ZIYKjgAm1DGgrVchB3WGKbg3Yf9rtOCnQuiVefwIMQyCdCqxY43MuIrBDtzB5KfLRn
	 xjvT5+lgYLFp1T7+jx0Zra0fODKYMCOMLEpeNritW6QGy+Be7W5uwb5X83R7c7m1n+e5g
	 TYvJNkdxQwJjhJIqvNO8cdlmslZkO6dksfnLCk9KZSUvxCDFrnjwkAkutaEVcTLNZAkL2
	 KBVDlqC4DTW5g5nz/UD2j8bEpWU++X/q/iMviiBeLWkTTDAtDKWzh+zGDDsTrYzU90EeQ
	 dqG+0tE1aGdeV+aZsSIc9tBOyJShQrAfCGA7XqJjPcc5XAHPmFIkN4bqFGFRP/HezrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
	b=pdGQaKjbnA/3I7/VsP009mgbiY3AWfODd8nFgug3hHcKcgEHzhSI3wtF/OpLUMI323OZ
	 j3T7XydYrEkgk/t9NEbC+QtBVbt9PGqW5QucybMStu/sgKvJ/TYtpRIcqGho2oSLBZoam
	 nYyIu+TVyFjHGmxKx6+6uOmt3uLXXxToij8aK0w9CGaX1qZtw9NtExl2UecDesRSo29FL
	 7n5EQkg9cLpEnjGTpVNZgnn7ya1dvMYNG1y4p8FMRIcjNLwL+yoWNJSWGzM8Vt1+ZiR1u
	 Ro4mT27ozVQIp9bmOcyhfFRqfolRI9PV0TbpcoBE9171GqProN+m5QF+OoeQ6n8OuHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hB5JBnEX;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C964C606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C964C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hB5JBnEX
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1579078b9so4657691f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734337; x=1799339137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=hB5JBnEXc/WOGeOgrWDjTT3oMBMQ+8MFgVshLSpRKz1wDoGN/cUMdY3EA7U3iQjOEF
         Lcq8qkAZ8qVC4G41CE1rO6COL6rgOL9fGAUcrzeTx4ZduKB57ztxJazSmQnehIWApYW/
         2Z4BVOpoa3GskvKcCnO9Id79y7lOS0dFhp4Kb4nu1mV8XAaG53wMQndzsbHKJMgbfu/r
         ZIrgtu1NYiDfYazzxytDtkx/3JRDiAyAHt9radLLt1Xtz70A0HkYneUIIUY8nLjvqjrR
         n9gIWDZWO1w5zwICtCy07C9nCAmx0vTmQaaWbMsyXJXK8o+ztNqslE9TjtRaPNM5DRxd
         lt7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734337; x=1799339137;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=lijyT2fQI5UvqUJ6+0xmAa+hc1VQb1Voe8E/84slKcHB7akeb+RJR6N1RC2uIeyOJ2
         3E8WMUrbktnuUc2qcN1owuWmRNoZoctxCVrc/crxWoTnGEn71jhPQOrWLpQRdjGf4DuN
         cs+uKiu73UE9HjP4PRmSWVO/FS0bndwgCqsk4/Af9MgVEpPP3TVzxItxuyU9uRu1mg4q
         EaDmx8qQQ9WhV/FfmCVNZqnfaINji8MrDe2R+JNN9OiJ97qMgk3vr6p0T5lvxeeYLTB9
         WBRwkRWVMg9pYVaQxDDtqnpreyUoyb8TmsLtz72CN7jw3IKbjfc13Gjz8ivUWltIXvuv
         4aMw==
X-Forwarded-Encrypted: i=1; AL+hErFsgbEheSYQ7eqWmi8BcjRzeIFQS/lRl8DsTrBbdPm3NVCfWiII62a7NmDiHGTAWtJc7ggDJmr36qwIJHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGov7lPe5ogONaMOaXKi+TF1y/BYnRoEpxWedviFDeB5yQcLMAB
	bFk7iHExU96E5qizttZvIC1wXqxZbMBwmo+1+7N9UE+iqXAB0pcwZvla
X-Gm-Gg: AZFdTZfald3uWCqZCK/1muAFyDRcJuGBIfRv5JroixrWjv+CQxKpL9iWZmSPFuQBE6H
	dIGw9bRZxvkB3oS1d4jyoDDlYv6BFs0no0Ixx4DAWvF74DTOSJrcX4c9tgoqWz+cx+OewnjUHNG
	P+GhqtpwoOUEmzrrP+TUOe8K2NT0aITs6p8xTXz6mr3FgVE6PMHop3bNbFomiSdY+jmkwGOpLh7
	Lt/jHEvFzkyGDbATIP29kt6CSxA/IDT8mAbyJAYKIOUdFmI0Q1QY5ulz1Dfzw6p2dK7CqsqPSRP
	myKvTbzUfjROb9EiVPfGAS9JlaKyTh8IiQEwWWKBgdRcO9rU9B7qyac8mWBNh4wQR3UI6XgpEJq
	38yN8Y3/fdUleN15/GP0HLMn5qtLwSrWVbJ4HDtFCyeNh7dvErVNbZAnsqQevqkiSrbZGz4Y9oI
	+9VgUUJtwdePEbYk5Ke8oN8Jk+79iuue+qs9EH2sP7aUQvVicy0lKLlNtdAhxHy9eIkrWrme7g0
	Oqon0mGO9cy0CvkPcGzxvht7LNZVOVitixXvNC2K4wePTJkaUZ7Jeszdi5RiSkF0UIAzhaF3FOy
	RfQVDqPUuH4I8PZOk49G5uitpQ89SmyeMoyd3ZLYAZyBuOUsnknqlqb+nQx3oQoJx8XFdlOSJSy
	AtQe27rb4cHS+sD3VjC4=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr439517565e9.11.1798734336931;
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm655819285e9.4.2026.12.31.08.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH] media: meson: vdec: vp9: fix NULL dereference of prev_frame
Date: Thu, 31 Dec 2026 17:25:20 +0100
Message-ID: <20261231162520.4873-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

codec_vp9_set_mpred_mv() reads vp9->prev_frame without checking that there
is one. It is NULL when the stream starts on an inter frame, as after two
seeks in a row, or when the last frame found no CAPTURE buffer. The IRQ
thread then oopses:

  codec_vp9_sync_ref: couldn't find VP9 ref -1
  Unable to handle kernel read from unreadable memory at virtual address 000000000000002c

0x2c is the offset of vp9_frame.width.

Only use the previous motion vectors if there is a previous frame. Give the
read registers the address of the current buffer otherwise, and still
program the write registers.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    Doruk Tan Ozturk reported this bug from static analysis in June, then
    dropped the patch because it skipped the write registers. It had not been
    tested, for lack of hardware:
    https://lkml.iu.edu/2606.3/06331.html
    
    Tested on 6.12.122 with local meson-vdec patches (seek fixes and the HEVC
    codec), where codec_vp9_set_mpred_mv() was the same as in mainline. The oops
    happened once in a stress run. With this patch, 3 min of seeks 50 to 300 ms
    apart in a 1080p VP9 file reached the condition 7 times: no oops, and playback
    went on each time.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    I have the hardware and can test other meson-vdec patches.

 drivers/staging/media/meson/vdec/codec_vp9.c | 28 +++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 8e80ecf84..a1d3508a9 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -983,13 +983,21 @@ static void codec_vp9_set_mpred_mv(struct amvdec_core *core,
 				   struct codec_vp9 *vp9)
 {
 	int mpred_mv_rd_end_addr;
-	int use_prev_frame_mvs = vp9->prev_frame->width ==
-					vp9->cur_frame->width &&
-				 vp9->prev_frame->height ==
-					vp9->cur_frame->height &&
-				 !vp9->prev_frame->intra_only &&
-				 vp9->prev_frame->show &&
-				 vp9->prev_frame->type != KEY_FRAME;
+	struct vp9_frame *prev = vp9->prev_frame;
+	int use_prev_frame_mvs = prev &&
+				 prev->width == vp9->cur_frame->width &&
+				 prev->height == vp9->cur_frame->height &&
+				 !prev->intra_only &&
+				 prev->show &&
+				 prev->type != KEY_FRAME;
+
+	/*
+	 * No previous frame if the stream starts on an inter frame, or if the
+	 * last one had no buffer. Its vectors are unused then, but the hardware
+	 * still wants a valid address.
+	 */
+	if (!prev)
+		prev = vp9->cur_frame;
 
 	amvdec_write_dos(core, HEVC_MPRED_CTRL3, 0x24122412);
 	amvdec_write_dos(core, HEVC_MPRED_ABV_START_ADDR,
@@ -1005,12 +1013,12 @@ static void codec_vp9_set_mpred_mv(struct amvdec_core *core,
 			 codec_vp9_get_frame_mv_paddr(vp9, vp9->cur_frame));
 
 	amvdec_write_dos(core, HEVC_MPRED_MV_RD_START_ADDR,
-			 codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame));
+			 codec_vp9_get_frame_mv_paddr(vp9, prev));
 	amvdec_write_dos(core, HEVC_MPRED_MV_RPTR,
-			 codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame));
+			 codec_vp9_get_frame_mv_paddr(vp9, prev));
 
 	mpred_mv_rd_end_addr =
-			codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame) +
+			codec_vp9_get_frame_mv_paddr(vp9, prev) +
 			(vp9->lcu_total * MV_MEM_UNIT);
 	amvdec_write_dos(core, HEVC_MPRED_MV_RD_END_ADDR, mpred_mv_rd_end_addr);
 }

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

