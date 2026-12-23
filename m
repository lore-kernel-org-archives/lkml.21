Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992484;
	b=wtgGx8bzP9qPMXKuQWVVAvOPYfIljkDJ9Q0nPPB4YVRGlOSb7sAW7RzWOTUCvZWU+C3c
	 /trP2QobViV7QNCmOpfY01d7/hCIAUo/glGxs6ZjMzDthlvI7IlQ0Up7Qt0suJs/zUmPg
	 ie7nUOVdK4tYgyiEaPBuWt0CuSD7Gosc5Cfo449ekhF/1dfc3yPkhKEDkMDt2rUVYr9RH
	 snz7fQHb7qJRLWnqdpiSqxdxibLPLYWN+61rBEuWo3oJvel2Y8ofND+ISRe8Bya2rsqWx
	 kS+0a2UXFMKTZzEPEUSzJl+TkMA3eb4UU7eGFS9pnD+AvU7u6hhEcpP5uWw781kn8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992484;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QyprchKBVrBDa2oClVi0e7RIrXWJsCZ52XqquhjA0+I=;
	b=yZdZTJTCSkaO9BOoScwg8Wg4macHQh9E0VJVkmEqiU7EDBr9Y2tj8J5gqQvLRiQsfroq
	 HHzHUJ4mhcZDqUdZunKgWAfzbibgxyUIPtTTdOTkq+34BSkIkfnyJ8f+ciiWnT754VjqN
	 7+gIFa1oGZBFs8szHvLw0Un6H1vjljWkdw7M/GVMI7IRHqHvKOZVnlhXlVtMtujOsFtsy
	 aOxg3rFuVu00HWEBjcdIkdabJSVtR+VoSAMMv+g7AsZStuTEUJ1FD5crS5mQBNXm63rcY
	 KrYE97R/eHFk4MSRj4SxtHUp8n+y4foa93oyfSK4Cp/UJyYwXRUovmcIbrLQFYfx3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="hG6daff/";
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A036B606A334;
	Wed, 23 Dec 2026 02:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A036B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hG6daff/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797992478; bh=QyprchKBVrBDa2oClVi0e7RIrXWJsCZ52XqquhjA0+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hG6daff/hAfrgKJbISKsWeMKYf0RfyDbN/exC0cVJECxdQbQJVsyPtftvGzAzF6Gw
	 EamW+x3j7d8VYQmUw79nSn/LMZFayitKvrAN3Jr3yCyK5ArVQUAua+BP4mO7xA6Zn9
	 UZMNWx6NEuAL9soDQFYdda+WO7/q2f4qzpjLCk2M=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 54897CF5; Wed, 23 Dec 2026 10:21:08 +0800
X-QQ-mid: xmsmtpt1797992476tsfif4n7g
Message-ID: <tencent_A3FC249A460BF62988BB922E53C5B9900106@qq.com>
X-QQ-XMAILINFO: OZILsD/zN1fM6AnCsPU2Cpo1mhZjzP4Vn7dl4lVANB56kS01uCfEUJMqgvtoE4
	 MuIIUgVG+At4A8PydjwqmPa1PFIbJ8F+F5RUyVDzH/C8be6bHENcnovlT6MaasAYxjL9dvQ2J8sL
	 tAck1r2nwKuN56ixkWramIdFJG+xj8TbmcEsQnJbnSYmUD1O0taTxETeFgevOFib7GTmD8e+dW5P
	 U5uki1QofrkAfb3LJ9vfF11+puNyjiETEeRVatS6QImC4NLa8jdgyYRspp/RXI7NcELoH/4YoYQ9
	 bC506V4yDeXHXp8XK/h1E4O87Ra+CcNIaPZ4eu1zorwrC7pmBQRkF3OSf+S8td68oTFKneAFfPiY
	 C6TOICFCsYkwKWwr4HZ7Q0rQbyjjYC/L39vsHgxQJK5xjU+sgVHfRHMaQyEfl3WT71GT5+xy2a9/
	 ejUA0qwqtQRG5jhPS/mzRSwm+L5pH5ocFYSmOZUKD/NQPjZvtGSZYE5YbD/iNB5cd4t5aJ+Txdvz
	 Mj3yG13ZWZz+0wdtl3eIf1MhJV3BOkU11XVFo8O/kz+G89n/Qt7z7/tElGgGC0HV0cz1H2GF4PE8
	 wno8H//QaDQmkVcWsd3rgRjdcxh9IlHprQQb77Nf7xwfzyozHl2HoOd3I3YcVhareNt7vULYFhY1
	 ba+5PJWb+j8kvFzSXkX7ippvIFHvAvz2aQjgNghJjtPp+agKFNOVRQwEANoLu39s7HbVKvuJzh/Y
	 k05P0YPG7vxx30mY/owoqtni2/Bp+7cImtIcYxHIH41pdJ73BzXocu2Avisi/u59yxcxmHU/hUzI
	 L5C/XP2eWQArHuoJrqe5q5Y/5sqZvRoKyF8gh7ZVIl/yvPnadFwSk1+nFNDdBsgNoV8bIm0bU3HL
	 yzb+Kj49tryz5CdEOrDDOgkRo8RLUpv9rWsSmiTfWXI/ASqWYlYSppLUqX2dxTCn/Cx3Uqn9ZDMM
	 cwwxWagimpiGuADDtuy0ip7MOr07xyrZqfQtnSHp3Uf3I0CmlcPVMgkDdwnifOxgbRNE/i3q86ap
	 AxwjfPisWW0NC3wfLTl9DXAF3vkiNB8vIV7j9bty1+74nu7UXfyqdjsyPBDMYlchYU5RsRc2mk8e
	 8Tjlswm+Dt/cGdVTcevNDnrn36VA==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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
Subject: [PATCH net v2 1/3] ipv4: devinet: avoid 32-bit overflow in cstamp_delta()
Date: Wed, 23 Dec 2026 10:21:05 +0800
X-OQ-MSGID: <20261223022107.4618-2-1045704958@qq.com>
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

In net/ipv4/devinet.c, cstamp_delta() converts IFA_CACHEINFO cstamp and
tstamp values from jiffies to hundredths of seconds (100 Hz) using:

	(cstamp - INITIAL_JIFFIES) * 100UL / HZ

On 32-bit architectures where unsigned long is 32 bits, multiplying by
100UL before dividing by HZ overflows 100x earlier than the 32-bit
jiffies wrap: after ~11.9 hours at HZ=1000, ~1.99 days at HZ=250, or
~4.97 days at HZ=100. For example, at HZ=250 after 2 days (43,200,000
jiffies), the expression wraps to 100,130 cs (~16.7 minutes) instead of
17,280,000 cs (2 days).

Use div_u64((u64)(cstamp - INITIAL_JIFFIES) * 100, HZ) so the unsigned
long wraparound delta is widened to 64 bits before multiplying by 100.
This avoids the 32-bit intermediate overflow while preserving the fixed
hundredths-of-seconds uAPI unit (struct ifa_cacheinfo) on all
architectures, including Alpha where USER_HZ is 1024 rather than 100.

Discovered by a non-AI static analysis tool (paired 32/64-bit AST
multiplication width-mismatch scan), validated by code inspection and
32-bit/64-bit arithmetic checks, and compile-tested for ARM32 and ARM64.
The runtime overflow was not dynamically triggered on a live 32-bit host.

Fixes: 5c766d642bca ("ipv4: introduce address lifetime")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 net/ipv4/devinet.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index 1e9d988849c9..10a4430b25b3 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -28,6 +28,7 @@
 #include <linux/module.h>
 #include <linux/types.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/sched/signal.h>
 #include <linux/string.h>
 #include <linux/mm.h>
@@ -1677,7 +1678,7 @@ static size_t inet_nlmsg_size(void)
 
 static inline u32 cstamp_delta(unsigned long cstamp)
 {
-	return (cstamp - INITIAL_JIFFIES) * 100UL / HZ;
+	return div_u64((u64)(cstamp - INITIAL_JIFFIES) * 100, HZ);
 }
 
 static int put_cacheinfo(struct sk_buff *skb, unsigned long cstamp,
-- 
2.43.0

