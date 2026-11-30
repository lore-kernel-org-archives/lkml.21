Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009055;
	b=urX4lFcjigX7hGBLgmbfEU+ywA41SFh33LOifojtYCrqwDpbDtHnIgGTPQoBkJ5XpO+u
	 FWbfjAHVM9e0hej/rSJXOWAjv981+DqQCe1iyeOmNLFDwdR/1e4tZDNJ9U8Zc/Cebzy8+
	 OKE7FJjQMsf4FDzvE286IUwa2gfZff9tBAfkf7mT5sV2IobSSMAOzW6O1ZD2/K5ylyjpE
	 UL6Ms6BTvpH0LBcm/f2Dbu1T1f6nyu+bXvvTRdRk9OF7UJEafpnhZkD8Z70Zv9f2/Fg7c
	 CobnihmSDCsonNioez3tusiXuK7FC7QHgOkhvr4uDWR7Kn01ZxXpsntOffbOVKvbRUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009055;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yYiDZ1wJltL/VwHWQ6Si9MAOx6TnRVQGLeiCbTYRZSU=;
	b=1vDyeNysj0XOylqR3MX3LuS43UFl1ZW4p06HocUUUS6dAbSJqCFy2Tssi+3J9Qr3HeRV
	 LlH9yJJbmug656DTm5QjqiWL5Us72SvuA1Bpp1uxxE3i6ISUi4RtF5DVvnZsiP9kBJVZM
	 6SKgncz+ViYZaySNvVM+V/PSe5d2YnyMktepabzX/DgBcnQr4oBVf8W0cFZ4ApUGgGeM0
	 XeaoC/cmRo01Rs3LaJh5yPKPX+wpUBkslnLcrFeZbPEAoutelN8lpfRvap7kp1IFfX+C4
	 tTHAvPHdRfyqYYoJUrlRjXFInOgHSrfb5AiZ/DNctLqi1mRW8ZHtWGAsqNFze7Vaqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=EM4GzZlT;
	arc=none smtp.remote-ip=1.95.21.15
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D59606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D59606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=EM4GzZlT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yY
	iDZ1wJltL/VwHWQ6Si9MAOx6TnRVQGLeiCbTYRZSU=; b=EM4GzZlT9lKOSh0Dc7
	qxzLqYKjBP9qRjxyVvG3XUAYWW7f5cfST/ATEidVxHwgg812SCrrbsalB5wgjaKo
	tZwEhUPXUJV4bHAlAju33UstJ6Bq1gaKgznzB55bNxorhflagitUngqKIqfU/Alz
	y5kS34xOVmZpFDCV1GCXc5oY0=
Received: from deepin (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgAXd5IH7Axrt+srBQ--.55883S2;
	Mon, 30 Nov 2026 11:22:48 +0800 (CST)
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
Subject: [PATCH v4 0/2] list: add missing empty list check to list_cut_before()
Date: Mon, 30 Nov 2026 11:22:22 +0800
Message-ID: <20261130032224.15372-1-zhangcoder@yeah.net>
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
X-CM-TRANSID:M88vCgAXd5IH7Axrt+srBQ--.55883S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtrW7Kr4DXw4UAw1fCw4xCrg_yoWDArc_Wr
	y0k3s5Cr4UZa1UJ3WxJFnayrZ5CayUXr1ruF1xWF13Cry7ur1UAa4kKrnxJwnYgr9Yqa4x
	GFykJa1kXrn0vjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiIAgb22sM7Ag6bQAA38

Patch 1 adds the missing list_empty() guard; patch 2 adds a KUnit
test case.

v4:
- Add Reviewed-by from Andy Shevchenko to patch 1/2.
- Add Acked-by from David Gow to patch 2/2.

v3:
- Elaborate the rationale in the commit message, as requested
  by Andy Shevchenko.
- Add Reviewed-by from Andy Shevchenko to patch 2/2.

v2:
- Add a KUnit test case as requested by Andy Shevchenko.
- Patch 1 adds the missing list_empty() guard, patch 2 adds the
  test case.

v1:
- https://lore.kernel.org/all/20260916100001.10634-1-zhangcoder@yeah.net/

Tested with:
  tools/testing/kunit/kunit.py run --kernel_args=kunit.filter_glob='list-kunit-test'

Test result:
  [PASSED] list_test_list_cut_before_empty
  Testing complete. Ran 40 tests: passed: 40

Ziran Zhang (2):
  list: add missing empty list check to list_cut_before()
  list: add KUnit test for list_cut_before() empty list case

 include/linux/list.h  |  5 +++++
 lib/tests/list-test.c | 18 ++++++++++++++++++
 2 files changed, 23 insertions(+)

-- 
2.51.0

