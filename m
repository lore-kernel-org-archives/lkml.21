Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591128;
	b=qfmKhkxdzihk23oil4FVSBopxqLmw5+C6r1Bh2erBKwvbM/vkhQO/wh88ci71yB4U6vT
	 L2OoJL7BH9D145Y+0C7dY/s78ZQE1u/3dLTeZniwGz5mxO56rYEqB311Y+pCKJropN/68
	 rBf1/mRsFFDuXK9zXL/fuQS58uVAwZ088Y2D8E+SN6KFapTFQa2tSm+EhBEPaHNm00U00
	 PmUDJ75ZORpei/hDQ8O2hUGK9Ym5jR7diCXegdxiVGm4LYiLA1G9VTEoIhSN9WwLjpKfc
	 DSp7IDYAwkOU7CferVrqmpkZS6Vkx0yM3bCVK/KhjID1ma/+fqoMX4vV81phWZi65sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4k2ZPTbyesRwAlM/EFD40R0IqpxAnei9sn3Dq1Upqok=;
	b=1q5lJruZY88iP/ZQWiGdp7CYsWU9OzNXuxeXdQBApsU9qOHd9blt5Jr8PJzAePp46LL1
	 xw+iW8TsnL8Mvno2S2gSjWd8H+lfM75l1YLlOvWpG59VOPXtT/w20ZAXGPA0cQCOT345K
	 +/yHmyw7PzZKCafbgDH0r5w2uDSQ2ol0KnVehYFMw0l7rqjvxFUbjqraPvmo2cDlfSjm7
	 MGUktFsu9ONWhTvjspQM2z2Ri2skQ5zvsD9yOhSIC30QjboryC1Uyr/idmFGCbio3vMkn
	 eJPDctvH9lIWwJNwb6Yhtoy7yW1NvdzS44RoZZikpOlVouFvgKjoH/xdKVSX063Z70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthies.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Qtp/gM56";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19599606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19599606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthies.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qtp/gM56
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3588290eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798591127; x=1799195927; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k2ZPTbyesRwAlM/EFD40R0IqpxAnei9sn3Dq1Upqok=;
        b=Qtp/gM56fi54ypLdY9kcFmiTV38HlWDhWVi3mzWgDGruyu4ld0UdqzC4JHzmpy2SmK
         WW04+QzfS1dvn4XL9Hu/7JlvDajycftMLTCuYH6iUj973Qz4/IwLHAxBXxu1xrpit6UJ
         oAIABF7OIkVCe4y/9PAKRNTexRYxobKrolU9pMMhwOPHEoOXiaIyiFRGQjvbbjaI1IJW
         vcv7RuWt+BpL7xyVv/zm93Eap4R6rS2yKSd9hvKB4lLAdGRWUbZjaY70W6jZUso3D8yx
         sEZ1LJwjRbeOk4X7tgFvIL2nBe4Il9hnWvsHQl07O96PXDqGPgo8kc8KbWl5U9lTDBgH
         tLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591127; x=1799195927;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4k2ZPTbyesRwAlM/EFD40R0IqpxAnei9sn3Dq1Upqok=;
        b=ustRdLDtoPRhjQEWakXlgnSB1qfs/+T84k4pc/C5H3I/5paaAiY3il7COQvlimgj6u
         f+p1NUijtZEoYEr9lwTnryv/MbKRxw4jyq9zhtqE9fn2VQzesYQA9MlWAOWoD3JK3T+f
         Sq/KzOoJg78xU1RRzKGa9fIXZi6U8HeMwGgeHmFR1s0/w9Lp+7tgRuxqXIY/YVzCBD7m
         KXefBAX+Hfh4C1NgvIkHYXyy7S9ZzlhsqDFSXiy1elF8yCf2I2+xSfS9qD4oafd87ZRz
         k9UlxC3INmpfTRFPOxDASoZ4F+LX7/+BOxkiV/NInQGceSSp0g3EVvHVA3xBi27AcEl9
         UXGA==
X-Forwarded-Encrypted: i=1; AL+hErG9adm2dRpTL1rOh3tMBeY+gboHJPA69zZq3y8woSIKkpmgEUtaflJnITjF3Cd6b0PtYtBq7LpqBcGKs9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOzZAg7p3ALdKZZaHsPrDvRwxCZ0KilsCEWpOH/xBPhie89MJJ
	Qzz0uFHEIXTHQRTKDHa6vIqpMWISw2e2/XuxJ2MtkZf24R6nGrLstm0q+Cuth2LYedbX/FUVokK
	vvFd1ZQ==
X-Received: from dyjh33.prod.google.com ([2002:a05:7300:5621:b0:389:abb2:79e9])
 (user=jthies job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1913:b0:378:314:4042
 with SMTP id 5a478bee46e88-38b27893b4fmr38747122eec.14.1798591126471; Tue, 29
 Dec 2026 16:38:46 -0800 (PST)
Date: Wed, 30 Dec 2026 00:38:37 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230003837.2978776-1-jthies@google.com>
Subject: [PATCH v3] usb: typec: ucsi: Check connectors after enabling notifications
From: Jameson Thies <jthies@google.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Benson Leung <bleung@chromium.org>, Andrei Kuchynski <akuchynski@chromium.org>, 
	Hsin-Te Yuan <yuanhsinte@chromium.org>, Pengyu Luo <mitltlatltl@gmail.com>, 
	Zhendong Liu <yzddmr6@gmail.com>, Vladyslav Tymoshchuk <tvlad744@gmail.com>, 
	Jameson Thies <jthies@google.com>
Content-Type: text/plain; charset="UTF-8"

During ucsi_init(), the UCSI driver registers each connector and queries
its initial status before sending SET_NOTIFICATION_ENABLE to enable
connector change notifications. If a port's connection state changes
after its connector is registered but before notifications are enabled,
the event is lost and the port is left in a stale state.

Check the connection status of each connector again once notifications
are enabled, so a partner that was connected or removed in that window
is picked up.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Signed-off-by: Jameson Thies <jthies@google.com>
---
This takes the same approach as commit 5106dbab44fb ("usb: typec: ucsi:
Get connector status after enable notifications"), which was reverted
in commit 0dc580d4a651 so that other changes to this file could be
reverted. That commit moved the initial status read out of
ucsi_register_port(). This patch leaves port registration as it is and
only checks the connection again, so it is smaller but only picks up a
missed connect or disconnect.

Changes in v3:
 - Keep the order of ucsi_init() and check each connector again after
   notifications are enabled, instead of enabling notifications before
   the connectors are registered. This does not rely on the PPM keeping
   the change pending in CCI and drops the smp barriers.
 - Update the subject to match.
 - Rebase on usb-next.

Changes in v2:
 - Add Fixes: tag.
 - Gate early connector change events on ucsi->connector using
   smp_store_release()/smp_load_acquire() instead of ucsi->ntfy.
 - Set ucsi->ntfy right after enabling notifications.

 drivers/usb/typec/ucsi/ucsi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..9ae5366d298c 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2187,6 +2187,16 @@ static int ucsi_init(struct ucsi *ucsi)
 
 	ucsi->ntfy = ntfy;
 
+	/*
+	 * A connector may have changed after it was registered but before
+	 * notifications were enabled. Check each connector again.
+	 */
+	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+		mutex_lock(&connector[i].lock);
+		ucsi_check_connection(&connector[i]);
+		mutex_unlock(&connector[i].lock);
+	}
+
 	mutex_lock(&ucsi->ppm_lock);
 	ret = ucsi->ops->read_cci(ucsi, &cci);
 	mutex_unlock(&ucsi->ppm_lock);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0.rc2.307.g244b56dba8-goog

