Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728028;
	b=ORg0lqs1oK6kwV0DJlwUGrcUJ7n6ibY4+q5hu7dLoWeRFZKTNc+HwQXarqyx4Snf4bZj
	 7r51t3Eay5/dFcqlSsEsmfOJxuBkwnlOyKvUEMaYjpEImqNmApVgtsh6eUUnHrHsrXxLv
	 71Au/nQhRN7DEJLe7XH+caPZSSFnqge0H2lW92Xr8phv7Jn+yAIzOsx4qlEaxXA59IJGu
	 h2rKW8nxhzC3ca+dMUzyeXX207PpNmIZKapsm/ot84vj5Tn/JDUJs3Kf3Q6A7yiMO7tYs
	 8JsJ02nAaUvCvEuqbesqwU9s7g9PxwyuZGPNMTdDSoiQnDwQM/1jsgMzaMhwAe4GT2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728028;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5K9PyslZPkab5+Va03Fwb2wcY/Kq1ye02VrVhz82oEw=;
	b=nBdEeUtA0+5E8zfl35hgpMqvw0ySCKsST2XNNncGvfYi0jbbKvdJpy/MuOTOsRTgxP1I
	 +uLyUcHig6uJanFyJKL5IUO7XgjjOtCnf0Dvvc3mWwYh6YcYaE5uripkq8xnnZSz9i9r6
	 6DBPu81OI5aLJmgQF0vt1PW1PhSC8sfOPQXGh9QplpmdyqxUSZxXPdxoTFsvtkLW3gx8/
	 u1yqmXhO5/dYLf99M4ADUu5FTqgV4PQSM7iTncgIZaAwwJdk4poJ5jgRm+BlwuWJ5j2Sv
	 8F5ZEllAC0U9zYl74tjH3d2JBjZc2FavHzE1uc1hHdkF2Hu3zIMHFzeIhbh0GEWKYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7ldSpKM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DEE606A33F;
	Sun, 20 Dec 2026 00:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7ldSpKM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01631F000DC;
	Sun, 20 Dec 2026 00:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728028;
	bh=5K9PyslZPkab5+Va03Fwb2wcY/Kq1ye02VrVhz82oEw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B7ldSpKM3QUIDwwEHmMQrLJC/NipAJ6Yta51bfPKNlAVg0kbC85StX1L6c3pYu2EN
	 BRTvWYSzHu3Py848xSfknllGgaU7m1QRqg5Iwbv4pafMiXzyPi9nsDOYL1zY9AH9OI
	 8gaQWshb+S4MySXIng1X00bAi5fD1fxMUdI3bK4Dewae+osoVCob/zFQLJEdJu1rHp
	 IdQeaavZThEi6D/w0CMwbapHAEDhKB85naIihTn6t6zHeunthE6dQ4nPCjXOs2P+2k
	 Z3EiUMA998eQ0ShAlSGrLILsMzH/7iWPUlB4yzZDsxuNomtE5B6Lmx8BjQrtxBy5Yc
	 +WNpLnGuGRD0w==
Subject: Re: [PATCH net-next v2 3/6] netxen_nic: inline P3 MMIO doorbell and
 status register accesses
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Sun, 20 Dec 2026 00:53:47 +0000
Message-ID: <179772802746.3147.12449294642000560935@kernel.org>
In-Reply-To: <20261218032916.44339-4-GermanAizek@yandex.ru>
References: <20261218032916.44339-4-GermanAizek@yandex.ru>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The benchmark in the commit message of "netxen_nic: inline P3
  MMIO doorbell and status register accesses" does not support the…
- [Low] The commit author email and the Signed-off-by email do not match.

--

netxen_nic: inline P3 MMIO doorbell and status register accesses

This commit turns the NXRDIO() and NXWRIO() macros in netxen_nic.h into
static inline helpers. On P3 adapters the helpers call readl() and
writel() directly instead of going through the adapter->io_read and
adapter->io_write function pointers. P2 adapters keep the indirect path.

> Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
> against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (6s):
>   Before (Patch 2): PING avg 0.426 ms, RX1 620, RX4 613 Mbps
>   After  (Patch 3): PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps

[Severity: Low]
Do these numbers show what this change gains? The two lines report
different metrics. The before run has RX1 and RX4, and the after run has
only TX4, so neither throughput direction has a before/after pair.

Average ping is the only figure on both lines. A 0.015 ms difference from
one 6 second run could easily be noise.

The most recent TX4 figure earlier in the series is 954 Mbps. It comes
from "netxen_nic: use RX-only NAPI poll for secondary MSI-X rings" and is
carried forward as "Before (Patch 1)" in "netxen_nic: allocate ring
structures and buffer arrays on device NUMA node". If those runs are
comparable, 935 Mbps here is a small drop.

Could the message give before/after numbers for the same metrics, or
leave the figures out?

The "Patch 2" and "Patch 3" labels refer to positions in the series. They
won't mean anything once the commit is in git history.

The code change itself matches the description, since
netxen_setup_hwops() installs netxen_nic_io_read_2M() and
netxen_nic_io_write_2M() for non-P2 parts.

> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
The author address (germanaizek0@gmail.com) doesn't match the
Signed-off-by address (GermanAizek@yandex.ru). checkpatch.pl reports this
as FROM_SIGN_OFF_MISMATCH.

Could the two addresses be made to match, or a From: line added? The
other patches in this series have the same mismatch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218032916.44339-1-GermanAizek%40yandex.ru
