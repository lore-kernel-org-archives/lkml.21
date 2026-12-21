Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877807;
	b=VPOWLvmk5mmjPbKXiH1djEvEMD65+3Nbl1KYjBsj3X/iVoFxqtVPmU4TtxBvmlhhilNz
	 YQfZuYFz6Z/IjTgdR/ruqWf8seUkX9JLoDVxGofv3yzBxuhXbNNnBk02GK9RwcqeVwdji
	 PxTT46nVE4guLD7iaWsDKxPJ/bNILxRabp6/RNPWJxMjtRtwfz3FLxTmywKxd0lQEKC/P
	 KtMWk60z5E/jqgJkA2KI7SC7ypC1Uk6eFmi+VrwNahlv3RfErxGVqhgm4T807smv9v7bu
	 +UOhGWM2do/J7Dtcd9B6X9YK3M7Ho97AWzOGpaQLnMOiy1aV/rnQdTdqrRpn+Vbud4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877807;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qAk6gZyy65qI+A4THpJasgeHcnWMfFB1od55rvkb4SQ=;
	b=dBIwk2la/9E0PYe/X7WDfmMwuVUnNOqTsJc4wzjJH/flwc2z+muNvLrDkBaYJvyduPIY
	 5jCI5UI15W/rp8qsqbon+1ehh4rnU0c8ryb0Mic+lewhQ3EOXyUj/b0X8NOrzB6cEgJrG
	 TpmVxK3qqnpunOxAXHlHPCoALCLYj/+d40tzCMuakT86AixTAn4lfErIQIR4kA6Akndno
	 qClUMwIW9Z7EIuUC80rdxHrCLpgYRzLdFQSDp18Cs3ZncQcRxWAnqygulBJYHQZ5FZqBZ
	 q2eI8PVhTrPhKaeAoNqtbII6P7ilvOspMjz8ZcTH/LtG3cqTIxDDiK7iTXXjtHwfrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ivFoaT9A;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCBE9606CB57;
	Mon, 21 Dec 2026 18:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBE9606CB57
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ivFoaT9A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=qAk6gZyy65qI+A4THpJasgeHcnWMfFB1od55rvkb4SQ=;
	b=ivFoaT9AT1yBcHXCQytboZ9XJQA5qSB3d8yjvirr28lcWN5ubPdOBgj+pbFu5Y
	Ghyv5tnlKooGVkstXW7rqiGspyP5eFfZt52EHFOPVrc1AreVoWRMUYkENqy0SQZJ
	d04E1WyyiByaiAwhYzwTQ60YWsYMNXHsOaDtLRXhpbX0M=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCn3xoocClrJqCLAA--.47255S2;
	Tue, 22 Dec 2026 02:30:00 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDnk1klcClrB5MyAQ--.47839S2;
	Tue, 22 Dec 2026 02:29:59 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: "Toke Høiland-Jørgensen" <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: ath9k: avoid timer_delete_sync() under sc_pm_lock
Date: Tue, 22 Dec 2026 02:29:57 +0800
Message-ID: <179787779719.243262.17052792706475944916@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgCn3xoocClrJqCLAA--.47255S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJrW3XF4UXw1fXrW7Zw4DXFb_yoW8KF43pr
	Z8uw13tr18XrW0yrWxZF4kAFyrJ3Z7XFy7uF1kAry8ZrnagF1UtF4ftF90qFWDtan2qFnF
	qw40yrW3CFZYvFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkIb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2
	z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUnXeOtUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUICGspRzUDywABs+

ath9k_ps_restore() acquires sc->sc_pm_lock via spin_lock_irqsave() and
calls ath9k_btcoex_stop_gen_timer(sc), which calls
timer_delete_sync(&btcoex->no_stomp_timer).  However, the timer
callback ath_btcoex_no_stomp_timer() itself calls ath9k_ps_wakeup(sc)
(which acquires sc->sc_pm_lock) and ath9k_ps_restore(sc) at the end of
the callback.

This causes two deadlocks: a spinlock/timer deadlock if another CPU runs
ath9k_ps_restore() while ath_btcoex_no_stomp_timer() is waiting on
sc->sc_pm_lock in ath9k_ps_wakeup(), and a self-deadlock if
ath_btcoex_no_stomp_timer() drops ps_usecount to zero in its own
ath9k_ps_restore() call.

Use timer_delete() instead of timer_delete_sync() in
ath9k_btcoex_stop_gen_timer(), which is only called from
ath9k_ps_restore().  If ath_btcoex_no_stomp_timer() is already running
on another CPU, it acquires sc->sc_pm_lock in ath9k_ps_wakeup(), wakes
the hardware before touching registers, and restores power state when
done; teardown paths continue to use timer_delete_sync() in
ath9k_btcoex_timer_pause().

Fixes: 168c6f89a27b ("ath9k_hw: use a software timer for btcoex no_stomp_timer")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/wireless/ath/ath9k/gpio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/gpio.c b/drivers/net/wireless/ath/ath9k/gpio.c
index 2dbc7efdd637..d6e695cca5ce 100644
--- a/drivers/net/wireless/ath/ath9k/gpio.c
+++ b/drivers/net/wireless/ath/ath9k/gpio.c
@@ -338,7 +338,7 @@ void ath9k_btcoex_stop_gen_timer(struct ath_softc *sc)
 {
 	struct ath_btcoex *btcoex = &sc->btcoex;
 
-	timer_delete_sync(&btcoex->no_stomp_timer);
+	timer_delete(&btcoex->no_stomp_timer);
 }
 
 u16 ath9k_btcoex_aggr_limit(struct ath_softc *sc, u32 max_4ms_framelen)

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

