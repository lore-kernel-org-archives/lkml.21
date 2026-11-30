Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017370;
	b=dKKx2IDO+OxLuQ2tRovpl3fhvmiZP5O/XpNVVguIrNnhgu+JhvrMAXX6Gak2yYbudAjr
	 /xrcVzEsQhEJSwlC7zOfyoDU0wV0/4SeHGrC4JYk9+Gtxcd9ZIEpAmdWUdQLiscXDuQir
	 BXVqOL9eBK2BEHuDixMj4rw7krWwk69e3f0i5/ajsBL36Oe/nnW1Woa/gDcZYEBTcIelx
	 60VeHJMlJcJce81Kat7GcL++QB1vePD3vm4qmJmPLldnst5cSPyuJvOW+WAfptSmxsXt2
	 mh3PSHOzgW99eNY6ovC9v7PQoaimCFQ6itWWaHf1TI6fLezTumPQOkMePWbfMrI+Tjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VDSGzzgwW7YchRW+C2iFlFN6HVSOYh6HzdRaCNUh5V4=;
	b=qMtX4/Y1Dev/BZ6tjJLzc3JEikYvkhokDT78XhkpSlrKctrn2kN0drN2N36GQ37UqF9x
	 vE6Uo0Pha2/xoSCYgAusa8J/u3y6wsPBP3F523ZFXk4Mne1fjdQhB0kbKQ1f6hpyXni8E
	 Oj4fNsZqdW2Qbga1/8+OLPE9aVYENpkM35LOjhYKtVVFPm4lhBVOxz7nDp7e5mGNQSD1k
	 e1KgzHdZ16pkilsRqoCICgr8Aeg7dykeoIS5jinbJgj0KVgxEChfCCpVjiwG3IsYbSFL9
	 +tJ0gt+bt7e1YA3qDBAQJrTkJo34gV/sVVlL/fSG9t1xpHpCjfLRJfEghwOCCvGvO7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhTzZbWM;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8182A606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8182A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhTzZbWM
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b413997581so6980757a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017370; x=1796622170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDSGzzgwW7YchRW+C2iFlFN6HVSOYh6HzdRaCNUh5V4=;
        b=GhTzZbWMd8JJ+sYJAOKEmHq143WCWs2atRK7YG45z4/RiBuAOkTx97toVzYplFO+fm
         FimwoXnMrolSsMyyMQTaob2u0fnik2Rib940UcMjGgtUDe4RtX9Z01MoUBoLvUNdBRFG
         vw8V+GfJLOoAk8U5tF71+SL6wQKUDGYqUDWBr/ZzKL4ttXjon9EtUS3o5+uwchFJ4xXZ
         J3Wuhh2Qp6IQ+lcwVhqi6AKlRnXEmLQGyCOAqgqQ0Dq9jgxW1V6oEYXvjyR+xD2EaU3M
         6vFB2L8wZcg+/S1QRenCjroq5WNVnQL6fg8iBS1lHhut3zds7pa/+bAG/YgXAX2bKKHz
         jFLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017370; x=1796622170;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDSGzzgwW7YchRW+C2iFlFN6HVSOYh6HzdRaCNUh5V4=;
        b=GKdlDIXIs4wMzJsVyTodGQxMfXVwmBRy8/26OIg8tEE3DEsvcJDTHhH1fqFSh+fusv
         iXPPFqv9qImctjMvep82gUXpNwXWW7S00v89ytaXxjXShPWBUT1k1GHobbV5tDgUmz2D
         SCxCHzGinIEQJyPPPOoZdRjPqHcp/vOECAUhAyYl5/Axrd41l0iw05Cjd95hS0WsHrUE
         rDhQDGnmpVZFHtAgdpYWnH8KHkMwf1vX7FPgzIy/RkVfxisLV8KhXewVWUnpkf0CwkIy
         O0OlpialBnELTCm8pM6FyBWuMU3vxlNoMCyIBTdrWGhKBYn3AHwQGNk971fZFOT2FeTs
         qM9w==
X-Forwarded-Encrypted: i=1; AL+hErGyHNDRjADNynIboBwg5Bp3LKgg1+M4+Dyd1wjEE6xwyy+5sbR/U11eS0UQL9gn52qhFKmmXUKG9OIwWjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z97KRtz0JMrO17hhhjKM1ILUJwL+tcCMUqG76gyiwZlFdBrgrVy
	dk8aQAjFbnYTg68p4dLr0BsQpXphRMUrVWDrULyhPU+zIAs5q5TYgSSU
X-Gm-Gg: AZFdTZf+YvEhZAt/vCL+hvUW0U3mW+V9W+ExcPlgQV2VZefYLtq1IuodxNdOoWrI3Ny
	d5dXZARjfwd0xFQRyUAafUmn9jwEE4bgL9LF0QboQN953JuBS2vxfcOsHyagPOZu69QNEmhFSkB
	cDy0892M0AMvgfk9vxzrp/InbLKixek/DMiXCS/zPmCLTsAoG1CdAQDc3UGwAgwO59s265gbDFn
	no6OwZ/3+snZva73K7dyHNHqF/vrws/mFLXsJu4YCCTLvgtmXkKZWdKEO9uOhr/r3ubyIiO7WxT
	MiIMAl/qK9uImlyIxRPkQ+PSmkWwMrV24KRXXLeO2F3xISPilLuhWuoVn0hJqmO1qMPok0lNCkW
	anSJFYnQWV0Z+4DsxmYJOWTpd1iptzhc4CmqbHXP/hsyK3l2lTBofFHTvOJziq//VR+Wm74pugD
	dPHt3FXuCatuenGIx/UwkSiLRBHZUk9kAD2lDo9HPyrI6UqVm5e/uhtFSEbVYvq62mBGIm0xjPZ
	wuYRnFss5fpVPK1ZV2SoyKKGSL2ioy6okECpzvRIO97hLSajhIpEB1nL7Lr3tNqelVJ/Ceaq7B4
	lT47RZOqGp6gHeFrgMMP9HKDC1MU2byys5pFn9hIVGf8ZAJDHOAR2JMFSl2JqaJ6KmDA2oXVWD4
	SL9PWrsaslyF9jaFO
X-Received: by 2002:a17:90b:5303:b0:3b4:41a8:7850 with SMTP id 98e67ed59e1d1-3b441a87c7bmr28016989a91.6.1796017369732;
        Sun, 29 Nov 2026 21:42:49 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:49 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/8] Input: adi - bounds checking fixes and driver cleanups
Date: Sun, 29 Nov 2026 21:42:37 -0800
Message-ID: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

This series fixes packet bounds checking and ID packet validation in the
Logitech ADI joystick driver, followed by a few follow-up cleanups.

The first three patches fix the off-by-one packet buffer write in
adi_read_packet(), bound the two-stream merge in adi_move_bits(), and
consolidate the parallel model tables into a descriptor array so
adi_id_decode() can reject underflowing or out-of-range axis, pad, and
button counts. The remaining patches switch to explicit fixed-width types
and const tables, simplify device name formatting by dropping the
temporary buffer and dynamic format string, convert remaining warnings to
dev_warn(), adopt BIT() and GENMASK() for bitmasks and bit checks, and
clean up coding style across the driver.

Thanks.

Dmitry Torokhov (8):
  Input: adi - fix out-of-bounds write in adi_read_packet()
  Input: adi - bound two-stream packet merge in adi_move_bits()
  Input: adi - validate ID packet axis and button counts
  Input: adi - use explicit fixed-width types and const tables
  Input: adi - simplify device name formatting
  Input: adi - use dev_warn() in adi_id_decode()
  Input: adi - use BIT() and GENMASK() for bitmasks and bit checks
  Input: adi - clean up formatting

 drivers/input/joystick/adi.c | 301 +++++++++++++++++++++++++----------
 1 file changed, 214 insertions(+), 87 deletions(-)

-- 
2.56.1.839.g22a8290db9-goog

