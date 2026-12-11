Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988871;
	b=gfkjGRC7/qguwz1Y2Zk0AA/g1FE+bhuif4QukvxZU/XTbjZT8g+6pOyyZa3qtgw9Lsoq
	 +z8M1dZv0OicjxgmCD/spm8CPQA7A9jhDkxZdxjqFB5SFkB2wH0Qhci+TP5WbponWYdMf
	 5lnLgaKBRxuLfYVz8WmokVSmmPVn/6akaRUjCRfEihgCIS4DS1IEF9v0tGnRA9sEn7vpJ
	 7/ISzsuiOZEebSnyyBAqBy/CwO6LRszeP+oi0P8XIrgpgkMyPn6d/79kB3SYH9LEE3mU0
	 D0mm1VvSR59eqjnLU0VyCcEAHZH8dEtAzGq3LtEQSHJ+GtdDrnSmfgQfrMkUrb5l2tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ejKdKX7fhQTAT0OKapzG1+ebxJE5QSwgr5j29ZhidMI=;
	b=3WUc2i626GAHqgpbVoS4gwYdFKoSPm5zOiFVAcinbfVCUDeMVcKn7kRuYaJmAvWbwyvP
	 YfQBWSNUG885ebLlwOqoOrJV9tVxc55UHLTJ1b2so0lRsdDGuWcwlF985hn3ztQu5DOiz
	 I4arXhUGadAT404gQT+6A/6WyFqBkj9zRoqvAH/tNEojfigGqE/9Cj1uE9g2ebHTf6muj
	 SVbENGTsivvwacG9hachh/SCr89d9Bk6OACGci4WqMgv9i2fc8THl3yMJurr0S2Jzz7pI
	 NrSC6IrwAoElxGHrfecryWGV7Y9mTCxcKAf/bZiHJvD9lt61YhKr5vB9zMFvvd5z8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b="KlYgLhH/";
	arc=none smtp.remote-ip=1.95.21.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E28A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E28A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=KlYgLhH/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ej
	KdKX7fhQTAT0OKapzG1+ebxJE5QSwgr5j29ZhidMI=; b=KlYgLhH/p8+G/wKFMK
	1IE+OcemHVr+0QqZyVNha4mc6nHAdXViUCkuvMsabTVpuJF1PdnyWlZt16OlsVBL
	DtJ9+4Ehh1dOt0omf48lbdPJ/Ax6MKICzYTqOkYZbFwsG0XL/WNVytxIg1dQCtIm
	INetzsdIhoU6hZZ6ztkYD1zBc=
Received: from deepin (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgDHr4SD3xtrjOSaCA--.50804S2;
	Fri, 11 Dec 2026 19:33:24 +0800 (CST)
From: Ziran Zhang <zhangcoder@yeah.net>
To: Nilay Shroff <nilay@linux.ibm.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jordan R Abrahams-Whitehead <ajordanr@google.com>,
	Marco Elver <elver@google.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>
Cc: linux-kernel@vger.kernel.org,
	Ziran Zhang <zhangcoder@yeah.net>
Subject: [PATCH v2] list: Document hlist_move_list() behavior for non-empty new
Date: Fri, 11 Dec 2026 19:33:03 +0800
Message-ID: <20261211113303.13848-1-zhangcoder@yeah.net>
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
X-CM-TRANSID:Mc8vCgDHr4SD3xtrjOSaCA--.50804S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xry7ZryfKFyUAF47Ww15Jwb_yoWDGwb_Z3
	4fXrs5Ca1UXrs2qa1IkF92q342gr17XF1Uurn3tw13AF95CF4Yv3Z3C3sxA34xWan8Cr98
	Cas5XrW09r12qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiNAS6e2sb34SkTwAA3x

hlist_move_list() overwrites new->first without checking whether new
already contains entries. If new is not empty, its original entries
are silently discarded.

Document this in the kernel-doc comment to warn callers.

Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
---
v2: reword the note per Nilay Shroff's suggestion

 include/linux/list.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index e3753695e..70b35d968 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -1166,6 +1166,9 @@ hlist_is_singular_node(struct hlist_node *n, struct hlist_head *h)
  *
  * Move a list from one list head to another. Fixup the pprev
  * reference of the first entry if it exists.
+ *
+ * The caller must ensure @new is empty; otherwise entries already
+ * linked to @new become unreachable from that list head.
  */
 static inline void hlist_move_list(struct hlist_head *old,
 				   struct hlist_head *new)
-- 
2.51.0

