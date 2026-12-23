Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992492;
	b=Yh0E8iObTEjXHsYUMwPHyyn8SJW8o572COt/6denRrnxOFYfDcC/a+Zay3tY1x96W0K4
	 2V7ZDB+HTZygr8Bff5FkwN+GhwPwJTXmFnZM+lvlA3RBB6EQsCEYAWhWwllUWHyP2YxEs
	 xjB5rvj0n74LK8CFdcaJ9grwSnWnzCugV1Rt3ljsoMD2Bl01Cb7DpECBYNCc7bArqtyMA
	 zGpCRmyqEHmIP+LfZAy+RebUSAyHLNkwrPbfT0msdt/siMD2uXJUrkTC64GO2pHwfw8tY
	 h2HJDJ4IGbINSo2eYkUzyR+L8fRvRXlWlrGampRmpdwHCigyDdBX8kR2lObt8Si1jsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992492;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wFpj5zPqjDXNNns4mmXXLD3dwx+K4UaaI8MKfHqQVcY=;
	b=LMS16yV924tYaO7A+TLPUss5/WydMWu5yL1iYNRY58ruw0zgO+W/y9U/nVN+hqx2+aGb
	 adoGo22k8SRm2oCbSnxR1A8pRTaSrD6DDLkA5yIkbb8/TYYLSpOKCYgeWY0tc3jLRybqn
	 DV/ceqTPyTlj51KbHECNihD/OQ+P+harxwpsu3TWPvr/RwZu3oI6V3NM9KXuXkSQnb5cC
	 qEkEyrrWsW1xlKfT15DP3TUwmca+rvqVavLf+l0yut9CEtH7k6hvq7iRnT82A5GXWz5e3
	 MuvHZ+j217Oxjql3ZmMv80Z4IQFfxwqyWwpUoy1sGmKYOxl/xwEDA54a8kYCCfo+9gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gz1TJTZA;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88876606A684;
	Wed, 23 Dec 2026 02:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88876606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=gz1TJTZA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797992480; bh=wFpj5zPqjDXNNns4mmXXLD3dwx+K4UaaI8MKfHqQVcY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gz1TJTZAZyRcpfckYk2U09s9NM+g5A4DDDWfYzBrhaD936orBpxWvqhoN6ANCfVgu
	 wkhvm8NovlBh+/xL3AKCRCQrKKq2IdawTvVc5GbexMrtkRJ1/rZ4uYm8dIasGlCKfd
	 0i9H+MvvGabGajaHoi4O7iHfEdiKi8zdvpG/g6j0=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 54897CF5; Wed, 23 Dec 2026 10:21:08 +0800
X-QQ-mid: xmsmtpt1797992477t389vbywd
Message-ID: <tencent_01101CBC195A720BDB69A83B902E56059506@qq.com>
X-QQ-XMAILINFO: NA8WCMn5GQiMVO5a1k2suy3jFuKYVXH9XF72XhNYEU+bX5DcjoOApaHAPIVJHg
	 05a6mw74jVgW0RlH8m/gN1PPCSiqx79f77BCsCwHnVRxnxAD6u0qnOLcczqJstEiszi6SL49qxxy
	 grvWQ1Yvg2518OsrUOppuCXf0Q3GxLK9+UOILk3NtsCPliU/p6Q2lDuIdKyMDXS6kxHUGRrdV/Vw
	 L0+WuA3SGL0Qf9qIHh9/saY8L7OlQTFJmU1OuRL5oQlXMPeFWMOkwhtszwu5CAlwP+HC/lhz4Kw5
	 /BwSfvnCY0vGnqKtk24zE3ggSmS71D9zhtXIBxnb18A55YG+zKSiLtVV/Bk00ughyJjrv95407wG
	 i3vD7Cz1YV11UMI9J9OsuqUSvOuaeX+skJPyy/50XDSxAQz/aB/SCUx8iJ9V7fRZAQVRfgou6USg
	 Yyp7iEPsNCVmeXPbqbkdrzvOFbBw1g1FC4KEApnxrTz89pHsViT6Wru1WGXjw9vfV+Ps/mfx/mKg
	 usJZVj6jBy4aSqtAQhO0Tw12k9lNs9h6edAiBk8p8/O7gYdqBzjA7ju9HtQEIEZrmMMYaX0TZkbx
	 9aa2qukbVoRTaJYA5EVUDP2wBlD9YBI8TkMiyxs6jsxi+fFuUzjFXV8s7NOkA1CtjxxKOD+7eI4l
	 uFrduP4J51nzKKpm6u5kBaUb7kjoMl58CPnQ3VnF6R3bjkwVgqlL+HZhJw3ZpwCrjrc95yTT+sXq
	 PjJ6/CmlMnsx4of0W27zTxMhr2OhzDhxkY/oRgKAZo5POhydCaz1RSaz+/0TCsrgcpMHMJbqFuJc
	 YPRt/WDU4jcANaD08L5ZCsHvx8VbLkRPQVaQ/UdIXT6WxizFyqLdM6RKLUR6xhOtGeKecotktM6V
	 MH1Idr2xk+3C7MpB0kkXah0kHSgo56ZzBZmYPe4QCDFrGmt1Jwte++kU2rg0qnLYllT6vpd2p0Pv
	 i41H/ThDp+hrLj+Y+ureKWfOCqragSajfu19oked7iN+8Cl3xcg/yEN3syoBC0fAiDTkjAMaK7js
	 2sJlcFp7i1HgLmoUc8HsU4Rq4nBJ9jbR8SrXX+QnV7ACUsgRYQSI1+2H3p7vL7wYYEq8qbxw20yl
	 WqdYkCBFYVeGj5bOu/X7/nQjj4J+MSD+JQUdCFbtGbmY8SzJzwVoe4rNaRuhBRwV1F3pYYxik93W
	 hssHg=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jingyi Sun <1045704958@qq.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH net v2 2/3] ipv4: igmp: avoid 32-bit overflow in inet_fill_ifmcaddr()
Date: Wed, 23 Dec 2026 10:21:06 +0800
X-OQ-MSGID: <20261223022107.4618-3-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223022107.4618-1-1045704958@qq.com>
References: <20261223022107.4618-1-1045704958@qq.com>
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

In net/ipv4/igmp.c, inet_fill_ifmcaddr() converts IFA_CACHEINFO cstamp
and tstamp values from jiffies to hundredths of seconds (100 Hz) using:

	(READ_ONCE(im->mca_cstamp) - INITIAL_JIFFIES) * 100UL / HZ

On 32-bit architectures where unsigned long is 32 bits, multiplying by
100UL before dividing by HZ overflows 100x earlier than the 32-bit
jiffies wrap: after ~11.9 hours at HZ=1000, ~1.99 days at HZ=250, or
~4.97 days at HZ=100.

Use div_u64() on the widened 64-bit unsigned long delta so the
multiplication by 100 cannot overflow on 32-bit architectures while
preserving the fixed hundredths-of-seconds uAPI unit (struct
ifa_cacheinfo) on all architectures, including Alpha where USER_HZ is
1024 rather than 100.

Discovered by a non-AI static analysis tool (paired 32/64-bit AST
multiplication width-mismatch scan), validated by code inspection and
32-bit/64-bit arithmetic checks, and compile-tested for ARM32 and ARM64.
The runtime overflow was not dynamically triggered on a live 32-bit host.

Fixes: 2c2b61d2138f ("netlink: add IGMP/MLD join/leave notifications")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 net/ipv4/igmp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
index 52cde8782eeb..8c434d7b767c 100644
--- a/net/ipv4/igmp.c
+++ b/net/ipv4/igmp.c
@@ -72,6 +72,7 @@
 #include <linux/types.h>
 #include <linux/kernel.h>
 #include <linux/jiffies.h>
+#include <linux/math64.h>
 #include <linux/string.h>
 #include <linux/socket.h>
 #include <linux/sockios.h>
@@ -1517,7 +1518,8 @@ int inet_fill_ifmcaddr(struct sk_buff *skb, struct net_device *dev,
 	ifm->ifa_scope = RT_SCOPE_UNIVERSE;
 	ifm->ifa_index = dev->ifindex;
 
-	ci.cstamp = (READ_ONCE(im->mca_cstamp) - INITIAL_JIFFIES) * 100UL / HZ;
+	ci.cstamp = div_u64((u64)(READ_ONCE(im->mca_cstamp) -
+				  INITIAL_JIFFIES) * 100, HZ);
 	ci.tstamp = ci.cstamp;
 	ci.ifa_prefered = INFINITY_LIFE_TIME;
 	ci.ifa_valid = INFINITY_LIFE_TIME;
-- 
2.43.0

