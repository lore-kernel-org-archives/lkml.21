Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957978;
	b=Ux16sQTlV9+P0f9AJFKTBQJ3HsS5JV80H08G/Yr8uAxi4+hPh1XG/0f4Z3Fj3oppGEv9
	 NLEoK8jjCwl0td6JQhYYVame+inlpnHX8Y9MRpRbBU1p8ZDjSSSBYsaQgIeR6KIjQlt1q
	 BoEcIwvRNkkw1QaBsfWkoA7Lebx4rQwj63NimB7SzOHj48knflx95K33jDxF9MqEL7D+M
	 XBt/pKnBPqdp4c+l9ZL56PbCLqNaoLJqLSNF0kiaM3Y0b/TXXnM9UlPN6obbQKZnxDHKD
	 gRWrBjoKzIs+eKy3c1u8pQBUCAQ6cCdOVPPT1ga4jz3hY4aOQxoogbLMPNtHyfPTh8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Sf40dhp+KqAYh43SS/lqypu49YjoB8Xa0kG26rlLA4Y=;
	b=SJPqj6g0zdVqKnV+gWdPJw8PFCIMx3E0cy7vBl9wBZswx7nM7zfnehf4cJQhmb/mkftF
	 rM2MGT8kCY7AAzRT0s32+/EnOhC9Wlo4rp2Uz+Rb92O6NxO9Q5sjf8ELVcQn0/YRTeFGL
	 qY13qTPyjivO9WrW/G9qrggL/M0nfAQR36oFUNhSw9lwivHcNb1lA82JiUl+3zqJjpr3I
	 UiwtnUVVUK+d/bAbPcKhlXKCjQVRcZefKNkvFpjOP1BebN4SHOYJXfP2ZRKULl7AirwGK
	 2nH/CIgPufRs5ezQuJuaMS/4oTCpexrOKPGa6dhsQSZlTEUR57MmakGWwA2ytuBEaKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqQgbpDg;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D31606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D31606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqQgbpDg
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b75c0f5fe8so41166a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957977; x=1797562777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sf40dhp+KqAYh43SS/lqypu49YjoB8Xa0kG26rlLA4Y=;
        b=TqQgbpDgeLtmA8qd2qqTGSnxZlXos0fqMKV0VWmUeW34I5Bg10NExCwHv5btTquDgI
         NpB6GGs1b8QABlwrjsDxoXQz0vTmpYKDFYmCOBseyhFZgsg4wiNI6HL2s/8OXF2YQVgC
         jfO1FFpCIJEnVoxqql4N/NaD6eXZJ1Cl494aFSbfBoudZTaBc1MW4Xovg9qUCdBEiAIw
         J/pIkw/mPtQNvO3VhbN9sWNRomj30sDz5xhqv38nAc4Y06hXbB4xSUeo15jfgtB9zJYr
         MMGN6reE5qzAPOBtrfpta7lk+H3Ea3V15pIc7IGmhw1rRTvzVcdcWd2Ub3w2pDsm6Uuh
         fH7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957977; x=1797562777;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sf40dhp+KqAYh43SS/lqypu49YjoB8Xa0kG26rlLA4Y=;
        b=A8/XoApJ+LxDld+FrO0coloDPlngD9yo6Gklo6lukPCzsflbP12zjJvqfH4iu0fZ4S
         tpDykA/i7WCmRSkZ3GycLzq84ccV3Le7wDGbcMj6T4mkPMQpz/1g4KkRDTEyPJuRKbEh
         G97ENX8Pm/y0EEbNMg23/EchZ7L7psm1P4ljqNBzJ+XnsY9fFYjXggWMwIBB6Fi4pDdB
         D41sP0xT9zPubH0KPivp6tMF6m3KgMo8RqORAv/mxo/2hpsJfxYCNi4Bnh62tWc/AZ1E
         /tcBukSiOullpS2s2dPFFzXpEEzgG148XWGE9LauQGweuKV9qu4E4s4yel5rJm60ajE8
         VoQQ==
X-Forwarded-Encrypted: i=1; AL+hErEnWCO2tdqIO6IPvbVPQ3f6XyhahZg8WuZgbFJoI/+L4L3kDbeN59vcOXHfr0xGvOPUf9mxvbLgOVyiucc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmhnv1IX7zK/3LT4ZLWnZEe3MUN4GfAqZE4uCZa2aF77jddZPP
	bOs+tM+axjkGUJ4V+nE3fYQCBdVXu3PF3Ba9kf6gre1gtQoccYHuYK/nSgh1HA==
X-Gm-Gg: AZFdTZd0fe2b4ARyIzyhyYyR/IdA2i8y5ZRNFszRE8j9IhM0lWJ5cjTaHYFfLPfQV0t
	tNwnTq8OJcx/PLC5TN8rFGJtECz7tYnHtSf703wuu2J7Asf2mS/+9zmm54dsUhTnf3gRbwt/xgg
	sRA/8ra8z3du/srfV7Bsc2JqCPWLMT37bmqiayaFo6pRL5hhvAdAvLrpovZeMFnEB4T1TsLk28c
	TFYyO8HJXBKBeIhpCj6YvrdLSOvo6EZMq7nXpJtDO8Qv2vtrSgO4jaiQpscMSW0i3an4jF6yVJg
	v2LOpXbK0rPUz7bG1o1iOloYjq+C+ln2D80Eez0N6n1Mg79KAzydw/+npO9HmPPdensAZhPmYTQ
	HOCOBLef+ManzpZ2P2/nqi7J93zAJm3mRlRuDgjqKfPfnfd1mN49DkgZqXNreenJogBVFpjSkdt
	EWT1BfFXGZLYe7VwsZHdpaGVuRPdPjZ9bs+5g/6jYXaoUlBNCuceWbTmyf2PB6tLsjUQZdHp985
	9p0yi4JTLECYMGTttFryeG/DMZKBDxK3K6mhfoRkC8YbZG0DXn+8A4kxTsTj2N0oS/VZByg94gH
	4j1PMzMClOYK5ulwPlrL4P3y1n5A/2qu3aQUrR5Rl8mknnRxDmnk6azpG56+8RpwpD33BzmIf3g
	wmB++rgo=
X-Received: by 2002:a17:906:ca44:b0:c51:4fd:1aef with SMTP id a640c23a62f3a-c55d10edaefmr69233266b.2.1796957976902;
        Thu, 10 Dec 2026 18:59:36 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:36 -0800 (PST)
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
Subject: [PATCH 10/44] HID: pidff: Automate effect detection in pidff_find_effects
Date: Fri, 11 Dec 2026 03:58:43 +0100
Message-ID: <20261211025917.2662277-11-tomasz.pakula.oficjalny@gmail.com>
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

Find and set device effects automatically with some helpers instead of
doing every effect manually.

Any additional supported effects will now only have to be defined, no
need for manual bit setting.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 46 +++++++++++-----------------------
 1 file changed, 14 insertions(+), 32 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 108f4f7db885..b25acdeb41ea 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -139,6 +139,10 @@ static const u8 pidff_effect_types[] = {
 	0x26, 0x27, 0x30, 0x31, 0x32, 0x33, 0x34,
 	0x40, 0x41, 0x42, 0x43
 };
+static const u8 pidff_effect_pid_to_ff[] = {
+	FF_CONSTANT, FF_RAMP, FF_SQUARE, FF_SINE, FF_TRIANGLE, FF_SAW_UP,
+	FF_SAW_DOWN, FF_SPRING, FF_DAMPER, FF_INERTIA, FF_FRICTION
+};
 
 #define PID_BLOCK_LOAD_SUCCESS	0
 #define PID_BLOCK_LOAD_FULL	1
@@ -253,6 +257,11 @@ static int pidff_is_effect_conditional(struct ff_effect *effect)
 	       effect->type == FF_FRICTION;
 }
 
+static int pidff_is_pid_periodic(u8 index)
+{
+	return index >= PID_SQUARE && index <= PID_SAW_DOWN;
+}
+
 static int pidff_is_duration_infinite(u16 duration)
 {
 	return duration == FF_INFINITE || duration == PID_INFINITE;
@@ -1366,6 +1375,7 @@ static int pidff_find_effects(struct pidff_device *pidff, struct input_dev *dev)
 	for (int i = 0; i < ARRAY_SIZE(pidff_effect_types); i++) {
 		/* HID uses 1-based indexing */
 		int index = pidff->type_id[i] - 1;
+		u8 ff_effect = pidff_effect_pid_to_ff[i];
 
 		if (index < 0)
 			continue;
@@ -1375,40 +1385,12 @@ static int pidff_find_effects(struct pidff_device *pidff, struct input_dev *dev)
 
 		if (ste->usage[index].hid != cte->usage[index].hid)
 			goto find_effects_err;
-	}
 
-	if (pidff->type_id[PID_CONSTANT])
-		set_bit(FF_CONSTANT, dev->ffbit);
-	if (pidff->type_id[PID_RAMP])
-		set_bit(FF_RAMP, dev->ffbit);
-	if (pidff->type_id[PID_SQUARE]) {
-		set_bit(FF_SQUARE, dev->ffbit);
-		set_bit(FF_PERIODIC, dev->ffbit);
+		hid_info(pidff->hid, "found ff effect: 0x%0x\n", ff_effect);
+		set_bit(ff_effect, dev->ffbit);
+		if (pidff_is_pid_periodic(i))
+			set_bit(FF_PERIODIC, dev->ffbit);
 	}
-	if (pidff->type_id[PID_SINE]) {
-		set_bit(FF_SINE, dev->ffbit);
-		set_bit(FF_PERIODIC, dev->ffbit);
-	}
-	if (pidff->type_id[PID_TRIANGLE]) {
-		set_bit(FF_TRIANGLE, dev->ffbit);
-		set_bit(FF_PERIODIC, dev->ffbit);
-	}
-	if (pidff->type_id[PID_SAW_UP]) {
-		set_bit(FF_SAW_UP, dev->ffbit);
-		set_bit(FF_PERIODIC, dev->ffbit);
-	}
-	if (pidff->type_id[PID_SAW_DOWN]) {
-		set_bit(FF_SAW_DOWN, dev->ffbit);
-		set_bit(FF_PERIODIC, dev->ffbit);
-	}
-	if (pidff->type_id[PID_SPRING])
-		set_bit(FF_SPRING, dev->ffbit);
-	if (pidff->type_id[PID_DAMPER])
-		set_bit(FF_DAMPER, dev->ffbit);
-	if (pidff->type_id[PID_INERTIA])
-		set_bit(FF_INERTIA, dev->ffbit);
-	if (pidff->type_id[PID_FRICTION])
-		set_bit(FF_FRICTION, dev->ffbit);
 
 	return 0;
 
-- 
2.56.1

