Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675053;
	b=3TZUdj+gKIOXrZOmWuEvQ4pv+oQhUIjrCPAiT8WX3YPjQc5V2bRedJKNh44thYypFUcC
	 8SoQ34JyRtf9nfi+KyWYI3rHs2Sm6UtQvdDE/M2tPdHqNl/S8NBwyJZp9BWmhMgrD8A/5
	 ntS4xffHH9pbnaL1YBUYDM5s/qi5KpIjpMqfAcw93Y+ykGE0+k2wClGmX6C5GmEiOieHl
	 aXUYhzg+MWSSAsUjsmTkRenBa2n6LdXruWF4rGXcy4k6mXLdxbkAGGU/cvqutHoCSuQTm
	 yhRIuH1ZUhjN+ZkCkcyefDx/UxgxFOhlVAaNYjolg5kJmXUPn09QqquI0FFfw1GmSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Infomaniak-Routing;
	bh=xYFwusajuqx4tMXSi1p1YSJUajg+Nqp8Nh9V6EUCKUQ=;
	b=5DSJleN2t6k2VMTTOHqW6kbVLa1mtS8Hi282AR0WOuSMUFy/v9OGzMGgL3ixJwoTUutP
	 6m5cMNfgdVXNQvyezvye0z6pWa/9YA5ijsLhlrC+UwyD3s6PJVNXzQnGmdoxM3j4VMlj+
	 VB5GrEOJGTVOWb5NVDYk3/J1oJTNU7wpaAY8f7+ip6aHDAWVGoclwddbmd9oq5h+XNrrm
	 mmXduLUf2qtb7I/B8c/XjotdKDfu75BhWoYHObxXTX5LYWSxxfqTRDwSVN7SPXyllvOSx
	 22jJnl7+95Ij4acnNd3YBaRgItS2Qf15p7z30aApFv9l7I5bz5eo/fLe1wfduVaPXZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=LEOmOh3e;
	arc=none smtp.remote-ip=45.157.188.10
Received: from smtp-bc0a.mail.infomaniak.ch (smtp-bc0a.mail.infomaniak.ch [45.157.188.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C67C606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C67C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=LEOmOh3e
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jjtq91xY5z13R5;
	Mon,  7 Dec 2026 21:24:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796675044;
	bh=xYFwusajuqx4tMXSi1p1YSJUajg+Nqp8Nh9V6EUCKUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LEOmOh3exLEa7xDjJGZAZzab788X1YGGtGPVSLmNi4ey5gPVrHAI0Y5upunJsCB6O
	 0FM9LzUjNogStU8fOeELLf6RTiM6muY2hphhp90Z/VlUPJW2MjoMf1khQm5mVlOx4p
	 SBhiKwsfO2UxEgJ1f3UgBJRwT1AaPBLLLvCJneBI=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jjtq75vRKzmsd;
	Mon,  7 Dec 2026 21:24:03 +0100 (CET)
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
Subject: [PATCH v3 1/2] landlock: Document the risks of sharing io_uring rings
Date: Mon,  7 Dec 2026 21:23:47 +0100
Message-ID: <20261207202349.2805999-2-mic@digikod.net>
In-Reply-To: <20261207202349.2805999-1-mic@digikod.net>
References: <20261207202349.2805999-1-mic@digikod.net>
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

Sharing an io_uring can expose saved credentials to other submitters
without changing their Landlock domains.  Warn sandbox authors about
sharing submission access and explain when to enforce policy so it is
reflected in credentials saved by personality registration or SQPOLL
setup.

Document the warning next to file descriptor rights to distinguish
sharing submission access from passing an already-open file.  Use a
file-open example to show how a selected personality can deliberately
delegate authority under its saved Landlock domain.

This follows up on the standalone documentation patch by Noack [1] and
the discussion of delegation [2].

Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
Signed-off-by: Mickaël Salaün <mic@digikod.net>
---

Changes since v2:
https://patch.msgid.link/20261207171850.2666336-2-mic@digikod.net
- Warn that sharing submission access can delegate authority through
  registered personalities or SQPOLL setup credentials.
- Explain when to enforce the policy for both credential sources.

Changes since the standalone io_uring patch:
- Narrow the credential discussion to explicit personality selection for
  a delegated file open and explain why registration order matters.
- Place the subsection after "Rights associated with file descriptors"
  rather than under "Current limitations".
---
 Documentation/userspace-api/landlock.rst | 26 +++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 7cc5fde48262..0fa4bfb4817e 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -8,7 +8,7 @@ Landlock: unprivileged access control
 =====================================
 
 :Author: Mickaël Salaün
-:Date: November 2026
+:Date: December 2026
 
 The goal of Landlock is to enable restriction of ambient rights (e.g. global
 filesystem or network access) for a set of processes.  Because Landlock
@@ -688,6 +688,30 @@ both before and after the enforcement.  It is also possible to pass such file
 descriptors between processes, keeping their Landlock properties, even when some
 of the involved processes do not have an enforced Landlock ruleset.
 
+Sharing io_uring rings
+----------------------
+
+Sharing submission access to an :manpage:`io_uring(7)` ring can let
+another thread submit new requests that would be denied under its own
+Landlock policy.  This does not change that thread's Landlock domain.
+Share submission access only if you intend to delegate that authority.
+
+``IORING_REGISTER_PERSONALITY`` saves the registering thread's
+credentials as a personality on the ring.  Threads submitting to the
+ring can select a registered personality in the submission queue entry.
+With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
+saved at ring creation when submitting requests, even if no personality
+is selected.
+
+If saved credentials should reflect a Landlock policy, enforce it on
+the thread creating the SQPOLL ring or registering the personality
+before it does so.  Later restrictions do not update the saved
+credentials.
+
+For example, a sandboxed thread can register a personality to let
+another thread open a file on its behalf.  For that delegated open,
+any applicable Landlock checks use the domain saved at registration.
+
 Compatibility
 =============
 
-- 
2.56.1

