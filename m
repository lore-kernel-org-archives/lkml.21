Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606769;
	b=jQbvO050FFNXnbQn+5NZeHoD0LgvXvagPknSB8OeyTmedfD00XMXEXBIHqztKwPYHzQ+
	 cfi6mfMqi6J2+/4JOWA7XSuAF9ZBwuPqvlUoQNWbiixANYdFSVA7i7enmxSJnJRel1XTu
	 h2Wa+g16vVy1ZYHpWdIv1IpU0Gfgo85gvFoVibZVtutoVQzaM0LIFET5WbT9oyynQTgTq
	 lHRVLK04hunZlC64lot9NM2l4wS11MOHSs8Ros5oZZT2agAJVGpjcaeE4jH+ZbceIJFVt
	 oTyMaXgRnYBNafnntFCMfDZ76dObs/e4WR18jHHjDkRCzS/iA7yc2IBgg8Vho919fDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606769;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=XXgKN/beMqgeQ+PmbCL5ceYo4YIqEjpVx9Qa+4BPJ4o=;
	b=5bkC9dfooR0kw9nvSwyjwhre/Rlk9t12rQP/clmvT73xIdO5RXzNm2WIRWMPMnrX4aqi
	 xnaeQO4/IB9MGHwy6HJF2rvnKL8iJ469X22sqNplW3jPhZoZEsCmYEIOB5OnkKiMLTxp8
	 Zs5R4o72LTJkpLXZ5O8rpjzJMTmieSB2ZRS8+AQF1zFOlXq/FEbq44PtWtNfgylkUZOub
	 qHjHOMif0isYz+BMV2BR28VNGb8OTKbVyxWPS9c9VUuwWIbgpVKkoz10mZ/KXKbHxEU/k
	 eHNrOLCTTwrCR8lpPrIf/7JoSfPq533/CGo7Tqy1HSOckE23J81vsq/z0qHH/7swTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qJcQPEJg;
	arc=none smtp.remote-ip=95.215.58.207
Received: from mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DA7606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DA7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qJcQPEJg
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RcwuQx0QjG4SSZOeSkIB784158cvqk0vaea4kO476SY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796606766; v=1; x=1797211566;
 b=qJcQPEJgGYR4zIIqVVqAGzBQH/eyl7FLthQTulrFIvkgLiTcGn9hOYSSwq0mVL4VYZYIR0Tq
 VbFNncsQicKQvRn8JV1liYZyJ7ixOh037+sZ8BonussT/9UV7UbrYLwkqaNPHKnmZuEnM4vDrux
 vEQ1t6Ifw+fEnzWlTjyLIi8k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2aec85c14e3a5cd5;
	Mon, 07 Dec 2026 01:26:06 +0000
X-Mizu-Trace-ID: 2aec85c14e3a5cd5
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Mon, 07 Dec 2026 09:25:15 +0800
Subject: [PATCH net-next v7 5/6] selftests: seg6: verify PSP flavor on the
 installed probe route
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
Message-Id: <20261207-srv6_flavors_endx-v7-5-915f36aaaa35@kylinos.cn>
References: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
In-Reply-To: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
To: Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Older kernels (v6.0) can accept an End PSP route while ignoring the
flavor attribute. A successful route add then lets the selftest proceed,
and the PSP tests fail instead of being skipped.

Read back the probe route and check that it reports the requested
flavor before running the tests.

Split the probe into check_kernel_support() so the follow-up End.X
tests can handle probe failure independently. Keep the existing
kselftest skip behavior for End.

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 .../testing/selftests/net/srv6_end_flavors_test.sh | 42 ++++++++++++++++------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/net/srv6_end_flavors_test.sh b/tools/testing/selftests/net/srv6_end_flavors_test.sh
index 03c11a825c32..cd81b921c13c 100755
--- a/tools/testing/selftests/net/srv6_end_flavors_test.sh
+++ b/tools/testing/selftests/net/srv6_end_flavors_test.sh
@@ -1336,16 +1336,19 @@ test_iproute2_supp_or_ksft_skip()
 	fi
 }
 
-test_kernel_supp_or_ksft_skip()
+check_kernel_support()
 {
-	local flavor="$1"
+	local action="$1"
+	local flavor="$2"
 	local test_netns
+	local policy
 
 	test_netns="kflv-$(mktemp -u XXXXXXXX)"
+	policy=(action "${action}" flavors "${flavor}")
 
 	if ! ip netns add "${test_netns}"; then
 		echo "SKIP: Cannot set up netns to test kernel support for flavors"
-		exit "${ksft_skip}"
+		return 1
 	fi
 
 	if ! ip -netns "${test_netns}" link \
@@ -1353,7 +1356,7 @@ test_kernel_supp_or_ksft_skip()
 		echo "SKIP: Cannot set up dummy dev to test kernel support for flavors"
 
 		ip netns del "${test_netns}"
-		exit "${ksft_skip}"
+		return 1
 	fi
 
 	if ! ip -netns "${test_netns}" link \
@@ -1361,19 +1364,38 @@ test_kernel_supp_or_ksft_skip()
 		echo "SKIP: Cannot activate dummy dev to test kernel support for flavors"
 
 		ip netns del "${test_netns}"
-		exit "${ksft_skip}"
+		return 1
 	fi
 
 	if ! ip -netns "${test_netns}" -6 route \
 		add "${IPv6_TESTS_ADDR}" encap seg6local \
-		action End flavors "${flavor}" dev "${DUMMY_DEVNAME}"; then
-		echo "SKIP: ${flavor} flavor not supported in kernel"
+		"${policy[@]}" dev "${DUMMY_DEVNAME}"; then
+		echo "SKIP: ${action} flavor ${flavor} not supported in kernel"
 
 		ip netns del "${test_netns}"
-		exit "${ksft_skip}"
+		return 1
 	fi
 
-	ip netns del "${test_netns}"
+	if ! ip -netns "${test_netns}" -6 route show | grep -q "${flavor}"; then
+		echo "SKIP: ${action} flavor ${flavor} not supported in kernel"
+
+		ip netns del "${test_netns}"
+		return 1
+	fi
+
+	ip netns del "${test_netns}" || true
+}
+
+# Exit with ksft_skip when check_kernel_support() fails, e.g. when
+# the action with the flavor is not supported.
+test_kernel_supp_or_ksft_skip()
+{
+	local action="$1"
+	local flavor="$2"
+
+	if ! check_kernel_support "${action}" "${flavor}"; then
+		exit "${ksft_skip}"
+	fi
 }
 
 # Before enabling the tests with a consumed SRH, make sure that the rules they
@@ -1452,7 +1474,7 @@ test_dummy_dev_or_ksft_skip
 # NEXT-C-SID is not checked: every kernel and iproute2 version that
 # supports PSP also supports NEXT-C-SID.
 test_iproute2_supp_or_ksft_skip psp
-test_kernel_supp_or_ksft_skip psp
+test_kernel_supp_or_ksft_skip End psp
 check_srh_match_support
 
 set -e

-- 
2.56.0

