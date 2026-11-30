Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009055;
	b=UcIB7rYvBkJUbr3c6gG2G4Mhq/SaI0SHcvp/+oOtLKLt2awDnRob5I+c6AcueO5FPVTf
	 jrJhunQFTPEb5fVw769t1eQf7i6Sq6PNHbPjZUBOkcunp7Yv48GVXqxqEj9fxATyx/K31
	 kVcMmzJWoyfUpt+R3rfzKKkNFzxrcfuWcCAbInatdHKlRjRN3uNG7A6gBDWbocq+MeyWF
	 7EsCXYBGgUodBmeKcipOJIIDtPPudE6e3qI67HU+hYr5vPPKlDZ4Dz6DMWVVOrvllYlTT
	 yPzDEpPPjBTNT7Jrzhl8d7czielTG2xz4Xd33MuWCpsAewIjN8vENjIdDhLd6Zzz8Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009055;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=icPDsRJ7MQ3kxfR3xSnM0ugbimtQAD+MtquwWyoZTSo=;
	b=LRYucZqXbhzp76QUUIlmNWEzhi/EbFP74BdEAdZrBN9zz4OZj+p6Ob/3FUrID5Qybtf6
	 2bzcbjZHJnX+B2Y+8h64gTFubLaI9BSFnJD0AiaIq6Qvx/DcDWqsX/2gnvlZdPuHylfsd
	 aksSg20p6PAY3Q69mj1OGT5uVYuu4sH8wFNOEKhBVJl6iZHATqUlCskFELMWtHUPO7NLD
	 Uw0ElsniE55IglNLc1CViBCgH4mxCIT2qjwAtrNAok85rsUBztfcP6+IK1cmlKzim3fkf
	 cVXHL64vl/EBi09HjM7xyNGOXceTCW2uW7FghYMOKOSuILcaE7RkhNOKD65fyDBK/cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=ZEYibKUF;
	arc=none smtp.remote-ip=220.197.32.18
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F276606A338
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F276606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=ZEYibKUF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ic
	PDsRJ7MQ3kxfR3xSnM0ugbimtQAD+MtquwWyoZTSo=; b=ZEYibKUFOtbGs9canb
	WHoVNqhNoEP2dxDPixdNiPYNx8srPcOLMjyZ1oeqUtcZQqm/5YvpbsNI93hJ3ZWU
	DrIAV4uK9DTefRryOx55veL6CkhUSgXwBpjFVVG5M88NiBSkPuG9ukBok+x6sFUY
	75IC5PCO7gZ5+BpsUxpbVy9OA=
Received: from deepin (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgAXd5IH7Axrt+srBQ--.55883S4;
	Mon, 30 Nov 2026 11:22:52 +0800 (CST)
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
Subject: [PATCH v4 2/2] list: add KUnit test for list_cut_before() empty list case
Date: Mon, 30 Nov 2026 11:22:24 +0800
Message-ID: <20261130032224.15372-3-zhangcoder@yeah.net>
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
X-CM-TRANSID:M88vCgAXd5IH7Axrt+srBQ--.55883S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1UXw13GFWkGr18Zr13Arb_yoW8WFykpr
	98Kr1vgFW8JF1xWw1xXFyxKrZa9F4kJryj9ryfC3ykWFyUAa1UArnrGrWUArnxXFW8ZFZ8
	Za1UtF17Gw4DJFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUUUUUU=
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiIQwc3GsM7Az9VgAA3B

Add a test case covering list_cut_before() with an empty head
and an entry not on the list.  Without the empty list guard,
the call would corrupt the head list.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Acked-by: David Gow <david@davidgow.net>
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
---
 lib/tests/list-test.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/lib/tests/list-test.c b/lib/tests/list-test.c
index 6d9227a2b..f54facdb7 100644
--- a/lib/tests/list-test.c
+++ b/lib/tests/list-test.c
@@ -446,6 +446,23 @@ static void list_test_list_cut_before(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, i, 3);
 }
 
+static void list_test_list_cut_before_empty(struct kunit *test)
+{
+	LIST_HEAD(entry);
+	LIST_HEAD(head);
+	LIST_HEAD(list);
+
+	/*
+	 * entry is initialized but not on head.  With an empty head
+	 * this used to corrupt the list.
+	 */
+	list_cut_before(&list, &head, &entry);
+
+	KUNIT_EXPECT_TRUE(test, list_empty(&head));
+	KUNIT_EXPECT_TRUE(test, list_empty(&list));
+	KUNIT_EXPECT_TRUE(test, list_empty(&entry));
+}
+
 static void list_test_list_splice(struct kunit *test)
 {
 	struct list_head entries[5], *cur;
@@ -788,6 +805,7 @@ static struct kunit_case list_test_cases[] = {
 	KUNIT_CASE(list_test_list_is_singular),
 	KUNIT_CASE(list_test_list_cut_position),
 	KUNIT_CASE(list_test_list_cut_before),
+	KUNIT_CASE(list_test_list_cut_before_empty),
 	KUNIT_CASE(list_test_list_splice),
 	KUNIT_CASE(list_test_list_splice_tail),
 	KUNIT_CASE(list_test_list_splice_init),
-- 
2.51.0

