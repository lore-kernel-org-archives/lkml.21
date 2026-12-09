Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855207;
	b=lbVEWiionDKzWxfrj50G2vah+2MVY6a/tuzeCOIeYtcxpf7g/tHnUT/wwKvFU+bYy2Uk
	 NaTzDQl1ArVSJ4Gd/J7CW221giaJ5dhUGeZYMi+tEgQC6YW7B6Sron50J5fzbW/lNoaiW
	 t31l+PpqdjXVewNZAWnjC0a/zyNAtK4dQUXT/5oi2m/HwAPkXuBiIKd3yPdUT4Y5ktt1c
	 N3KUlELuNFySYRAyopCWG8B/BpWhhprzn7vC+l2DespqBdvmxts1Ayz6LfxV8qK0CG89x
	 PdW6KdRtn7wh3/V+chorJpOOHdETEJ9fZbZyYqSJEbVy/JO+/dANej5H0i89LopaPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5Eq1exqDE3bCnUNV+kGh+H2aIToNGcx9gMnq/eMZLU8=;
	b=amWM8NRd7/x6GsPtbX1dIzk3koDXsoXF3YBMhgP0KtjBFpNfMn6AhmFAO81XzhbIpT6P
	 YltR7T6GiUxiFg5bOI6gGDGR1+JSH/dJNf7hQuooKt0oEK3ISSkARrijJHG93lLomHB9g
	 EBu6zV4vIPVP/Ec6VgdYYMTM6+OSF2yu7zQrV10SLemT99OWrkTtHi0UzjIlxN95RVxUQ
	 fA8L6tTLowzC7vgAEbWj7Nd659wjzL0AmuKZvft4i5eTee5DYgyKser4QFWC5XKdJlegR
	 Uo/IU2SPpUOVffSXXnB2AqE6Pe+qOISm1NFDAqJHw26wAB57E61aYjuoIk7Eg/9A2vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1SiDeOD;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435DC606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1SiDeOD
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso1303224c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855206; x=1797460006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Eq1exqDE3bCnUNV+kGh+H2aIToNGcx9gMnq/eMZLU8=;
        b=P1SiDeODxvy+6Ju3duFjVIkRImxVjF22mMDSYghODATJpdzfk1rH0FVKd1jqzDk5mQ
         A+teWt3b73TD9TGA9weolKTON2JktkSie0ARJpBoEgNgCC5rVkYjl35TvkwPl9BxUhp1
         Te+RX5h3aupKws37Gk76O7FZH3y1eS+eXB9gHvLuQf4E185/9SiUDx/hSjpVHt0890os
         qGPwhaeFY5YbsYeW3ej2dl0/ukP2gan7RvqDkH+abVUoarPgSMbQ/+f5JVyxZ1iGMShQ
         3F+TC687NV3Ht/44aPkxkXlFgIZEQ5E8htKNTOOAmiJjDnQulDuSAbT0R6Whiqls8ftR
         7ftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855206; x=1797460006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Eq1exqDE3bCnUNV+kGh+H2aIToNGcx9gMnq/eMZLU8=;
        b=zO2Sr9EhbzVC7N/5M5vGidV12QLqLU3XNYbIZRhU6qgyggBfnMuZ1bPT4vzM1YcHtR
         8qgd+/1622B1DCRxBxiI/evLCUtriIivovqvwcMqT7ho2C9BJ/3Bv63by2hAb0rEPB8E
         S6WuZ9gjBflrM7CublRiMDGs71b0wsN1sPUX8lCXqgI48Ve62GNRjnbGQZ3AnQZDkJQN
         tw4O5mIMEx5YqjGCz8X9bYq9375mUsm4AxG5uX4mNw7aN6IMpWegmpseoIPer1ctqxHj
         C8ICVWx8yrGUhF/T7JhUAd+hscxPPToSoYqmVVdw/9KyNbwnC029ipBIdBQf0uE9BNbV
         rvTA==
X-Forwarded-Encrypted: i=1; AL+hErENgFzEC4aWoHVo6K1HhTnqLQ1Cxc/SO7rFluqePnTaeboK8ZIEAPLVk7T32b7onDpPmoRJAovmX/ZEdeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zWlZVL8cp7dmtddEJYvaamI5BUAt3nkcj8v6h/iKS1pVIhqlh
	1LPpdnSaYLeE2Jzjg/Mhpf3aRozXFuzGiTTghplqNLGd1nGcQtvOcMiFKMwowB19KYpUbg==
X-Gm-Gg: AZFdTZd6O79Vx7C7SEHab9wSDPeq7lrPPXyk2pny1KvZZdoHMcIpjsYKSarqSEYxlS6
	+pPLzcne27LXB4EmTNF4m7cRMmLbXAhz52YL02vGgjKfr+6SNqKHW9/UShGFeD/y9VoOw3w11BV
	dU4sCliTZ9+Cxe5s+442fiTW/WToTbBOncJBP8O9TFnpgkP47L1YehO/3T7zbobeApY+m3n+aOG
	Sq7biIWqefYjZWMqDNcEXQOu73K5eQXQ4FZtLuvyd1e2a9CGOM6xoK9LEp1Cxv9+mw/YAAKceKV
	jMJoeWx5DKZO3U0ExLza9+pjB3LTwUpQYq24Q5bv86nZUs2z30BIhhyrZt9x/V+EypEja2idXLy
	JifaspUkfcFBQpNAt6RVvop5Q7+ojt+9run06SudIFcKBmGqSgv+3JinE7foNDKvx7S+p1TYbLS
	C+5/gVCzo3GnJrmMtPJBuWIVNGbSxtY2HpTQGKHPSybVKxPxXNXmXsUnNuYe23vMDmZHOnn8pHJ
	C5NuDWgMNhhvJGR5iRWpcvz3cUSm1tDMfm9f8mB4V8Nm9YscJi6rsP3lyyVO7lomojobJBWT8Ml
	QCaMdxxnbgSblrKxjJxkHQDc6AVxnwxjipLvP4BTLElvAtt5F9raUuQvMz6nsjuBH+Dt+4P7b35
	9I9ohmWSb8jcZwCFJ3Gj8aHshrDmWLluAx9hx6hZ/
X-Received: by 2002:a05:701b:4289:10b0:1ab:de8b:5f0f with SMTP id a92af1059eb24-1b5fe8e535cmr3355794c88.40.1796855206092;
        Wed, 09 Dec 2026 14:26:46 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm10950477c88.6.2026.12.09.14.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:26:45 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: John Stultz <jstultz@google.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH] timekeeping: Force upper bound for auxiliary clock offset injection
Date: Wed,  9 Dec 2026 22:26:38 +0000
Message-ID: <20261209222638.86697-1-dennylin0707@gmail.com>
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

__timekeeping_inject_offset() rejects an auxiliary clock offset only when
the resulting time becomes negative. The core timekeeper branch and
aux_clock_set() validate the new time with timespec64_valid_settod(), but
the auxiliary clock branch has no upper bound.

So clock_adjtime(ADJ_SETOFFSET) can move an auxiliary clock close to
KTIME_MAX, which clock_settime() refuses. Once the clock advances past
KTIME_MAX, ktime_get_aux() overflows and clock_gettime() returns a
negative time, while the VDSO, which keeps the seconds separately,
returns a positive one.

Validate the resulting time with timespec64_valid_settod() as
aux_clock_set() does, which also rejects a negative result.

Fixes: 2c8aea59c206 ("timekeeping: Add auxiliary clock support to __timekeeping_inject_offset()")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Cc: stable@vger.kernel.org
---
 kernel/time/timekeeping.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index c5fe88f32076..14110d04d73e 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -1865,8 +1865,9 @@ static int __timekeeping_inject_offset(struct tk_data *tkd, const struct timespe
 		/* Add the relative offset change */
 		offs = ktime_add(tks->offs_aux, timespec64_to_ktime(*ts));
 
-		/* Prevent that the resulting time becomes negative */
-		if (ktime_add(now, offs) < 0) {
+		/* Make sure the proposed value is valid */
+		tmp = ktime_to_timespec64(ktime_add(now, offs));
+		if (!timespec64_valid_settod(&tmp)) {
 			timekeeping_restore_shadow(tkd);
 			return -EINVAL;
 		}

base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.43.0

