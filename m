Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725461;
	b=Zxna5RMNyBrwSP0YEK1QZw8uUlVB0pNeyBp4YC3O1mhecvW72MNHLuC9qBXoEylAgOuz
	 LvXRlFbVeTzFLgxuIwRMeXD6aTRxfUuSas+BMFUBEpi5qfrswgnuFCId1EjvVSKSM8dSz
	 beUC22FBQcIs/OplYtvn18hxOWp/mi7qNS8aXiFGRMihnSCz6Q8Xka+1Wfs5CQmyObCrB
	 P5zCjxuqhesJmEBSq4M1K+UWkNZVDDqPqvmZ1its5rUSULDgl5xBJQ1briXdrSe1poU0a
	 HsxeR0gS9m56O3oOoolkuE/ky6f0xJ2vp7LEtUzPLUVRKcmwWD4jxyCLUDJt6SGf6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TMWD39F2DYl7Wp5rJetPXLjDSYaCm7deFn8nGJHDSJU=;
	b=LKpvcsurVrzWS56MeQWRmUe4d33xGRumJXcj+gTiWCVav4COdC7wY/5UJAdmiao4yO4+
	 +y7PAPRGELSsu4O1NN+nba7FpIC7NQYjzC3j2aRo7fAACpZ03YKZ7pnakKUTgqOkwgy+j
	 aVhAhp2v1CnJrLgMKZpxKsXYTBsJ+mBuJNAhFLjrGx7X3Sl7r05iagGKJwpikpd0FpDgn
	 MxOmOAzbbt6iU8mmnJDLPVmT9H42kdorpxBeDArBC0fgH93HaQH9qsu8uk2mGUyeVaJST
	 PRTguQJSxodJ4u8boLsC8ujjOwZqEBZvey1HWKXDg/tBcq5gucMzGzTKGQtK9VRNW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k7j1jJ/W";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87943606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87943606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7j1jJ/W
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so2069658f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725460; x=1797330260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TMWD39F2DYl7Wp5rJetPXLjDSYaCm7deFn8nGJHDSJU=;
        b=k7j1jJ/Wr/c85hE6/wCNlRh8XKLr7gyIEdmkOlwhX9VYmJK939d32CZFKlp5H9TftI
         leDeghz/iYr131+G5SOh5mEsKLpseHuCM5Rhjg0CP1tWqjnwM25uv1zEjuqCOBF40lap
         Ypn9roQV02IprYYoLCphpXUtBH6gXK/lxyegmG7McnUV543Xtharn7f8O9ZLRjsdNztA
         WaIMXSwTpbU/IXpJnRPYGrGgyIncH6KDf6W8SB7W/E41LAuZBwEFFY2f8UJrFYIKBi/R
         F5yFJQRnD5SsxnRBqOiilw7ASrzp2sQlhthCSeV57CljH2bCQwFsx8tX0sNeoCrBYgk4
         afBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725460; x=1797330260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMWD39F2DYl7Wp5rJetPXLjDSYaCm7deFn8nGJHDSJU=;
        b=TjnNX7pn2pc1FbpZLCMr1KwCQwDZPlr+6KlLze279o4RdUwxp7XwZlpRG0RKpWSRQb
         u88KUTXPlmPCUGt7zTtprknXN9pGvd5IQDzEb+7OhS0aNJowu1LHsX5/aOMQD/VHobQE
         Co/MJGJSO+/3MFx4iQU67O9s0YEU+GdTomM2zmA2cuyesUI7L3OW+WuboWWtj+Y/UPqs
         x2WDf5iXkYsJndVS89JEosrhWm3bDlpuLnMaMhIOSpcekUCiPqSJXn1G+qNe2ZEHGwrf
         dmphTjTXe35GjQx0qOKUZFhXobvdqw+mNrTLz5mknhSVmUzvbPl1OM5nX8uKpQtmAwGC
         YXGg==
X-Forwarded-Encrypted: i=1; AL+hErF+7WznJ6Vl7QZfZ1ZBnx0H/D0IAahUrmFh9geS7DPTqnHjcy60IoG5ytcoaw6K+YEKRcutVnCB3vJjhf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyQ/9a5cZZUPQvwtnRi65NshC2pLTyaA8QaJhVU4Cq+rFjfLOX
	4mJCWxkD3plfsAvXprR56hyw0uuHgY8HFVXR6gUB4Ko2geKAq15VwmOM
X-Gm-Gg: AZFdTZenFrANWmbKlGq46gOvyjy7c3jCuJSUEbHeqlHSKzUb+ns0x28Vw8jTCpmNsp4
	y1IZqnmObq90/sPMeyFgi0d8QvBOsVbb6ey77ijAaP1oOhQl1ALBOHdqjrmnG5PQRYHzrHrIsvr
	6FY4iWNoPmNNCM4NHSCEqpxkRVlAs7ApWRi5rt2ZWKnDU8G7Quj4QsY1T+wJ9NWNlqo2aTC6ZJZ
	slxNcRLX2zUs3d1XLHUBp2sHAHP/JxRvFfesYbVsWstScaWXH33phYsvUwZmzMIshxy5tM65vsN
	qrLxKU4jbVZl1VyEA9tv9aLZtGNZHEDWACVw5EFZouQd7sw5a28+CfSFc9V+1HLbfn5ooosZpd9
	14TM+eiFmUDCYSgs4GHWDMEuhQWBbTZ7FCkyO1a7F5oewbyM75OD3PF2BK/+l5t0/yxvDxL5n0P
	sUtRxtnACCuWXBq5kdlbWHeqtCzNuIrgylqcS9+fWcXfGdQu7u7aEYI/sus7/hOI8Y7AQpJrO5l
	AUkMIZu9tUfK0CZ3X6rM3PziNRCemkQpMA0Zekj3v5r9My+S0JSSGEA38zMPSuYH4ozMYldaLkV
	yPdbK4wDWxotRQttwwNiq63t9V9gXDd+Us3PAlBzgkaqcNNenX0thLdnF7E=
X-Received: by 2002:a05:6000:29c9:b0:492:ea10:b073 with SMTP id ffacd0b85a97d-4d1e8dbcdd9mr15760275f8f.18.1796725459649;
        Tue, 08 Dec 2026 02:24:19 -0800 (PST)
Received: from gandalf.magpie-herring.ts.net ([87.74.73.69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm30008901f8f.49.2026.12.08.02.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:19 -0800 (PST)
From: Zak Brighton Knight <zakbrightonknight@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Zak Brighton Knight <zakbrightonknight@gmail.com>
Subject: [PATCH v3] reboot: don't rely on the poweroff/reboot helper before init has started
Date: Tue,  8 Dec 2026 10:24:04 +0000
Message-ID: <20261208102404.3158615-1-zakbrightonknight@gmail.com>
X-Mailer: git-send-email 2.56.0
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

__hw_protection_trigger() asks userspace to power off through
orderly_poweroff(true). The kernel forces the power-off only if
running poweroff_cmd fails, and run_cmd() waits for the exec only.

Before init has started that exec can succeed and do nothing. Usermode
helpers work once the initramfs is unpacked, so a built-in driver that
triggers during device initcalls runs the initramfs /sbin/poweroff.
On a systemd initramfs that is systemctl, which exits 0 without doing
anything. The default CONFIG_THERMAL_EMERGENCY_POWEROFF_DELAY_MS=0
arms no backup timer and only the first request is acted on, so the
machine runs without critical temperature protection until the next
boot. A ThinkPad T520 booted while still hot hit this 0.29 s into boot
and ran on for 90 minutes.

Skip the helper for a request made before system_state reaches
SYSTEM_RUNNING when the kernel can force the action itself. The
request only queues work, so record at request time that it was early.
The work then syncs and powers off or restarts even if it only runs
after SYSTEM_RUNNING. orderly_poweroff(false) has no fallback so it
runs the helper as before.

SYSTEM_RUNNING is set before do_sysctl_args() and before init is
exec'd. From there until init can handle the request the helper can
still do nothing. A non-zero CONFIG_THERMAL_EMERGENCY_POWEROFF_DELAY_MS
covers that window.

Fixes: 10a0a8d4e3f6 ("Add common orderly_poweroff()")
Suggested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
---
Changes in v3:
- Fold in the fix Andrew sent for an early request whose work only
  runs after SYSTEM_RUNNING. His review bot found that hole in v2 and
  suggested the fix.
- Commit message updated for that, and a bit shorter.

v2: https://lore.kernel.org/all/20261117223050.1433943-1-zakbrightonknight@gmail.com/
v1: https://lore.kernel.org/all/20261107143129.875202-1-zakbrightonknight@gmail.com/

An AI coding assistant (Claude by Anthropic) helped find the cause,
build the reproducer and draft this patch.

Tested in QEMU only, not on the T520. An early trip powers off or
restarts within 25 ms. With a test-only hack that holds the work back
3 s, v2 lost the request and v3 still forces the action. A trip after
init and an early orderly_poweroff(false) still run the helper. I can
send the reproducer.

Firmware that reports a bogus critical temperature only in early boot
will now power the machine off at boot.

 kernel/reboot.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/kernel/reboot.c b/kernel/reboot.c
index 9a84401adde5..152aeded461b 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -869,11 +869,19 @@ static int run_cmd(const char *cmd)
 	return ret;
 }
 
+static atomic_t reboot_early = ATOMIC_INIT(0);
+
 static int __orderly_reboot(void)
 {
-	int ret;
+	bool early = atomic_xchg(&reboot_early, 0);
+	int ret = -EBUSY;
 
-	ret = run_cmd(reboot_cmd);
+	/*
+	 * Before init has started the command can exec from the initramfs
+	 * and do nothing. Don't rely on it then.
+	 */
+	if (!early && system_state >= SYSTEM_RUNNING)
+		ret = run_cmd(reboot_cmd);
 
 	if (ret) {
 		pr_warn("Failed to start orderly reboot: forcing the issue\n");
@@ -884,11 +892,18 @@ static int __orderly_reboot(void)
 	return ret;
 }
 
+static atomic_t poweroff_early = ATOMIC_INIT(0);
+
 static int __orderly_poweroff(bool force)
 {
-	int ret;
+	bool early = atomic_xchg(&poweroff_early, 0);
+	int ret = -EBUSY;
 
-	ret = run_cmd(poweroff_cmd);
+	force |= early;
+
+	/* As in __orderly_reboot(), but only if we can force the poweroff. */
+	if (!force || (!early && system_state >= SYSTEM_RUNNING))
+		ret = run_cmd(poweroff_cmd);
 
 	if (ret && force) {
 		pr_warn("Failed to start orderly shutdown: forcing the issue\n");
@@ -923,8 +938,11 @@ static DECLARE_WORK(poweroff_work, poweroff_work_func);
  */
 void orderly_poweroff(bool force)
 {
-	if (force) /* do not override the pending "true" */
+	if (force) { /* do not override the pending "true" */
 		poweroff_force = true;
+		if (system_state < SYSTEM_RUNNING)
+			atomic_set(&poweroff_early, 1);
+	}
 	schedule_work(&poweroff_work);
 }
 EXPORT_SYMBOL_GPL(orderly_poweroff);
@@ -944,6 +962,8 @@ static DECLARE_WORK(reboot_work, reboot_work_func);
  */
 void orderly_reboot(void)
 {
+	if (system_state < SYSTEM_RUNNING)
+		atomic_set(&reboot_early, 1);
 	schedule_work(&reboot_work);
 }
 EXPORT_SYMBOL_GPL(orderly_reboot);

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.0

