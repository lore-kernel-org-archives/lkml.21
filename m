Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682392;
	b=xwOumIlJ9mpLGm+pKeOO96eArulT7aZzS3iJDgo4yEr4Xp7zjvNIkj8u82w3sEwWK78+
	 OiFi0azm3BSDMgsLARPJe1WHHTbS7ExU48e1cnebDfSCykWp6ZZWQni7Kz6bi8odH6uTD
	 tHRW5UrdCl2z0FGymJUvJBLaOxWZPAJR/fx3x+AUUk1Z6pGkNZgQ+MNgP0bRT884S3OSx
	 fDK4g2kzwzXE3wUme/xM09WSJvL5mUmQzyEEMSGztCnc4KCjR78bss15TP+MoPoLXOOLh
	 RbXvffxYo7d6TGlt3ooDD8bHDzBerRl08858gZnkzrFopatVpLhRVuLPS76VdjgMkVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
	b=VozLyUucLL0og8j08M93uq/2/R5ltO74Xcn28aeX13Qe0c/w9vcas6BYnyJz2y2sFjnU
	 sTEFheVkw1BpLDQ5DYAGZyK4r820DUD8/OgVP7L47NxCm8xxPvasJb9pkYcuDYDoYaZEN
	 9OXwCnElHF/y5PJYSuhUO4sCd+S3kp4hJJIBbgsfSS5EnUomMABaPeQkrJNptLk6A0cze
	 jVOwc4b7hrqVbvpxPvOrDPk7LmOJLYKXTV5YRqjeC+JrwwJTBTjWKuIa3FmGFcdj5BfkJ
	 sOZp9tdD//CFahrS+lt0DMuy0nIjLAWLqYzgTZiqHH+hJuD85a4y3j3nmicX4gVTRwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F4TmqD/B";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DD0606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DD0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4TmqD/B
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55eafee7931so109828481cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798682391; x=1799287191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
        b=F4TmqD/BUO66daNy+wWCD4E/L6fME90vfRM3KjkYav6dYBYhYA0ImBWHwBwxovEwBt
         NUMwMQLok5v0jH5if1TZJyznXO3hs2CHCqqqv3gicvcGDZdafFH40pJhP6KwPUK1CJoS
         8Ct9LVaYY59QkgSUNSfJH1yI+GGIKJEaiTkJzUyz+xyBPuIbE0NmnfEDvGl3A1Fc2HEA
         raa+fsZp79J4ELgeEQ54j41C6vG/+GHj2Ko+xCsHUakMdhOV/CGF7Smkki5VcD5GUnem
         Opfd4ahDDv9ZwIOXrlAPg+EelLsotmXMzr9fKZyB7EAfcBQBJc2VgGiKMdB9ioas8iws
         pZhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798682391; x=1799287191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oP+KmYy1/fS8mW5LDUP++0/GTkCh3KWObANfni+cBYw=;
        b=eGFJ0PmYora4jJ9ccSIaKdsI28p/k8xTfcdH/H6++RtVFe8sBkmXmNjjBBdx2cpqIz
         kh+KiC1HqdSgxC7dsyXITZmXockSuUwdNAVfazajin5DSacl1T59Ppe6fqMugOsQtOEc
         7owbcLBbOV/NCQ65Vb6X1wI37GsM2CvPL8pxuG8ypchPg5HC9NS6A5VrPjFJrb1ohOHE
         aEcWD3jIVy9yxsuLQ2YdCf3ripUxx6zbraIdvL7dIZYPj1+77BISHyi8DBJVMvW7ApAl
         a9PpnP+rujDwfiDIWMsZqHR9yWPmvjJATN1FjVvQJWcRF22bFXzySBwxBEn+CfQrvK/x
         BK1w==
X-Forwarded-Encrypted: i=1; AL+hErEVrgOTfO3bpCa5t6irpaoWb8Jy95czwYhO4HkohsNT679sMdSBO5/OQzY8amxrgE2rer10ydvDBCwePIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhBxcusthYKFLjbU/xqilv/m3CPU7L1KecJh0yQYEKQhqWMyPQ
	agd3E2y6Uo1BeFuNgXW9u2ODXBQKnU+Vj8nhqXaNrPXyZSNrHQRDJw1+1Unn
X-Gm-Gg: AZFdTZdmQ/S1Mpsf+eBIkYBD5xbZWlq0DvN7LSP+t7b/f57CFCXyMckXPq+OukT/215
	SDYRooGy1CVreIPqtQhiu0XvfD70YtUcOK4W1bIVddKGPSZu9OqqzbfOer+rKLsggx77OlDj/a9
	8K6OqzFoJudhZ8wpHcORAr9V8W/CB68zraqd0q4J4cyFAHtWxgvlxYCTLKW19s2jyHhNGqKcpmp
	InIxw3jRa2AcA4+g8oE/taf1WOGkjegQyljSbNTUTc+2WNRWImOTgfLJ5p8/9fsv7ducW6kpnU6
	Ri8lNA+1JGVE903hEnZR0Q4b5e6hbDzeJTaW23I+0Em/9augv9FvHh4vgXknAUdZw9kubdUe6KY
	0Ni+eBPECZIms0/Z6NMwiWE6Bw5lG0/0ldMcJgwgXNsRMa6XUHhaEdHjjKzD1F3VD7nzy781pEG
	gxEndhjRgHNimB/oKohBD1WZlCCLdFYPPMzb7vfPXNWzxaNJN4ANQ30YQG+STAu53Y24I9GE9ZS
	AK6ReOZ6wzfo452lkOZ/nKT49VB9kR80GHqmr/x/CDA4Rnzu9RmgjXQYToIOcsE4F1nlELfWD4Q
	CRlCjYWNMMhZF8580xhEu96do15SstMzJy/OVad4TbTs+5fRJab+xZJDGakAqYu7/YPM2W+w8Qt
	uA4iG/ATPx/LH/jpgTD0J0es13jp7tarZMrSRd0D/ZESrAVFRm8gpvwVe1228eefDWyptJeS6iM
	yWm+1J/OZSYfs=
X-Received: by 2002:ac8:5984:0:b0:560:288f:bac9 with SMTP id d75a77b69052e-5608f4c3902mr410115341cf.20.1798682391420;
        Wed, 30 Dec 2026 17:59:51 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5621f45ad18sm143993041cf.1.2026.12.30.17.59.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 17:59:50 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracefs: Delay adding inode to tracefs_inodes until init succeeds
Date: Wed, 30 Dec 2026 20:59:47 -0500
Message-ID: <20261231015947.81987-1-mhun512@gmail.com>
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

tracefs_alloc_inode() adds the new inode to the tracefs_inodes list
before alloc_inode() has initialized it. If inode_init_always() then
fails, because security_inode_alloc() returned -ENOMEM, alloc_inode()
calls ->destroy_inode() and then i_callback() directly, without waiting
for an RCU grace period. The VFS assumes that nobody else can see the
inode at this point.

But a remount with uid= or gid= walks tracefs_inodes under
rcu_read_lock() and may still use the inode when it is freed:

  CPU 0                                 CPU 1 (remount uid=)
  -----                                 --------------------
  alloc_inode()
    tracefs_alloc_inode()
      list_add_rcu(&ti->list)
                                        tracefs_apply_options()
                                          rcu_read_lock()
                                          // finds ti on the list
    inode_init_always() // -ENOMEM
    tracefs_destroy_inode()
      list_del_rcu(&ti->list)
    i_callback()
      tracefs_free_inode()
        kmem_cache_free(ti)
                                          ti->flags &= ~...      // UAF
                                          ti->vfs_inode.i_uid =  // UAF

tracefs_free_inode() used call_rcu() and covered this case too, until
commit 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing
freeing") removed it.

Add the inode to the list in tracefs_get_inode() instead, after
new_inode() has succeeded. Initialize the list entry in
tracefs_alloc_inode(), so that the list_del_rcu() in
tracefs_destroy_inode() is safe for an inode that was never added.

Found by fault-injection testing and confirmed by code inspection. The
KASAN report below is from a separate reproducer, which creates tracing
instances while failslab makes allocations from lsm_inode_cache fail,
and remounts tracefs with uid=0 in a loop:

  BUG: KASAN: slab-use-after-free in tracefs_apply_options.isra.0+0x51f/0x590
  Read of size 8 at addr ffff88800a10eb70 by task tfsrace/129
  Call Trace:
   tracefs_apply_options.isra.0+0x51f/0x590
   reconfigure_super+0x1ed/0xa40
   path_mount+0x1822/0x1fc0
   __x64_sys_mount+0x210/0x270
  Freed by task 130:
   kmem_cache_free+0x1d8/0x390
   alloc_inode+0x13a/0x1f0
   new_inode+0x18/0x180
   tracefs_create_file+0x9b/0x6b0
   trace_create_file+0x11/0x40

The reproducer uses a test module to widen the race. It delays the
remount by 2 ms after it loaded the first list entry, and
security_inode_alloc() by 1 ms. With this patch the same test gives no
report. The ftrace selftests in 00basic, instances and event give the
same results with and without the patch.

The patch, the reproducer and this changelog were written with AI
assistance.

Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 fs/tracefs/inode.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
index 5020365ca..29ee1da77 100644
--- a/fs/tracefs/inode.c
+++ b/fs/tracefs/inode.c
@@ -40,15 +40,16 @@ static LIST_HEAD(tracefs_inodes);
 static struct inode *tracefs_alloc_inode(struct super_block *sb)
 {
 	struct tracefs_inode *ti;
-	unsigned long flags;
 
 	ti = alloc_inode_sb(sb, tracefs_inode_cachep, GFP_KERNEL);
 	if (!ti)
 		return NULL;
 
-	spin_lock_irqsave(&tracefs_inode_lock, flags);
-	list_add_rcu(&ti->list, &tracefs_inodes);
-	spin_unlock_irqrestore(&tracefs_inode_lock, flags);
+	/*
+	 * If alloc_inode() fails after this, it frees the inode without
+	 * waiting for RCU readers. tracefs_get_inode() adds it to the list.
+	 */
+	INIT_LIST_HEAD(&ti->list);
 
 	return &ti->vfs_inode;
 }
@@ -248,9 +249,17 @@ static const struct inode_operations tracefs_file_inode_operations = {
 struct inode *tracefs_get_inode(struct super_block *sb)
 {
 	struct inode *inode = new_inode(sb);
+	struct tracefs_inode *ti;
+	unsigned long flags;
+
 	if (inode) {
 		inode->i_ino = get_next_ino();
 		simple_inode_init_ts(inode);
+
+		ti = get_tracefs(inode);
+		spin_lock_irqsave(&tracefs_inode_lock, flags);
+		list_add_rcu(&ti->list, &tracefs_inodes);
+		spin_unlock_irqrestore(&tracefs_inode_lock, flags);
 	}
 	return inode;
 }

base-commit: bc0a931e0dbc577a668a14e7fa02e261e81bb42a
-- 
2.47.1

