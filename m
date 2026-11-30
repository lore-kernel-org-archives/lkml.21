Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009055;
	b=UE12tIC5y1HZUxrIaF3vWQ9LQKj7EYSHbydk3hKcFrxTHjV6lVDU3aOPxect6fM5eaX3
	 CRm6ZB0hSNilZBAymc6pZMCk8mqEssuDYL6nMPRxy5JyW4D7SZS3JELFgWc7m2DDEbG5/
	 JFVmXVriNyCutdzO0CV/Glzj9erJF1MWcLiZZ0QxgiWb3ci+Dp2NKQemXcdCfR80KZ00W
	 77zDjXtdbYaEP7ClUXlTB9FXyQ6vkMgAscUtWKfSBQ3DrN3xdSZ3g6DnFW05cAS0tdMW1
	 Vjh/qH5B+1lC4BjQ+YWNRPyzbnJLMSuJEhPhwDSl31r0+qhr1tmej39isTUJPQVLaxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009055;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PhFJdbsXi1LbO7NgO0nKE6ur9+fXNkfC56u6pw7apF4=;
	b=nWolG0GrKyae9iy9GeXabZ5KVKGtXuTWgpCYlAoL70l74OZscawIyzYtgio4wRKjXO08
	 gnLZ+jdDzqW9H1cYsDxNqImQ2YUDw2lmdNlhnbudoMICvP/Hecwyf/pVKU07aep3+xxg+
	 GbsMKNvL5BPCu+eAJUF2OeO/H9LvZihe/pjWDbS0+lHAv8k8msTkTyX4MG1IllpO/HoYf
	 3hlB4PcLMVSuVLF5FhY9VtdQEHgrJmLeJfDrAOdY1yyjWb82m7cFQm+DPtuqYEsIM5uTh
	 wgSk1Fs/Hj4HattvXyLg48J2NTFTb7BWEkPm8U2IpKawjYtWiKTGWtHCfJlrB1pPYYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=EF5CEF09;
	arc=none smtp.remote-ip=1.95.21.16
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9D8606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9D8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=EF5CEF09
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ph
	FJdbsXi1LbO7NgO0nKE6ur9+fXNkfC56u6pw7apF4=; b=EF5CEF09zvSHLf0HMk
	vxYHhnMX026jVIM/h0xxPZE/WkBZM7wvV4sGeCQ6DMY6s8SVkB2nTo6ssI5rWnuI
	FAQ8/H0RfZTvIH4XrO6OndVNqfjuwAy1y823JeQSp/0hKnnAxV12ZIkfKg8CTcVU
	SBWTVyuethtuI4puz6sShhq30=
Received: from deepin (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgAXd5IH7Axrt+srBQ--.55883S3;
	Mon, 30 Nov 2026 11:22:50 +0800 (CST)
From: Ziran Zhang <zhangcoder@yeah.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	David Gow <david@davidgow.net>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jordan R Abrahams-Whitehead <ajordanr@google.com>,
	Marco Elver <elver@google.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Edward Cree <ecree@solarflare.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	Ziran Zhang <zhangcoder@yeah.net>
Subject: [PATCH v4 1/2] list: add missing empty list check to list_cut_before()
Date: Mon, 30 Nov 2026 11:22:23 +0800
Message-ID: <20261130032224.15372-2-zhangcoder@yeah.net>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261130032224.15372-1-zhangcoder@yeah.net>
References: <20261130032224.15372-1-zhangcoder@yeah.net>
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
X-CM-TRANSID:M88vCgAXd5IH7Axrt+srBQ--.55883S3
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrW8Zr4rXryxtrW5JrWxtFb_yoWkCFb_u3
	48Xrs8Gr4UXws8tr18CFZ7KFyS9a1xXFn7Wrs3Xw4fAFyDWFs0va48Z3ZrJ3yfWrZ3ur98
	A3Z5ur929r13XjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiIgob22sM7ArvUgAA3U

list_cut_before() lacks the list_empty() guard present in
list_cut_position().  With an empty head, the function falls through
to the pointer updates instead of returning early.

Both helpers share the same kernel-doc wording:

  'You should pass on @entry an element you know is on @head.'

Nevertheless, list_cut_position() returns early for an empty head,
and list_splice() also checks its source list before doing any
pointer updates.  Make list_cut_before() consistent with them for
the empty-list case.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
---
 include/linux/list.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index 77fb62f79..4d2061d35 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -555,6 +555,11 @@ static inline void list_cut_before(struct list_head *list,
 				   struct list_head *head,
 				   struct list_head *entry)
 {
+	if (list_empty(head)) {
+		INIT_LIST_HEAD(list);
+		return;
+	}
+
 	if (head->next == entry) {
 		INIT_LIST_HEAD(list);
 		return;
-- 
2.51.0

