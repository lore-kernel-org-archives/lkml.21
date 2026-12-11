Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958008;
	b=r6BYRRKAdK9TfxX6QDYujh/ANWsNQcKPWs9ZMfZgALZC8aLR3Z0dSOPM2x054aSrDCu4
	 bG57gQGe4civWkL1ggB1oEOpLvKrvT9skuzCU8ufFIISjn/Ydfoz85XaBmEzwUpcA3u+Q
	 54WGuN2Gq0ONm2WvZE9FCFBk8U+zaZNWOCcg/YSdtqYLHf2BzEJEiPbmtTW5/1teSLKFR
	 ZfUDEVrW7+Io7K6D3GSU0glWamn4HTGMDDPWBedSfFPESKN7yWVGGbMRc5ghcuJdgl8bc
	 3TfJiJxbFL8uo89CtO6z0VIbroAu3B9tkr5p8shpq777f8rrzyyJHeZOkuCeBIjZCPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WXJ4z5cY46fiQqcsEt0gmjFPcNPr6VD0W8HHMe3bt2g=;
	b=0em6FNwFWCdzQAgffDVTanuB3tG7lYJ4eEsDlOHAem8UT7Z+eN/dOS0l63/i/KLG+Tb6
	 U2wggsb1rM/y8MuU07cDH02oiZ5FYJg9UqG8tuhnOZxBRsOcdtFZP3hn7tiK+LxXJGeM9
	 rNON027sGbfaGLeCCwIUFGBsqLbnl2U89QwyqD5YpNifNR0ye6PDv2x/ReUoIUWAOrads
	 H78gxnC5GKLlzKFudAHQPfBRowLS+2fMzeAgwzlw580+QOoyXA1fYYR4tS4TfOWlej/ip
	 RWux3GMb0qu7d8GDPSXcld9DSxnG4Oo0iyGyRasInRJ3joyEVmkA9gw+iTFfuSOYcpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTkDYZFr;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546CC60A6F47
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 546CC60A6F47
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTkDYZFr
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4259766b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958006; x=1797562806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WXJ4z5cY46fiQqcsEt0gmjFPcNPr6VD0W8HHMe3bt2g=;
        b=PTkDYZFraPzO4bx4uQ/zbduPLrrPfvAX6Zn0VSRh9prMqp2Bmx5ceHH1fev2MlfyN2
         IQKFrl5r5OMHnMUve/PaSMAlxUxJ4jkjet92oETn8cLVwjEPj1FvjIdIDMwaCQ/UxcWF
         uHe8n8Fq/KOaITBi+XGpUlXs4ZxyBR3fcBKS4gF+lGJviKPVn9vAaRnZq3TMNEsWT1na
         9DyHt+9srm9GYSJjowIKO3FcbPz6q+1P0VrALTO4Y4I9tTB8R3w9P6iUpLWwfkCwXexv
         iX5MoT5yEG9cwJMyPy1R0iS2aF2QVI3AZevhgCz9Rj5QsyZwDAXcUdOfIcsiMgrHW6CV
         qfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958006; x=1797562806;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXJ4z5cY46fiQqcsEt0gmjFPcNPr6VD0W8HHMe3bt2g=;
        b=K/6Ch7xyWhS8aE++c1IWfAp+pbjW0dAh6cEjKmBaalXZJisUX0p6Vytw1yRiuU+gNm
         b7+L0x52DhXw1D7vm4fGQV/iq2OLEEVKPjhKYcptUwPtrssMBNBzbmik+UECKCMqz0VC
         XGmne4KL0/4fVqf2fCt6g7S2OGvY/A/wFKimfTtuStZnDbfz/48PjxGcfI20MovplQzB
         E+uouYoI6hqtgTJah7msxOhP+U/7w+T18tKfARZeViGDv7Lt00gGXdM2kKxPn4bdtHuM
         jluV2yg1lFMSG9Efo4yF7EgOOYkuOyLsw+vvT7VVq1/FUgB8NEBGPw2i3KjDw9VT2C6G
         0Cxg==
X-Forwarded-Encrypted: i=1; AL+hErHwWb9FZl2vDRMwYCom5+sQVw+lktiKoIbylLA3VcJ1XeqcYcrds+VC5Ryr/Z5Ri4Dqwyeky7c7rT9BSBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAMTdX0CiUeXUzqf3WNwL9ffv/JFupdLnN+HyKoyvsgFcvPdVL
	xAfCRBSwFvDNucPFHoNhl2bAZI9zKEZTfjVTXOWLQSKQN8xLJOzB+ymS
X-Gm-Gg: AZFdTZdYX9e2jEsRxCTNRQ/s4Qzumh17gnOcWfg9bHZn6iCRCFVc0CmbFsEI3DSjW+0
	T4JCzrdfb+ppaIR7MBCCjkva1JndAxkBoUpXARUqOzbUxJb2zQzl2BBLjwAznru3ER+IvPYy7PQ
	2n1L82JTyC4w561sEu2q3sbJFPgSZius0MeA3BWcOoyjzHa3LqS/fHYcsOu1Ea+mSNbIY+v95PN
	pBwD4bQDJk6ZML9jiB3r3nVmd0w6wXH56ZeMxW9Z/1NV23DHhhu4cBOTSsxb+Yd1hd+ya6S22Hv
	lKex5VZlsYGPSnh4MrP3blBxk1gBAzYajYHKYHI8lq5XO8BPtRk9LRfIj5nLW589f30MBiqWTAD
	+EMn+4KA+ycN91f4NIDZKNJn8UsYkDVdgfpZrwEg2w6+sOkZpdh7eAE343axldC6tqYRoZnuebT
	tJz6sJBAG95c6AhrMMLBnr6T+65O2Y0RgvfLS+IzP9nSZVbbznu8KhTlJ4fy2d1ZIa1zZDom+ob
	JM6tE3mcVVUpGZt7LNGUfAwjWbVY3W/P8AzpwpBV62VtVWN62JeJ6xwGJbRKuKKhW9MPCpDROET
	QrWL04RT7J35ovUPYc6/4dX+kK4d7JEvPiWU709Z+zIW0jNFmROvoyxnqQeDH0opIHJExMU6O+R
	32mVb8M4=
X-Received: by 2002:a17:907:2915:b0:c51:3b84:6fb8 with SMTP id a640c23a62f3a-c55d10ad275mr67586166b.4.1796958005593;
        Thu, 10 Dec 2026 19:00:05 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:05 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 35/44] HID: pidff: Support Effect Start Solo operation
Date: Fri, 11 Dec 2026 03:59:08 +0100
Message-ID: <20261211025917.2662277-36-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

From PID protocol specification:
5.9 Effect operations:

Op Effect Start Solo - Start the effect identified by the Effect
Handle (id) and stop all other effects.

Currently, Linux' FF api doesn't support this, but the driver is
more complete with this.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 608c0e770acd..2a47001b9f59 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -154,8 +154,9 @@ static const u8 pidff_effect_pid_to_ff[] = {
 static const u8 pidff_block_load_status[] = { 0x8c, 0x8d, 0x8e };
 
 #define PID_EFFECT_START	0
-#define PID_EFFECT_STOP		1
-static const u8 pidff_effect_operation_status[] = { 0x79, 0x7b };
+#define PID_EFFECT_START_SOLO	1
+#define PID_EFFECT_STOP		2
+static const u8 pidff_effect_operation_status[] = { 0x79, 0x7a, 0x7b };
 
 #define PID_DIRECTION_NORTH	0x0000
 #define PID_DIRECTION_EAST	0x4000
@@ -1024,10 +1025,17 @@ static bool pidff_needs_playback(struct pidff_device *pidff, int effect_id, int
 
 /*
  * Play the effect with @pid_id @n times
+ * TODO: support infinite value for loops
  */
-static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n)
+static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, int n,
+			       bool solo)
 {
-	const u8 op = n ? PID_EFFECT_START : PID_EFFECT_STOP;
+	u8 op = PID_EFFECT_STOP;
+
+	if (n && solo)
+		op = PID_EFFECT_START_SOLO;
+	else if (n)
+		op = PID_EFFECT_START;
 
 	pidff_set(&pidff->effect_operation[PID_EFFECT_BLOCK_INDEX], pid_id);
 	pidff_set(&pidff->effect_operation_status, pidff->operation_id[op]);
@@ -1052,7 +1060,7 @@ static int pidff_playback(struct input_dev *dev, int effect_id, int value)
 		value == 0 ? "stop" : "playback", effect_id);
 
 	effect->loop_count = value;
-	pidff_playback_pid(pidff, effect->pid_id, value);
+	pidff_playback_pid(pidff, effect->pid_id, value, false);
 	return 0;
 }
 
@@ -1082,7 +1090,7 @@ static int pidff_erase_effect(struct input_dev *dev, int effect_id)
 	 * a full fifo to prevent the effect removal.
 	 */
 	hid_hw_wait(pidff->hid);
-	pidff_playback_pid(pidff, pid_id, 0);
+	pidff_playback_pid(pidff, pid_id, 0, false);
 	pidff_erase_pid(pidff, pid_id);
 
 	if (pidff->effect_count > 0)
@@ -1179,11 +1187,11 @@ static void pidff_autocenter(struct pidff_device *pidff, u16 magnitude)
 		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field;
 
 	if (!magnitude) {
-		pidff_playback_pid(pidff, field->logical_minimum, 0);
+		pidff_playback_pid(pidff, field->logical_minimum, 0, false);
 		return;
 	}
 
-	pidff_playback_pid(pidff, field->logical_minimum, 1);
+	pidff_playback_pid(pidff, field->logical_minimum, 1, false);
 
 	pidff->set_effect[PID_EFFECT_BLOCK_INDEX].value[0] =
 		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum;
-- 
2.56.1

