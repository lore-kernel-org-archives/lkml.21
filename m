Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423239;
	b=hSPec0TRssvnpvC/jFySckDc6ZNPXmUwGm/EPC4mNsxpvHEGHPwWHilrtc5zYviqp8if
	 Dg8M/ENbglVNsZ0PyifYrFbD/CXR/YEJjXzHAegu0XTQ1qasUdgCQPidMjZhABSYpvnM0
	 ViKAp+OWH3URtXlphEDC5tumop11Y4ZjlCNcdPn5RzMEAYU0xW2Xxgpx7IJWcJIBG0CUC
	 m9i5/U9rbP4zkfYJ/6oeggCT53u9z35MTUXkQWbnuwFEardzpjYhapSZMXCSUCvVi+HiU
	 53xhGfBIwFEDYRulX4Xw7TwzZRPJWKomom5VMt/AFwH8DHhZFnyKsoBsd/yK4Kis53A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
	b=rRvgLiYOr6jdXp3aOJvohhZemMZ/4Oib3xRE1ErfDNHpIEvf6jhqzI9K8vtiWMOkoVhu
	 NaO1TXFJ5WwrA7AVTEzyxqYIK79zpkslbrcsaNWISl6RoLcZy+jjsXyoR125W9TkZtU1B
	 q+va1xdJ01H2NswvRZBBF04KAQ0KUGzD3O5zsYqLM1K8qgyEX5w7/wKohOs2eh+IdWHeI
	 XOHdzbliaItlTQ7vhUhUURmr7P04q6Rjf4DK9AE7cfiPntfcXgcz4aiUgkr2va5oE0k8A
	 uO33JJ2gjs7/LjZQj9mbpdfK7vVNbHt68ryAPFwVwaO+mn7KA61cEuT7uQ6q2Hk7hLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gt.tech.gov.sg;
	spf=pass smtp.mailfrom=gt.tech.gov.sg;
	dkim=pass header.d=gt.tech.gov.sg header.i=@gt.tech.gov.sg header.a=rsa-sha256 header.s=google header.b=IDRZq2eb;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0F0606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=gt.tech.gov.sg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gt.tech.gov.sg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=gt.tech.gov.sg header.i=@gt.tech.gov.sg header.a=rsa-sha256 header.s=google header.b=IDRZq2eb
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so9237704eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gt.tech.gov.sg; s=google; t=1798423238; x=1799028038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
        b=IDRZq2ebCXASAHZh1tnt+Q86AWhbDnTGlGjovdZUX+7ApX9PrUOfEokWEeU3S1tW8S
         zFPYvI3cduXlroiqit+P02ripw+vFryzHw9+/Uk3UM0M8m0zDOOC2+5Ko6kGAg6mVN0v
         +zHo3OO/oyOIYDC9NiXmuLrnW5PpbfjNAQhXc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798423238; x=1799028038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nygDGLk4tM6BxZJx1H8b6rgfd8MClieeMCvoIpxUz2Q=;
        b=Egn2w+l11q8vKRMaAnE2s1QFbiBcb6Jz895SCG0byY95nWgaZZl7ivABc4weF2lGKu
         b2rTndn4JC/KsB1LA9hja++lmOYANjJcHtzBfljLLgqx4u5hNynDwRJbCHUfXvmiR+/L
         V3eaqtD7qd1+16ZhDrlTWEe3je4kLDomXqO4WPRom+h9+GWwolsz6/0p8I47OyW3Krw5
         u1gx9VtPawTrOcDSoV9uJ7syPN/+f48lrUddviPmOSycRjhjW+KmG50dSpnOBhesA0Ay
         OW6zFsAFcHQufF0iC1X6TMzmEDQZ+CIXsz+Cu0QcBkn0PtK03dpV5cW/yDek5giTVXFa
         vcoQ==
X-Forwarded-Encrypted: i=1; AL+hErH16A/X6AIHmItPsDdDi3IDYODTcKhRbSIS4h1S+ghvUJ6muIkbyw4ugx/SNOE6C0fFs5o/YD2QU/nA8EE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV5eMgZsXFqKaSZ0nOCLYJetp1G2UaHCcscOk9cYphnx/U83mp
	kzpsXgEIIJe45AT9uZFc1eljtWyq1Op/DYrwUPlOCyFfvV9kkfz7CKCrkdGVo29Kb44=
X-Gm-Gg: AZFdTZd0G6jPV1NeisRDFQMlw0/rQJoBUet0rYExOEeQ4g5vMAz8CTj/CPtvW+aNJ5Q
	l/XKidPzG9MZXj/zVgKNn/HRdWM+IjcnQhLK5BLX/KPBtZ4/KcgstHdnNCXO8x9m6bB4eTJX/dw
	svWmqTcNhRwBPxyfMDaflUe1YiR6HWN69mkEXi17Cz9SqsflOF6Z6Ew11BI+sHq3s73vk0SyA3o
	Zq6iFj09jf/kEMxXBPEa1XqBWFX/fUzvKFXDM6SCsdzlSwt5nF1hlMQROmZ407fqbYF9YkOeJ9N
	eRJPVZPmLT55LNFdb5K2MurC05Y5ibFRbf8b9I9RHF2NMzRED9WgfgtdFNL2OmtnXPbt/MXGewv
	YiYiffbfLksHXT7r4Un2VpPwNSvsKviW1SlVfhff5/w2+rYHpgbThEmN0JFr5czKFEaYZBsX0ZS
	JHpRSsY/lmfFu+lxnSlea+g9J49Us1aqfdJlh0M14rFU8oV3XtW3T+dg8G7hzHPVJV7mBgD0v3h
	xUpODVcVJ8YYa/UMgZrCNO035MTIT/t5/Y7Uqfr7hhmdWg7u8mGbp0xfWr4hiKpK8MkWvZbUpkn
	igbTn9e5KkDZ7p+TdykjuHgWVaMPKrV6CInRbF0pBKqUDFuqwHDefU0kBzTA73YwJM6890aYG18
	R6Okm
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr25743654eec.12.1798423237536;
        Sun, 27 Dec 2026 18:00:37 -0800 (PST)
Received: from LAPTOP-UUUVNN1I.localdomain ([117.20.149.102])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm62856213eec.15.2026.12.27.18.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:00:37 -0800 (PST)
From: Wei Jie Law <law.wei.jie@gt.tech.gov.sg>
To: Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Wei Jie Law <98lawweijie@gmail.com>,
	Jarod Wilson <jarod@redhat.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: rc: imon: fix use-after-free of touch input device in intf1 error path
Date: Mon, 28 Dec 2026 10:00:19 +0800
Message-ID: <20261228020019.17916-1-law.wei.jie@gt.tech.gov.sg>
X-Mailer: git-send-email 2.43.0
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

For an IMON_DISPLAY_TYPE_VGA device, imon_init_intf1() stores the
registered touchscreen input device in ictx->touch. If the interface 1
rx URB submit then fails, the error path frees it with
input_unregister_device(ictx->touch) but leaves ictx->touch set.

Interface 0 is already probed with its rx URB live, and its completion
handler keeps dispatching on the freed ictx->touch: imon_incoming_packet()
calls imon_touch_event(), which dereferences ictx->touch and arms
ictx->ttimer, whose callback imon_touch_display_timeout() dereferences it
too. This is a use-after-free driven entirely by the USB device with no
host privileges, and is usable for local privilege escalation.

The interface 0 rx path takes only ictx->kc_lock, not ictx->lock, so it
runs concurrently with the error path. Clear ictx->touch before freeing
the device; the existing timer_delete_sync() then drains any armed timer.
Also read ictx->touch once in imon_touch_display_timeout() and return if
it is NULL.

Fixes: 21677cfc562a ("V4L/DVB: ir-core: add imon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Wei Jie Law <law.wei.jie@gt.tech.gov.sg>
---
Reproduced on 6.12.118 under QEMU with a crafted iMON VGA device: the
unpatched kernel hits the UAF, the patched kernel holds. The UAF was also
taken to local privilege escalation on a physical laptop running a
vulnerable kernel. The code is unchanged through 6.12.123 and present in
mainline and stable.

 drivers/media/rc/imon.c | 21 ++++++++++++++++-----
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/media/rc/imon.c b/drivers/media/rc/imon.c
--- a/drivers/media/rc/imon.c
+++ b/drivers/media/rc/imon.c
@@ -1083,14 +1083,19 @@
 static void imon_touch_display_timeout(struct timer_list *t)
 {
 	struct imon_context *ictx = timer_container_of(ictx, t, ttimer);
+	struct input_dev *touch;

 	if (ictx->display_type != IMON_DISPLAY_TYPE_VGA)
 		return;

-	input_report_abs(ictx->touch, ABS_X, ictx->touch_x);
-	input_report_abs(ictx->touch, ABS_Y, ictx->touch_y);
-	input_report_key(ictx->touch, BTN_TOUCH, 0x00);
-	input_sync(ictx->touch);
+	touch = ictx->touch;
+	if (!touch)
+		return;
+
+	input_report_abs(touch, ABS_X, ictx->touch_x);
+	input_report_abs(touch, ABS_Y, ictx->touch_y);
+	input_report_key(touch, BTN_TOUCH, 0x00);
+	input_sync(touch);
 }

 /*
@@ -2358,8 +2363,12 @@
 	return ictx;

 urb_submit_failed:
-	if (ictx->touch)
-		input_unregister_device(ictx->touch);
+	if (ictx->touch) {
+		struct input_dev *touch = ictx->touch;
+
+		ictx->touch = NULL;
+		input_unregister_device(touch);
+	}
 touch_setup_failed:
 find_endpoint_failed:
 	if (ictx->display_type == IMON_DISPLAY_TYPE_VGA)
--
2.43.0
