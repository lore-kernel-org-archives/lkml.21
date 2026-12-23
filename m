Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992487;
	b=XIsx+XAfdn9Kp37+fbifxadLxhzJ11Zeg2dozLD0dDFT/j/LB5K2m/IU33ut4d/9h1sI
	 NeSNP85lJ3m6KUBk01NWdEOmJEbVDSYH/msNN6d3i3vfcXA5ouMuANpLpUQ66FgDEsep2
	 ZhPjqVtwdOjDtJvGhtfUWueWleitYzP6JuovBcRnIlsVvAPUclApMiCUw0MGUAJOAdOdL
	 FX2Qiz0e+IkFAf/VXBUc7HVmJrjsPQ7FRUluGeN+17n9mQvuY/p/40bIZvLY1U1KxhQ4d
	 8lZQFQS3D6kD8KjOisQm9bbInCbI3MfvsRKv4nvpPYZeNX2tnmhr/oThRWmd/y4Pj7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992487;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=56uJWZh3FdA8BLIEY9pb7ehA2ItxnchB6SSo3SAGPW0=;
	b=AwqQM0aVd4SpotSTXjrhcIl35rBjEv4ZoV5S69VaTvU4sdjhPP3dy4JtXu7g0oIbS6Lf
	 ZQEdgjWHPIVYpHuzW8tq7ftpuu0pveThrLUmQwOaQgk+gVnWgjA/d+XBvk3D/5BwlpDCl
	 Yz0zn58CS2AsAHzLWkcI6b3o/j/U8qGMSAbLUsn1/QVvgu/EQn1tT6KnAjmrtTc3qZvav
	 m/drzurjnFKFMLG8SUn77Lj9JwTTUVoMVXpxHKjv+FolCcZydhMUObxLqBO8S4sQjh92r
	 SW8P2zTYFNsA/TlJ8mCzouO4ENWWJRHzZuLATY3M4yCbJ0g7gjDZtMY//lhAEqAxoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AUcHVues;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3C9606A333;
	Wed, 23 Dec 2026 02:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3C9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=AUcHVues
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797992482; bh=56uJWZh3FdA8BLIEY9pb7ehA2ItxnchB6SSo3SAGPW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AUcHVueswuUhMll70av3qma/WyRkFeJj91e6QZieEh5ULqPwU/hwV0QnMvCbtPKrg
	 plQgySkPC15ocY4WF/vRzw1ePQXMyz3fOmV2dhwNZS6u3xIiIDU0YUy4jRE2voQnsp
	 sjT8aOWzJ6kpiplLLSHUE6NoumOBseq0n/KAQzQ4=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 54897CF5; Wed, 23 Dec 2026 10:21:08 +0800
X-QQ-mid: xmsmtpt1797992479t4covex1p
Message-ID: <tencent_60857EE051D0E45A6C4FABDD6F759F2AC009@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ36INDcNSd9tRjgrRzGs/mIcul9IuC+sOFXxLxin0Y4jZlKht//
	 QhpSvZvJDUqiRZ2LNjDAPp5/ot0nuaRLYyfvUpktrkcVZHHHVxz9BWiR23bavJvEjd3uCXngsUgO
	 +o3MYlvEuNX1o5vt97/DnEn2Q19pI4ybGR4fLaxbRGp/gGU8biV/kguVm/w+tnTusr/dPA9gQgvo
	 zJlJmz2FfN2H2pVFwUdu2OG2UdvocNnE1XDBBiYR5jjQQ+xRM6DRkRboupoGnZ3KzuZ+rVmuD2vO
	 ufkDhIUBv3vvUX4ezmcWL9Wgh3MdD75dGm2d2k/8hw62Bc7MnlrhpItGxHFxPf4tp2tHjqCxwWsP
	 cKaxNE7VJ8D2tUXew2dQK0PbkgBYqGzcDoVTSuI6ZX+NcSWWNS1quHzecTd5NnfpRHf3Z2dbnXnl
	 wRylyiw7CvNOVFsRKlPc9vZQYzMIqWqTFz7ipfCEJrw9zlU8wjaOeQZ7FN2+kYIvyesInj5pJQlO
	 RDPkxnpKACSueIb2xEy1IhLXxPdhEp1oYAFHgMaZY1QNFd+IIZYios+U+NIepXoVXz0wPa/b36rG
	 Y8Fa4z4UvlKnKy+VcgvF6BHAfYWel2HUnQxBWtnWf6MxfhceR/hhYyMEJf5lgFtZfKQsVHjLyFGQ
	 1SSmP6AvGgmjPduuwzxXytKcWQnOm71sEKIYkJcHyGpLKH/elGcrtRG5G0YzGp6JhzdAjsDiYUIp
	 ECKrerRQoJh5ltLTFcBevZ1SdxWgpwGcgcvzv4cKLeRC78GGRbHotKAra12svF4q+W97pmD3Lx3V
	 aHHNlR2jKiVU/W4JpDzzWvpT9N5dQL3M7QhX2y3awGy16tb8jVOeRjO95KM/ypEX7F/FHmvtY1T+
	 3jX/woOFuB5Pqv97MUwCv4W0Z99BrTCngfsSZFcy1Vyf0FaGT/en5qLjgtPyo3wI0HcmBfIc75NH
	 nVqhVjO2312swV7Vd4XnYNz0ujghbTAt4P0YKBk4JDqHlknuItdfYZdbitr2+BghW+0MARpk/YAv
	 guUtfzrenx+eztvMKkLyTFSoI9LOcUA9nEHfkaz/LfUWONARDd2ZMHPvNr8nabRipLedQHxQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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
Subject: [PATCH net v2 3/3] ipv6: addrconf: avoid 32-bit overflow in cstamp_delta()
Date: Wed, 23 Dec 2026 10:21:07 +0800
X-OQ-MSGID: <20261223022107.4618-4-1045704958@qq.com>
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

In net/ipv6/addrconf.c, cstamp_delta() converts IFA_CACHEINFO cstamp and
tstamp values from jiffies to hundredths of seconds (100 Hz) using:

	(cstamp - INITIAL_JIFFIES) * 100UL / HZ

On 32-bit architectures where unsigned long is 32 bits, multiplying by
100UL before dividing by HZ overflows 100x earlier than the 32-bit
jiffies wrap: after ~11.9 hours at HZ=1000, ~1.99 days at HZ=250, or
~4.97 days at HZ=100.

Use div_u64((u64)(cstamp - INITIAL_JIFFIES) * 100, HZ) so the unsigned
long wraparound delta is widened to 64 bits before multiplying by 100.
This avoids the 32-bit intermediate overflow while preserving the fixed
hundredths-of-seconds uAPI unit (struct ifa_cacheinfo) on all
architectures, including Alpha where USER_HZ is 1024 rather than 100.

Discovered by a non-AI static analysis tool (paired 32/64-bit AST
multiplication width-mismatch scan), validated by code inspection and
32-bit/64-bit arithmetic checks, and compile-tested for ARM32 and ARM64.
The runtime overflow was not dynamically triggered on a live 32-bit host.

Fixes: 18a31e1e282f ("ipv6: Expose reachable and retrans timer values as msecs")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 net/ipv6/addrconf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index d9d13e78bf13..e9858c4ccfbf 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -40,6 +40,7 @@
 #include <linux/errno.h>
 #include <linux/types.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/sched/signal.h>
 #include <linux/socket.h>
 #include <linux/sockios.h>
@@ -99,7 +100,7 @@
 
 static inline u32 cstamp_delta(unsigned long cstamp)
 {
-	return (cstamp - INITIAL_JIFFIES) * 100UL / HZ;
+	return div_u64((u64)(cstamp - INITIAL_JIFFIES) * 100, HZ);
 }
 
 static inline s32 rfc3315_s14_backoff_init(s32 irt)
-- 
2.43.0

