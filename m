Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638001;
	b=339lUGplgMRH0zq+9zmmVs8/ht3nHpla9IPk5Jx8mtJb3tc3dsEd1Cpfd23YWFmBrE2Y
	 Rbf4eCE4aqCvoT/5GaTkjESi2XiFf253IRdaDXI1UxDhemXMi3jFm+bcnnCxPMUmVupwO
	 TxgLsWdpIbYez71mEoPF2pUFNnzMUQVpYRejGZpHq81094LllnpbE+CPauQYqpAM2ueSv
	 s5Phq979/+nBku7QWEulRFrRVuirqQoEkiosgbEt3ewgQw1zy5XhMCZD4MvdZv3P/PjjG
	 oqySJlxcmayEZq6lGlcuZh8X7/uFI1Q8XKQu9wIDveTEEUVlzsdj8It/GVkjgNsA/SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xcZyQT4doEqFCeIEsGtR8On9gGosYKKVZFjIVXRNl+g=;
	b=Hc9PMt31Xk0W6LmR97S/vx1tH8HYTvOCnYHwZfUuOEt2wYjlInskDQ/TLabukTLcu0da
	 hbXLfD61G5UP3zH6qcBjPrjWtXENpvNGvlLYnqLz/1qTIky7FO7WT05wKZ0c6JUCo/ehv
	 kZH03FS/tSN3ZlodZnIHOCIotS+fvSyyxmBTQHQuASW0/WX2pSxVHkxqxG5o2niXi9SS7
	 vBgtbIVntNCYGlidtTRz/bvD+lwao6zXubMMnTrH+xnAvBgzoMpAWNtHdUzG92ley5IdV
	 vNHYdhUFY2/HJ3pjuYipOM/LiK9OhQdj93GJgqiM6L7aPpiEEv9mQY9QsoHeowZOYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdrx2OZE;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA04606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdrx2OZE
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so8559888eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798638000; x=1799242800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xcZyQT4doEqFCeIEsGtR8On9gGosYKKVZFjIVXRNl+g=;
        b=wdrx2OZExu/9MFv47bNWTf9B06pveuksWIpwE/c8mBaccFOQTbNDFM00kbZZYTiMTy
         kDTc9SSZ0X4/cGGMGUuRPvW6ryhCCMbZ3ZP/5QkFyycBY4r1hL/mnGOV+hD3/Ftftg/G
         eAOAk47aEWYNiWKxew8sztrNkBxpc+BQwPWTEfpuo0VlV9EKihjP2fepaUqALj6RyHvK
         ZMy3gY0fIgzzN2E80PWP9P4bBMRwgjkSEwzjZ5Xeoh8ZrQAd/LMcR82PoOlQ1U0HA1Bl
         0E6W4oBiTRNxl+loLLzlJD9SPXBSC3B/Zp0E9HTOt+7CTIXtU3ZPSrpmbouNwnLj0WPI
         4vdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798638000; x=1799242800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xcZyQT4doEqFCeIEsGtR8On9gGosYKKVZFjIVXRNl+g=;
        b=KHYJaUmEw9ZZGSDj8NeP+D0qNdW68igFyIU2+HA4aG5EzTy/Jtn5YzXcaGpOLPwhYU
         NUagKbzvCwjbn+uRohAyquKsnwlCOk3mpnZnyyR1yQnK5HikAJL2sb81k2EDsGc9A7tc
         j7TiZDpm6saqzNOIQzM6hjOisvkgzXDOERHyp9R0K/+u7b4DVaV36j0hiMJ49bhi+Fs4
         4Uk8OtVmKQZkQKQqt5z2F66wvoxfY4IWyhGf7VjR/Dmt00wqMKedb2yVqpHv5jQNk+2F
         NTr16Y1HcGOXf/rWT0xIp8Sjx3+k4UYBGyhaANuyekA0gKM1O6GqpVugDPDlXsptkL7d
         hDlg==
X-Forwarded-Encrypted: i=1; AL+hErEeHtL3VeuMwkH3MhiP4faVZHhwjWqK2K7mhqlYqyyDGn9To8nGFeqwul5k+g1RuW/NS7E+eozxvabV5Yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe2RjHhfA/0WU75bSpFbxc5IjmfaIaS/0nyvBCv1sD8+xlSAzh
	Bpm/ta5iCgDw5DV/Jae5OIaPWgn0d5CmLPjOZfnPkmQskQJvUqJmOuxz
X-Gm-Gg: AZFdTZeQxXL3IXAccQrm8egAzPOyuk93dnxEwpjjBJ8RPFp7ftVqhDLoeAyLM8WG/HX
	qeQzIh5fFGi1y6GrgzsePlO8+d+GxXuMs5hUG8kEWLhnfRW5ddmKqU8wGJsoMHgAtIM81CdZYAc
	LtFPf90Iod2ZDXAR5mwQgrmbsNC2z9cE7YIKQh9fXBOQtWMRkZS7lLuz1vQxUTuptn/4npsoGQf
	Np1SknJnM1Cx/xErZVnBJpy0wQneqvbmYE0bH7lj4a3XbDX6ulyQa1z+ILch7aZlvN/KHHAtUGj
	4N7Fb8DuFK54pR3pexOwuKGNpMaEJvoOOhsqnm3NiO5WeZOKEP9YH4J3ef6t+guU/YCIg+PGBJ9
	k4Cu8/f7b0I2W6mDyX+beKfTCf3+x6wOzx26z+zY/V98HGzcK8b5cJo5/2cYoa9xiboOv+8vPhq
	a1DLUAetBuPDLDviCniBCDWDAcKg4e5F+S71Ros9H3xqh8iF/TaqyWbCeSNDaEqZ7+9wYfM5TjN
	xTW1nyUF6MKoCnuKe1P5FFU7DF0wtc3OTjmqSFFcFWMZpMgHVJIIiMgspZ35O+ezXFF/yT5JZJy
	QzckfhmBh+/qulHYT4eAJvNNTY86Yzxc3z1p+aXMrw4RBwb9ed+GIhgNnh8r
X-Received: by 2002:a05:7300:3b1f:b0:38d:2e62:b835 with SMTP id 5a478bee46e88-38d2e62b90bmr25119871eec.24.1798637999578;
        Wed, 30 Dec 2026 05:39:59 -0800 (PST)
Received: from Hruday.lan ([2409:40f2:2081:9cad:66c9:453d:49a7:f53e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm70569629eec.11.2026.12.30.05.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:39:59 -0800 (PST)
From: Hruday Rao <shreeramrahul94@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R . Howlett" <liam@infradead.org>
Cc: Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hruday Rao <shreeramrahul94@gmail.com>,
	syzbot+caa2ebc5f1f594970675@syzkaller.appspotmail.com
Subject: [PATCH] maple_tree: use WRITE_ONCE()/READ_ONCE() for dead node parent
Date: Wed, 30 Dec 2026 19:08:28 +0530
Message-ID: <20261230133828.12486-1-shreeramrahul94@gmail.com>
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

KCSAN reports a data race on node->parent between mte_set_node_dead()
and ma_dead_node() when a writer replaces a node in an RCU-enabled
maple tree concurrently with a lockless reader in mtree_load():

  write to 0xffff88810493bb00 of 8 bytes by task 3643 on cpu 1:
   mte_set_node_dead lib/maple_tree.c:305 [inline]
   mas_put_in_tree lib/maple_tree.c:1652 [inline]
   mas_replace_node lib/maple_tree.c:1667 [inline]
   mas_wr_node_store lib/maple_tree.c:3276 [inline]
   mas_wr_store_entry+0x3c1f/0x5ac0 lib/maple_tree.c:3606

  read to 0xffff88810493bb00 of 8 bytes by task 3646 on cpu 0:
   ma_dead_node lib/maple_tree.c:505 [inline]
   mtree_lookup_walk lib/maple_tree.c:3049 [inline]
   mtree_load+0x3fd/0x600 lib/maple_tree.c:5822

  value changed: 0xffff888100b7f70e -> 0xffff88810493bb00

mte_set_node_dead() stores a self-pointer into node->parent before
smp_wmb(), and ma_dead_node() loads node->parent after smp_rmb() to
detect whether a node was retired while the reader inspected its pivots
and slots.  Using plain accesses allows the compiler to tear, reload,
or cache node->parent, breaking LKMM pairing guarantees for the
barriers and triggering KCSAN.

Use WRITE_ONCE() in mte_set_node_dead() and READ_ONCE() in
ma_dead_node() to mark both sides of the concurrent access.  Keep
smp_wmb() after the write and smp_rmb() before the read because the
ordering protects subsequent writes reusing the dead node (e.g. via
kfree_rcu() or mat_add()) and prior reads of its pivots and slots.

Reported-by: syzbot+caa2ebc5f1f594970675@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=caa2ebc5f1f594970675
Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Hruday Rao <shreeramrahul94@gmail.com>
---
 lib/maple_tree.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index f7f51f1b40d9..d3939ad96eed 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -302,7 +302,9 @@ static inline struct maple_node *mas_mn(const struct ma_state *mas)
  */
 static inline void mte_set_node_dead(struct maple_enode *mn)
 {
-	mte_to_node(mn)->parent = ma_parent_ptr(mte_to_node(mn));
+	struct maple_node *node = mte_to_node(mn);
+
+	WRITE_ONCE(node->parent, ma_parent_ptr(node));
 	smp_wmb(); /* Needed for RCU */
 }
 
@@ -502,7 +504,8 @@ static __always_inline bool ma_dead_node(const struct maple_node *node)
 
 	/* Do not reorder reads from the node prior to the parent check */
 	smp_rmb();
-	parent = (void *)((unsigned long) node->parent & ~MAPLE_NODE_MASK);
+	parent = (void *)((unsigned long)READ_ONCE(node->parent) &
+			  ~MAPLE_NODE_MASK);
 	return (parent == node);
 }
 
-- 
2.43.0

