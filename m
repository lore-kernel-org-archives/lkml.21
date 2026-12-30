Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659990;
	b=G79QCIhqtiianIThO0WKDhAEI+EtcxQGhbrOgYOIdSOHjLa0PHoQiQ8Tc96Jt8bqGbVr
	 aLNXYixGWaYm7BEgQHDqmbcElNniFeTJfZaos+OH3tnvcna+UnGiOFX1OtRqivTJSt3Y2
	 dQrKJFIh+kt6IGrErNLOF/DERpONs3cef41UCkRIci1tJvxSzNIokhS+cfLTqpHWhbb93
	 QJKJ8pwKkU/koBKvXmLs8BHWCoYdaNIZtrPv7TxkU4DWMZwLg23Dv0NwrAcN5QGgK9tDU
	 W85ecJJ65QdcQt5PRwLfqgZEHF9Ze43gT0ncPx+4s6JscPCZrjxNYPAD0r2Zla321eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dCjGC6T/O4+fNsPuwCIU6S6bAScbJ+5n3P3buVLbn6I=;
	b=zQU5WnoB5QM3WkimwPCt42xB2ZpJWdXanvt/5PXyKjUHRALWsUUohPGhbf+Jv4/WwqBf
	 apvIbcNL3GBRvZ80kG/ECvmD1Q5ayTjLnl7a26MRXnxn4yglc5uiByFn9si3U2GVeo6Fd
	 XwcWTee6+n2jtNfbf+4U+HJdzGMVabBDbZNZskI0u4LLVlrj9CyMtjBU6tmEJpkt37bpN
	 106dF10gC1lfVXYuR1gLLVt8xX9X+1hyXB4WaYsg4mV/Nbj9AQmpXQNwfLuycSfQfjt0d
	 ngkQJTEcKK/ElXuSR5BIuCXpXzDJKpH05Hxmk9/KLM0e0DnTqCx9h55e/ssY9WZJb2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFfTfvm4;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEFF606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFfTfvm4
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9266fa1334fso40729196d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659988; x=1799264788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dCjGC6T/O4+fNsPuwCIU6S6bAScbJ+5n3P3buVLbn6I=;
        b=fFfTfvm4XPBNgHuokM8W1xstwUr+DXhn9fvqiY6nexlGfFn5m+VpwndrCx0MYDVQNe
         zJKjITZxSWJNyCT4m/+9OSh7iVW9BB6jaocr9L3hCjCN2adKJoCwkS57QabqzXm90eN0
         z3p5Dsk10EeVjL0ACEQGnZi5ZagwI4beSDxH3pRDA73TRnU30vZEE8fXBrNskvDgKfc/
         guVBLsAvDGyh+GUfzUQtK0TkYwFjMH95VMtnwped9PJolXEEpcCBQ7JY+c273sMvcZ26
         aB2Nk7z1yyATnIJ8PWaITjsBswSZ7eflSyWmGn1HHOqZM0CI2dNsetXqIEL1MgGm+K+o
         6XPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659988; x=1799264788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dCjGC6T/O4+fNsPuwCIU6S6bAScbJ+5n3P3buVLbn6I=;
        b=b4pJfYjlN0VApdeL8bg0sqf1hhQ2GojnINf/ZSr9XPhSoFm1DSGN7uFhf8ImozQFAD
         dU9ZP3FFXOW0nLQ9W5DvP66nelFwKkM5UyxJhjWBw3sSraz7sPbppJID08hvTyeJon7b
         l0Y+UIE4ElZekoAjH+oAsu9OPhzr8v3+16hqz7XFpwVAfvKqxPYIlIQXZDvYseA9YE5f
         o+ee8e+0u9VW4vXGMUI9rEZ8/XWtjmtzo0Vrtbmn2WWm//2oP8aWkPWhtTX5MPFLxA6f
         DvTxkQ6TAfx0joXfmJAiQN/zG9XEWCbEI51eBKnd31LlF6pNgzQVP8z6Nx9qyTxP91V1
         PpIQ==
X-Forwarded-Encrypted: i=1; AL+hErHxgr9rJ3IVqkYxnPeHEzwT71E4BqAEXnGO2FxBzSYI9VEmZ397tW8RybVj1WwwocStitlWUNjShZagkdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5IeavT3+UtM+E8D66ZxBOy7Gf6TLcwfoDbLwRThcROrOg50pV
	KBrm3U3arl9Vlq1M+IiJcA42fu6ieZ6PriG2DIzbYH7vOpnfU3xBenog1flS
X-Gm-Gg: AZFdTZd87mRDiYwrzGPGEMWheJo8u7mMn3g2Nn/dk3FGKsdJM/jUTq0Ur+mrUOKhCOY
	RTZsitolJdQD71wunnfwRH+88ABVHMzMWLI39gMfHIPE2Co9c60wAEZzkrfoJQdDBS0jyw0k0of
	7oy2kiY0WsR3eVqnayQhCoAaTL8df1+aUE0S+em0XpQin871DRDIj4/Un9JMSNWFMuVBpgdPcsu
	o1OdVc9gNJMvo0uKh7Hbj1GP3dFfUTBK+mubc0MzteIvxRR9wumeP1w+NGUbe8xlnZHjUN7E1Rh
	ZpB8CbPqtrfZZhaWoeh1Xka9WRPrpfb2uglhA2zaGxG+7FGSixqIWsGRkJj+t5J5ghsM7L9yDIi
	k+8mfnVWdFP3ahiQYXDgruv1jBQDGCDl6d/QNv4Va2ATfJ6vdNGGytgsupwTuXf37PCPs67NfY2
	YTnDtEQJfQ2lEAkVHy3fZE1rKfLNe0BHJfGFZnAvHYWB8cHR+Pwxvr4zBKkUXjqQIlR0Zz3zzLx
	XjK2fI30LHijXG0l+2LVDkUQKMvFXDTuh9/+JycewUKFE3uDX5PlQRZVPTTrPoQYWaX1MyUE0Qv
	zQu5LqJz97+0AHYCW5ccPPmOJw6BkUStqx9JtpXJjUXzRpa1PWIaKZ0gnLdWDDtnQ+Grf+ex9NJ
	d+SrYf+PB52juaImVKuRujqn3qnYTYWc2kYL8KdD49XHHmS/caVZphh0wGwSf2QQ5/tXOAUifrQ
	xnPZYVW79RSs32mxqncwhDnUFDtBDCHvxj
X-Received: by 2002:ad4:5c63:0:b0:924:8af3:52d9 with SMTP id 6a1803df08f44-9249fd0587fmr518195936d6.54.1798659988448;
        Wed, 30 Dec 2026 11:46:28 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247eb077bdsm282343856d6.18.2026.12.30.11.46.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 11:46:28 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: update RCU pointers before freeing in reg.c
Date: Wed, 30 Dec 2026 14:46:24 -0500
Message-ID: <20261230194624.30475-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

reg_update_last_request() and reset_regdomains() pass the old object to
kfree_rcu() before they replace the RCU pointer to it. If the updater is
preempted in between, a reader that starts after the grace period has
begun still finds the old object, and can use it after it is freed. Any
user can be that reader with NL80211_CMD_GET_REG:

  CPU 0                             CPU 1
  -----                             -----
  reg_update_last_request()
    kfree_rcu(lr)
    // preempted, grace period
    // starts
                                    nl80211_get_reg_do()
                                      rcu_read_lock()
                                      lr = rcu_dereference(last_request)
    // grace period ends, lr is freed
                                      lr->user_reg_hint_type // UAF
    rcu_assign_pointer(last_request)

Replace the pointers first. wiphy_regulatory_deregister() has the same
order, but wiphy_unregister() has already unlinked the rdev and waited
for readers that find it through the list, so that change is mainly for
consistency.

The case of last_request was found by fuzzing, the others by code
inspection. The first two were reproduced with a test module that holds
the updater between the two statements, and not without it. With the
patch, the same test is clean. The KASAN report for last_request:

  BUG: KASAN: slab-use-after-free in reg_last_request_cell_base+0x76/0x80
  Read of size 4 at addr ffff88800bf5f814 by task python3/194
  Call Trace:
   reg_last_request_cell_base+0x76/0x80
   nl80211_get_reg_do+0x393/0x560
   genl_family_rcv_msg_doit+0x1e5/0x2c0
   genl_rcv_msg+0x41e/0x6d0
   netlink_rcv_skb+0x124/0x350
  Allocated by task 178:
   regulatory_hint_user+0x185/0x3b0
  Freed by task 0:
   rcu_free_sheaf_nobarn+0x1d/0x50
   rcu_core+0x55f/0x1830

Loading and unloading mac80211_hwsim 44 times under concurrent regdomain
updates and NL80211_CMD_GET_REG reads gives no report with or without
the patch.

The analysis, the fix, the reproducer and this changelog were made with
AI assistance.

Fixes: 458f4f9e960b ("regulatory: use RCU to protect global and wiphy regdomains")
Fixes: c492db370c17 ("regulatory: use RCU to protect last_request")
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 net/wireless/reg.c | 33 +++++++++++++++------------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index 62c1a90dc80d..29505987bc74 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -283,14 +283,6 @@ static void reg_free_request(struct regulatory_request *request)
 		kfree(request);
 }
 
-static void reg_free_last_request(void)
-{
-	struct regulatory_request *lr = get_last_request();
-
-	if (lr != &core_request_world && lr)
-		kfree_rcu(lr, rcu_head);
-}
-
 static void reg_update_last_request(struct regulatory_request *request)
 {
 	struct regulatory_request *lr;
@@ -299,32 +291,35 @@ static void reg_update_last_request(struct regulatory_request *request)
 	if (lr == request)
 		return;
 
-	reg_free_last_request();
 	rcu_assign_pointer(last_request, request);
+
+	if (lr != &core_request_world && lr)
+		kfree_rcu(lr, rcu_head);
 }
 
 static void reset_regdomains(bool full_reset,
 			     const struct ieee80211_regdomain *new_regdom)
 {
-	const struct ieee80211_regdomain *r;
+	const struct ieee80211_regdomain *r, *old_world;
 
 	lockdep_assert_held(&cfg80211_mutex);
 
 	r = get_cfg80211_regdom();
+	old_world = cfg80211_world_regdom;
+
+	cfg80211_world_regdom = &world_regdom;
+	rcu_assign_pointer(cfg80211_regdomain, new_regdom);
 
 	/* avoid freeing static information or freeing something twice */
-	if (r == cfg80211_world_regdom)
+	if (r == old_world)
 		r = NULL;
-	if (cfg80211_world_regdom == &world_regdom)
-		cfg80211_world_regdom = NULL;
+	if (old_world == &world_regdom)
+		old_world = NULL;
 	if (r == &world_regdom)
 		r = NULL;
 
 	rcu_free_regdom(r);
-	rcu_free_regdom(cfg80211_world_regdom);
-
-	cfg80211_world_regdom = &world_regdom;
-	rcu_assign_pointer(cfg80211_regdomain, new_regdom);
+	rcu_free_regdom(old_world);
 
 	if (!full_reset)
 		return;
@@ -4212,6 +4207,7 @@ void wiphy_regulatory_register(struct wiphy *wiphy)
 
 void wiphy_regulatory_deregister(struct wiphy *wiphy)
 {
+	const struct ieee80211_regdomain *regd;
 	struct wiphy *request_wiphy = NULL;
 	struct regulatory_request *lr;
 
@@ -4221,8 +4217,9 @@ void wiphy_regulatory_deregister(struct wiphy *wiphy)
 
 	reg_update_cell_hint_num(wiphy, -1);
 
-	rcu_free_regdom(get_wiphy_regdom(wiphy));
+	regd = get_wiphy_regdom(wiphy);
 	RCU_INIT_POINTER(wiphy->regd, NULL);
+	rcu_free_regdom(regd);
 
 	if (lr)
 		request_wiphy = wiphy_idx_to_wiphy(lr->wiphy_idx);

base-commit: 8a4df7805a923c5064cfbd342a3a37816f262368
-- 
2.47.1

