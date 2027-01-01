Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809643;
	b=DgEYDUTgHm+FD31y08k4GrR0sNqkL8dqX+4b5PQQT2fNwIL8rOlE4fGw3yLAhv2SVITS
	 45oSrcc2hGMUBodao3J90NLGg6dNafzwbPFYZiD1q8pQcmnieuPaVK0s8pry7j9+2V+Oq
	 G9wa3QMILkiejMILAHey8DPe0l16jJXaxLrjbkY/W6QxTmyHlOPTaXVdGBDhp98k67Xpo
	 fkJr1LzMEWxfXk+hvjt7IwLoqRu11DcpCsNJhWP3rx+wNLWtEniLD+LtT+a2066x7s7Ox
	 WpkDtigLR+M8DoJmlgQ3Hgl0QoaBtA621WRfoR0oQJH8LNZ71bnAvR45yX9Q+nUBVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809643;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g00/h3Ysok0riA25aB/R98G69wl4xPM6gIz6cey2bVA=;
	b=hc58QixI2gDBb8nYiff+xTCZJKio/hsGk6XPpBv+2YKv5v2oF4LS3HMcuIEBlP+L9TxJ
	 wzmPKxecVczNvXC/qxiDeqt9+crxuLSFqnEU92ZtZnasEnXXbhzh3jRr9fQVa8RjkF7jg
	 XJWAMYxLAmVbZ1OaxjFW7tDsu5cIUaTh/eHgdAjkKv7AMajuT1KtfA1eyHcJb40s7KTGU
	 x+qoroC0xrROBtmkRXG/MHC2Yapq4corgaV5QuPcE20STt7jqrxP+aRMlCXtszgV4EE2E
	 zrccxJdQNfxHHhIeloPZsKBgRpAyf/ip4as9mXSSYT1v8nFxrTkUFVOxcMZP2SKy6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VnwnxB+q;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF8606A31F;
	Fri,  1 Jan 2027 13:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VnwnxB+q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=g0
	0/h3Ysok0riA25aB/R98G69wl4xPM6gIz6cey2bVA=; b=VnwnxB+qFaBc+Ul4zk
	IPXzSfNW9auei+qOpXYH5XcZz5C5ALL/6HRVXKHFTUpm711FRaRVLZul7oH7kVsD
	H7gp3d7fsxHZAiFCkptr9NQvzm0+DqXYDbb4csZixxs3Z4TtNm1NnZsOHCCV0HzY
	7jrn1kRTDXZNeilXAbFEUN2rI=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3vyYHqDdrf_fwSg--.23458S2;
	Fri, 01 Jan 2027 21:20:07 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	kuniyu@google.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] neighbour: initialize pneigh_entry fields before RCU publish
Date: Fri,  1 Jan 2027 21:20:06 +0800
Message-ID: <20270101132006.3169464-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3vyYHqDdrf_fwSg--.23458S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw17Kw18Jw1fGFy5ur1rWFg_yoW8Aw1xpF
	sxtFWUtr47Jr1kuayvq3Z8ZF48ur1Du3W5Wry8Cr4jyayqk34FvF9agrW5Krn3Cr4vyr1F
	9FWagw1DJr1Dta7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ul4EiUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QfTJGs3qAe54wAA30

In pneigh_create(), a newly allocated struct pneigh_entry is inserted
into tbl->phash_buckets[hash_val] via rcu_assign_pointer() before its
flags, permanent, and protocol fields are assigned.  Because
tbl->phash_buckets is traversed locklessly under RCU, concurrent
readers such as pneigh_fill_info() and pndisc_is_router() can observe
the newly published entry with zeroed flags and protocol values instead
of the requested ones, causing netlink dumps to omit
NDA_PROTOCOL/NDA_FLAGS_EXT and IPv6 proxy checks to temporarily miss
NTF_ROUTER.  (n->permanent is read under tbl->phash_lock in
pneigh_ifdown().)

Assign n->flags, n->permanent, and n->protocol on the new entry
before calling rcu_assign_pointer(), while keeping the existing
in-place update path (including the protocol != 0 check) for entries
already present in the table.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: dc2a27e524ac ("neighbour: Update pneigh_entry in pneigh_create().")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 net/core/neighbour.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/neighbour.c b/net/core/neighbour.c
index d6e9c7c59a89..dbf8b28a6ae9 100644
--- a/net/core/neighbour.c
+++ b/net/core/neighbour.c
@@ -816,7 +816,11 @@ int pneigh_create(struct neigh_table *tbl,
 
 	hash_val = pneigh_hash(pkey, key_len);
 	n->next = tbl->phash_buckets[hash_val];
+	n->flags = flags;
+	n->permanent = permanent;
+	n->protocol = protocol;
 	rcu_assign_pointer(tbl->phash_buckets[hash_val], n);
+	goto out;
 update:
 	WRITE_ONCE(n->flags, flags);
 	n->permanent = permanent;
--
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

