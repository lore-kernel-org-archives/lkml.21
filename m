Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262550;
	b=MtKXWUCux1gS0HKLjUIGeVEZ+9jRC9XPNHkHdcftKkN7BxQ0nAU7t5nNkw1wJ+wGljLj
	 /UeoW0BIcAIsmwIhC6ol/DSlg10chVP2BteNoUCjLec+V56anoW4YtT6zxWsUh+P2gLld
	 q2w35aHkWiv2c9W+Ci1CkS2RwtiZeyWPFo1bXtA02IkRwiw7GacuvM9iqwmNOe25FnjEK
	 KBA5Oy9KMEcDpgBVNmCrfI4ubsABbjorWqVBmdpaXHUFKovE4n62DJMx65o/o1plV875v
	 2JrUIoFe8F1emRTq5FEkMn3KvpqwDYAJW2CNrfDyzvOhuMJkRjeTxq1ve6Zn/+pEQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j19DrW2ltUFJAADjP8J6+4qcXNory84m833jukvjMC0=;
	b=PdpZvS44Xh6ZEVkiI11qRbk2H27MlSWCh9RZ3ZpO4UxMJTgJ8EA36HkkHICe7icdUlQZ
	 mdxMJqiQpMb2ZyQbsh7GNHx0UeC4AL/mpLU7Fhvf5F5tUc501MbLzmtiFjgXB9xbGtJ1T
	 VwbsMFmrjOOoQ81UwRV04gaSHB00DKVSoSvZe0vzJ5oX0eZS6XoWVHmtGgtMqImUmkVqp
	 g0hw7SQToN2ThssrQfvQFI5t6sQZ+uI4Bhat5NHvSTsc/DSM9gbcaNa9LBE4SalDGWUhX
	 A+VidVT/mqAQauRqoHyW0dslIV/1jouVohcSnG+XFEV8ujU+vDvc+a/Ilq0NKB06rJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jtime.net;
	spf=pass smtp.mailfrom=jtime.net;
	dkim=pass header.d=jtime.net header.i=@jtime.net header.a=rsa-sha256 header.s=ga header.b=P3pHNOzV;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926D7606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926D7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jtime.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jtime.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=jtime.net header.i=@jtime.net header.a=rsa-sha256 header.s=ga header.b=P3pHNOzV
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2991419c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jtime.net; s=ga; t=1797262548; x=1797867348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j19DrW2ltUFJAADjP8J6+4qcXNory84m833jukvjMC0=;
        b=P3pHNOzVm3I+LNMb5C/Vtt+YOAzlBBDqx3Krb1MCOeoPCPUuDjmF5RdFlMP5tpUwaO
         yzjiGf+NCGQSGqywUsE8w8dqS+p4zauv4rMALrydQjGNPocmwPbT/ADDqwzi5I7hEYQp
         Nf5yHZRvEeO2gsat2L7ztiirASZGWOwExRsws=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262548; x=1797867348;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j19DrW2ltUFJAADjP8J6+4qcXNory84m833jukvjMC0=;
        b=Z2OLucMCb315sJTLotgzBwlzgVujg/GSsRLoFxB21qshRaGOrOwYtthwMKZPhX+jbW
         QGKoUxePUJzTn4RC9XHg8kon6iMgtXwZwFp0L41Ov52MRV4nsX45zsLa/IokRf49s+EW
         XR4Cfex03r1espg8+jNXflx9poGwvWumlOcJvuuGz7BC5UWNbfumaEo8hayroo3Me+o7
         PE2bi5hTRDRDs1uHxz539M0IDI61GokLa+N5MmIinnEor9wtDB+To7+Q6H5yyNRnTPo/
         vwqm19yXp9shdPkrlVI75C0oMX8XE94hs5k6u3c8TyAFA8IcAUTes1Rh65upZvl63t6f
         M9nw==
X-Forwarded-Encrypted: i=1; AL+hErFEsHhAKWtPxeM0bUMZjS/8Qd/ajZNec1AdvXWdP8p7Esyg3q86dlCbcgQuK27lpyvPrVf8Fc5Af0V7gI0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cGQ4v4cFD6WUL+yF8yS4qJ3jWv5VHEfnq+ZCMAJNs8FVo+zqy
	RqgjHMf/KmA5NsBQi/VXGEUgQn8JfotSAsH60r72iSg4t2H6NiB5Z1RB2rtvzpsoaHA3+cbvIgb
	XyN4020Rj
X-Gm-Gg: AZFdTZd1FwC+1p/zhn4o2/u9GAQa6mIw3nCSc/0zMFQnOBBZ+7+o+kirb8KOXQMtDHA
	F6RI8rcroa8wSqfcjWrB0LfkyOE+5f7iwNYPdeb9gNopJzuHDhRJ/DiyGepk3UmVUcrAKNmf2jM
	SC8EdlDwZnhatQdlcFcH65sI3Cpm3+0iaddz/ysaD0mmp5aI/52Qp5gpOJZwRZuwbzfVzUGPGdu
	ByqiE854DfHw/NeGMNiO+zN8Ps5+dXRBg+KR+vfmgfMNa4IInMbZk30t049HpXupuQ+aY15UAJb
	CtybAVQjY0k0yDfNBCXMe14Hz4+8WlsjK1d10N81+btSzwINdbYhNoMYpCHiOu9rjuap5vsjmlJ
	2q6NT57QRvRF5BLh1fZRcayA/OadY1i79fqrG/z1wUwE9apWhPScIo/lsVzF4F0wetINNDsPGUN
	P0V2acy30A5M4cTVJ9wpntf04ABJQhHH1RipLpqFXBBbv4UZvxEgAywE6aqRlf8Ja2FN2O6pTwm
	QNJMz/wTApal29iHfbb7fO3SiMnxifxfYbEykno7GmKprxivRkvucIPvDACUEMUj2T0/USLrfwj
	YrEbHzJH9B4r80772wDOJXUxrpEY2L3eCc1rnlXx7XpHPD1p2fqC+BeyKF0CdozduqhYpqVnRQX
	ShI/Cg4dP12oBhgvNCgbpKqb9eOKo1tthrg4dJdjESeauzekEh/3MbgCRTZNm4w==
X-Received: by 2002:a05:701b:458e:10b0:1b2:6eef:3f32 with SMTP id a92af1059eb24-1b6252ecdecmr4650888c88.37.1797262548219;
        Mon, 14 Dec 2026 07:35:48 -0800 (PST)
Received: from arran.guest.jtime.net (ai098026.d.east.v6connect.net. [138.64.98.26])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm23033338c88.9.2026.12.14.07.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:35:47 -0800 (PST)
From: Kazuki Shimizu <kazubu@jtime.net>
To: Sander Vanheule <sander@svanheule.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kazuki Shimizu <kazubu@jtime.net>
Subject: [PATCH] watchdog: realtek_otto: do not sleep in the restart handler
Date: Tue, 15 Dec 2026 00:35:11 +0900
Message-ID: <20261214153511.874938-1-kazubu@jtime.net>
X-Mailer: git-send-email 2.53.0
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

The restart handler runs after the other CPUs were stopped, with
preemption off. It calls disable_irq(), which may sleep.

Since commit fcc1d0dabdb6 ("genirq: Add interrupt redirection
infrastructure"), synchronize_irq() calls irq_work_sync(). On an
architecture with no interrupt for irq_work, such as MIPS, that
function always calls synchronize_rcu(). The grace period cannot end
when the RCU kthread last ran on a CPU that is now stopped. The task
that restarts the system then sleeps for good, the watchdog is never
set to reset the SoC, and the system stays up with one idle CPU:

  reboot: Restarting system
  rcu: INFO: rcu_sched detected stalls on CPUs/tasks:
  rcu: rcu_sched kthread starved for 6002 jiffies!
  rcu: RCU GP kthread last ran on offline CPU 1.

Use disable_irq_nosync(). No other CPU can run the handler at this
point, so there is nothing to wait for.

Fixes: 7d7267ae639d ("watchdog: Add Realtek Otto watchdog timer")
Signed-off-by: Kazuki Shimizu <kazubu@jtime.net>
---
 drivers/watchdog/realtek_otto_wdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/watchdog/realtek_otto_wdt.c b/drivers/watchdog/realtek_otto_wdt.c
index 462e8d0..0de3ca2 100644
--- a/drivers/watchdog/realtek_otto_wdt.c
+++ b/drivers/watchdog/realtek_otto_wdt.c
@@ -166,7 +166,7 @@ static int otto_wdt_restart(struct watchdog_device *wdev, unsigned long reboot_m
 	u32 reset_mode;
 	u32 v;
 
-	disable_irq(ctrl->irq_phase1);
+	disable_irq_nosync(ctrl->irq_phase1);
 
 	switch (reboot_mode) {
 	case REBOOT_SOFT:
-- 
2.53.0

