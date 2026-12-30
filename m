Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632876;
	b=Dw8NSJJ35ce00UMXpGMUxLJFNdvsAqQ96PGTL7dIIaGd8PRU3EylHRf+QHHUyjUHQtua
	 qCcJvSY26Y5urwculKHyYzk+QNmyCSspbqy9v7+0kGgq0wyczEp5F7bQDF3MIBlOBcrwa
	 qP3vvvPRT2ftd1Tymwj5vHviAV4b8b1fJOP/bC7gBycI5R88aB2VEbNnfiEvh/WbUaiSS
	 hSTAFIads7PYl3vH0nc1L28H/1Lnc2k7GJF9wV3Bs+lpzAXErl7ytjH+rdxIhvAjTDJoS
	 zI+yAOnpVwCdR1fFKESStn3fAzxDJje1CMj9TF2u/iK5Q37I+SfEIWIPuSzyygjKpLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632876;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=M1mrNgvJu9nG4n579Yx38DmhtR47prqylFJ8N8JBxnY=;
	b=Rwvs2e5GpvXCwIB/nBlxejaIrLWUb5AIEGuN0fw7XKKqXqp39xXUDHVfIM3BR0VFhHV8
	 gKwT4DB6FY6BKB4OiXrMNgjKVyS0aSnJn6CfuuiKx7KADGk8hScVePPsprZSeXswLpNhh
	 gKOwWF4ooSg4YyOW16zQS273GegzhKfyTfQEYurf9vaHKktHnNsyV3QrX7Q+HlQaD8NNv
	 yORSqJQ4r1v/AStwhiEEhddsCO6p+5+VzLJaGgNcOl9CG52qG3Ga004U/e76UexacW6DP
	 1SQ7PtB3JApL9e6+SGJVZU2TJrCrRBlLFZfJ5ujaF/8dPzhD5WDuTXpGZHA7jg6dmxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b="fhM2kF/b";
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65013606A31F;
	Wed, 30 Dec 2026 12:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65013606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=fhM2kF/b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798632865; bh=m/D9M6hkUgcVWorN04kdn5T0vuHN+KjJhiIwohX75uk=;
	h=From:To:Cc:Subject:Date:From;
	b=fhM2kF/bnWTPGflYVN/i6vCLtN0fGwgYwIf2MHnTo/LLw7Y4t+DiwdG+5r4e9Gd3k
	 zcAo8dOpBKsweYwrwkeJnYbO8c6b4G5dzs1cEYpXv5/xeu54ewL16XVEzaZ6MZkEV2
	 7eCpAfmKpTFoO4OIcf42ujhEmKbkZvf6H/qVd0ij8tc4fnkMFd6RLWLYIef5jZGI69
	 XVvTflt1NeVUF8lBruoc2FpgHgpxSw8GlhYw9LV0HqJPf+n/97OyxiQZSQ0LhbIN1u
	 mEzQxNUVLlulEv5bSv6xHgPxiAx2oCGLSSLRCIiUvN8LLqhNFewwRC+ZRdK9oPKv+j
	 oWMOW0CbfL9Bg==
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jzpsY3yfPz9HXN;
	Wed, 30 Dec 2026 13:14:25 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jzpsY3DJtz80ks;
	Wed, 30 Dec 2026 13:14:25 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzpsZ6HMvz8sYQ;
	Wed, 30 Dec 2026 13:14:26 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id B7B2380119;
	Wed, 30 Dec 2026 13:14:21 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	HW He <hw.he@mediatek.com>,
	Zhaoping Shu <zhaoping.shu@mediatek.com>,
	Daniele Palmas <dnlplm@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] net: wwan: mhi_wwan_mbim: Fix duplicate links and a
 use-after-free
Date: Wed, 30 Dec 2026 13:14:09 +0100
Message-ID: <20261230121416.623279-1-kernel@phwe.de>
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
X-PPP-Message-ID: <179863286208.3059033.2118862596899055807@mxe95c.netcup.net>
X-Rspamd-Server: rspamd-worker-8402
X-Rspamd-Queue-Id: B7B2380119
X-Rspamd-Action: no action
X-NC-CID: qII7AX0fCbJBzhsXGJe1MX+xzuEYJiV6+y4k6kLszg==

These patches fix the check for duplicate links and a use-after-free.

  1/2  The same link can be created twice on modems with a non-zero mux ID.
  2/2  A transfer that completes after its link was deleted can access the
       freed netdev.

Patch 2 looks up the link by its session ID. This relies on unique session
IDs, which patch 1 restores.

Tested in QEMU with KASAN and lockdep. The MHI functions that the driver
calls were replaced by a simulated modem, which sends the packets back. The
links were created and deleted via netlink. Not tested with a real modem.

Philipp Weber (2):
  net: wwan: mhi_wwan_mbim: Use the session ID to look up a link
  net: wwan: mhi_wwan_mbim: Fix use-after-free in mhi_mbim_ul_callback()

 drivers/net/wwan/mhi_wwan_mbim.c | 44 ++++++++++++++++++++++++++------
 1 file changed, 36 insertions(+), 8 deletions(-)


base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.53.0

