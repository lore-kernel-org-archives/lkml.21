Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672446;
	b=W7bB2v/FnfxWC+Mp/X5VsWxcFX58yuY8Ux1vKIBaFbPIQ6KuBHCXahib+3KtUkFCIesu
	 bUyUE08o6gZpg6GG9ex835h4WPtLlLsZGwnVazKU84JWJe9lKZAPyUR5Mfkby8qA18bAk
	 xxgeUcT6lWwo3JVi15vtRxmzsAP2ftpI3o4g5L/7Q4s5CQxS4Tq2MSPGQe6tolEG5w/n4
	 7sXqatN05vnfC9gVKtjXF4Ai55uH/rC8ZR79s0u8dawhG7+1TtowTaLXGcqKvEgLB60Ld
	 ok4x5drSmlywyvikk0f270NPrvXd9ksb2mQtbrIlpsKyrR1AxSBE0espKQEVeHTvjpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ibDVvN33fMIsE2/k1P+8+Zq0WusSdw7+HCbUS5SnqZQ=;
	b=5Gz5ddHwg4OsngNTGhCgFYYUjCrmcb4tbMtwat83xVaOWzcM3/VWopVqIsbf/UDU/Ml2
	 9A6WjMzGUK47mwVxVoyt4+D0P97e8v7khpLLMTjpKyXQONmQTTsQqpRTTacjHMRCZRWvU
	 wEq5/Z6tTsXvbToI+lBUkryCZbVGonrFXASSw+u48b7FnxtBXgOplWM6+NKlEwu6dU67K
	 JnVkxju3YlpXgma1VWX8g7D7b7hMvpgXlYJd+I04qrHdiv9g42ck2dim6rpCv8BVm/Dsw
	 YWRB92GV5TULlHvIFVWoY7YXe2+PMukYIUSx7Bk1PWgcYN8SCY1jI1ycQ1fvs5EkH5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebekKvQE;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF64606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF64606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebekKvQE
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso65980875e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672445; x=1799277245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibDVvN33fMIsE2/k1P+8+Zq0WusSdw7+HCbUS5SnqZQ=;
        b=ebekKvQEXHHIX4nZdR0bCx7hlx/Gc1oPjHZemTs/1OBMuA1fBqAswK8uuXBNU9Yj0p
         CywXCuS7/ZcpP0QT83d3VZDl3jbMM38AwaEKvnc60tOQD5KkeBb613+fPHy/TkWLkMN0
         6d38AcOGmaGXT3BVCFuEqHglIIcGHFmECvF/qPo7aoGDxwsEWWq97/rxYmB7QaC3nk/C
         mt7wic5pozEMdPAc4Z7LMafdWUzh9WhEFMzctsZ3ENBqOxHIvi7ym8Dlxc+AH14sgNWq
         jL8TApZ+ZHcT50QoTVTFXcy8OURgx5do2ykQyX0iHLbZMoGHrmkMCqJFWSeP9ieHKgL4
         zjww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672445; x=1799277245;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ibDVvN33fMIsE2/k1P+8+Zq0WusSdw7+HCbUS5SnqZQ=;
        b=iHhM+Hmz1WLh8REd1/JzU8K5h3flYvLHzyZpR1o6tZ1CJIvVzV2bPM+xgzXoj9T0Iy
         zYJlbzLX8I11KvqKVW6s3u29IkmJbkbcGNatKXF4g0yJYvc1hR58vKuTtlXZuYdvBuWZ
         zOKXHr25yOJyNc/eGh3z9jx/zxbZbJG5Mys/0M7kPe20w95TvhXPOO4K4R595MKBNPS/
         GQ6rEoFw/DXkvRLgfwvJ1n6Sh/ykIlKoQM3fFPoEjEFtMzaFuNHoyo6Sy3JxoEgjjNjP
         z3ZJcUg9t6cz9LNwZM6gZW3sVrPQSqoy3UN71K6DYAjRdV4SnhjbAvi3oHzX0VfbSj57
         dDhw==
X-Forwarded-Encrypted: i=1; AL+hErG8F8FscjcBQAVTKW5VR6ZBcFu6JeQEGNGCPzmVtarO6VjL7/ZsLkVHIM6l29zUHstmGgKU89JGGR+61og=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhDqHYhJHJ6lo9wYCNFN/GI5IHL9GPXmKRHxcLKk03PUYVgUjg
	5a4KjQ3olW28n/4DG42mnjyCtAwewuvcakZPjgEAa3EzecQ3VguCscAh
X-Gm-Gg: AZFdTZe960cB+KOAGdAq5UIJoPwYwCy5G68Q2JXsjtjnkSCvtVLl154/MnGvZCw3wKG
	U8oW5AGU3qG//xX+8LNzqdaJz1KuBc99AZbXt0vftckGavpNY2VJHcGVGBdEJ9PT2jJ9c2p624Y
	Q4fbiu5b4nXlmFg9DdADM38VAuKN2rEQK5crKKU+GqC5BhbH5Iw5fgMv6QUzqiV7u/GgZYmkLfu
	hgMKKeq75lKhoN1nPEl6ZVPaBH71R5dYyXGvRRraBRvty6a4PXWOjnwgMMMijlbY8uORBWsi6Lj
	fD94TrF2EU3fzDTexlgwSz1X7d1OxafS/KcFg+hcHtC6UXyCxy0rZCK20Q0aSBbw5BDgL3K013z
	MboTVg9b7RAuTks6v98RpLRmKxY6SRC8gN5L+2FtoKA2/W2RFmKgx2W9+mjUvi451CIKaUZOtPY
	svMXJA09SNDrWFP0AjjLh2LX73Jq/M3ZGQRtSAEBKyxnzJMrF+UevmCGRu/7c/vhPzhzsLRHOZH
	9naV0uCkssrMF8mzsc21MKqNL2pV7aKytdB2mhR0No4v679BVyU7lVnjGbZMdzX5pe1Gj5JhBh5
	gtneHRB8xQX69+JZchZacqNHZzoBzMNFBT3Px6X4qe2Ygx9dlcCrIQb9yJyoy10vi1H1rxBXbUU
	+3mVctx4v2jz1iLo2bX1+85c3xZ/X
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr423627915e9.28.1798672444797;
        Wed, 30 Dec 2026 15:14:04 -0800 (PST)
Received: from Eyup-Cans-MBP.home ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm70233285e9.13.2026.12.30.15.14.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 15:14:04 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: [PATCH v2] signal: don't wake another thread for a signal sigtimedwait() takes
Date: Thu, 31 Dec 2026 02:14:01 +0300
Message-ID: <20261230231401.16316-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When do_sigtimedwait() is woken by a signal, it restores the blocked
mask before it dequeues the signal. __set_task_blocked() then finds the
signal still pending and newly blocked, and retarget_shared_pending()
wakes another thread that doesn't block it. That thread finds nothing
to dequeue.

If the other thread sleeps in epoll_wait() with the signal unblocked,
epoll_wait() fails with EINTR although no handler ran. In an arm64 VM
this happened in 50 of 50 rounds, and in none with this change. A thread
that waits in sigtimedwait() for the same signal gets EINTR too, which
is the case Raphael Bauer reported.

Dequeue the signal first, as the code did before commit b182801ab35f
("signal: do_sigtimedwait() needs retarget_shared_pending()"). Signals
that are still pending after that are retargeted as before.

As before, sigtimedwait() can still return EINTR without a handler if
another thread takes the signal that woke it or if TIF_NOTIFY_SIGNAL is
set.

AI assistance: Claude Code (Claude Opus 5.6) found the cause and wrote
the patch, the tests and this text. I reviewed it.

Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")
Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
Closes: https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
v2: drop the retry and only move the dequeue, as discussed with Oleg.
v1: https://lore.kernel.org/lkml/20261227100942.65860-1-eyupcanakman@gmail.com/

The reporter's program got EINTR in each of 10 rounds in an arm64 VM and
no longer does. Three runs with 1000000 signals each lost no signal and
delivered none twice.

 kernel/signal.c |   6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index 8539cf3aaa7c6763774355d625d7a3cc2f1171bd..e6ee15abf2ff59efd1e9fcaf82c1765174e4147c 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -3850,9 +3850,13 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 		ret = schedule_hrtimeout_range(to, tsk->timer_slack_ns,
 					       HRTIMER_MODE_REL);
 		spin_lock_irq(&tsk->sighand->siglock);
+		/*
+		 * Dequeue first, or __set_task_blocked() wakes another
+		 * thread for the signal we are about to take.
+		 */
+		sig = dequeue_signal(&mask, info, &type);
 		__set_task_blocked(tsk, &tsk->real_blocked);
 		sigemptyset(&tsk->real_blocked);
-		sig = dequeue_signal(&mask, info, &type);
 	}
 	spin_unlock_irq(&tsk->sighand->siglock);
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.0
