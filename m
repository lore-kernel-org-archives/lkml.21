Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433666;
	b=0LgXZuzcO8J21/C6wCYdxL/uLIvEXFLcxrwzBsQLyzYifq9Fp233oepbxB7+QgVdZjzo
	 zAJ98jEWJYM1lquBHrHUYhTvVpRFUgPXWRhqW1zn3NhWwRaaxNclifjLrloeRorMJO5jI
	 ID/la1gIHvrW0cNG3H8ABwf7P/T/2PB2oFN4Q2mtaI1oPpqCwK5d8fTil68IY5MPJ/3Iq
	 6zrVtIFaj7+wL2jWbwo3V9h6vah3x+yxJ2H+lR4I7ujcbZ+UgqvrtDmMQZKKwka+iBLZb
	 BOxjdW6uKQ8oM/3R0N90b4lUvRj5cIjlCb+dXi8HNE2+Oln+V1vGmz0REJUfH7WJ/0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
	b=w2X0QWZMH67fEMgxw8fbGUQteP1O+KanEEb/a1A0r+a68o0n9Bkxn9aoynjiuT643584
	 9iZ/uKgG1BhK+zJRiVKrkxyWr37r2qTIVzmDNfvpjd64qMY5zt3OjnyRzmmNlPeA7NVZ9
	 y7RRY4ur/FxH5S+7jklvdd55xhCSFmJ5swirkguNVHrn9Q4tdryvsrS2O09dwwaDZsIiq
	 48d04zYEvELQwypdLi7uxDNmd8jy+uSsDnNhyWzuZnMmPFtGQhFhze/DNVUBOs+P9pYwr
	 3T+vjawcUwMbh+vmSvDV5danaMZ6djo1wwDu275N9f4E8pRxKkoQkfY33SAQowrbCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mind26rj;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EAF606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EAF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mind26rj
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso517695eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433665; x=1798038465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
        b=Mind26rj1KJba5727Gnda6A5PHPi6BNvANsfnH1jf91KBVXK3jWaNpxoLMvIfk7R+Q
         Hh+86Xo5rRhMs2XWB3D6GNMcVouUBE+Q+OrozJG4Yv22cOgoO3hw+RNKLGUqKTOnQmXB
         oBEPos9UMorLMhy+XtMKZKlrC8K5GAf5X2yZ/rkS5+EAY+h2iQiZOiBolBoD2BK2Lc1G
         Hriu6lqqUhqbeKH35EnbUgSpSydJa+0O43ZCsuTiWRhLv7dPBADwFPf/Jh8Il/EnNR03
         RIRk7iFuyDk4BW6dgeYaMAWe/R/AAxLWypCTlXMVy04OzStqNghK+fH/ATntewkDJ7aD
         6MEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433665; x=1798038465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
        b=N0PubyBQIzEH3z1Gl+Tfo7ycHCTYvV0E2N4kz09e1+HsrLw3QczTRZeVsMFC9ufG/u
         t7wQr0Z4aBUjk+jYCcF0hMlQ02js0hNgYVLmHqHofGQKhAC+7wkNim17UlRwPDwXXn8E
         Gvd5CQhugF8KwjpUsq9XLFpPWMIEL1NBOCyXDRpSHjeQIa4YC//YKdZpb9ZsR84FIVRN
         /SDmnGnNTKHOhyXOzIE4hkEwWjbL5t8evR8tuOQS5NKTVmN9R89AxXdfhdPUed/WDHcm
         8oh6GZujLa30PFBcnqVtFCjMG4GJjWMqfgsyTjRtDkNWqxT9haG8gwb5DglMO922wKHl
         05KQ==
X-Forwarded-Encrypted: i=1; AL+hErGZkUUm5vgoE8NYP++c7jRoJvoqqOLC0bHEC9zCYbd5Y7OIHfG8eaiRMWnTMBTcu5pgVwnRBsACoBOaYts=@vger.kernel.org
X-Gm-Message-State: AB4q+uECrbAMaGpiSL4fjWsBojXGje+0EjpBt3QY9LehS6q3WL0r4dXt
	QHPQPxTSU/GOL8D2fNySiwJLfg1NFuUC4Y+SULDscgnGKd3Y75lFiYEU
X-Gm-Gg: AZFdTZetv+O0jDWHsqMP3og1qZOdrws5GyLjvibzrdcb7UOwz7Wezp+OwW6iN1xqwah
	+9IhG7mLOizoDaK32NzmH54Uc/GCn2/nw+zvPtvV+qu8s5yNROlztPr2zBh8ewn/wsmo1AYBa+u
	H3Ynl0tRuJclNnzTeCX7/BgXCmefRZC0DP8+uR3qbEH0X1nobDKIsaM/gEKnxZur9H1RQPzAo0c
	jL4wTstQCTifJCA9k57JVpowuV4uHZt93GTven8xxtH8U3ENTLRsvT5JYyVjor1WpKISymYw69l
	Si05gqsDW9HCXItjFsAPQvt3ez/PGjiboDAqXGGbX/JZBR4wRUHhGq2SVFGTxZo2TC5HnIRU13M
	61U+Vf8KrMmUO/YrlAG3Cq2VanRYFjTPYOA8ilpyQfPjsB+CKEuJKVaVpo2T7Vm87aydsXm0hm1
	eMe89Q4vjG4fancFY5rjyAbA8g+EpZoyNaY1a55YLgwXYjiPcr8w8wZeDQJR5zwAUL9clSOTXFV
	YdbNWEM9xkuzWw6sN3WtqFpp8cVl3/VXbE9ErkgqqI3OPVlYiirlaPOdtqYMgYMI/PpkUqb0Hsd
	w6DYu5dqETVkVmyMxg/F+793CC4bYsyaflDmCJTBvQoCYbnR3bBxXPyg3e578joEG8xC3QdApa3
	nLsDMC8WBYxVrBJvlRvYmuU7P8UNQt/iv+JqYRzn/thWAtWwNP9xPSZ+XzVbw3/PRfLH3COUU8R
	V/YgUD
X-Received: by 2002:a05:7300:8b86:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38a5769f9b5mr3490038eec.20.1797433664714;
        Wed, 16 Dec 2026 07:07:44 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:44 -0800 (PST)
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
Subject: [PATCH v6 03/10] filelock: block new delegations after a recalled one is removed
Date: Wed, 16 Dec 2026 15:07:23 +0000
Message-ID: <20261216150730.96063-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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
index 61f33e70c873..1ea8a3809004 100644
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

