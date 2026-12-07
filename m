Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663948;
	b=tH42s0FRr11CqEMaqrttjGNvx0YvKBtONBJABeJdLTfvGhtAocB5Qiqoy6kG8iMrnEN+
	 BJZLqAi80/YEUQTs7xnst3mOdjn6eLJbQc1WQ3ywjtJRUx55l3Stm0tdRGG8SJHfcpuf+
	 HtUK/++BTXGJ32T3hE4jZADBgNqdYGVBrhB9nLLydwngOiG9LxR0FtSOXtXc1AOuivVc2
	 Wv0MYX9MMVTSLJkmQGGd2spQf/FuNdslkL+Ox86X7QedCW2XmNh+aq9CTiTnwZusd+xAT
	 WuFCiKZDivkVX4Ks2wnLbgz4zrtm+ol7dG9wu0hUgbdPyYAR5y3iJhuQItrFtv4D0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=0xwAibg8r8lCTA6qENc6bFq7PtQGjRVbfN/NC80lVDk=;
	b=A0WyvLI+kjMc+ZtMPZYpIMEmVQLVTqL9hWzL8B7JMNgtvlBiYGwYvc9FZ5GgP2SYFHvt
	 9xo+tzc26bWoKvMdYEuAQBsLnIvaGZx2DsRy7KHFvFyOjxgwpa1A67bvDBkka5p1RIB1U
	 qFzxNrmcCf6SAcaG/MRE1gw43uqOIIXeLbWyWkVO1ZXU+EgAkkBJiX4f9GLYTKiP/alpd
	 OHuJABxlzDBRSNpXaHI1pHXcrXgyHmmd3E+uahiDnwRyKUJFD+pq9p3dpJs0ozrwbxjbO
	 2buuQ69xKVR2JL9jKjStpdtLaKCFChphUEJbzdGXaiittBCIwLJGOUE/uBo2SYRvsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=OF9qwLW+;
	arc=none smtp.remote-ip=83.166.143.171
Received: from smtp-8fab.mail.infomaniak.ch (smtp-8fab.mail.infomaniak.ch [83.166.143.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B94606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B94606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=OF9qwLW+
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjpjY4ZWMz2fs4;
	Mon,  7 Dec 2026 18:18:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796663937;
	bh=0xwAibg8r8lCTA6qENc6bFq7PtQGjRVbfN/NC80lVDk=;
	h=From:To:Cc:Subject:Date:From;
	b=OF9qwLW+ItViY38vEarxckAO91AfvnJ5U8bsconfRoTvKcAEKDhfG/ddvnh6Vfyob
	 lMY9mGqcIoVjdwC7uxGUltl/09Y2kWgdRU14QILW/o08dPixcZOMe2ZbHLBERt/+pG
	 HwRjPLqI1Mx1kB+eL4PgK5N8xRVHR2AeoXQLsIZA=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjpjW1xw5z157;
	Mon,  7 Dec 2026 18:18:55 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>,
	Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>,
	landlock@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH v2 0/2] landlock: Document the threat model
Date: Mon,  7 Dec 2026 18:18:46 +0100
Message-ID: <20261207171850.2666336-1-mic@digikod.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

Whether Landlock should deny an operation depends on the active policy
and the credentials used for that operation. This series documents that
distinction without changing enforcement or the ABI.

Patch 1 follows up on Günther Noack's io_uring documentation [1]. It
shows how a submitting thread can open a file on behalf of a sandboxed
thread by selecting a registered personality.
Patch 2 describes how to distinguish a policy bypass from a compatibility
bug or a limitation. The two patches keep guidance for sandbox authors
separate from guidance for reporters.

The revised text was drafted with AI assistance from the mailing-list
reviews and checked against the io_uring and Landlock implementations.

Günther and Jens, does the revised wording in patch 1 capture the
delegation example and registration order clearly?

[1] https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com

Changes since v1:
https://patch.msgid.link/20260707210336.2060040-1-mic@digikod.net
- Classify the documented operation under the applicable domain, not
  just its effect. Loss of inherited restrictions does not require an
  explicit domain transition (pointed out by Günther Noack).
- Distinguish intentional TSYNC policy replacement from unexpected
  loss, and clarify that userspace chooses best-effort fallback.
- Shorten the model, drop the sandbox-construction guidance and avoid
  repeating limitations (feedback from Jann Horn and Günther Noack).
- Add patch 1 to explain io_uring delegation in the userspace guide.

Mickaël Salaün (2):
  landlock: Document delegation through io_uring personalities
  landlock: Document the access-control threat model

 Documentation/security/landlock.rst      | 94 +++++++++++++++++++++++-
 Documentation/userspace-api/landlock.rst | 21 +++++-
 2 files changed, 110 insertions(+), 5 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

