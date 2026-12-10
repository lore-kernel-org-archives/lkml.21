Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874939;
	b=OYxW+B9Ne2rBkIBaTZuGGw83IXRlYKTUax6QLgBty5ttC4gR2wqzztYYiAWBj3yLSk5w
	 aNDGLH+DnZt59yvFBPKQMNf7l9eCRkQe4ySOdFYPW/tltAf0WOV8k9kdoCGpa8f6GhAdG
	 xbqcS5eXam6Bd5O/LQzsAN4dTIr9BZwRDKVzAIsgvtwj3XGxBNN3NtNL6ISXHrtf0qghg
	 jPuogebU3+vze5jLC/bghO3peAFMcal48HpCcnLisEePhz9xjSsTYM6HjOKG1LyH8kB31
	 uZHrustfoCCnxvycoCkLmjAA63zK6vBNiD/yHnemARe6az0nyTl5fS/R3LOgU7h1Hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874939;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kAfqxLFy3Su5UadUtTcvCr/VTtp+P/MsI2z5oNRMmg0=;
	b=R3R9/5EUHScDYhlaGHQapwYDBCNgGQs2bZt0pD2m2rNpA40QbIsB1jkCwStpWsakvT/N
	 4N+WPWVfU+Td4Gu1tfq5BQA5XD/BQ0Vpovn36+ISBzgozuXzxXo+cemY3H24IpHbsx+OD
	 VL9hvCkpdJNoJu2z0gVURkD0nqqvQ/yzgb+bciIYyaH1GhH4i/99NI9CL9o07Y3K1Vtpx
	 kL+w3wftQ40inzghLAk8MbillJuE6RFYJR4Y5F07qax9WUAfUW65XvKgndNEWY31pHxd/
	 GwLpeie6BUAA01xMQ8vtpMC7Nq5DeC/n6S4n9kMYb6+oRtwGSIdOubgafIWDBNvb/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=UozyibIH;
	arc=none smtp.remote-ip=1.95.21.14
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62248606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62248606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=UozyibIH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kA
	fqxLFy3Su5UadUtTcvCr/VTtp+P/MsI2z5oNRMmg0=; b=UozyibIHD3e2tsay8Z
	Y72XhpGHvcoxsqL6QTK4mTN5l3K3ONHs9DDWyoUAug707U3LqVMU5xFMNFBjLqst
	dOhN+QIBPZWyW8qaRtrpyFugdwbUr31BBNPPPohzVuq6H2uP10Eeved502dBRF+9
	T4kb4C0qixdtTTC+0+Fn5EYSI=
Received: from deepin (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgAHZ5J_IhprpOnRBQ--.49383S2;
	Thu, 10 Dec 2026 11:54:39 +0800 (CST)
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
Subject: [PATCH] list: make list_count_nodes() take a const head
Date: Thu, 10 Dec 2026 11:52:53 +0800
Message-ID: <20261210035253.15653-1-zhangcoder@yeah.net>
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
X-CM-TRANSID:M88vCgAHZ5J_IhprpOnRBQ--.49383S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw1kZw4rurW5tr1fXrW7CFg_yoW3ArX_Z3
	4fXr47Aw48ZrZY9w40ga4I9F1fWw1xAr1DZr1xZ3y7Aa98GFs09ayruFnrA34DWrsxZr98
	J3WrX3s2krnrGjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiOQAKymsaIoCNngAA35

list_count_nodes() never modifies the head it traverses,
so make the head argument const.

No functional change.

Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
---
 include/linux/list.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/list.h b/include/linux/list.h
index e3753695e..8448d34b6 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -805,7 +805,7 @@ static inline void list_splice_tail_init(struct list_head *list,
  * list_count_nodes - count nodes in the list
  * @head:	the head for your list.
  */
-static inline size_t list_count_nodes(struct list_head *head)
+static inline size_t list_count_nodes(const struct list_head *head)
 {
 	struct list_head *pos;
 	size_t count = 0;
-- 
2.51.0

