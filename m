Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088111;
	b=ScpqE+zKX/NIFYgEEnnJqVUKZxdUfzvwZ1u3wpp2dxl7aoiKRMB/ZymL8l61rDom/n1v
	 m0OKz2AaJ+6YfGVJGcGLgDUIul/FJ49Onw1bGJVw4FbmZXbw83deQim0MUnFy0lQygI55
	 PCTA/FEOgWBx3IJGJF9qxztbex3KrGhvh/Q/FJYTcyjivBOGLMBM/8m3qAp2XHijBWg4n
	 4hVdlYnBaX+gby+N7jDEM4dbCqGe4uZjldvWo3zIqk6KBWNsF9h5PLDxTBTyuLz+rQq3X
	 SnIX3GBzymQyWVm/uzbDAmDm8IwqyiuUy0qsTtQ/VLfqJW5JaDopehOXGuo5wiVPzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Skd//+CPRUn34aYcqTLAeScnxt7MBuDoUCUqXJhqVo4=;
	b=Wwb+FypT6SJu5nMlerhb9AUpwFgHP/Sg5cBHb9ofYvplHgT/9rOyyMFyg0B+Yqdkrc97
	 Q9rYtvEcP6qURdFYDOMGHRQZVWXWUoP+KTEUVsw5X5bBX7dZZc3Lbv4A0zm88jaBkSdjv
	 r+9bEbFDGYVLl6BDk/yUWFfnfQymzaQbY5Ne/4YjNBwzh+pz5AwozEk2KVcEP75OI9En+
	 yVnXMnwT6lXwWRgrp3TyHogxDP0Bdo6pzfn1SHgi5Qx90jEEqRDWyWyTjWZca1Z5uxABH
	 mmDV4sellPcPYxJBTgk6aLiEKdzRKFp8Tln5zmNA3AxcwzyzymYzCM+4QiqVo+/WiMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zz0lYP/c";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0083C606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0083C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zz0lYP/c
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so1642964eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088110; x=1797692910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Skd//+CPRUn34aYcqTLAeScnxt7MBuDoUCUqXJhqVo4=;
        b=zz0lYP/cKgnRpUm4CKtvC7ZCXfvhgdqf2Q0CNXSGFWTGB9G2NS2OZHdCT3Ryb7KsTc
         iGmGcyWZM8U4lu3vvWV6fMAOWvvRFRQWWYYL9IzIgmt0aKWjbH+CT0rFjRxbndc1HoR4
         MyIxGrGMiXn3lUQR6mSDINJHnzAzCji2TbCRoBvxFcpIhtCsHMhVTFPOu6NOAKUALEqd
         KNa3PGyKqjzENH8Jndl4jGudNtXqOwvs+77D6NyGkW749l94ak80hWJ4ZqY8d1spBp/4
         b1Fm5BEoxXcbDJPThQJjjey94qAl2H2hfz0SmJ6ujdv+8bQPauvG093kGtXHJdzcGkLQ
         gjNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088110; x=1797692910;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Skd//+CPRUn34aYcqTLAeScnxt7MBuDoUCUqXJhqVo4=;
        b=Duppr955ecdkLdyRsgXub4MzQ2ZLaCyBiX663JgnrEy6M2hH2cKh6OY7mfVnyaIMPR
         VTXTCLh5hFx/L2e5E0NEuYec1qc29wYY18S6j9QM/VnL2rkzrUzEIfxipTokFDxXnRsE
         rfY40JP1NfgPlO8l0QVPtgMH3uHtUwx5OOj/Yxl2gxM+DCs+AhUuVwqSgroWHTCguC6y
         +ZWC+GM7o2iyxZhm9Rp0C3UPDn/AlCkCNyWnR56AN8klUwsxNijxFS4jpYXjJHkP+j00
         Ji+yy9Mvzh14jj+BzGnyM1mJUFcaKttLUB5Px/Bpk+2a/pcasWVpWs6B4Mtg0QXHt+o7
         JzFQ==
X-Forwarded-Encrypted: i=1; AL+hErG8ybPPS0kjJ+qRjb+2KS1eeM88gXvGOccnt9vwqRBiAbA2KPlb13KsD69QoV8hdK9J3r3KDiziS7t/i5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKLOr+q7OHAyObgLhzLWanirrK4+F/KZa8cUvHTohiRwMedXVk
	MwzrkR4wcvm/Zuc1uaY8apTrP2W4E2kaeZtYbK8Es4h0Ml9zUMPbxx7LFPT9
X-Gm-Gg: AZFdTZdbKa0Un6jS91sq9rY7Uw5lIKwbTCMwVHck/xMuSxTz3sJKKxCBNvP0PHVmxg5
	nE8XliUhhA6FHSr1oi/v+pkefoFCjePd6BOZ6IHWecGzaO0n/jxcGdRxu+fgZmL6dSeYRQ+nRF8
	FfEdDgB+LmmnEWuuIsWd/D1Ia2LnXKHbFN2pHw52Zwb95Y3k6sI2lM7pofGLqXkaTdnk4vG5BmA
	KSQCAoAjjGWKYJZMZw4IYY9ao7dQOsxX9YcDxguaU4Q0XGz9E3HwqmfTmUNz5Do7VOGgQ2JjkO0
	hvpJHU3ltWFK6sz8PwXHVnhApWlrSQS6Tmx4XuTtV+RLtO5IH0OwJkI2TfX9X8ukTXoT2wEuQUz
	0xApSIDRIvMO3E9DQHXWguUMylStF0y5IaCkpz75YBFsoPqw9IU3mxPkmJpI2u6xQl4IrWm+QN6
	ELomaPhTeeD6qlqhBj5pdOtE+VlX6b2NrAdlxPM+iZ2epklI1w+wwdSu3LmcQL0c+WfuHSn7Qcs
	fmU44RpE1EkN9x3B2qU5BuqI1BJ1QkBLJW99iVQxeFJ03my1iX2/UR2BbVNm7UBO0UiyB+JGtOU
	vpc07wkVJB5x2TPocHnSfm2iO5B2sPZ4C3L4apyUwEXIqdHZEmsFH9+FvvxmcWZj/5o=
X-Received: by 2002:a05:7300:b091:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389f454d61fmr2005159eec.0.1797088109340;
        Sat, 12 Dec 2026 07:08:29 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm7654105c88.2.2026.12.12.07.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:08:28 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: "Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: maple_tree: mas_prev_setup()/mas_find_rev_setup() can return a node pointer as the entry
Date: Sun, 13 Dec 2026 00:08:25 +0900
Message-ID: <20261212150825.178168-1-malhyuk97@gmail.com>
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

Hi Liam,

While looking at the reverse-iterator side of e8a71f284ba7 ("maple_tree:
fix rcu reader NULL dereference after the tree is emptied"), I think the
setup functions have a related issue that the series did not touch.

In mas_prev_setup() and mas_find_rev_setup() the walk is done once and
then the root is read a second time to produce the entry:

  lib/maple_tree.c (current master):

  mas_prev_setup():
    5288	if (mas_is_start(mas))
    5289		mas_walk(mas);
    5290
    5291	if (unlikely(mas_is_ptr(mas))) {
    ...
    5296		mas->index = mas->last = 0;
    5297		*entry = mas_root(mas);        /* reread */
    5298		return true;
    5299	}
    5301	if (mas_is_none(mas)) {
    5302		if (mas->index) {
    5304			mas->index = mas->last = 0;
    5305			mas->status = ma_root;
    5306			*entry = mas_root(mas);        /* reread */
    5307			return true;
    ...

  mas_find_rev_setup():
    5613	if (unlikely(mas_is_none(mas))) {
    5618		mas->last = mas->index = 0;
    5619		mas->status = ma_root;
    5620		*entry = mas_root(mas);        /* reread */
    5621		return true;

mas_root() is rcu_dereference of tree->ma_root, and it is read again here
after mas_walk() already decided the state from an earlier read of the
same root.  For a lockless reader, a writer can grow the tree from a
single-value root (0 -> value in the root pointer) into a node-rooted
tree in that window.  The second read then returns an encoded maple node
pointer (xa_is_node()), and it is handed back to the caller as the entry.

This is the same shape e8a71f284ba7 addressed on the mas_prev_slot() dead
path: mas_prev_no_node() is documented to return "a node if the root
changed again since the walk; the caller restarts."  The setup paths above
do not have that check.

Reachability: I could not find an in-tree lockless reverse walker that
reaches these paths concurrently with a root-growing writer.  The only
RCU-only reverse caller is offset_dir_lookup() (fs/libfs.c), whose writers
hold the directory i_rwsem exclusively while readers hold it shared, so
the tree does not change under the walk; and the VMA trees never sit in
the [0,0] single-pointer-root state (a VMA always spans at least a page),
so lock_vma_under_rcu()/the /proc/<pid>/maps readers never take these
branches.  So this looks latent rather than reachable today, but it is the
unfixed counterpart of a bug you just fixed in the forward direction.

Reproducer (userspace model only, no kernel calls): a small harness that
injects a writer between mas_walk() and the mas_root() reread returns an
xa_is_node() pointer as the entry on current master and on 6.12.y, 3 of 4
positions:

  find_rev empty->node     ret=0x...1e xa_is_node(ret)=1 status=2 index=0 last=0
  find_rev ptr-root->node  ret=0x...1e xa_is_node(ret)=1
  prev ptr-root->node      ret=0x...1e xa_is_node(ret)=1

Proposed direction (your call on the exact form): guard each reread so a
node restarts the walk, mirroring mas_prev_no_node(), e.g.

    *entry = mas_root(mas);
    if (unlikely(xa_is_node(*entry))) {
        mas_reset(mas);
        /* re-walk: the root grew under us */
        ...
    }

or reuse the value mas_walk() already returned instead of reading the root
a second time.

Found by auditing the reverse-direction sibling of e8a71f284ba7.

Thanks,
JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
