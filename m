Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164459;
	b=IBTBjdZpzboGvt0yTxLVA1sdZgAx0erMmZ8ICPAw5be6iB1KMtMkOOs0zj3+YWPEdHFh
	 Armuji/U8V70wEe/kOK6IzoI/VEKqp/bsJ9TYfc7Q4aDJWHsekgn18HWQT/x5FWhsyT6p
	 uipMSvYqBl6nC8uc32VE+rKEjzE2Swf4g3dQ4+otMAyFjMmlYaZLtIc8GgHRS4SLZRG4B
	 NvEBmQh7sjMKApo0N57ITJWtEavQZexp74IUlNHN76CFBayyheQQE7Vt+hyyl/QSLKTNf
	 ND62p3nnCwyjMmvPX7rYTldWdeSmpbsNHhHINZ6l7uoZ0XKbYAdGvBumL4FxaKQq44g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164459;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aWt49g3rCt1fc3Cp3NmaOkWccJEvydGBZmhtLrEfKyg=;
	b=dBX1MTlu42Jqjogt0JwiZtxX9dNoraGUibOsb/uWczlnMXJBWqek6EUxHa0VLNsX5oxR
	 dfNaFooRXCfhAeT4BzM1eQjBDsG/Zd9lxyV8SAR5OOWssXfJdaiBnx1tDb3010fdisHzn
	 2V438fEx7OChDVFGKbj4b2jWEiNcxwM7Ugia5WCnYKpNhMFVDtivhZ5+Uq0GGwT2M3t3J
	 HeU2K+5Ov9pz37yBa8kap8MuG11quZHUEypWdlNwOP1v3VYX5naj/VbnRt35FPEfJs5j3
	 I9QW/oWbJSYHe5IYpDMAizzLFJy9ekRU32ZxKQ2gYfWOFlSAEKCPKY9j5UBsX1WDaEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZaVPx35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C99606A31D;
	Sun, 13 Dec 2026 12:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZaVPx35
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164458;
	b=UkDcorNgeTlnl6tfMOma5Zw51Hu8CrYRW9r/lU3PjL1tibqH8SCtfAM8ee4bGr2dN0zX
	 iKij6cv86RJEhI9t6vwf35LSr/kzEJEXOsNrGdftHJwO85cUDL+phm6R0Fnn5ioLdNprm
	 WjAAXQR1kP0uc9uKASqDmhLcJM1xM7TeVf83zZNFwG+qi2yEApbsmWS305c4rCkbzYGCo
	 lHCyCTcwCSn7ldW9jGyAf5SNcF/FkAVKt4kK8BuPLoAG2k5bBdG+veZc2fnuDWECaDveU
	 2//UrcwJ/Fi1penwg0nkCbI9rqZvsmddw6x+VC50p9lNP8lwdEJ3ey17EbdQlQOkS4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164458;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aWt49g3rCt1fc3Cp3NmaOkWccJEvydGBZmhtLrEfKyg=;
	b=E4yfCeIQ/oqXnwvfD1zqCLbF6eK8Mn/0svE236Lu2YbBZ6v5zzJBsuTI2Hqw6nySQOhg
	 C3ac5b/AtrNMgsSWoeasen4xqsL/Jq3perF+050r79Tyd/7zHo6rHXXnJ0tbcJ1ItyB9e
	 NtCLCYyYy5quS7JM5yYye8nLmBNmDWXlEb8Q209nRAg0ik1H/sTia771VQqZObOBVZlcL
	 i+4a0jDE6B7In2TYKYadk/0SyEcgnkoVgn2w/oWNqm9jym/HLSarvK1N51IFvrcgYdeOz
	 sOzsoJhgI6GZb/Z7vW09xk9dxrLXJ+gDNONkYYWKvUEf4BM0BKD96njf9gSgOJqiJQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE46F1F00936;
	Sun, 13 Dec 2026 12:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164458;
	bh=aWt49g3rCt1fc3Cp3NmaOkWccJEvydGBZmhtLrEfKyg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DZaVPx35KTW0tdM22OmSHqHyUK5yUaRCnGXqoK56bpf1Fluimn3T47ODnOJPD4Eq9
	 Ooq+PNk9Q/Kvr0JNPQrn1qvUnuEglGOZoAhY6vO9OnsHcRKE8SIXeSQgeP4ENJeORl
	 myqw4qJoThI7ye55OKcFdOA8dJnU1p/C+FL5N3bpvQGEY9IBm0hFdR5Kp1B6/9EznS
	 LfZavB46za8Rs5RRHfJjc2jmnVyiKW//Kuc66OmwAjMGIgzh9peTq1KehWIdbNynuZ
	 TnzeqA4Wtq7dyV28HTjI6fmLRGIBTUQnW3eOpA25XjKm7rK6PsvFjewBXdYTDxga62
	 bTEdei7GLilnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 508FB5348B;
	Sun, 13 Dec 2026 12:20:57 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net-next v2 0/2] net: mctp: undo mctp_add_dev() when netdev
 registration fails
Date: Sun, 13 Dec 2026 13:20:54 +0100
Message-Id: <20261213-net-mctp-core-v2-0-227981335444@microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3WNzQ6CMBCEX8Xs2TW0Kj+efA/DgS5bWRNa0laCI
 by7gGePk/nmmxkiB+EIt8MMgUeJ4t0a9PEA1DXuySjtmkFnOldaaXScsKc0IPnAqKu8VMW1yZV
 pYd0Mga1Mu+8BG+p4SlD/mvg2L6a06Ta2k5h8+OzXo9oXf15GhRmeqSqL0hpzse29Fwo+eptO5
 Huol2X5AvMXo4TKAAAA
X-Change-ID: 20261212-net-mctp-core-2968175a61bd
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Andrew Stellman <bugs@stellman-greene.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164456; l=2791;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=2JvCHmY1W4ZlRaqTOdVuqlCPO5dp6rRWzz5f7uLEexo=;
 b=3WZBWXpxmkT+WRDKXrdpKrzrk5bJHf7wsx7/T37Tg0TmRWLTu+mpMWUf0V72nShgEo8ie1Jyi
 ykxzK2jzXAKD5iROGD0vUjfqInyi1F5jLgFhCX+CE+deGlZcyNGCsha
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com

If register_netdevice() fails before the NETDEV_REGISTER notifiers run,
mctp_register_netdevice() leaves behind the mctp_dev and the netdev
reference that mctp_add_dev() took. Patch 1 releases them. Patch 2 adds
an mctp-device KUnit suite with a test that registers a duplicate name
to trigger the failure.

This supersedes v1, which was posted for net and withdrawn (link
below).

The leak was found by an AI-assisted code audit (GitHub Copilot), which
also drafted both patches. Sashiko had already reported the same leak
while reviewing an unrelated patch; patch 1 links to that report.

Testing, on net-next:
- MCTP KUnit on ARCH=um (KASAN) and on ARCH=arm (PROVE_LOCKING), both
  with NET_DEV_REFCNT_TRACKER: 96/96 pass.
- With patch 1 reverted, the new test fails on both architectures, with
  dev->mctp_ptr still set and a netdev refcount of 2 instead of 1. No
  cleanup warning followed the new test on either architecture. Both
  ARM runs also reported an existing RCU lockdep warning in
  mctp_test_dst_setup(), from the route suite.
- W=1 builds with GCC and Clang after each patch, plus x86_64
  allyesconfig and allmodconfig W=1 builds of net/mctp and
  drivers/net/mctp: no warnings.

---
Changes in v2:
- Rebased on net-next and retargeted there.
- Dropped v1 patches 1 and 2 (bound socket lookup). Andrew Stellman's
  46b964bceeb4 ("net: mctp: don't hold a zero-refcount socket in
  mctp_key_alloc()") fixes the refcount problem, and e03681c922da
  ("net: mctp: test route input with a zero-refcount socket") tests it.
- Test changes:
  - Moved to a new mctp-device suite built into device.c.
  - Uses the init_net loopback name and holds RTNL across the name copy
    and mctp_register_netdevice(), so a rename or a namespace move
    cannot make it fail spuriously.
  - Releases any leftover state with mctp_unregister() before
    free_netdev().
  - Unregisters the duplicate if registration succeeds (Sashiko).
- Reworded the commit message:
  - The -EEXIST failure is reachable through the fixed names used by
    mctp-i2c, mctp-i3c and mctp-serial.
  - Links the earlier Sashiko report.
  - Drops Cc: stable.
- Link to v1: https://patch.msgid.link/20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com

---
Felix Marti (2):
      net: mctp: clean up mctp_dev when register_netdevice() fails
      net: mctp: test: add KUnit test for mctp_register_netdevice() rollback

 net/mctp/device.c           | 11 +++++++-
 net/mctp/test/device-test.c | 67 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+), 1 deletion(-)
---
base-commit: 5d3c93171e62a9892679b0c19d591533521a24bc
change-id: 20261212-net-mctp-core-2968175a61bd

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>


