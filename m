Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874179;
	b=2YfYGUS5WR6EqfwJnUZiPFafn5ihcS6EiLmjdklwZTnHp4JgDG7KSi8x7bvwo0x0rXBW
	 oLU1WBy/ZpMwGH0SEbBz8gvPrHD5fp4qTiFBHh1OwNhNikY7PYBfFWu9ykOtlueBmtsrO
	 7p3Q/8S12Lc0q5JPTasLqLjUl6TxcrdYQJWczE24bujq7XrWiayGUHHssw88pyph1iogP
	 BK+Yx8t2lbOR3ZmlJXC8MsIENelRR6KF55Oy5U2MpvV5sw1L3p6s4zZSl0xhBlgSQqBxJ
	 OgpmsMwtyvpU3rJpLg+iFE0JKyJmNzjpODdyxThS6TT5+eMIPtPHHbhE5nAgUyZJn5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874179;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dX6P1FFb/e5PBTyK698fimLAI5ddPq0fycSr4UrM4ks=;
	b=QKj3ida8VGrxnKivyVN9kmYE3wcJe/ArmrUlbovk5ItfIn4c119lKnIYtkdRoCRtJepL
	 4Axs6sEKAZBof+kBc+fkRAolHy6UrUHGO7WTypkKVfHxZ3gmYkTaSTXSQ0TRTal+3i1PX
	 4LCuCmNGcLtubG4tWlQQsX4pGLnUe0Ba9VUdpYofQ+88OyyHRWFkRdfpvtSGw/+5csRrw
	 F0EZxTgT2+XMU59XEQc4eTops+XHAjJThfa77LE+mXlN339K2XYew5wQApTTJYF24xPmJ
	 fWYIvwKaBk3zuU/hJk+KOh8AC8ifbkmhCKCEsJuNFxK8YDxPJSkUF9ao2QgmzimBsdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=pUi+cPbc;
	arc=none smtp.remote-ip=1.95.21.14
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B0C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=pUi+cPbc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dX
	6P1FFb/e5PBTyK698fimLAI5ddPq0fycSr4UrM4ks=; b=pUi+cPbc+eNKhbxvBv
	YHwxpGP6I3Cg0CeMdEjdtfY3gbhd8mooQuDPSKWwJXkTLxpX0ZM/P78jCxBexkJp
	Ar35/TXHNz2mhM9rQrhyfzKsFjjVkll8QgiMN2QP5rNok805KByguXaNZV4zz5jf
	M6TM4cHsdrAp6KNkODWKq+t3M=
Received: from deepin (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgC3z7KDHxpr7IqFCA--.40416S2;
	Thu, 10 Dec 2026 11:41:56 +0800 (CST)
From: Ziran Zhang <zhangcoder@yeah.net>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jordan R Abrahams-Whitehead <ajordanr@google.com>,
	Marco Elver <elver@google.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>
Cc: linux-kernel@vger.kernel.org,
	Ziran Zhang <zhangcoder@yeah.net>
Subject: [PATCH] list: Document hlist_move_list() behavior for non-empty new
Date: Thu, 10 Dec 2026 11:40:54 +0800
Message-ID: <20261210034055.14468-1-zhangcoder@yeah.net>
X-Mailer: git-send-email 2.51.0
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
X-CM-TRANSID:Mc8vCgC3z7KDHxpr7IqFCA--.40416S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xry7ZryfKFyUAF47Ww15Jwb_yoWfCFb_Z3
	4fXw40ka1UXrs2qw4xCF92qw17Wr1xXF1UZrn7tw17CF95CF4Y9a4xAwnxCw1xWan3Gr98
	C3Z5X3yxur13tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiIgRKC2saH4RytAAA3L

hlist_move_list() overwrites new->first without checking whether new
already contains entries. If new is not empty, its original entries
are silently discarded.

Document this in the kernel-doc comment to warn callers.

Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
---
 include/linux/list.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index e3753695e..a453dd19c 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -1166,6 +1166,9 @@ hlist_is_singular_node(struct hlist_node *n, struct hlist_head *h)
  *
  * Move a list from one list head to another. Fixup the pprev
  * reference of the first entry if it exists.
+ *
+ * Note: any existing entries on @new are silently discarded.
+ * This function does not free them.
  */
 static inline void hlist_move_list(struct hlist_head *old,
 				   struct hlist_head *new)
-- 
2.51.0

