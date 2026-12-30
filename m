Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651681;
	b=l8jzVFLGcNEEAwE02E6P2LWUk0B8hITjcGyfNJmjkBrZcQScOFVxRGs6rgckHfg31ZeF
	 5Op0iVqzOpOGoWCn19qmlwYhkRgKHNv3uQP/jyIEJMzfnaWgQuXSzGXda6rwNkcqC3Ntr
	 KhWK4b7uHpEDKn/X0HfBLYXoZFZA+y1+uMqj6mV8hqN/uweOajvgeAAVshawJ5tTdSlyl
	 ScPSlxRZV4mStBbjT5pFi9G96DYHYgmanzmj8gIqpaI6HOOaXqP/QqmJw7tB5uNXEZGiP
	 ssS38gzi4L2V+p6GA+0mtUKogfVulq0sxv9m2u33XESyBNN7RT7w/iRvdYulcR9nq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
	b=42V9UbCReMs65NQAPNUvjasf5Uji/0uV3bXV96+XUWiDLuQJj8uccDAxW/rrSNDJziGV
	 +8xALsue8AnDjCXGpzENebopMtCP7YKSCOd58Fgwib82FAQO4W2pvYqg+DSXEBb5b0BYn
	 2bU1kX0m37rvgnsDiG+FGCLBR77OxWqWW2b4QVQMBohcnL7RH5D8z6CH1C7rnrgkrmN5Z
	 7h5CObz/bHtiUSuuguaQf1/Wm7OOb6hCCTfittzfyI12PgyG99Gim51hBsFUyFrvjW0va
	 OCVXjXYwGXYuHgva1REx/4LWhDJbfdUL8f6RMSVmIqn2sBGjxiITX4WCtLQOrqCM4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOAlBrZ4;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D91606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D91606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOAlBrZ4
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3330748a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651680; x=1799256480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
        b=zOAlBrZ4TVub+KY5rL+9jcJklKciVac36kWcjb8sX5Xoetl7TAS7LjZI/QddJLt31k
         RbR8auZTpCQhJCscQMsVsQdmFPfjtjN1v2tscK3UJ8ju9yWamtNceE9cIsOWU+/Jf4Tw
         +s7DDvNEIR9kpHe0sRHRcl591zcp8hGnkeX7k2vyXX8BX4pYyj+XUulCv84HWELW5673
         pjMaQk+T71YRNEPMi8aA7WV1dNH6E/5HmYNSH999jjF+PVvJU2C9XhNx7XQk+0IR3hLD
         flkJah3oY/+3OKs6xGbc90+Nv8NuhiiSBj5ZfqzFvhEH5zM7zepjbQSeAxas34norBok
         wtew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651680; x=1799256480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
        b=nTT3ulYn9mTJwU7lEJUCSBoNkJDjE/qAbOY7xymz/3xRI8WIKAWTXxxqyVCS1KoU3e
         Bidb0essKIa0nff7sxbWzcyDYDtYcf9zntOuPFJUVN4IoQpSRGHLT9Mc+fWvFHa4EVdq
         XkrZELLJg7TcTZiPWfAlSrCUKf3LypCKgqPvhAIb8eX14Tk4qY6rVLcOF0P11EMovLre
         2+n+mNQGTh3gt/4I9CnFHQmZkXS6ILLDDVYvALJnwcrt2CAibylcgUx91rbgwcf8IfE8
         KKFHELOCUiMk1QvCY/KAt+GYq6EETH4Ktq3VzHWgDCKD71ihi2n88eG/lJiMMl2YsIVO
         Fj7Q==
X-Forwarded-Encrypted: i=1; AL+hErGm1jWUGYNzVbmHeZzhr90wKNhYlUn+gBpNRzxEJID5xIw+wKuY1nh/fhXW1VVDiheFKWg+BSZrdIfsYJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFrZgY/N+67JOhhBHO0Ea4Stqv+yT6i/cv4gEaki06V5vVRIXn
	XMKkkWyk7IV8joYTROtJo272ixrR1fCSOy6FQJAJaP5ybBmCui4lFTgl
X-Gm-Gg: AZFdTZcSiiA6uqxly2To+9T0b4fCCSTaYsx7KymvNfPj0xLV02vJ4HP5hgD7MHLDAqY
	hMx8DcyQidRlByaWUUSFU6bNO9Vs76e5SAdbAjV7MdinNLkFMOMOeK/daDx4jOdWYTnbc/B/yCZ
	1uhoxQrIWRcUKwUp9/8hnzVkD74dyWelVAPjtumN4fWXCej+9ntLJrgKdtqEOPryYokg7phyTlA
	AGGSWlDSgKqXPbUwBCHlTjVN8ASfHGZVrkYwb/TrO9wIfKVVPH6kZIxY2y6PZrqB2EhFCXwU8+B
	CfTRsawy34EZT9goC1XxsPElOCISyjZRTaVyvqurcdzk9azKUVWzAYCKTguRIEiSmW0kEknzmIB
	1dR8Pxlf319/QchOUiOF52FpXdm+HjFyScpELcSXF8BC5CoPCu6/DpESYfkA6nka9CdxfuWK2Ff
	EtUdnlDMJ69T8ySDe0ERu5m0a62/42ic7OJXbQq+bfSOdAaPDokbCzF+AeGthRERNUVtecsDUyp
	0qPNzMD/JExjc7PwYRCchUmiGpNkMm2Y3abnrifXKsJhXhqS/Ljo5+4z7VvuH+Qb96yP//AVVyp
	wyzSNFYtstsrpPqcoom5plJSmRubt5q7/+4MCc7lodj5nrS83xCe
X-Received: by 2002:a17:90b:1847:b0:3bb:71fe:c159 with SMTP id 98e67ed59e1d1-3bbbb8e2c22mr21447991a91.57.1798651680245;
        Wed, 30 Dec 2026 09:28:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:27:59 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net v2 0/2] sctp: fix restart on a closed socket in SHUTDOWN-RECEIVED
Date: Wed, 30 Dec 2026 17:27:50 +0000
Message-ID: <20261230172752.26618-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If a peer restarts an association in SHUTDOWN-RECEIVED state after the
socket has been closed, it goes back to ESTABLISHED: the peer is
connected to a socket that nobody can use. This was fixed for
SHUTDOWN-PENDING in 2014, and for SHUTDOWN-SENT in 2020 [1].

Patch 1 does the same for SHUTDOWN-RECEIVED, patch 2 adds tests for it.

Found in a long test sending SCTP traffic between netns, which ended
with this message:

  IPv4: Attempt to release TCP socket in state 8 000000006c59a49a

Tested with virtme-ng, KASAN and lockdep enabled: 3 of the 5 new tests
fail without patch 1, all pass with it. sctp_ifwdtsn.sh, sctp_vrf.sh and
the functional tests of lksctp-tools pass as before.

v2:
- patch 1: only check sk_shutdown on TCP-style sockets, shutdown() on a
  one-to-many socket can set it without shutting anything down (Sashiko)
- patch 2: test one-to-many sockets too, check the state of the
  association, and don't take every error for a shutdown (Sashiko)
- rebased on current net

v1: https://lore.kernel.org/netdev/20261227172253.4105668-1-w453y.me@gmail.com/

[1] https://lore.kernel.org/netdev/20200520151531.787414-1-jere.leppanen@nokia.com/

Abdul Wasey (2):
  sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
  selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

 net/sctp/sm_statefuns.c                     |   8 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 244 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh | 100 ++++++++
 5 files changed, 353 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

-- 
2.53.0

