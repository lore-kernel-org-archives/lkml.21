Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934957;
	b=UUENkWYRn9vhHcmRxGlObaD8kDicH6iBZoQ55AWzkHzGJl8azwPClvkvZNnb2HBhr5li
	 JUD8TuMjyoB0IrP6bbukQ3I1d1DAYJgdxoCRhvkf4SQGOll3lY4tYCX9sCbH6Hb4RsG3U
	 obMxSwfiWq8wcAOvEYlVg9gTzfUeAotWZ6MY730Nz+f5BtE2wB93L6DS9DXzNVe6o/QHX
	 TcB0nMdzlj3e5d+6wEw1qCpXAXgWd1ViMJvLqTgnzAQ+OTDCoraVpeZcpTqRKSXisYRdG
	 bJnadU2SxQGvISAym5cZAWlx49sPLFIM3vmU744+jJMpv7P92SQhTAJlM7kNNfiphcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
	b=SMFPllhnsKwkh67Wqu0pF9Oo8yBm3aM940L/7sgcgEWV5aKjZeTCgkAgBKrVsfh8Y6Wk
	 proAeSVZNcvZlHlYFxbixyZ8BCB96I/NY30cpCCWjpEmftqOBBGCf8vBVo3SnQ3p+uIq4
	 lPlg5UiR3ZEDvDoKppqKodE7JZXnnr1e/c7/IAHW1NPsaEQOBdJNf6o3a9GioEaZCX/51
	 +wCIRiO+ytKU7MBD4vcH1mThYAbmUS5JgjRDrMZ6PKc59kQBySRL2R/8jyl4wDHiLDlxU
	 SK77j4up2IetcSR5BkchLvHKosgu2Nc57uphVAf2S8z4csv85wKdRBd5RNqL0Z6vw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8E7AATN;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44CE606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44CE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g8E7AATN
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so344168b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934956; x=1798539756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
        b=g8E7AATNu3dqpkB8bqNLelDKUgEhzc8RdINnhWhXh/JFsTrOcaUDHxjT/R575BD0in
         TSjbeOGH8izH1h2/N2kHbyA2vSmDpfUSn3BNXIfPh/dbixV9xgopWWejfW7uQlHoIw8C
         tY/uqKTOSteevf/M0ZELfXjve4ye/6GQ6KnJN02f/JeChpE+1phn5ksUlY1kvLQB+NOf
         sfG9uiKjC5mMpWMv8r//UIYj/l4MC3zXljLQjLMgQUEKtRc4OwDiA0kYwjd0h+I7eY9I
         8wf3CGs8qfgpf/oAJiVhPALTvgbjOp1VB0f4utrh9Kr+oS5KiJeX8YJHWu7nR9KmEAo6
         Rc/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934956; x=1798539756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMb6HbnXf8gz2+whsacISDz8AxN2rxUtZ/r2ObE7UT0=;
        b=nqUJYzqwOtO/S0QhTDGV2uK6CY9yswP6T0dwPTWyw4N+E5QSI7IKs4ZWPNS9LK2QuR
         8gjObdEdB0ZPbFnz6+Icbb094k2mwttEGQRAn0Yw3b3+e7vmp9pbk2wlm5nTrof1hi9S
         9mU4eblnB130uOnCSHtIagcR+B6jjSVFcLHi//i0+ooZq85QCdHfsboO0TRdeWBrD5aG
         cI689bJCEKfRh2/am91bnlERNG2JOkNQtaL0gy4uezVlT0Wg4Pk4HHTqXpB9CqU1Ihgg
         etowszIP5HN8GeoZav1eh867ZQsxBXraRbJNg4zHPESSMrrSqKwKkLFdvvz/tDOGBjW/
         JK2A==
X-Forwarded-Encrypted: i=1; AL+hErGZqEL7i4H1xcaE03LfZU2ETpFU6WAb3y9wvYrMJWA7U1mVpTYyuuuzMLntPqDTfFWjO5zCNRUhCgakbo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uELKWilgQgMmQYs8zFdxPguFfFhagIRcH5MmZbLvKuhHyalYIR2
	dVSvYKNmRSB4mbv5fi9DgbpoM5MnMUZsIoiNMrhs942LTb3s1a1MeIBq
X-Gm-Gg: AZFdTZcwqQ1fVcfGPoifg44EsS7F8jPLFWV4WCvbIjGGZu5q6yu3Pe5skI1NKjOFGg5
	7SPPBnV+jMpc0XMqa+5/M+hBF6nRqkpeUjmtDY0Bd3nMdwJ/PA2rDYjI7f2rdjUcG+hVjlcWPqX
	DyGsta9YCocdxZtkdMR/3EJZ5ywtGQXaVbQ0R37U0hJuMg0cgT4GUblisYT2PlIkn5z4u/vWfSP
	Pj4KOa0Sosx6BblOoaGQOoFYOMFh6tG1sXOzGhgI0CYI09M1eMhWGZTfdLiB+guy6gupe/C880V
	jZq0TdMk0xBRsFUdNSP7kPnT8GceIYX44TY0HjxIOdGRATFK5C7LrxxVzFcMABb7Cvs3D2mO+fv
	amog8Bkwnab3Q6mJlfHysJYIJZ6VODn3zEcWECEIJCR7C/lSp8f5yImm3eFsZA1/WeTl/YSaaoi
	ULU0ART8JE7I+gi5j3R3yMTpAgXxcR1Zxt5Up45bQW8M5aW8dwK3xLMyacPgDxym1Ler9WFhD48
	Czu094TtHYP4Hzs8jD5gEvDkEFde5f+vOyDKE2Ltju529N6DBPLMD0/InGm+t7Fe3KkETAAR+Es
	AWl/vcOeRAoHYqcRq10ugUqr//ggs3IS83vVtcqimG31gyJxmJUyJmNezvM=
X-Received: by 2002:a05:6a00:138e:b0:8e0:6a84:66f0 with SMTP id d2e1a72fcca58-8f274d8977amr1361592b3a.41.1797934955628;
        Tue, 22 Dec 2026 02:22:35 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm7976620b3a.12.2026.12.22.02.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:22:35 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] rv: cancel HA timer after RCU grace period in da_destroy_storage()
Date: Tue, 22 Dec 2026 18:22:27 +0800
Message-Id: <20261222102227.2480342-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In per-object RV monitors, da_destroy_storage() cancels the hybrid-automata
(HA) timer via da_monitor_reset_hook() before unlinking the entry with
hash_del_rcu() and freeing it with kfree_rcu(). Under CONFIG_PREEMPT_RCU,
the exiting task can be preempted between da_monitor_reset_hook() and
hash_del_rcu(), and even if reordered, concurrent tracepoint readers that
already looked up mon_storage under RCU before hash_del_rcu() can still
re-arm the timer via mod_timer() or hrtimer_start() after
da_monitor_reset_hook(). As a result, kfree_rcu() can free mon_storage
while its timer is still armed, leading to timer list corruption and
use-after-free (reported under CONFIG_DEBUG_OBJECTS_TIMERS as):

  [   10.928302] ODEBUG: free active (active state 0) object: 0000000082af4b76 object type: timer_list hint: ha_monitor_timer_callback+0x0/0x4e0
  [   10.928426] WARNING: lib/debugobjects.c:629 at debug_print_object+0xd6/0x120
  [   10.961700] Call Trace:
  [   10.962269]  <IRQ>
  [   10.963898]  debug_check_no_obj_freed+0x38f/0x3f0
  [   10.969212]  __rcu_free_sheaf_prepare+0x160/0x250
  [   10.972055]  rcu_free_sheaf+0x1f/0x100
  [   10.973675]  rcu_core+0x4e7/0x1390

Unlink mon_storage with hash_del_rcu() first, cancel any pending timer
with da_monitor_reset_hook() (leaving monitoring set so a subsequent
da_monitor_reset() will not skip cancelling a re-armed timer), and defer
final teardown via call_rcu() to da_free_storage_rcu(). Once the RCU
grace period elapses, no reader can look up mon_storage or re-arm the
timer; da_free_storage_rcu() then calls da_monitor_reset() and frees
mon_storage with kfree_rcu() so any in-flight timer callback completes
before the memory is freed. In da_monitor_destroy(), call rcu_barrier()
after tracepoint_synchronize_unregister() and before da_monitor_sync_hook()
so pending da_free_storage_rcu() callbacks complete before waiting for
in-flight timer callbacks.

Fixes: 4a24127bd6cb ("rv: Add support for per-object monitors in DA/HA")
Fixes: 74e17bd6fc8e ("rv: Ensure synchronous cleanup for HA monitors")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 include/rv/da_monitor.h | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/include/rv/da_monitor.h b/include/rv/da_monitor.h
index 6fc5ef8..51241f3 100644
--- a/include/rv/da_monitor.h
+++ b/include/rv/da_monitor.h
@@ -543,6 +543,15 @@ static inline monitor_target da_get_target_by_id(da_id_type id)
 	return mon_storage->target;
 }
 
+static void da_free_storage_rcu(struct rcu_head *rcu)
+{
+	struct da_monitor_storage *mon_storage;
+
+	mon_storage = container_of(rcu, struct da_monitor_storage, rcu);
+	da_monitor_reset(&mon_storage->rv.da_mon);
+	kfree_rcu(mon_storage, rcu);
+}
+
 /*
  * da_destroy_storage - destroy the per-object storage
  *
@@ -562,9 +571,9 @@ static inline void da_destroy_storage(da_id_type id)
 
 	if (!mon_storage)
 		return;
-	da_monitor_reset_hook(&mon_storage->rv.da_mon);
 	hash_del_rcu(&mon_storage->node);
-	kfree_rcu(mon_storage, rcu);
+	da_monitor_reset_hook(&mon_storage->rv.da_mon);
+	call_rcu(&mon_storage->rcu, da_free_storage_rcu);
 }
 
 static void __da_monitor_reset_all(void (*reset)(struct da_monitor *))
@@ -600,6 +609,7 @@ static inline void da_monitor_destroy(void)
 	int bkt;
 
 	tracepoint_synchronize_unregister();
+	rcu_barrier();
 	da_monitor_reset_all();
 	da_monitor_sync_hook();
 	/*
-- 
2.34.1


