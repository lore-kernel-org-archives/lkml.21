Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590648;
	b=iRs3VOw3LDZ68FeeS678UG35gKACDBc1aFhfUINjnW2WpGCJiGa4dZAWZSziyisigPwn
	 kVOYh6NFc7P0SIXx2ha0SWQsSPKuwZtq6OBPLUAIFC4MfAMaUmRRlmGt8XttxXxW2g/t8
	 jUC5AANrnP3QbjvtGayWDi2YYrsNm40wM2wy+VfzyeM+qTfuNebqAqNKF/pP4m+/rjdEa
	 kL7+ug7CKQxxHzCvheU0PfWFGKaRUzIouzukddlVEDYM9TFvFUAnGz22DbPcOYCfAZYmi
	 JthhMCtyUq0l+dGeYbSIqHbpGUOfgCOpk5rNDe+OVj+7Zf8D4ybdDPZgymnFS7P1UFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vvD1RjNiFrlveO4/wY5VDbB9t4JfkgiAQdTgrzVBB1c=;
	b=MN3/sUpMrLmQXRwzMuTeTUP2HBqi9H8pLx5zvs4LcCJac5qaZEUubwRSRQ/9I9rUFeNd
	 U5FWgBQBv+WsJ2ZWQOGvRnSsWPLthOKNkjXeos+ubj9BUOJZZMbxCWU+AyzKDID0tpUSr
	 x/gBwlROsftJCB+InIGT79ZznXTAG39Kdbcz2RxqFeBZjcRG8qX2zZ8fLCkFQt8ouXjJ9
	 y97wnbRlmZb/2kHMcxq2qIBn7CuL60OievsYpFbbjPFKnxt0SClQyW83VVvza3MKfQFSy
	 NH9o8+BYCfRDXthhrqoBsQWbmPfft0NoP3FHoyv8fhT+LzBR35oX4e34lkAEQ+miPRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/wWt88q";
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE07606A6AC
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE07606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/wWt88q
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso454915eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590648; x=1798195448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvD1RjNiFrlveO4/wY5VDbB9t4JfkgiAQdTgrzVBB1c=;
        b=N/wWt88qENXkwX9nisOf1DwkTHgRBFvax11ntcu+eHV43UvCUFiTVsYGxuzcE4rGRc
         vZx5Q5w2dweamEghjR1dpJUy7oN73ITvLWgIUT3qxT/795LtRPvNsatYDbmumJmQ5jt+
         lTlfDxS62+J6KbZwS6sQWJ6+MQXDw+8TWTi6c7qlvdjWX68hdb3bRBo/AO1DZt1fCZnB
         U0iBU/HzggpT6DoE4Ue8TFzIbUtWjNvhLNK2d1fCe7P8JVXNTlPCkNAPhPz3pswMAhdY
         fn3pY56R72YSjWZGfEmE7sZztGwEvlB3elTxUXqX1RUDnWKEO29q0kOGY1w5O9Hpr1gO
         rMkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590648; x=1798195448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vvD1RjNiFrlveO4/wY5VDbB9t4JfkgiAQdTgrzVBB1c=;
        b=P7KVBdZz2EIt/rlFSKhoMwwwgbb9LWgkDuPW8ZiE2GL+vT3GriAS5yON0BJ+Oaqj2g
         JSrnIm92LZHxncju0rfhBxz77z+OGwTxACyDl0QtEFlc9BZrr/EKCVkY97AhuoCG9OML
         ondo1M3lBNAb1H+14efrN3b6Oichzoz/d2tYbhFpGy2VGCkGMNM1HT0aNM57TCqbyUbT
         KTs3KzWK/2AxUXISYuV7+Ovvw+I1E0RZ3zzB+0c6fkzi85UqIflPE/fKln0r5iIPDkKQ
         GPZxwa5RGnd7ImjSCb3HXM0GEylYzFxXy0UHjZAAjVuKSsKib0H+7NYNCDOMBaEkkxN4
         qAfQ==
X-Forwarded-Encrypted: i=1; AL+hErFCsNvRKJX5sXA2Pv9BBZC/jcB51a2fOTuBxL2fTCJWK+tfMLrLwl2VL/4e+1YTEfN2dQOxeIgFpY2L0zo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8gVIWRSTOv1sFvDqwmW5ehM9vnEXlna4/y7kbqr0fo2YiciDR
	I4Vz8FTCB30RUmmXAsv7CgN6uKAusOoTFLTqGdLfLvOiiSQdiTNIN9+P
X-Gm-Gg: AZFdTZcUfrsjhw0CoglRY6PIAmLN2PIn7HpZi1MCi9PaJQ15vb050/PXPvwsCT59S+h
	4dXNQau5OjRnUi47GjDy021Ma1iFYJiRlmQxfATPCSQNx12Hj2K25bYGlBE/iWZI8DXXyfCasQL
	3s9WFmxV5jpYS1i1gJ/CgTeZ+Qv0Cs3+Mbm6Xncb5a4JP0qOGKVA1YASKf2X81Yq+0+GmSi/TCG
	s9sgBgepMblhRJWEXZkK2X7kFgW6lKpFaRRkXnEHjfmNps0UlxXO9DgI8hhd2zXa6CCaxIYF9bG
	x93XjEOJgmNW48h716LTxTxVcNKFvrAlCigAbqZ7YF5L7HEAgYkuu2i80p33HespsQaUZzJjyoj
	KsKHfjLFwHX8+M75MGDnUz3NHKbgVeNz1gSqMmNN64lf6bE5TQfaBm8nkJWGFC0crOvm/G8tax/
	9QXotTL0xrlBaretwyaC5QHwMXd9jBCYCh0TmtxMDi3sgniKpYyQ8JQWsMkdvZA8QwC9LmyuZIx
	GMD0LZutP1z/dxMtKua5SJ1UOkQ1bi/yS+7EH2H6WHwq81IN40Xn9IFilgXmae9vIlLGvMuzjDn
	dJjJn5SXxIFQPFGfVsyDf8C07CspYjjAQ4zm3uMEz+E6Spq+CzmEdH+X11lpi8vy16022IPUUDs
	qWZpP6eqKNM2ErJ5CuN59wVYS1G0mD/vOhl9l/6hsvlTpbZr04kfsEix02G0oaFCBtuVBx2T45A
	Qoof7U
X-Received: by 2002:a05:693c:8808:10b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38a725fbd40mr4777412eec.20.1797590647332;
        Fri, 18 Dec 2026 02:44:07 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:07 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 03/10] filelock: block new delegations after a recalled one is removed
Date: Fri, 18 Dec 2026 10:43:48 +0000
Message-ID: <20261218104355.47010-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

A VFS operation waiting for a delegation can see it returned and
restart, while the owner obtains a new F_SETDELEG delegation on the same
inode. The new delegation was not recalled, so the operation can keep
waiting for it.

When a breaking delegation is removed, record its key in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Computing the key may sleep, so generic_add_lease() computes it before
taking flc_lock and keeps it in a new file_lease field, fl_deleg_hash,
for when the delegation is removed.

After a recall, F_SETDELEG on the file now fails with -EAGAIN for 30 to
60 seconds, also for a holder that returned its delegation at once. As
in nfsd, an unrelated file can share a key, and a user who causes many
recalls can fill the filters, so that F_SETDELEG fails with -EAGAIN on
other files too until the entries age out. With leases disabled it
still fails with -EINVAL.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 10 ++++++++++
 include/linux/filelock.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 502d2ce2b35a..c812316fe207 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1640,6 +1640,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(fl->fl_deleg_hash);
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2055,6 +2058,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (is_deleg && !inode_trylock(inode))
 		return -EAGAIN;
 
+	if (is_deleg)
+		lease->fl_deleg_hash = delegation_hash(inode);
+
 	percpu_down_read(&file_rwsem);
 	spin_lock(&ctx->flc_lock);
 	time_out_leases(inode, &dispose);
@@ -2104,6 +2110,10 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (!leases_enable)
 		goto out;
 
+	error = -EAGAIN;
+	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
+		goto out;
+
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
 	/*
 	 * The check in break_lease() is lockless. It's possible for another
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 4131599a14cb..ed07ede323df 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -150,6 +150,7 @@ struct file_lease {
 	/* for lease breaks: */
 	unsigned long fl_break_time;
 	unsigned long fl_downgrade_time;
+	u32 fl_deleg_hash;
 	const struct lease_manager_operations *fl_lmops; /* Callbacks for lease managers */
 } __randomize_layout;
 
-- 
2.43.0

