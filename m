Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990488;
	b=xTNHGGBEBS25RhucNbCD4lwhbDI/GW2tzs2RcfNqjn0dlBA2UQauaebyZkE9OloVKgyG
	 sqD/wqI+J4BmEwefbck8EBkXT2S1x/GR2Z7/I0Xe27nWFKIAAn1tchqetDKjN4XDsbIH1
	 OwfGqd8cNIivtTwaDxluBmZk0y2Dz6jDrkHqChbcaqu4VM6gQ5xNB5bX2zV60Y1XMwTCG
	 E2xPreVtlc51usbhP4Prc/MgK7RTlOHI7Ay1cW//21RctHexk93sBLW4CLSW+e/jWR/pO
	 9P46PEOqvPnONj7/L+i/Omq8gGuoYA8BGxIdv8xoA8KhJjkpg6SXxTktQCX9fneBCfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BWM1Xd0WKJOW+DujkpmkJzhxz6GV5TS8BnG2GPkx6pI=;
	b=I1szHU91KcKPwWJhwrqMj2gFhGSoMYSm5VAAoEowmzYFYCwE2RR+IvRYvQNdVd8Cxq4I
	 t1eBTD9QCddaZ0KqJMzDl36Q/SicwddrEMkXrIyf8WWNnbKIMg7KOTMZtYF4ViLjvuz4x
	 qEshlk6FeQ42RWpDe9fpYW6hFMFwJ4z6Ko0b6wrEMc1E6BH8P99/90snwDmYRC00piAwK
	 PNnjRKyeiyNz98vWXXR5xjHo438OLxns9T+GjiCOCWSODNZYKeMl3GL/JRg/U5LeX3XHr
	 ntryVJquX0Ze8MlDnop/uDJZ0voBg85b1j6jowNuqFxJvONiVuCK4/WbgiRAwek6dHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhEwyk+o;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D100A606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D100A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhEwyk+o
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so722071a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990486; x=1797595286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BWM1Xd0WKJOW+DujkpmkJzhxz6GV5TS8BnG2GPkx6pI=;
        b=bhEwyk+o0Qz+9YR5xxkdnH3dm0dSJpcbaILbbDPoKnvG+uCzbT+v1HfmTSEZ+OhEYo
         bCnyPwr32URjefVYav3obm92nSY9bvsx77Wm6z+4/REMY1FjCnUhhrt0PK9F6NIRDP+W
         JoehnSUPbJPpTpJOgukW9FzDHF/exlOSwH64IAqtYjJ5/xrucbIGUUxo51gep1axeYWr
         gYOEUMisLGB4n/W4VOKXTsc9DdVN8cQnbTmQCHQ8mn+UaM+vM03nwFMMp5QwrQQRWmF/
         WYy5YeFTXW/nzcGD9vHfoUMrgltJ5ciYyoBwFiB2rB3v0uUYGe4DF3FrhvTmOWudcAT5
         rENg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990486; x=1797595286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWM1Xd0WKJOW+DujkpmkJzhxz6GV5TS8BnG2GPkx6pI=;
        b=SBg5TxDpFtLOS78TWBBoq6Ksy2X8Si4yaQXiM3ENNfpG3Ex8kIO3lAwQkghcdmFshe
         5J25eCPtDCBiu+GQuHZDQJ/kF3wxNH57vBT2YLkQjEU9FgI9j/pggL1oIENKLW5hX6bj
         lD5R71T2CqoaqGMPFKZ7UQ+WLBsDPfHEEVpdTeYcz+cTq1WJmQ9QiiJUHhy5S5lXXoMq
         YzrY/lEzJG7KGwSilN+8gnvcWxkWu5FhZaF859FfO9LnY7Dk3QFC8dLJItzhVK7BODl/
         beSvPgk+nNe0bPz/QU5x3jQFqNMf1T7zoikethl93GCFnXok99EgP1IYu6fKzi7ThYw0
         roZQ==
X-Forwarded-Encrypted: i=1; AL+hErFIwtmaZh3u2AVTe+/bXp5WBjCvQd9E8/5A4pbr60kUze9SWXa+gA9MS1cm2E6oPq8z9BI0LHalGnY6670=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbvY9GU7cv6K9V52C8mlrAOQsC3UJBWjQD2WVSJb+H//w4/wQU
	qXAwiUNCn1vn6rV5Y1gYQi1QWiSt44U37fktViK/2UxYIlNIrmxp9Ry1
X-Gm-Gg: AZFdTZeUA6law7PH/noM8PAXjne942eigOs5C7G0/zx24oZuJFMnhj4NG6kahBvqgfq
	JCNU95lZd7EBfk+l52gftO1SA2oK2+/zjHLaAjx3dY3s5sfalHZWyRC0e8VUmsnDg6P/2Mhis+E
	cXtlZpGaiuDFXemi2OBdSswffLw7uGma9wXbVNKRZXySfy6HAkJ+UPXS/gcBBSTM0mvqh8K+yLD
	XUjOBvfY0cnhzJkBDuc4dTNCM5LQPUKLW32tqasQaHsiugm3+7i/fsKAjrl/s4TFXAc/d9HcugI
	k5DQq2qQqO3YaY0+Whxh+0DEqLkW2a+GppwbLlsoHDGDzyBjzc0p4dAGGOxi6HsFadBMCn+HtRO
	562qSPhJfow6nEp16tySnf7LNjg/4xV+/NAcJb7mW1yzL82YjYIehPjDyKEHM7RgxFBJ4USWGfO
	Nadw+IKWC1gkETrGNNYdUL/weHgf7gGqJC+SpdEaWwpMf11CCXZpeI9VLeFdYXWAWDipOUKzZ1G
	miwY4QmJ8xRfbY34TIN/VnXQgFN6yfhhrdURSXdocRtel02BeYv67zHfndhwPtIctXiTA8hkbRy
	ypMywgk1aKjoYiMoWYZ72VdOZkyzEXSpykqPCL/0S/GlRPeElGtwVAOk3tWTK2uJEUhDJd+o7tc
	Lu5HS4ugYOrQvIyElvqlkr4Ala5jBkD9aPEQf8ZIgaj/YXwNj6ACvKSxJfqMk8nfMNfgD3PhpnK
	o8+LEDIsPbaOUCX2A8OX4c4olR2YViPFa7yI4a/Tca/m8KeJ5gSGOmIg4=
X-Received: by 2002:a05:6402:2803:b0:6b5:646b:2c39 with SMTP id 4fb4d7f45d1cf-6c16d360cf7mr1265688a12.30.1796990484550;
        Fri, 11 Dec 2026 04:01:24 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160f25a59sm652444a12.35.2026.12.11.04.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:01:24 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/sched: taprio: fix race between taprio_change() and advance_sched()
Date: Fri, 11 Dec 2026 13:01:17 +0100
Message-ID: <20261211120117.1091586-1-krystianmkaniewski@gmail.com>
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

advance_sched() picks the next entry under q->current_entry_lock, but
writes the new expiry with hrtimer_set_expires() only after it has
dropped the lock. taprio_change() calls taprio_start_sched() under the
same lock, so on another CPU it can run before the callback takes the
lock or after the callback drops it, until the expiry is written.
taprio_start_sched() then reads the expiry that has just fired and
queues the timer with it, in the past.

If hrtimer_start() comes first, advance_sched() changes the expiry of a
queued timer from the old one to the end of the new entry. The timer
keeps the place that the old expiry gave it, at the head of the queue
of its clock base, so timers queued behind it with an earlier expiry
wait until it expires. If the clock base also keeps the old expiry as
its first one, every hrtimer interrupt on that CPU until then ends in
the hang path of hrtimer_interrupt(). Otherwise hrtimer_start()
replaces the new expiry with the old one, the callback runs again at
once and the entry it has just started gets no time.

Cancel the timer in taprio_change() before the schedule is changed.
hrtimer_cancel() waits for a running callback, and only taprio_change(),
which runs under RTNL, and the callback itself arm this timer. So
taprio_start_sched() reads the expiry of the last callback, and the
callback never writes the expiry of a queued timer. advance_sched()
takes only current_entry_lock, which is not held at this point, and
taprio_reset() already cancels this timer with qdisc_lock() held.

Fixes: a3d43c0d56f1 ("taprio: Add support adding an admin schedule")
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
 net/sched/sch_taprio.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 4f69ef3d847a6..79c00be6358be 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -1998,6 +1998,14 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 		if (admin)
 			call_rcu(&admin->rcu, taprio_free_sched_cb);
 	} else {
+		/* advance_sched() sets the next expiry after it drops
+		 * current_entry_lock. Stop the timer and wait for a running
+		 * callback, so that taprio_start_sched() reads the latest
+		 * expiry and no callback rewrites the expiry of a queued
+		 * timer.
+		 */
+		hrtimer_cancel(&q->advance_timer);
+
 		setup_first_end_time(q, new_admin, start);
 
 		/* Protects against advance_sched() */

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.53.0

