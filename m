Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957998;
	b=JagXautsVaXTUM3N8GJShBAX1nkb99c2SBT9a/23Ti96sFhxxOaL1LY3381a00W/XndL
	 hXifnoFJ+Iz/uuTUlf7dgsbnxe4Rg2MCfbKZYXZYZmccFvEXRFLSIi2wcn4WWEREC5ipZ
	 UdLkwPvkvkzC6Sx5kBBPZu0L2lkvF3s1UqoTcgM/B2j9D2om/81s8KnhqVFQ5Rhlso7PO
	 tTbeTxMgp0SzXxbWsJN/A8WHfVhFaC8B8hEA3rNAw4Qxkd8kb6/lJtpiJlF0QVVbkgn0Q
	 vPr+A4YUBn7PIw4lhzr7buefw6GyvYI5k6gwr6oVTEWNNWIYAjeYcCgbZIF+xLpVSGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1tOdJakV7wf+cTjeh+7T4AU1IKiY9Rhj/+GFb+8428U=;
	b=ajFK3W63PF4kmagLBWU9dW6LvR3CfbKFuPQTLV3j2XpawSiDRxZUgTYJTyYDgvyvqwK8
	 q++pgChNz5zKDiYMIdCZ7jfd11a/OaiDmXPA4Ofd5tgBtBTl+3kxKqPdpRUD36v+a6uRy
	 4m7LHdmcbXv+rsym6yBQ6HM2exu0EXJRum0Rhp1YVfuKA4n1T4UxBH95+HpzXmAJhXzal
	 K0suv65BxqyE7Y7H5Wn0QbS77pvyxmNb1VjcFlbC68Ao7auN/MFkfZVN99Sb4H+PYHbwc
	 +qW4tZlaHdPAbPEKGc9W7N0YtHor7bXJqAR/2wVDSHOCtbDD/qyslpxeTvmkEWJfM7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYuk5esL;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F90B606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F90B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYuk5esL
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86bbbe954so50907a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957997; x=1797562797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1tOdJakV7wf+cTjeh+7T4AU1IKiY9Rhj/+GFb+8428U=;
        b=TYuk5esL/8uEGFOvWqDGRsqfoPehymd9wRGl9Oa7WkXHBHtgqlfbpTGquTTDuFLukJ
         tGBRop3J6C415044/HrLh4rtK/6SrDNU31ZEL6CaHECwwfqWqGcsJOxyHXJjWfxP7gbS
         jYIjCQfPRPenrBiiXCVL7VwL6xcVwiLe89BZYHq8fvVGXTo6olKVrU8qZ3G3refMiLEd
         4KxNNfDufsEAYy+psF+lpPoN88KYZGvH9icfGub1dQZKOpA+PMSLq0a1Zc8X7i/T3Imz
         1fePaG3wF8B/VDtodeks05RdRBrV/omuM4h4rayidMrmu97o/LsiI9il65C4E7k8WOh5
         gOCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957997; x=1797562797;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1tOdJakV7wf+cTjeh+7T4AU1IKiY9Rhj/+GFb+8428U=;
        b=SKGXLCiLz6PxAlCUuKYkbmrBLQpVELkIJjqOpOU+C7fim9HUAx1k0U1TEidLQZmYMu
         5IuTUBWHAU4229UdjkltlTHjiVWtD1CQwSE/oSjgGqK5WRvuD042TvY28rX3KZaFNL8a
         Vwy9zlsZL/BkYh58trFA+6MpGnPURrLOnM8gyU0RtRi9QE2Tnm/2ZVKg1sj7Ry0pN9F9
         zoU5JkSZphTCbkxkBm09t6m9doeaQPSnpIxmlvZ42L6uRjcezMVurO98PtXIBUJ59lP2
         iNIcuKuWXBv128fKYLUfPhdCWIWb2Kpde0Nd0c2g+DD3jRqwimviodhOtEpoobyV5oW8
         CHFA==
X-Forwarded-Encrypted: i=1; AL+hErG1z3FWh1zyKNXBfSFL0FF4LZLcZuj0MItbUyuK5nO4WsdMfrmgzsDLKUEfRyuzMd0fM7O1T7yQUxwqU6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdVFrpj+33mS0KsnDy23OahkCBEucC97zgmKuVTTWqa1Gt9jer
	hAODnnJYDjCCzgmHFAi+hr6NmlX3UWRvhCeCICSeiY0sRv5809SlubK1
X-Gm-Gg: AZFdTZdLx5Ewb3Gh6Zmx4PRuiWXmD4ZzCCLmQvXHOAMx5U6pIiRg+I2HI5Jtil1/XzV
	tCxhc6P2rdc3MfI1HPZ76kwDXVUaGjm1TX/8PSlvXdoQFMC70QeAt9fLo9XcjYKdfS2rObA99NK
	EWOxOtVnmmoz+dqpFcr9xdGm6dNu3r+Kfd8TlYsjhP97DfpB+pjBr8ltC5PH1Bt42pUB92ubH9M
	keNpQoc2jEJRb9CoDnUOrLkyEcFmr9pz8F7iIlKTNcHt/ke2fY6rv9JbqTU37SdkMoWo2SW4A3X
	rSR6C8gPjNHI0zo0IonVkysBhyjv4Jv1Xf4JEeB2idl7Qpv7MjLQw7KH1DRb38BIxlPAU1s28rV
	sPTkU9vxpExPJiWiYd3nsD2huCdgOU7mlIX/XwuqXo1RIy/WXnFQr/VF2QOrV+ercKGWNFdpZZP
	WT/d881KVsaUen7g95drj+iK0eWekvQRDUs5hB5c5VDlKKicKeKJIeasu92KAavi+co3esIDIaN
	UlSCA+8XZmuVXwm/8jx7vy24NDzf0Y1fw921nzmUK6acO0YEBWUxr/I1P+zHVGKMus7AvGLm+cC
	I4G6y2QUoYIzd7vrAz+jttGlKfTGeJMoJF4u+DKwAY/VuVDz+PkeQI76QLz5h3aA8ILIqkD68XQ
	5HRQ7F3A=
X-Received: by 2002:a17:906:ca44:b0:c51:4fd:1aef with SMTP id a640c23a62f3a-c55d10edaefmr69271066b.2.1796957996818;
        Thu, 10 Dec 2026 18:59:56 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:56 -0800 (PST)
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
Subject: [PATCH 27/44] HID: pidff: Refactor set_periodic_report
Date: Fri, 11 Dec 2026 03:59:00 +0100
Message-ID: <20261211025917.2662277-28-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index e0cd47897631..a508e26a601a 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -761,18 +761,16 @@ static bool pidff_needs_set_effect(struct ff_effect *effect,
 static void pidff_set_periodic_report(struct pidff_device *pidff,
 				      struct ff_effect *effect)
 {
-	pidff->set_periodic[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff_set_signed(&pidff->set_periodic[PID_MAGNITUDE],
-			 effect->u.periodic.magnitude);
-	pidff_set_signed(&pidff->set_periodic[PID_OFFSET],
-			 effect->u.periodic.offset);
-	pidff_set_scaled(&pidff->set_periodic[PID_PHASE], effect->u.periodic.phase);
-	pidff_set_time(&pidff->set_periodic[PID_PERIOD],
-		       effect->u.periodic.period);
+	struct pidff_usage *sp = pidff->set_periodic;
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_PERIODIC],
-		       HID_REQ_SET_REPORT);
+	pidff_copy_effect_block_index(pidff, sp);
+
+	pidff_set_signed(&sp[PID_MAGNITUDE], effect->u.periodic.magnitude);
+	pidff_set_signed(&sp[PID_OFFSET], effect->u.periodic.offset);
+	pidff_set_scaled(&sp[PID_PHASE], effect->u.periodic.phase);
+	pidff_set_time(&sp[PID_PERIOD], effect->u.periodic.period);
+
+	pidff_hw_set(pidff, PID_SET_PERIODIC, false);
 }
 
 /*
@@ -782,9 +780,9 @@ static bool pidff_needs_set_periodic(struct ff_effect *effect,
 				     struct ff_effect *old)
 {
 	return effect->u.periodic.magnitude != old->u.periodic.magnitude ||
-	       effect->u.periodic.offset != old->u.periodic.offset ||
-	       effect->u.periodic.phase != old->u.periodic.phase ||
-	       effect->u.periodic.period != old->u.periodic.period;
+	       effect->u.periodic.offset    != old->u.periodic.offset    ||
+	       effect->u.periodic.phase     != old->u.periodic.phase     ||
+	       effect->u.periodic.period    != old->u.periodic.period;
 }
 
 /*
-- 
2.56.1

