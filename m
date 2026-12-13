Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126553;
	b=uDR9vX65uxfYDzh8F0vszVCmI1JIE0FaG84xl12gWOF7vYFsup5nBLQcCQ1AJupgJPmr
	 NY79gO7/9zZ7C52omgGhvj7utOCKAmEvVuU/phNUh4A19g4Lh4ggUJ9rzn1V6/5y45d2w
	 aMzGxlEK57Q1VpmulHbr4vODda3Y+W9cr6bxStSgDhq7ygzWW0CRuxzxQZzql+blAt4YF
	 M+PE4MhsTvjilGCwYFlsOlO5sSPpG3r915h8MlvtoKZFI4X3+O5ur1nduymqvJYEe6StL
	 M+Jpyrz16vzpH4I6JDxH7IMI1Lv0Ss7jcfPh8S8cqi5qdh59b15vnDhxVYk/akQDfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
	b=QtLXe2hwSaN85vrvqwxeKhtHQSFO+SN2X2WUh//tHDe1XLcCtoyMH67jaR6TN+DDxMJx
	 kBFlHIbP4q+e3G2AE4uXYg7EHfwSvZHZV91S5wMdF9yrgvnnSPNvi+mSVdn/KuAclw9Y1
	 B6lDsXyrSkf1RoXYezaIryzbWaVuWEXB3Ory95UTtAMZg53hGQ3GaYj7AXh9/44gGit7n
	 5MnfzVYGjpph2hIiW0DgLirZK6Ps0xobByvZw53xxF6EqH0OQ/rmz7iyWtLMtuGLYtycs
	 eg0OmDUJoMfZDOwY7ul0WbE9wOfaMPmxAmwmeyI6t+2D3joEZYxQgpcTgzAyIYOXtQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NV/58sLi";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3103606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3103606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV/58sLi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf7625cso2313245eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126552; x=1797731352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
        b=NV/58sLixbBoRM6wddXUJ6k8UigQbuvi+xqcKiCFM7osazesXD/o7kOPQZO1pTrFZi
         32+xZBlQkuy71FKuZDGC3529WwMiMSmd8hFEiOf+2jVO+6ZNFppt69Z5AlyoImFj6VbH
         rOtE9R7hZKnmT/uNZ1s/oR+o5HeLX+9VvtBY1KaI9BTLfM671yhxLSyY+5GmDXc6n+D+
         +2pdRTIroaM78v/0C+j7SAT7sD9WB+YlSqE2OsBcOPzNVkn3PXv0Pt4WOSx+h6EneJQc
         AIagMN1Cr/UDHQVEibhv7IxTexFweY9OUhg5rGGOpu+tWh5o2dKxfG15fRBgdT65jIzo
         5yPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126552; x=1797731352;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
        b=J3B2EbkbXOny8gnBMmkTEsMcXFoH0Mur02sDeLvdrv0S5gzLNWMH9oYDvTwHjTrjtC
         Fsf0nDdbMwlmNO8n+rmaH5rtdhKn88mIy+ICXB2Flr9kkfWPv8tBdalGzRdLSRZodGCr
         08Kv1kfkz6yRbrnwran1mzUoD8Q+WnzfG6wqgRzMWTc2BhrOgOsciaNezZ5B07QgLanC
         phLh+iFbmLP4fxWpJWDEGkrl2+oqPGoz0eeOOq/4mzlr9aMct1XqEvy3LswdfzLufovQ
         F/5MLNROTXJwNMYs0yGWWDxe0fKEZuChdKgVsxJPrUTKpfGsZMFPnqNndNKMyiKieF7M
         e7OQ==
X-Forwarded-Encrypted: i=1; AL+hErH4J6o+L13zglo64ZPgKXvdSxgcMcFu1pbSavTjHxz6vvMCEkBtn6Tpg+b9l9SlOJgLhg18eebsEpk4azE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYHO/rXos+OkihQDtxFyNwOfBv3R2HZRKxLIjPwK8Mj40Wnfbq
	/48R4qh06p2EeMig0qnY1AqBGyKAG0ja6tC+DoYyahg20z9mfuvwwtht
X-Gm-Gg: AZFdTZeEttWVUOEEPwv+TZYVLGhM7Y0pltScS8FH0Z+/jtbSQJpJZzl8wDw4WpGHx1Q
	WbzVQ2ZTuW3n7zoiHb0ryyDrDPTXTfv2BxzC09k6oFkpJOqAQyTpQcXDNknm8CnInBsZXSJn/44
	1zku2B83vo+5c56OJEVQRxfRzevMqpN9r8j/Dfn/z5LRXBFzA2/xsXEXbejVpNumtCZhRtr6YQN
	KovF6RdGpD9hJUTI5OJbW3HolDs03gqHuf2GzxAEzFD2H+RsWFb55mzxs5TBTP0PRhOpdgoTnio
	uxMzdK7UgQGrbYhv2eQ17vrqwTbq3iBjHhDDc1t00OHEHNhIBMqGqyCZMvJIfLMLiDCiT31UddI
	iw542+JcjDaPmqnzhrDl5gkej3jQINCzH/SboQKUtwTlZuOnzz+PZFgbhwexpZ+X/VPTdU8u6A9
	9Xz48w2/9x6qlJwauf/ee/4n3HYGjDif8jbdXDjZZPebh1RJXo3pAt0yLcpC2q18hLIsJ1B036Q
	PAOOiQgQ/w8YKZ962QnlT1GzMDZ8SvmlIQEnkFe5ic0n6v4/cOaVezJRt2qHjTz72k5vGWQWON+
	TrTKaGe0q71CPSbXP5PT+hw+y9IJZAyBwDXgECUJVATCtLWZ3JBweyDhecXRj0EPBdg7tpYm8A0
	aodZCmFyIHIvLHW9Qfe+TVKo=
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr2589361eec.31.1797126551670;
        Sat, 12 Dec 2026 17:49:11 -0800 (PST)
Received: from DELL.taile6251f.ts.net ([61.39.199.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm13270784eec.1.2026.12.12.17.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:49:11 -0800 (PST)
From: Beomseok Kim <dilddream31@gmail.com>
To: mic@digikod.net,
	edumazet@kernel.org
Cc: Beomseok Kim <dilddream31@gmail.com>,
	Matthieu Buffet <matthieu@buffet.re>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v1 0/2] landlock: Fix UDP autobind check/use race
Date: Sun, 13 Dec 2026 10:48:08 +0900
Message-ID: <20261213014811.637568-1-dilddream31@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This is the Landlock UDP autobind check/use race fix I previously sent to
security@; as agreed there, I'm posting it on the list.

Landlock predicts a UDP socket's implicit bind(0) from its socket_sendmsg
and socket_connect hooks by reading inet_num, but that prediction is not
atomic with the autobind: a task sharing the socket can clear an unpinned
local port with connect(AF_UNSPEC) between the check and the bind, so the
send path then autobinds a fresh ephemeral port with no Landlock check.
inet_splice_eof() autobinds without going through socket_sendmsg at all.

Patch 1 adds a socket_autobind LSM hook, called from inet_autobind() under
the socket lock immediately before ->get_port(), and moves Landlock's
check there: it is then atomic with the bind and covers every autobind
path (sendmsg, connect to a remote peer, and splice) in one place.
inet_autobind()'s callers propagate the hook's error (e.g. -EACCES).
Patch 2 adds a regression test that fails without patch 1.

One point I'd leave to your judgement: inet_splice_eof() returns void (as
does the whole ->splice_eof chain), so on the splice path a denied
autobind is still enforced -- the port is never bound -- but the error
cannot be surfaced to userspace.  Returning it would mean turning that
chain into an int return, which seemed out of scope for this fix.

Based on mainline commit c7e6e95444f8.  Built and tested locally; the
selftest passes with the patch applied.

Beomseok Kim (2):
  landlock: Add socket_autobind LSM hook to fix UDP autobind race
  selftests/landlock: Add UDP autobind race regression test

 include/linux/lsm_hook_defs.h               |   1 +
 include/linux/security.h                    |   6 +
 net/ipv4/af_inet.c                          |  38 +++-
 security/landlock/net.c                     |  62 +++----
 security/security.c                         |  15 ++
 tools/testing/selftests/landlock/net_test.c | 195 ++++++++++++++++++++
 6 files changed, 268 insertions(+), 49 deletions(-)

Cc: Matthieu Buffet <matthieu@buffet.re>
Cc: Günther Noack <gnoack@google.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: James Morris <jmorris@namei.org>
Cc: Serge E. Hallyn <serge@hallyn.com>
Cc: David S. Miller <davem@davemloft.net>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
-- 
2.56.1

