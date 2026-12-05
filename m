Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490275;
	b=rCjk77AcVul+rnWPyJiuF6A1dtBO4pcwjCa9YeskF2PmzEFMmp6SeSXjfxAyi5zrIx+s
	 vF0ffp+1h7rU6BhHKbdgzzcp8rg5MT/A/mijKVjBV4hV7H13ybt/N9Z5oJMisdkVZ8SJj
	 5C8QKrY22ob8O9fMMtDnkbyGc9f3EztlNNB/Oh2HXN/rxmSQDb4+dVoOkatdFCwvEucHp
	 PBTNTdStXZgVIEAlJLAbiDhuarLKU3AhkFyb2PI0LCrFor/9geGW/7w62DEDsdlcFF4RV
	 Y6znIS5/kV8FhjMjRd2i6kAK9xDZT68adt5LuXR/j2Ttw+ifkHcVjGWXq4xvFScB2kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
	b=cYa3jWti8TOuojF4whIsgb4BUM1kzPVU88Cga2bctx/p0Rvao2Yx9JNxEn9CQFh4uaLY
	 zHlEk/eqGzzytoO9zJX+/0B0fO8I5eTwcLIXWaez3oc33tvZe+fT8m6c8HqfD43imFEYP
	 nf27xPS+YREEH9zWgVZy260zpIL+3INL5HTB31RZLsCdIOHzSUnXPHduM9muR6rKjxM8w
	 QYO1bA4umcZ94TQ3ZDKXwoSFmL0E9jric1ZW8OC8n2oHMX7YUP9iogBZ3JQH6PDNPNlne
	 8ozRMIfNgORdeIzkLsHtHh3vnAZOfN6r11PPwHV04KFPAz3pef526dHSDeI9rK/4Gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaKgnP2y;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFBA606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaKgnP2y
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0213202fdso11668425ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490275; x=1797095075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
        b=IaKgnP2ybAjXbwtVHzztZcMrH34TScWGRETusgMLd7EWdVfrL7vqE1ZrphNL3la+iJ
         g4defbrhVGn6nzpHQM81WEFAihmd8FvJXDaZAkEegrMXnWTWV7U/oZrtzqdgbv7Ised0
         Od/XDE5biI/GjzUR4OVobeA8lfieJuZxprrfHMCIxEorKLJyFCYJgeJ49k54OO3ibgSw
         MkBkVo94msp6DPyobdkt6ochl9Plgo+zneOBGXlQGruY4ZhLohX0v3tevRyaQVipamJr
         hP7O2CXdfLrTgxQHLjOznsz7UEfxXMoboTZik7vN5RZ5Bs1loBJuxW8D+uZ8dpdKLqbH
         FW4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490275; x=1797095075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
        b=Szl329SeNUPUSFUvNku1eAlgeS9gJvvD8uzsi9tysa+Ic8j+ugtu2Px4Vc6FS6gcNL
         O1/aabtfiZvW4UJs+5qvG/U4G2B4P5E/BwS6ieZDVRz2x74GMhfaeDNvkdNyuugqNHlb
         HosfOI8dghS7sbgrRrjtEZNTHWGtShY7yOHQL2nbEfv+x6gEihi6QHxRJHRO/TZ9bnKF
         Or1WXbl+fo+Dipln3IO1GE+/5PAv9atb7vZi0zaV6VJcjToNN5dcS0H11BMJd6WWDieJ
         rB/ymv1S0DGxSOpxtWWOREGDbTA19OS4AfUISliztGKx9h6j9Sk67eeL00DMcHfXj4/q
         Nh1g==
X-Forwarded-Encrypted: i=1; AL+hErGTpt+mERms77DJVqy9/SFCtClaZ2cdkGPAtEatCT20Ydp2i/uecPGP+0o2VeNA8Ke9cCR27pWaoEijGYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGIpeDrgx3gqsbg2fu9Z9vnFb6RbgMAcfe6khxk+6JbMPPRyLP
	P688sUXy4ebJPHQPavfGe+4ShKnZQndHjeVmfIyDKdJb19nPWv2O6Ygi
X-Gm-Gg: AZFdTZfZBhFBcUsxeSL+W+QjW89++9Gzy0CvgmnKAqzIW8rCGMiYld+yEogrW5VOxeJ
	mOwKSFeloneuQxVdrgseIyYQ2vR/vKuwB8bIICvJ6HOsdLKsOz2a91cc11E0XWEeKFvD1TdO3PS
	Y7IKkCzpSlCAlG7w/I9h7bNx46/uQ34cfIeh6ksJ9EZUeJgjbyzS4lXwOVZPhRknKAS3yLMLCMI
	g3Z7Pj5gLpB61vviAFOIP1FnRI3VnmXKueRjIGBHFetj6xWkYOFMYqtha4FUZsvUFBsye4xaagu
	nES1RTmlL8tdIp7XkvsuOTPd/EvV1+rzSJ4fGmihW8FDO0WFWPB1HlHM3hlGGAgHIP8I+UUQ7sX
	dfVoepRpFYpMp793nbbvVJbohnYXzBe6z5/4JQ7auw59pET/QqIpIvH2vwRlB+KZkJnEyXyuKbr
	b/KS7Kf5pdXU/z4i0A2bXh1jpDW1t8JVbjzV+FjeELrafXA0srB80pzR3uh40Dmn+T/jI/VTR0y
	h7WuE1iOO2B8SkHM0BIgna+Svc0XFSk7x5LPHqwnnAI8jp3o5W4zte2hrS1IxzI1sfhShWp1ijC
	ToRyuMazshHTNLme+8u3j9UttLp0b2kJI8QoN63tkA==
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr5093811a91.60.1796490274508;
        Sat, 05 Dec 2026 09:04:34 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm9270490a91.2.2026.12.05.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:04:34 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: Theodore Ts'o <tytso@mit.edu>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: skip gfs2_dirty_inode in PF_MEMALLOC context
Date: Sun,  6 Dec 2026 01:04:24 +0800
Message-ID: <20261205170424.3686244-1-r772577952@gmail.com>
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

When VFS marks an inode dirty, gfs2_dirty_inode() writes updated inode
fields to the GFS2 journal by locking the inode's cluster lock (glock),
starting a transaction, and reading the inode metadata buffer, assuming
the caller is not running memory reclaim:

	if (gfs2_withdrawn(sdp))
		return;
	if (!gfs2_glock_is_locked_by_me(gl)) {
		ret = gfs2_glock_nq_init(gl, LM_ST_EXCLUSIVE, 0, &gh);

When a filesystem is mounted with MS_LAZYTIME, timestamp updates only
set I_DIRTY_TIME on the in-memory inode instead of writing metadata
right away.  Since commit 0ae45f63d4ef ("vfs: add support for a lazytime
mount option"), dropping the last reference to a linked inode in iput()
flushes I_DIRTY_TIME via mark_inode_dirty_sync() into ->dirty_inode().

During memory reclaim, tasks run with PF_MEMALLOC set and shrink cached
dentries via shrink_dentry_list(), calling iput() and gfs2_dirty_inode()
under PF_MEMALLOC.  When the inode's metadata folio is no longer cached
in the glock address space, refreshing the glock or reading the inode
buffer calls gfs2_getbuf(), passing __GFP_NOFAIL to __filemap_get_folio().

A PF_MEMALLOC task cannot enter direct reclaim to free pages for itself.
When free memory sits below watermarks, that __GFP_NOFAIL request hits
WARN_ON_ONCE(current->flags & PF_MEMALLOC) in __alloc_pages_slowpath()
and can loop forever once reserves run out, while locking glocks under
PF_MEMALLOC can also deadlock with the distributed lock manager (DLM).

Triggering this requires a GFS2 filesystem mounted with MS_LAZYTIME
(CAP_SYS_ADMIN to mount an image, or unprivileged file access and memory
pressure once such a filesystem is mounted).

Return early from gfs2_dirty_inode() when PF_MEMALLOC is set on
current->flags, matching GFS2's existing PF_MEMALLOC guards in
fs/gfs2/super.c so opportunistic lazytime flushes during dcache reclaim
neither block on glocks nor issue __GFP_NOFAIL metadata allocations.

Fixes: 0ae45f63d4ef ("vfs: add support for a lazytime mount option")
Closes: https://lore.kernel.org/lkml/CANypQFYMFA8zM_PE+0omF7neUmXFJ+iHJLxpkAhWgsx_6ObCcg@mail.gmail.com/T/#u
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/super.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
index 04bb4cf787d4..3ec6599a36e6 100644
--- a/fs/gfs2/super.c
+++ b/fs/gfs2/super.c
@@ -497,6 +497,8 @@ static void gfs2_dirty_inode(struct inode *inode, int flags)
 
 	if (gfs2_withdrawn(sdp))
 		return;
+	if (current->flags & PF_MEMALLOC)
+		return;
 	if (!gfs2_glock_is_locked_by_me(gl)) {
 		ret = gfs2_glock_nq_init(gl, LM_ST_EXCLUSIVE, 0, &gh);
 		if (ret) {

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

