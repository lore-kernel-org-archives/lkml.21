Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351550;
	b=pSulKMfRmf5HQW4FlQIl58DXsRQKSTkVsm+gXyli+m9mRW4/AoCptD7uEWk0ZmLnFaHy
	 KivOKP6DcAXzYdywkSZvPa0AgVqIA06/+hOXJrKU/gbijbUgHMbY8tsKtPOmH2bKOvs4z
	 3US1KVG6fBQzCAlOmXymzeVN/mTlDKYdUaJ225wxD4MzikHRmUt+Q54uvPSALRVrfprVv
	 7dYncIF9KccJErXwBGRO0XS7xNufMAdIxWRfCp7zH4ywHqAm037NfD3EbxpKsQFWzjgQ1
	 qmdOG/DoMSgG9U1ydV5b+7cxsRR8Upnc6kDyLY/DrUBvNSjx26v+mYNAi/GyH+TSbOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WhStDICouunahYMDnQEIJklMsySMIgv5M7r7odyx4rs=;
	b=rqyuHJGnVA1MiMcHfd0poa29CsFm7oYa3MOwOvKgne8wIgQ8LHHGsWJ8FdLC3cJgs1j3
	 PSjsClblK9TaLmmb0Ow6dSlzXfQ3+W7oVWOeFt1QXL5sFYOdQKPKdv/1bb6UolzkVFx+h
	 aWc9znuPo/BNgXkZqu7TGJvUZr0tVeTNFL5NdVek1o/t/tzRj2m9JCZoIvyQrGfb1jJsr
	 611FX197VSlbWq2EDNDX5kU4tYdY8Hm4ksbmfzgOpiHXGZ2ptF3f1Rxil3Y7bMWeDWpHC
	 7o41afh3LWGcchxLkhDk5MwajaG6CyFg7zFDCcFhbXFbGXXL3KOEkUA6RvRCGgQPLzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CATXsb1H;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52A2606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E52A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CATXsb1H
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so755996a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351549; x=1798956349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhStDICouunahYMDnQEIJklMsySMIgv5M7r7odyx4rs=;
        b=CATXsb1H5eDMoobZsMJ1bTXo+6rrkf/ky5E7GBl1AVbAQF4tx8Agp8NcjeTrGgrWdy
         W+vT7mnspMnGZGg0mtXQmfrTLxV1HYhEML1ZTpajYvIP4r3e36kgzw50kbsNtfU2XE3V
         gT95aCFQ8GFxTjzdd3I2fnBxCWpVG/wL60B+dsXNL5WnBprvMkZQuYG8EnEBSK028PrN
         eLWrAwgCO8GOf2O531uOj0hoIpG5pMkNenYb4cY37JrEN8UegfP8bwVvOCO5VdvORy17
         lGjDRGxPIiuFlpg2qkRMMV3TGmFRXY41K9QbfRTMf8ufOqKKG/d4IQYngzE+CZdUnNYg
         Ao8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351549; x=1798956349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhStDICouunahYMDnQEIJklMsySMIgv5M7r7odyx4rs=;
        b=GsL4Q1lE1dor1xi6xs4yJvSavM48JKc+0FHuOSnGYz8mTtw5mOKUFKXb9Ff0Evo6xW
         1Le6uBXkGficDmtNKeqDlFmv5FALszKcEQcK+ke0MEodMKbq2yn/0GjPr+VPGZWvMUOW
         f65cU5b22bKiN6Y52fcvUrYF7VmcxCRRI6h3XkMfdTWH8xb3tB4nkqfQNaL3mazXCZaY
         +Dc3aQWlxoHph3S61Laef06sT+MFWtPJPCcVT3U0d172mp2cbTzfa45TGhx/QHnCqmcw
         O23lW161XNHzhNYiq+USKxJU0cimNZBJpYyoIpXNFf+m6br10NVldEdz38B0HYV0GwOP
         KlIw==
X-Forwarded-Encrypted: i=1; AL+hErEp5bzGg4ZhHQi76OY5323ymikuZiuxKFgkIHc37/uRZFd9EmLifvdvBnsL7M/6EVVagGQdeyx9MDpQtX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu9vMcTGxWwyVDVssewNF1u/IAC+UF6FWHoqtwN4O5Jt6y81iQ
	pvqQh3rErH8KqXKfbOIQEabK+nKDMDX7xCurp6OVtXqBwg2n2Tnp3R+Pp4aCRIonVI4=
X-Gm-Gg: AZFdTZdBUkLF/SBiWz/l8WGJIQ4zu4LpzPuomRQd7dm7QSNTWbMgNEO9wLf5vRXSVMl
	PGxZkmmOsaIbILCndEhsOQPeUGVU/YE3IwpPf7oO/U8JrhOeOcEM0Nb7r3S+t+BLYwvAa00yeJX
	yBp9IEYdo2MuEnqWwKdaHqHpWyFmmUEHIO1KqHoVLMXPxIkqpcaXhlFKbxjQbwJP2TLV1au7/tW
	6TIxpjDw4O1XkxRJEo5eeSlW24qe37t7hYbm8ry5iVA6qaZ+wJE742mhHTsqCrmPEjzw86dig3k
	OA9XnObq+ECya/+p8JyysZzvmgZ/DlhcPv9aQ71HKzvhagB02IdkpKZpy3TwsjN9Rr14JJ2xsKy
	gI8gmXhfv+vi059L0nwFQddbn5qvoRz3cUQgoQG7DjHLtRIXxAOmjnVWD/HLGS6B8oFPZJo6IVP
	dlWYSwTOSTN0K80mfFRm3PPVPybnanjFjvXC6ZYP/z0rHCTX+I7tCqJ5UXX11wrWd5x7OgjO8nl
	W2kl99Vk6VbLclEr+8CLZDfQd6OiU2S0JKLeqk3kUKcwNUSjXmckm2p8vTyO3E3mF/KAjoclfNg
	QQijjMAESNtbxo9dEZkqI5QQDdVdUObhnrZ95GoEUjZ3D9pQz0QUJ1iiMpkMlbI8s733lVNA
X-Received: by 2002:a17:903:2284:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f77210d06cmr212194945ad.1.1798351549187;
        Sat, 26 Dec 2026 22:05:49 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm17716825b3a.36.2026.12.26.22.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:05:48 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] mac80211: ieee80211_chsw_switch_ctxs() looks at the wrong channel context; already-swapped pairs are driver-removed and re-added
Date: Sun, 27 Dec 2026 06:05:46 +0000
Message-ID: <20261227140507.36801188-1-junzheyu1@gmail.com>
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

Hello,

Commit a1dc648aa76d ("wifi: mac80211: remove chanctx to link
back-references") replaced

	if (!list_empty(&ctx->replace_ctx->assigned_links))
		continue;

with

	if (ieee80211_chanctx_num_assigned(local, ctx) != 0)
		continue;

in ieee80211_chsw_switch_ctxs() (net/mac80211/chan.c:1884), and likewise
in the error-rollback loop (chan.c:1901). The count has to be taken on
the replaced context, ctx->replace_ctx, not on the replacement: it is
the links still assigned to the old context that decide whether the
pair may be touched here.

ieee80211_chanctx_num_assigned(local, ctx) is always 0 at this point,
because link_conf->chanctx_conf is only repointed to the replacement
later in ieee80211_vif_use_reserved_switch() (chan.c:2076, after the
ieee80211_chsw_switch_ctxs() call at chan.c:2047). The guard therefore
never skips, and every replacement pair is processed, including pairs
whose old context was already swapped in the driver by
ieee80211_chsw_switch_vifs() -> drv_switch_vif_chanctx(...,
CHANCTX_SWMODE_SWAP_CONTEXTS). That driver call already set
new_ctx->driver_present = true and old_ctx->driver_present = false
(net/mac80211/driver-ops.c:418-432), so switch_ctxs then

  - calls ieee80211_del_chanctx(local, ctx->replace_ctx), which hits
    WARN_ON(!ctx->driver_present) in drv_remove_chanctx()
    (net/mac80211/driver-ops.h:1012) and returns early, and

  - calls ieee80211_add_chanctx(local, ctx) a second time on the
    replacement context (drv_add_chanctx, driver-ops.h:988, has no
    driver_present guard). With drivers that allocate chanctx drv_priv
    in add_chanctx (e.g. iwlwifi stores a phy_ctxt id there and fails
    with -ENOSPC when out of PHY contexts) this is a second, unbalanced
    driver add. If that add fails, the error rollback (chan.c:1895-1906)
    carries the same wrong guard; from reading the code, the pairs are
    then rolled back wrongly and the channel contexts freed on the way
    out can still be in use by the driver. That part was not
    reproduced: mac80211_hwsim's add_chanctx cannot fail, so on hwsim
    the visible defect is the warning and the double add.

Reproducer
==========

Root in a QEMU guest, mac80211_hwsim only, raw netlink (no iw/hostapd
needed):

 1. HWSIM_CMD_NEW_RADIO with HWSIM_ATTR_CHANNELS=2 (real chanctx ops
    including switch_vif_chanctx with SWMODE_SWAP_CONTEXTS, and an
    iface combination limiting the radio to 2 concurrent channels).
 2. Two AP interfaces on that radio, beaconing on 2412 and 2462, so
    both channel-context slots are occupied.
 3. NL80211_CMD_CHANNEL_SWITCH on AP0 to 2462 (count 30): creating a
    third context is impossible, so ieee80211_link_reserve_chanctx()
    makes an in-place replacement reservation (chan.c:1573-1581).
 4. NL80211_CMD_CHANNEL_SWITCH on AP1 to 2462 while AP0's countdown
    runs: ieee80211_find_reservation_chanctx() attaches AP1 to the
    same reserved replacement context, as an assign-type reservation.
 5. Both countdowns end; ieee80211_vif_use_reserved_switch() runs with
    n_vifs_switch=1 and n_vifs_assign=1, so ieee80211_chsw_switch_vifs()
    swaps the pair in the driver and then ieee80211_chsw_switch_ctxs()
    processes the very same pair again.

Result on c44104f3642d (v7.4-rc3-803), KASAN + lockdep, plain hwsim:

  WARNING: net/mac80211/driver-ops.h:1012 at ieee80211_del_chanctx+0x458/0x530, CPU#0: kworker/u8:0/13
  CPU: 0 UID: 0 PID: 13 Comm: kworker/u8:0 Not tainted 7.4.0-rc3 #1 PREEMPT(lazy)
  Workqueue: events_unbound cfg80211_wiphy_work
  RIP: 0010:ieee80211_del_chanctx+0x458/0x530
  Call Trace:
   <TASK>
   ieee80211_vif_use_reserved_switch+0xff0/0x19b0
   ieee80211_link_use_reserved_context+0x206/0x320
   ieee80211_csa_finalize+0x1cb/0x14b0
   cfg80211_wiphy_work+0x218/0x510
   process_one_work+0x8ac/0x1940
   worker_thread+0x4ee/0xe70
   kthread+0x2ce/0x3b0
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30
   </TASK>

The warning is the WARN_ON(!ctx->driver_present) in drv_remove_chanctx(),
reached from the ieee80211_del_chanctx(local, ctx->replace_ctx, false) at
chan.c:1887. ieee80211_chsw_switch_ctxs() is inlined, so it does not show
by name.

With the fix below, the same sequence switches both interfaces
silently: the pair with an already-swapped old context is skipped,
exactly as before the regression.

The sibling occurrence of the same copy/paste in
ieee80211_vif_use_reserved_switch() was already fixed by de3c5142349c
("wifi: mac80211: fix channel switching code"); chan.c:1884 and
chan.c:1901 were missed. Both commits are in v6.19; master a79543c10b20
(2026-12-24) still has the two, and its net/mac80211/chan.c is identical
to the tested commit.

I can send the reproducer (a single C file, raw netlink) and the full log
if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: a1dc648aa76d ("wifi: mac80211: remove chanctx to link
 back-references")
---
 net/mac80211/chan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/chan.c b/net/mac80211/chan.c
index 9cba795..407d7f4 100644
--- a/net/mac80211/chan.c
+++ b/net/mac80211/chan.c
@@ -1881,7 +1881,7 @@ static int ieee80211_chsw_switch_ctxs(struct ieee80211_local *local)
 		if (ctx->replace_state != IEEE80211_CHANCTX_REPLACES_OTHER)
 			continue;
 
-		if (ieee80211_chanctx_num_assigned(local, ctx) != 0)
+		if (ieee80211_chanctx_num_assigned(local, ctx->replace_ctx) != 0)
 			continue;
 
 		ieee80211_del_chanctx(local, ctx->replace_ctx, false);
@@ -1898,7 +1898,7 @@ err:
 		if (ctx->replace_state != IEEE80211_CHANCTX_REPLACES_OTHER)
 			continue;
 
-		if (ieee80211_chanctx_num_assigned(local, ctx) != 0)
+		if (ieee80211_chanctx_num_assigned(local, ctx->replace_ctx) != 0)
 			continue;
 
 		ieee80211_del_chanctx(local, ctx, false);
