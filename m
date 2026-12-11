Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957993;
	b=rxpEJq6EQixzOLuTP0IpnFxPeD1uMRdoxIIO+vhAKjOBdro5qCRwsb1pKdW7m7pcUS4Z
	 zo+a52MBrEwHFHddZRG6wUKsgfBsTq1pX3ZqazpSgakWCmRoBp2nTTs0EzDpBn4XjuIzV
	 h3KS3LuQ9evQDkMqZdEJRM+FOlljMJdtSjmxMXvvSSLGtvxnkgORy4bUf9d5jugv2YS9r
	 fwZiEk4eBrd/B9Uy3pi+xjF8ITvVqhKjL/y9ZDoVihvpLRhgPMvfV8XwiwaEfvVVQuEL6
	 htQWpVMPpCsvX2oGo6fd12vAkTWYgZ24/dqac+xQSUVLwFTZD/xQwfe0UCkyh5DzADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CV/Qg7PZYaVOBC8mOop8HSm23s4Ew+XE5OpqvaLUGnw=;
	b=APQ2z/etAW6w19kZvIyDxuMGQyvXASxV0uaBNtpkcDhfoujRd2a2fL5WHcstN9yuwchN
	 YD7pbQlnLFk6pv9h1qw5RgHYVULLYD9ICzWNF45pg6rZr2wKkweKxfn6XmJoCXycTB+dv
	 OWIReQ8hmH3rHLY+NwTcfH8Mb9uSx9JWuhFDQBCQ932pg74RFz+4lGW2tjYzD1EAlzw4e
	 xjh0gr6JQ6whu3Iqr/6Ipk0oouuioJb9qPT/0k0VPWeLc4VlThIH/akjA0vRPqwxFQ1eY
	 cKywhJnlrnQydHBOIDE/JqoSiGGs+LDmJfPZDNMUXREl4QHxM5mHenJzdJftN3oyp1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NL8tcsHu;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DAD606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DAD606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NL8tcsHu
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8791443e0so51851a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957991; x=1797562791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CV/Qg7PZYaVOBC8mOop8HSm23s4Ew+XE5OpqvaLUGnw=;
        b=NL8tcsHugWPHXG9dni3Ewgl5oAtsK3vSjIGVW5pYL/zJf1lRbT4UL5m9oU//8YJWD/
         czM3glwFaKP7Y76qMVjA7bmbEiDBgRqiVpuRCAGQsjO+5m9eLZeBo1LUfonW5XHpjo/F
         2nm1Evs+VFAadY3Dnlq6PkXILCUjVYkTkPOaTDcuyjT4ty8ojJJRPN/PM9MgwzjX45WZ
         mtOcN6zVDLreXT2jI7VulBY5NYElMLPD0AFTyMnBOt/Xqzs/SUlCnhBgdvNQwdzQ/AGX
         4ulAUbhf1eETN/T5d6jsJL1CcyXICBL5eaZBmXFyVT6KP85IFKiUhzWLMRs1LUBy5EUP
         2vUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957991; x=1797562791;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CV/Qg7PZYaVOBC8mOop8HSm23s4Ew+XE5OpqvaLUGnw=;
        b=KHq0Sjm0uVpPt9vvSoQj30pOFHSCbxwr9Ng7HcFdYLtgY5LrbWVeKrRTOwAxjEsPI8
         rMDCkhJRHifbtXwe/UxOcYoOz+rcgVBUfLckbH+o7lDq6LfYieTbJbXFM87jDm44BU9J
         QhMH3AISZqIb4hdv/6IV5nLmAqhMu0dsB43gWwzB2La/yOzeC2qZqAst4Fy8KcIqHzVC
         LGOAlV2YiwgU932E+BqzRuY1UqQi5tqb8ES867HRv2010xzdypBFB8PfArOHCLVPLKQX
         /nT4LzZzrdS0y9zbq5/mbktll+ZbjR5LlxTyBdcGPGhSmy/f/CuHfilTfjSR8YYUeq4s
         d4Tw==
X-Forwarded-Encrypted: i=1; AL+hErGSencQ5jr7kXONQ0EvRJTwuMePsRMWuLKZfZ7rsSCxFuys+MdpCheVpG5mLycaVi+UEpmBB8AFD2glR+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XeySCn2u8FPpeAxQSHQSJr5Gridb6Hj5pQJpXnFWPLVNc4N11
	0bLk53ZSEtWp1QXgfdgljWKj/JmlIdbFpxNLnAIuNOkI2RHXXGHTTRvl
X-Gm-Gg: AZFdTZcK2HXORdUX+51VWTT7R0QXWkCLKpfooWbZAh+5GEbohR/Olp4H4ZC8FpC3QM5
	TrcPhKFqdK15X41Ak20I+3XnY3SvHKC+90ki7xkp3d7B7NApnreOQD5OvLMmybBs4CjLCzI44SR
	B1Px6FEM6xEhrP0HELAQ/raIs6Yx2q7adacn0YqsyI8jvWXHxFQnSLAZ8qvEnd8ELH17ILJtC1J
	l4NF4psE+8ADL9Ie8Aql3U1N0J9wGwfkV9W1nT3ncb9uEJKPJpBpV6BI5kbNpGfqiO+XvZjKXY9
	qEH+0dnZgYT3Yq3IapaUnlUs+fZGD52eJyPkG8llceSSZqhQZhVwUQ+EnKHUXj3oYJserU5WPNB
	r8HPqVJSiPyep0+9JuI1So25vDZG8Lyzk7far0uTfosLln7UN/E0GJSZ7Vp1M9jPRAE6MYQ3KO4
	rW23VyyM/S1Ol0eJYoIerc2MxVmp4QCLkX/eNK0kc2q29apNFnAteJ2nv8khO+aiynr2BwnMbbv
	6LZyhsM9oKgLDueCxA7jAuBumItrdu2dKDuzS8eXvUVKh9X71a/goXKAIw9i4/C7YDET5Jp7Vy5
	EMSpHFwgOMI+1mFEgll3/nU70h9o1gVpYahFnRqBvUrJLUV5daNtorjUNnTEE1PyCFKhCzOGiPR
	u/GjZKCE=
X-Received: by 2002:a17:907:3c8:b0:c51:8bf:9f22 with SMTP id a640c23a62f3a-c55d107216cmr63774966b.2.1796957991252;
        Thu, 10 Dec 2026 18:59:51 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:50 -0800 (PST)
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
Subject: [PATCH 22/44] HID: pidff: Define attack/fade max and retires
Date: Fri, 11 Dec 2026 03:58:55 +0100
Message-ID: <20261211025917.2662277-23-tomasz.pakula.oficjalny@gmail.com>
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

Name some magic values used in the driver.
Will be used in further refactors.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 2bbd8267d96c..b469c1d69168 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -17,12 +17,16 @@
 #include <linux/stringify.h>
 #include <linux/usb.h>
 
-#define	PID_EFFECTS_MAX		64
-#define	PID_INFINITE		U16_MAX
+#define PID_EFFECTS_MAX		64
+#define PID_INFINITE		U16_MAX
+#define PID_ATTACK_MAX		S16_MAX
+#define PID_FADE_MAX		PID_ATTACK_MAX
 
 /* Linux Force Feedback API uses miliseconds as time unit */
 #define FF_TIME_EXPONENT	-3
 #define FF_INFINITE		0
+#define FF_ATTACK_MAX		S16_MAX
+#define FF_FADE_MAX		FF_ATTACK_MAX
 
 /* Report usage table used to put reports into an array */
 #define PID_SET_EFFECT		0
@@ -159,6 +163,8 @@ static const u8 pidff_effect_operation_status[] = { 0x79, 0x7b };
 #define PID_DIRECTION_WEST	0xc000
 
 #define PIDFF_FIXED_WHEEL_DIRECTION	PID_DIRECTION_EAST
+#define PIDFF_FETCH_POOL_RETRIES	20
+#define PIDFF_BLOCK_LOAD_RETRIES	60
 
 /* AXES_ENABLE and DIRECTION axes */
 enum pid_axes {
-- 
2.56.1

