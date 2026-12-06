Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583604;
	b=pxTKzE1Lnq14sG8PR524kYZdhKYecttV9NUhYxNRrKjckVq2ne4ieViViRrYCeCFr8Kh
	 8nZengvAbVZY5B7lkH3m+WVTAxVI/QXC6apWtYDqXA1SZilho4O/+m9T2/F5YAxf3apFm
	 UI3ICOlsjEOUW7QtOJKG7C4r859OqIeyJaPRJC/NFy1BbU1Q8SKKBryCCfVnmCuoIsAg1
	 ywYkZyi7nuPeNTKXV3U98VpoqieOEJmZsecd+gFnvxPDlHWTks9HZiGdtz/hs6C6rH9en
	 9VN9/BBZNcSh1L4brQpx3PibpD6FzEDjkwl5Ny22PnBOhKF9S9M91ABHbf8GxEqLGgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583604;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xGrIsPLINxpVD1/X6iBco4crjfT6eSXW/3v1subcczE=;
	b=Qbyc4hDJ+K69Ry33tkZ0/dh0JzoxUyfHuaQnRVKXStOe5yOYHoBYYi8E9cHhSQTqxtwj
	 qWHXwPat8jHYcofPYCiT9BXY+WNT737wEY4hBbQNBK1Jr7X6q7I2ZfSsHU/9f7PvnuJwH
	 G531Ix22P+4RHSZfpcMDWfJr0xi0zOl/LupD/mPTtByF2vKJt3FSNnGGZi0tCtXEQ/93Z
	 puHPQRF6Q02ZYklsmoLhBbxIl53+a04y94e3i9NCjI7FO2eevo+1POTGUvABk5w4JEgT6
	 vXrL1l/dWwJEf/dfzE0QeAYFiRUi1mzV/qzX0r5vv4INKn/E3+Sg92N2eeqk5EP3XSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pgaXK2EJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="E0aaQYO/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097E9606A33C;
	Sun,  6 Dec 2026 19:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097E9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pgaXK2EJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=E0aaQYO/
Date: Sun, 06 Dec 2026 19:00:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583602;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xGrIsPLINxpVD1/X6iBco4crjfT6eSXW/3v1subcczE=;
	b=pgaXK2EJ11vubWMSNUztLL1lBxQKqn/hdjTB6Ab/Q8huEF3P0FXO/oasHwxZye7Uv9ZR6D
	glab2LY03X7C8EMIfLW2Wt9Ogc6zWi2apG50ZBNf6Mzd47VQyN/ND/pFYstk+7VlZmiDyI
	OA6oRgVcj1ZVpU9fAjXg8U7VzbgBNpZT8ZDYrEWQHkoURXAj9DppEcYGnCZO9+xwxDhjhm
	vffyaAF3/MQMxgHsoKkRpl9Uj1+Oa9bDUICbB8gdmzhnsFqrA5Zwj9KNHeUl5EkW0LDWH2
	ySZ/De4jDeUkU4n77wyg5Jd7s0bmPOKcCYiqWTqAkuI8Y5bUwegnzTGKcoUFhg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583602;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xGrIsPLINxpVD1/X6iBco4crjfT6eSXW/3v1subcczE=;
	b=E0aaQYO/TyzHXpcp6mFs53IRRgYdkpNXEHevxBiyzaMj7D2TeeCOhh+Tzi99gCcH3JY2rM
	EF80fu4E5YoKWsBQ==
From: "tip-bot2 for Hagen Paul Pfeifer" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Skip unchanged leap state publication
 in adjtimex()
Cc: Hagen Paul Pfeifer <hagen@jauu.net>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124191327.943964-1-hagen@jauu.net>
References: <20261124191327.943964-1-hagen@jauu.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658360064.2286038.6919177849426734721.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     b272821c7fe55bdd5480ed179eb58f9af912b974
Gitweb:        https://git.kernel.org/tip/b272821c7fe55bdd5480ed179eb58f9af91=
2b974
Author:        Hagen Paul Pfeifer <hagen@jauu.net>
AuthorDate:    Tue, 24 Nov 2026 20:13:26 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:24:15 +01:00

timekeeping: Skip unchanged leap state publication in adjtimex()

Every adjtimex() call that does not set the clock ends in
tk_update_leap_state_all(), plain read-only queries included. The function
always opens the timekeeper sequence count, so tasks that read the time at
that moment have to retry, although the published leap state stays the
same. Without a pending leap second next_leap_ktime is KTIME_MAX before and
after the call, and with a leap second pending, repeated queries leave it
unchanged as well.

Compute the new value in the shadow timekeeper first and open the sequence
count only if it differs from the published value. Both values are
protected by tkd->lock, which __do_adjtimex() holds; lockdep_assert_held()
documents this. Comparing the computed value instead of the adjtimex mode
bits keeps real changes, such as cancelling a pending leap second.

The leap state changes only when a leap second is set, cancelled or has
passed, which is rare. So the extra comparison is cheap and saves the
write section on almost every call.

Signed-off-by: Hagen Paul Pfeifer <hagen@jauu.net>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261124191327.943964-1-hagen@jauu.net
---
 kernel/time/timekeeping.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index d4fca31..8a15119 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -756,9 +756,16 @@ static inline void tk_update_leap_state(struct timekeepe=
r *tk)
  */
 static void tk_update_leap_state_all(struct tk_data *tkd)
 {
+	struct timekeeper *tks =3D &tkd->shadow_timekeeper;
+
+	lockdep_assert_held(&tkd->lock);
+
+	tk_update_leap_state(tks);
+	if (tkd->timekeeper.next_leap_ktime =3D=3D tks->next_leap_ktime)
+		return;
+
 	write_seqcount_begin(&tkd->seq);
-	tk_update_leap_state(&tkd->shadow_timekeeper);
-	tkd->timekeeper.next_leap_ktime =3D tkd->shadow_timekeeper.next_leap_ktime;
+	tkd->timekeeper.next_leap_ktime =3D tks->next_leap_ktime;
 	write_seqcount_end(&tkd->seq);
 }
=20
