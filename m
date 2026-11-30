Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015256;
	b=GxWYCeRi4OacFJ/T5eSEK9SkrLqFczVkbkcd0Qpbup1CzCJ4TP2wyPz81wkl13nv7aKk
	 i4q/6yXz70KMJN//kEQOwH6n36u+a8L1aXrNG1JeYfhcoXI7e4xwsDsRwppToRjgdw2fT
	 dLHg87enDiOI7JYR1HGFtdwvulynBIKeOM5EVSkzY9uBXuaWZog257OjsgpGKXc7Ipe0s
	 a9ymZ3KjvBeWLUxMKKhE5YQXUpUmw3PqogUs+dkttw0ePY8XInhYh64BqabnKjJ4wgFwV
	 Uh3e5sf3OI6/nd1kiehO6nTqe1HbDo4m5lXmyUAHMS9trwyIVhgCU0ilGs26KudNNsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ipvQ1ru0Ak/gW59wqE+lg5pLKq/R9GPYSwS0rk8o1Y=;
	b=QA4v24n9nohzr2K7+qEq5mDtaimxwqsvX6pfUIQIz8tUOTfP0OmmjaPN/fbYo0/A1I2H
	 KIuZhoIOr+CPyndJy8PR38gh447IRYOrJsDUd10YShX4S5+UmexMXRN9DC7UxfC8Dt1aQ
	 sOgs0EPA8wNh5i3Z/SiQ5Y9zf42RjRhjxTDrazJ5sBF0xEt9PHvftLIT0cHxUes4JSNVE
	 8n/6PFYMQyZQzzaIkgwheeJ+19O7sYDOCAEu2UpXHqZO+zBd6eW+HS8P+svPOECoVNLaY
	 F7gtOGgTP4e/b1Z/OwwQpXmLZ0sJv5ecKiYvwuYxZVZ89MgVnup8Nx2Qp8QAMoWr2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVWbmOV0;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1C4606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVWbmOV0
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4efdc8c20so57811697b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015255; x=1796620055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ipvQ1ru0Ak/gW59wqE+lg5pLKq/R9GPYSwS0rk8o1Y=;
        b=eVWbmOV0oJmuFmTLwYmr6AQfD3b6YBudDgI2IEiOdangkZcvRoYk2I3BhVID0HcqI6
         YCzh/s+LqKPj8QFlyclulOrrno6Xdz4mP+s7nZpgzaxX520zyDsr1bf05Gk9sHgeVjH+
         g6IEN8JcwbtBZcdBakhXduA2K7Vub2xgj8rqlim5Egyies3nZdx+HbckzbuOUeP0gjF2
         tWWq7cjHm2BAzktMpvYzsoOqebScioOumyTKj505dSLZqp5zY1KgOXIxl+fBgTKP5P+g
         rL7c/ffFPlKenjwLx4CGwe+BNchtUxa8xq2BftWqzR/7ugkS1zGY6h51nKqFtaRejqRv
         985w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015255; x=1796620055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ipvQ1ru0Ak/gW59wqE+lg5pLKq/R9GPYSwS0rk8o1Y=;
        b=mOUjEk7Ay3iC6CNkPq491WznssTUV9HZyfNfn5qZzfM2LR5GIn5EEgvvCsNy+6YmUT
         p+YM9sukp+dAzGtc4hnHhU8P4T3LWzmUOEGSGVx9xek5XdWQzAHPWoxf62xiYe0YKdI0
         Vfps312mSi7TdVtySPRRvZYnyT26CuHkvJudMFlSE3XMyNX/nCkyOV7fiVmrkU2EBrOU
         1RCC7dv23njBjMUt0bEuw0sCrz5NIz1niiU7IUr2lTu91PusNXvqgQrGqzxHGBzUPGeP
         LlsCLCIDca2Mw0wuWCVs+rAVNzrfB4ItVMsR/YB2vfqLDSR8f49fDv+I7RUXofq5Bq2V
         aBdg==
X-Forwarded-Encrypted: i=1; AL+hErF3p1oSjCT7v80kejxiAJGlfepNq/X73ihI5r/8IEdNxTiBpBGz1GWhZROnzYF2E36nk9E4nKlHyUenWWA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tXIIYHKcI/xK0bloYYnisTe+HdvFnVd6nERpvzs4Kj2PtrpTk
	FdL7NLqpQrdpo/K72rMcR4qQgkKiyvBPotWjq0WccKT6Px+Gk1PaPC2v
X-Gm-Gg: AZFdTZeVreBfbPTU0VwLaSSbSWZh1hon5cAFTJjGbiBufMw8yegf2OW+rBOgxHaYq54
	9ktWnS5YJjYPeiFf/lRFf3qdlmo38W2psRhPpJxVx1kMjzt0729E2jIGT3BjmoolVUfVhmewoIs
	8D6OfSwvqdOaZt06Oklr6kPxy9rILNP3fl9cO8lLCBAGIK/WSmUcUjNR0cTzwWnhoR1/IO/PjYT
	yMwfOPDvjnVISyuFp2T1ElmoLaZdHZx3O0ts57pkDDFKumFDxY5QA9pqsaOhWBp422QrBQgPUIx
	iYAFhj6Fwr7LL0fFiRZWbKPGwgQzGE/t3AlVPw2y3WQmWH/rWXypwL2ZwQ++cYJ8zdIYl04dZ9s
	vUDTTAXKQy0KspD1Bs0iCj8zw4dgo0rDdcPDsIhZwegIUqWwNxC0bLdtVLMqz3iQCvencS8mpa1
	yvFufj+3Yka4zZWhPc1TOQhEFcivlRMJ3MK8Kh5eoZhwRrVtTzgXyjssWIwYEgSyvxmHCRjLPdm
	+wvIPcG9IA9mKDtaWRZeXCJ+FDJQrsjJp5XGbKmD6hD1tESPJ+/el8ZMlfb2oqFCgVMuemRYPPU
	Akeb/z2zN/iBCrHCkdstVMhlT/yrdVXbKcQJ9Yht+v+0Hz4tFYOP1v2EoyxkbCxwwhU6XRuTMQ=
	=
X-Received: by 2002:a05:690c:4a05:b0:8b4:f721:fd62 with SMTP id 00721157ae682-8b5204e1c88mr123810927b3.48.1796015254998;
        Sun, 29 Nov 2026 21:07:34 -0800 (PST)
Received: from VPN-156-19.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm126540357b3.12.2026.11.29.21.07.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 21:07:34 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	kuniyu@google.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	tpluszz77@gmail.com,
	brauner@kernel.org,
	alice.kernel@fastmail.im,
	kylebot@openai.com,
	joe@dama.to,
	leitao@debian.org,
	xudu@redhat.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/3] udp: Fix bind conflict check bypasses
Date: Mon, 30 Nov 2026 00:07:26 -0500
Message-ID: <20261130050729.893-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

An unprivileged user can get a UDP socket bound to an address and port
that another user's socket holds, in a state bind() would have refused,
and receive that socket's datagrams. This series fixes two bugs that
allow that, both through the bound device, and adds a selftest.

These are sibling vulnerabilities of the TCP one fixed by my
commit f675070191f2 ("tcp: Fix the SO_REUSEPORT bind cache admitting a
conflicting socket"). Both predate git. They were discovered during an
LLM-based audit.

v2:
- Drop v1 patch 1, which commit d77700039d09 ("udp: only quit inuse
  scan early on identical SO_REUSEPORT sockets") fixed, and rebase on
  it (Willem).
- Patch 1: take the socket lock on IPv6 ping, raw and L2TP disconnect,
  which now writes sk_userlocks (Willem).
- Patch 1: move the VRF behaviour change from the notes into the
  commit message (Willem).
- Patch 2: read the device of the socket being bound directly and load
  the other socket's device once (Willem).
- Patch 3: keep the SO_REUSEPORT tests and update the commit message
  (Willem).
- v1: https://lore.kernel.org/netdev/20261120174341.35873-1-juanagusnicco@gmail.com/

Juan Agustin Niccolini (3):
  udp: Keep the bound device on disconnect unless connect() set it
  udp: Ignore a connect()-set device in the bind conflict check
  selftests: net: Add UDP bind conflict tests

 include/net/ipv6.h                            |   1 +
 include/net/sock.h                            |   4 +
 net/core/sock.c                               |   3 +
 net/ipv4/udp.c                                |  55 ++++-
 net/ipv6/datagram.c                           |  35 ++-
 net/ipv6/ping.c                               |   2 +-
 net/ipv6/raw.c                                |   2 +-
 net/l2tp/l2tp_ip6.c                           |   2 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/udp_bind_conflict.c | 228 ++++++++++++++++++
 11 files changed, 317 insertions(+), 17 deletions(-)
 create mode 100644 tools/testing/selftests/net/udp_bind_conflict.c


base-commit: fad0d57b12f6979bc0127f0a4f704c6d7177ca78
-- 
2.43.0

