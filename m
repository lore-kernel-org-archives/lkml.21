Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865979;
	b=s6dFJySBr8SoKZerbhPQC7Q0+gwopzK7eGNbqyQoav/EZSBRwPc3jsMssBF1VSOXjU61
	 SoiRz5WVnSyeh51qUBaT8ZYPFRNLk5DvurbSg2HxlExhpZ0a4CySXYIyzJ5/HC/n2Aprt
	 FubhkUpNKphaNvbCwCJmN622gVGlnt6Y0ENDL9V4smKH+lC8yd8hAZSOV50JG8+oI4DOQ
	 6lQkFKOR8cVW6F/TPi6uZYNUuih591Q9Yar1Tt7mcPfgZOw6VKftzgKrgMZgy52k5F0GK
	 0tvpiEZFT9qEX/2Z/TNJXJ+joJkqDzMQwUBkNkGn6IFzMNqPjyx/MAHKRSbWQs+U6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865979;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KA8f3P/yWV4NAIE9k7FX8+llbuqaklyGPT2XIpIG5pI=;
	b=U6i0df2RPaUczXkhur9paL6baZveLpgpsxhZSRrehEcsdXfA+ZtqVBgJjwSXPA7R1aWz
	 C2wvF2rl1aKAohqOICzOM+0WhboNK9UpzBTMEWeI4pdshWwLk6eN/aTe4eiE13sNGD2hL
	 6v4QjBx5YSsZonRefJe3vPpObPXYiCb2BvkGoBOP90gw3vc2EeTvJb4uGhJ9u7ozkpK2R
	 ZIVzZ9/jFdgBbb8jHtV6z3uNeexfth3hTrnAEUpLQuh1RvwZJeerAHkfE3h86aLVNZZM1
	 Zv+Djs2jiTilcvx8oLN6DVlw6hV0/+BbazxPzVpPtKJUeWxZlGYM1oSFphZ9UjPBbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IXZJNPVk;
	arc=none smtp.remote-ip=95.215.58.26
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE680606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE680606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IXZJNPVk
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f2jCVo7UfLi4f/Jf2PnOtHQk07FYQLsLRaBxdvRs/hY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865976; v=1; x=1797470776;
 b=IXZJNPVkBthxom8658E9m5Rka+IxV02cUv1FplWSYZcTsmuJW6oRX8Ezm+e0mPOJfb8Qx74L
 rAFp+t6QFA1ktZ5W2FnVUgjcR8j5FPg4cowf/uW4+lbuD7BayCTZKwrJyWfHszjltt4wJCiem2N
 t4Oct8LxwIDrg4BXHrGb7NFU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1edf98223a7361ab;
	Thu, 10 Dec 2026 01:26:16 +0000
X-Mizu-Trace-ID: 1edf98223a7361ab
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:35 +0800
Subject: [PATCH 4/4] selftests: cgroup: don't report success when socket()
 fails in tcp_client()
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
Message-Id: <20261210-for-selftests-cgroup-v1-4-b433dc24dcbe@kylinos.cn>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
In-Reply-To: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1280;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=WnmQGM5oxIwNFI8jiIk80ZSrNXTlEi23nnjThj6j9qI=;
 b=Z0dfXPIpPsDe4iYWLbcHkA+RG2pVOnSR/iONXITO0SPpBfAQ3Kf7RjDEp1cEJOHLQ2qzccLa3
 +fHu4H3zu7BA0E1yiTtDirC014Ga69olz76iHmhJQg9IWkFgyRecKEi
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

getaddrinfo() returns 0 on success, so ret is still 0 (KSFT_PASS) when
tcp_client() continues with socket(). If socket() then fails, the
function jumps to free_ainfo and returns that value, so a failed
connection attempt is reported as KSFT_PASS. test_memcg_sock() then
trusts the result and calls waitpid() on a server that is still blocked
in accept(), which hangs the test indefinitely.

Reset ret to KSFT_FAIL right after getaddrinfo() returns 0, so a
socket() failure is no longer reported as success.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index a0339d4d8d99..80ab4dbf375b 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1350,6 +1350,8 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	if (ret)
 		return ret;
 
+	ret = KSFT_FAIL;
+
 	sk = socket(ai->ai_family, ai->ai_socktype, ai->ai_protocol);
 	if (sk < 0)
 		goto free_ainfo;

-- 
2.54.0

