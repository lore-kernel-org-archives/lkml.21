Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973765;
	b=0RxitfHe3Y/jTig+CLtFtzEjXdbsR+px7Jsx6EERloPaBBb8Xy1VGP9Sp7B3XPJUTKMf
	 RwTakgE2Sjwx5maR331XkZ5iEd/40ujvJfuL7m9InVZEj7blybVA6sck82MzZOsp10LY3
	 SYwfLrWZFPqiwMTCxZIHDq0PmHUf0iZhtkmHD5FrqJ+dCxAnZxIZ9ufUemDRnmqSCWwpI
	 CMMYrSH+6YW7fu/P/1RiXFo3gal19OyXIXoL2WPGsR/qouDUGdz61tmdLNoEeYIE3XIRC
	 mTqdDCi6BMTXdq8J2aFRf13rPYa9/6OWalusy8t5kSkhlIFFMCSuSHwWlTBGtd1+RfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973765;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=fg7lB+kFuimUily3NYmfKd8bm2aLhHWRvvYDFE4zoXg=;
	b=n+oTOAtVlHP3LKpb89bTlyxfFJJ0DN22/MdLjyM+pZGllxESsxuDCNUEOxJ0R0NgACiK
	 P/bwns8lm6Q3kOytclt2jNzYN47Ozxr6U5VE/xV62v4ZnGVfOkToHXTpNfWmqUabPLcTA
	 tImlMM/jk7xv/5M8blKti70NAYinbpRvlAGFfqvjLNo1st5+WulHMoOQSjyzfuYltqNmm
	 oCaEt84CURY7W9BavFi3EdtijvGkACZpibH6k0RrXM6Ds5Vbmtyjqqw1YRAbspPEUQ4xQ
	 4ayDOsLtaYZFLWr/rKFbRNs/if2HcciYUiK73b65zMSV1FgSON9SHhC91NLyahP505g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=sHCAD91W;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98997606A31C;
	Sun, 29 Nov 2026 17:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98997606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=sHCAD91W
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net C0913410B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1795973763; bh=fg7lB+kFuimUily3NYmfKd8bm2aLhHWRvvYDFE4zoXg=;
	h=From:To:Cc:Subject:Date:From;
	b=sHCAD91WCcE2ei4f6VWcG4Zsh/JlRux+2+SmU5RA2AKumyZ6cDwlUM4u3WRl7QLI1
	 m32bu3VONhTyFJug2Hv0F4hIj2Y+51p/rcZO1DjuHX3yQ17ZNZygiukPxlk5SRpGbE
	 c+a1hYgBnAxBg3p06VxzGqfaiaR3Vs59nEAzLZ0V1zJo/flsDzJ5JZROlX5AUESMFA
	 ij6UnRDEDzFJ2XwkruY4pRTwvzP4PosMVIfOe/JJp5wu1IfO6TElgIbJJNiUUVU3VD
	 6zayfder28mnCazG1P+nFPAlq7Q6D1Tf/eX9qyoBlMIpApZHk8+lCBGyu9iW0jrWwp
	 oXcPx/ThCnvsA==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id C0913410B2;
	Sun, 29 Nov 2026 17:36:03 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Linus Torvalds <torvalds@linuxfoundation.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Willy Tarreau
 <w@1wt.eu>
Subject: [GIT PULL] security-bugs.rst updates
Date: Sun, 29 Nov 2026 10:36:02 -0700
Message-ID: <878q2bk0al.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Willy asked if these changes could find their way into 7.4, since they
are expected (or hoped at least) to reduce the load on the security
folks.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/docs/linux.git tags/docs-secbugs-7.4

for you to fetch changes up to 9fb6d9a19e51b413ef88f257e09f331febd0ee75:

  docs: netdev: drop references to the securit list in the doc (2026-11-27 10:34:37 -0700)

----------------------------------------------------------------
A set of updates to security-bugs.rst from Willy Tarreau, who says:

  Here comes the v2 of a new batch of updates for the security bugs doc,
  essentially to make it more readable and to address some of its apparent
  contradictions for those not reading it entirely. Some additions were
  made to explain how to send a patch and a reproducer separately, and to
  ask that first-time reporters send a single report at once first.

  The first patch looks big, it only reorders paragraphs to fix the current
  mess resulting from minimal and incremental updates we've done over the
  last 6 months in reactions to some repeated mistakes found in
  reports. This accumulation has resulted in certain topics being discussed
  in a somewhat inconsistent way at different places in the document.

  Aside this big patch (which only reorders, doesn't change a word, which
  can be verified with "git show --color-moved", there are 13 small patches
  each touching a single paragraph.

  Interestingly, I discovered that the list's address was still present in
  historic areas of the netdev doc and in submitting-patches, which could
  be an explanation for the non-negligible amount of reports we receive
  showing proofs that the doc was never read, so I've fixed that as well.

----------------------------------------------------------------
Willy Tarreau (14):
      docs: security-bugs: reorganize the document without changing its contents
      docs: security-bugs: clarify when to Cc the security team
      docs: security-bugs: never publish reproducers of bugs with a security impact
      docs: threat-model: clarify the case of automatically mounted file systems
      docs: security-bugs: explain how to send a fix that can be applied
      docs: security-bugs: do not send archives or binary attachments
      docs: security-bugs: first-time reporters must send a single report first
      docs: security-bugs: explain what to do when a report gets no response
      docs: security-bugs: reports left unanswered for 7 days will be dropped
      docs: security-bugs: add a section for maintainers receiving reports
      docs: security-bugs: explain why directly sent reports add extra work
      docs: security-bugs: explain why AI-found bugs are handled publicly
      docs: submitting-patches: defer to security-bugs.rst for security fixes
      docs: netdev: drop references to the securit list in the doc

 Documentation/process/maintainer-netdev.rst  |  12 -
 Documentation/process/security-bugs.rst      | 409 ++++++++++++++++++---------
 Documentation/process/submitting-patches.rst |  10 +-
 Documentation/process/threat-model.rst       |  23 +-
 4 files changed, 300 insertions(+), 154 deletions(-)
