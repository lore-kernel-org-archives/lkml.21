Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201255;
	b=Lwk1f1cyXuAGzUyQkDyto6Rm+E9udj0ze9eSnNu2vH49uQv7wBKUugKeEQqed/CRP8Un
	 xIeyCGhnzOxo/U0fsEVJZ7nVitAiqMEVhwl+JpnK1PX4oZL4+1oOEFvpAbW+foapSV279
	 feiRRPW9qIPP3hR/Z5B/1qYOVf8F2n7S2QuqQn0Lx3idC1rnk73CpyoPHSOrCcFsi1TLz
	 AAGvBzppAUxh5HO+LGjJk9HgX+X/S9uEgFuCdp61jZsRAfW9f3VmqOmmMQRgcNsZggDfI
	 YYyKdXzbHaFpTLTyfpnNSIcC8wvdO3jmmnj4eG2QTsLiFrtUfwCifI5sBpOccDMFELw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201255;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=CuKQBIhL+wt257BmfnKScCQxdA71zKvhLEcJiUvSXiU=;
	b=QJYuLn3dcJFSq88YYpLAq/AG0jLony3nm2KGkWy8VrqVLwge5ZbANQ5YEhO38wA9F3HI
	 lgl5eGUuKvsUkaBGzOnSt74igBpiW230AJgho+Pyrmyg+qDtTBN3pngVcIF/j9f5O2nVq
	 FHTMdRw5wqht5J/bwXNeA6BM+SwIpg7NIRu4GrBsUQWgRrsKV6vmMAfSh/WyalXZTjCvL
	 CAlI99Yd6Ed8bpOrUfOs34eBfcBTr9qNlT8UhWE+mSZVsRHAE6wkasHPypJf3vjdXsd3W
	 JgSjiOqlDox34kSSYdNfXfzT/DFEuJK8Tm2RgUBip8FQ1pNIbuHxitNdZPX90rv107Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IuwQFKIm;
	arc=none smtp.remote-ip=95.215.58.148
Received: from mta1.migadu.com (out-148.mta1.migadu.com [95.215.58.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44502606A6A4
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44502606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IuwQFKIm
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ro1/1R4n5c2wrbHWttKeohH3EKYoUCPhFlliYCqERQs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201243; v=1; x=1796806043;
 b=IuwQFKImfp5RMBfWEP3XH/8tuL9UVbTYLjvB9NmphTlNS0f1+P62evApev3DW+lOU1h3/ae+
 PQa1IIGRgZ7u6lwRJIEkUK3fWs+TeuTn47TOIRyyDzfrUz5qcWcEDzKqm6qwhFnrBUjLK88BzAe
 E2q7KJUfxLWwZrgCRPA6Laxk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id aae77d6ae507bfee;
	Wed, 02 Dec 2026 08:47:23 +0000
X-Mizu-Trace-ID: aae77d6ae507bfee
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Wed, 02 Dec 2026 16:46:31 +0800
Subject: [PATCH net-next v6 5/6] selftests: seg6: verify PSP flavor on the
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
Message-Id: <20261202-srv6_flavors_endx-v6-5-4e50b828e702@kylinos.cn>
References: <20261202-srv6_flavors_endx-v6-0-4e50b828e702@kylinos.cn>
In-Reply-To: <20261202-srv6_flavors_endx-v6-0-4e50b828e702@kylinos.cn>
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

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 .../testing/selftests/net/srv6_end_flavors_test.sh | 42 ++++++++++++++++------
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/net/srv6_end_flavors_test.sh b/tools/testing/selftests/net/srv6_end_flavors_test.sh
index 03c11a825c32..c544a5e45816 100755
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
+	local policy=()
 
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

