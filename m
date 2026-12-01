Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=222.228.43.154
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116568;
	b=JOXtfND4LTi4qihhYC5QFESDI2hX1rOA6pJ0JpUdvIz2dIaun1Oc0KdA9jZGZjMPsaBV
	 cCwAyuzoExWj985XhhJFU4XnJvHLR+zeXIikeiBP63HvT7Q4JSpngfN4neMgkCtvBFq6+
	 qqiIKz2eA7TFOid94oxmvEXiHPSY+j6u6RDaFGAZIK/A3Ia2PRtGYlDEhL5vTVFKcXqeH
	 Bjw6CuJ+FWhHqfEDoIvbMJE308UVoypw5cRrw2JgZlgWd8RCcJPwW2y2JnDFihG8ShEu7
	 Bt3l3HLqXKZsc7r+otau7eG/1w/Sz6azEKRTqhV2rRL/ZzkxH384+tlW66i+Xv907MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116568;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7DhQ/kKyxzT2Zlg0fWpuH3tsqsdQjpZQ5/L8mkxIfDc=;
	b=Bk7c0yQBnyXIB8JewvUGVdNTZqDelDGm/t9jyAjBgc8qiNnxqYMckxEuXuKRqCog7wXn
	 t51VwOOWOltOdLU5jyavuYjhlNN7LY5kRQ+XJnoxCCliIRSaDE+llQwRaeQu4KI9lFhq+
	 0iNvRgbRjWCsl86IVK5tCdB0U/QzlEfBks5yJsXm7+XCbjDV3xtSeMwohlsio0QWxoCCQ
	 fcJPqzcwCbenH7zuLTsrJvEWO44ha8cZzHtbuRBO0zN1i5kyC/f5fTejbM27r9wex0Sno
	 XNCt4JSmgQoDl0x3H0tDy0O6Dx52Ibz1ZZKmam6+B06LXkHpMz6ZmolrND7mNknPaJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redadmin.org;
	spf=pass smtp.mailfrom=redadmin.org;
	dkim=pass header.d=redadmin.org header.i=@redadmin.org header.a=rsa-sha256 header.s=20231208space header.b=eJTE1bmd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=222.228.43.154
Received: from www.redadmin.org (bc043154.ppp.asahi-net.or.jp [222.228.43.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32171606A320;
	Tue,  1 Dec 2026 09:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32171606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=redadmin.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redadmin.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redadmin.org header.i=@redadmin.org header.a=rsa-sha256 header.s=20231208space header.b=eJTE1bmd
Received: from localhost (localhost [127.0.0.1])
	by www.redadmin.org (Postfix) with ESMTP id 3231C109F2891;
	Tue,  1 Dec 2026 18:15:59 +0900 (JST)
X-Virus-Scanned: amavis at redadmin.org
Received: from www.redadmin.org ([127.0.0.1])
 by localhost (redadmin.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kGP7A6x39fYe; Tue,  1 Dec 2026 18:15:55 +0900 (JST)
Authentication-Results: www.redadmin.org; arc=none smtp.remote-ip=127.0.0.1
ARC-Seal: i=1; d=redadmin.org; s=20231208space; a=rsa-sha256; cv=none;
	t=1796116555;
	b=Ie3sIqMAYhvr03xGM5oYV5K1+iFGF3TADa95KJw6WdO0cgY77mMQoD8o13LORwvRjxkQ
	 STFLKsBD3VmURrUrgJCYHfCbTtYpkHgkNEeOa0O/bmKKH6/S/8u/Qw9ZiXV6hnApx5jSa
	 5vPdSfkrny2jj/M59uQiOxJ9Jh4ZRerDqg=
ARC-Message-Signature: i=1; d=redadmin.org; s=20231208space; a=rsa-sha256;
	c=relaxed/relaxed; t=1796116555;
	h=DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7DhQ/kKyxzT2Zlg0fWpuH3tsqsdQjpZQ5/L8mkxIfDc=;
	b=szavecopHMncYzRNIG2Av+/n6Ehe2YCIyt4Ax7BaOw3wPng+5ReE675CfZJnpDbQtMUr
	 dB+3G7A4qDzx9muNOyKc5k5nVODf+yf2AzghiyZxts55BqpsAnGDyDQtEP7zYXuf2ws5n
	 7eIMyLJeAk4VzFwbpX3vGtHKMA/ITvSy3E=
ARC-Authentication-Results: i=1; www.redadmin.org; 
	arc=none smtp.remote-ip=127.0.0.1
Received: by www.redadmin.org (Postfix, from userid 1000)
	id 8D103109F288D; Tue,  1 Dec 2026 18:15:55 +0900 (JST)
DKIM-Filter: OpenDKIM Filter v2.11.0 www.redadmin.org 8D103109F288D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redadmin.org;
	s=20231208space; t=1796116555;
	bh=7DhQ/kKyxzT2Zlg0fWpuH3tsqsdQjpZQ5/L8mkxIfDc=;
	h=From:To:Cc:Subject:Date:From;
	b=eJTE1bmdYdH2itP8Yl0qHY1zUdPDKes0m5ZGtkrZe7NCLFkMmT913JQfzBP9I6xqs
	 86OF0kQX0ppVOrZMvSZqdbDMVDAepEcjemP2yUrzwYHXZdrjh+EGp4wIDiovgSlVba
	 tpVjXHfqI/XUO3UsqH/poksUXauEVRBMeqU4j4/8=
From: Akiyoshi Kurita <weibu@redadmin.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Akira Yokosawa <akiyks@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Akiyoshi Kurita <weibu@redadmin.org>
Subject: [PATCH v1] docs: submitting-patches: fix literal block markup
Date: Tue,  1 Dec 2026 18:15:52 +0900
Message-ID: <20261201091552.1462625-1-weibu@redadmin.org>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Use double colons to introduce the two literal blocks in
the From Line section.

This makes the code examples explicit reStructuredText
literal blocks, as suggested by Akira Yokosawa.

Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>
---
 Documentation/process/submitting-patches.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/process/submitting-patches.rst b/Documentation/p=
rocess/submitting-patches.rst
index fbd549fc6a5d..23b63882b6bf 100644
--- a/Documentation/process/submitting-patches.rst
+++ b/Documentation/process/submitting-patches.rst
@@ -725,7 +725,7 @@ From Line
 ^^^^^^^^^
=20
 The ``from`` line must be the very first line in the message body,
-and has the form:
+and has the form::
=20
         From: Patch Author <author@example.com>
=20
@@ -736,7 +736,7 @@ the patch author in the changelog.
=20
 The author may indicate their affiliation or the sponsor of the work
 by adding the name of an organization to the ``from`` and ``SoB`` lines,
-e.g.:
+e.g.::
=20
 	From: Patch Author (Company) <author@example.com>
=20
--=20
2.52.0

