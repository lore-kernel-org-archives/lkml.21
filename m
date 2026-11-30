Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020992;
	b=Ph49DYtuP3WXHIpY+Sm8HMRock/7oVwGgCKkOjA5QCeFUZoYt7UPrVKc9n61HD8N2t4G
	 T3HOCxLodc48cb1Kofr7eHUbMdajZ7HuCGe1eKVwb1sOUzEun+Eb+ppvNCNnUm9tLPywN
	 YdYdxtnEQLBJZvoHRaZCqMpltwI1JLpElwJAzPIlsidxtlrwJ2bnzITCHyTVmPCP2lXCU
	 +x1/pGw3bDo/uF+ppFYG7KT4kEe7A7L73DgKsq5bew7jsBjw7t8PKs8CNDL3IhXjlkfkk
	 544XYKFW8y6jB1KbfGHZNMTO68tRD2QDbqR+cjLnSqMJAy67poIk4Ivgz5S+GX1UqZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=25xWzXfgi4EbHm/6pBqGJopqv3zMRi6W5Ca8fEPsSCE=;
	b=TR/+D/y7c/7PrhkJPvfqwYx4XQ+ZnEpYK7VWMfIGZDha2s+j0TL/aSB9xf2ru4Mx55hL
	 a0+OL2pVjfBLSMEntMFO5Y/CY8bWNOsOYJd8TL3uBDBgquvMtMcm5405dRuRV4DT0DWH1
	 HJOYufYyArJFrSluL6auNE5/3Rn4ObLQPSi/odpH4sx9dLwLSukseUF1O1DNoy1TB2Lpz
	 T4NdbgpWUHnus9LPbFABH+pp7evp1GK0aIr9RVV0O27lRIGNI81vvNltYL3ceeCGKom7f
	 bum0UyPCwAXEdk7YmjrcNaxkfuJxI4/UuhLfnt2PnzPeHHlF3FYoL/G8M7A0dpq+z7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="Ej/Dc0QK";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B56860A2611
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B56860A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Ej/Dc0QK
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1229687c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020992; x=1796625792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25xWzXfgi4EbHm/6pBqGJopqv3zMRi6W5Ca8fEPsSCE=;
        b=Ej/Dc0QK39DDijFoS24IZWLXHZWRKT4f5MaGJUFR2lRWLBixxOut9TCQ+FGx3W7BOp
         kkeZLGAOQb75M4qW9ievuadArrEt38YR2oaUW7MGz3+f80bDrbAPGC7vhH0GmiZlkMyM
         tssNMne040U38kUm1E7saits9v/4LxpwWONUVyb95bZndfI2Qzqh+2Y59ANNXuCW2dNi
         oslqYfuGSDBF/Yr47A2fheoH48JLEsib3eZmcTVmmP6yvzquGO96yQkW+s4PxwbasVKJ
         KTfJzEKyrSGBtdH+q8jhYN46uSzla1uhRWu9aaEOmOFGixwNEPp4ScOSnbQhTLqgKRge
         k+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020992; x=1796625792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=25xWzXfgi4EbHm/6pBqGJopqv3zMRi6W5Ca8fEPsSCE=;
        b=y+5sYqw2S8LOSPDOnmo5Rst5hnJBiNimJIsPlCytsRE/2t8NftHqzLuUvQh5H5rN60
         vT2pjmqfrKXfM2D4FeuK1X9MTlt8cTlzKcRWmxONT5iHC5is4zuDr2o2ziLOD3F22X3T
         3iPsGnurcSIEmLez6g3SVgafRnn8pygjJ9te2YAH2lVLZF/0jNaYmWOuXbRgp7kHmdP1
         A6m95Jg90eartVgMFUsg3CI6f7hmD2SNpmQujTdTqJCj9nyz6DhzmQyXA/s+TuFwHz/L
         UouO8N2+HXDnuCFPobybm+L8YVXUwnDi9WtK5Wr2z6CS3OTcIQYxBqZURiSoPhASURL+
         hVBA==
X-Forwarded-Encrypted: i=1; AL+hErEiYq99HkCFp92jj/NEuwQsbTadHDJDUIUJ9RavpFA99XDfWRsgvEzh+QYcCwDYn0IaUbQQqynW6F+dVjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/go8iCS5072yJm269YON2gKXDk3gwi0MxgYfgCt90R/BCR08FH
	WRxg/Arse6UUZ3OSmyTSbNnXLN1hKIbhER9RC/ANODW2TByKLfQjGKa2GR9c6ayQm0I=
X-Gm-Gg: AZFdTZeLb62x2hEvsO3kMEhYOWQhLp8JjrqIudy+J9cB9kK5jFYlbLlR0ofdU8Bow4r
	ajSNCf3uYs1VSXPLoll6nu6gfPRi4Uqni8+ulN7EukNoPXgOVpxrkLXXjsbLeyu5ogv3fknB+Vv
	WJfWz+GJKNJDvh1tZDY1Vw6+mthufh4LJsm5xWsTdzCoSXhyu2fjZrCckl/MtgB8DHF1ZRZTz9r
	p9gtais8V7EZ7pjpVjdTxHsP7aV00b2B0zVPzf7A9HxrgDuf9y3DxJ2aUBPFhdt8ybgjM2FyJgw
	DlQ/Uzs02n3xwb87o5SDBRASQlT5huvmPV2pXTlctJzg+YkLbNEQDUwsZFDaSqERxaKTUaqsC5x
	gHDXxI4sEm1afLrHEmELN/Wz9UcizfoYnIFzWPSVW5x6RnjNy4kmOxR9NuxhNryIx3BsJwuoJ4O
	yjFXoCASnsNBNdDVh3tWqxVPY7kw7moHvVE8k0n+gA4OMX+0if1WtAlqsXjHUjEGF3CzDVjYFyN
	wmrYp063J7RVqVhCXIhLxKhQgQG2YMMlvl28Dh4RqxYOC1fVhA2TpoN+2Lm5YJaMS8zpi9z8dfE
	W37gKxn85kNqftf1X3u3ttWVq0r1rili/WS85OsRWvELPui9FfOfr0y53ir7ivgpUNTpyZQKnk7
	eWIG4P/mONs4JnDJZyP2QSSbKocQQum7ZhQ+QxkWB3yN7k1hA
X-Received: by 2002:a05:701b:204b:10b0:1af:2ba7:e44b with SMTP id a92af1059eb24-1b5567a6142mr36145363c88.3.1796020991443;
        Sun, 29 Nov 2026 22:43:11 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:10 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 12/12] selftests: net: add amt_gw_v6.sh for the IPv6 netlink attributes
Date: Mon, 30 Nov 2026 06:42:49 +0000
Message-ID: <20261130064249.1874523-13-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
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

amt_v6.sh builds a gateway and a relay over an IPv6 outer transport and
checks the data plane, but only with valid attributes. The link-creation
rules this series adds for IFLA_AMT_LOCAL_IP6 and IFLA_AMT_DISCOVERY_IP6
are not exercised.

This adds a small companion without a data plane: one netns and one
dummy device, no relay, socat or smcroute. It checks that the IPv6
local and discovery addresses of a gateway, and the local address of a
relay, read back through amt_fill_info(), that a relay reports no
discovery address, that an IPv4 gateway still creates and reports its
IPv4 discovery address, and that an IPv4 relay still accepts the IPv4
discovery address it has always ignored. It then checks each rejection:
a gateway without a discovery address, a gateway whose local and
discovery addresses differ in family (both ways), an IPv6 relay given a
discovery address of either family, an IPv4 relay given an IPv6 one,
and an unspecified, loopback, multicast or IPv4-mapped IPv6 local or
discovery address. Each rejection is matched on its extack message as
well as on the failure, so a rule that fails for the wrong reason is not
a pass.

Three cases are left out because iproute2 cannot express them: both
`discovery <v4>` and `discovery <v6>`, or both `local <v4>` and
`local <v6>`, in one command, and a 16-byte IFLA_AMT_LOCAL_IP or
IFLA_AMT_DISCOVERY_IP. iproute2 rejects the repeated argument before it
builds a message, and with IPv6 support it never sends 16 bytes in an
IPv4 attribute, so those checks are reachable only from a raw netlink
client or an older iproute2.

The probe checks the readback as well as the result. An iproute2 without
the IPv6 attributes may pack the 16-byte IPv6 literal into the IPv4
attribute. This kernel refuses that with the exact length of the
attribute ("binary attribute size out of range"), which is logged as a
passing test before the probe skips, since it is the rule an older
iproute2 exercises. A kernel without that rule builds an IPv4 gateway
from the first four bytes instead, so `discovery 2001:db8:a::2` becomes
32.1.13.184; the probe skips on that readback only, as four truncated
bytes cannot be told from an IPv4 address. Any other readback without a
colon is amt_fill_info() failing, and a FAIL. The probe
also skips on an iproute2 that rejects the literal or does not know amt,
on a kernel that ignores the attributes ("Local attribute is required"),
on one without amt ("Unknown device type") and on one without IPv6
("IPv6 support is disabled", or no /proc/net/if_inet6). Any other
failure to create the probe link is a FAIL.

The script uses lib.sh: setup_ns for the namespace, check_err and
log_test for reporting, and $ksft_skip when a prerequisite is missing.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 tools/testing/selftests/net/Makefile     |   1 +
 tools/testing/selftests/net/amt_gw_v6.sh | 221 +++++++++++++++++++++++
 2 files changed, 222 insertions(+)
 create mode 100755 tools/testing/selftests/net/amt_gw_v6.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index a31f19e9f..bd6c08d11 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -9,6 +9,7 @@ CFLAGS += -I../
 TEST_PROGS := \
 	altnames.sh \
 	amt.sh \
+	amt_gw_v6.sh \
 	amt_v6.sh \
 	arp_ndisc_evict_nocarrier.sh \
 	arp_ndisc_untracked_subnets.sh \
diff --git a/tools/testing/selftests/net/amt_gw_v6.sh b/tools/testing/selftests/net/amt_gw_v6.sh
new file mode 100755
index 000000000..f44e95051
--- /dev/null
+++ b/tools/testing/selftests/net/amt_gw_v6.sh
@@ -0,0 +1,221 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Netlink coverage for the AMT IPv6 attributes, IFLA_AMT_LOCAL_IP6 and
+# IFLA_AMT_DISCOVERY_IP6, and the rules that validate them. amt_v6.sh covers
+# the data plane; this needs only one netns and one dummy device.
+#
+# Not covered: `discovery <v4>` together with `discovery <v6>`, or `local <v4>`
+# together with `local <v6>`, in one command. iproute2 rejects the duplicate
+# argument itself, so those checks are reachable only from a raw netlink
+# client. A 16-byte IFLA_AMT_LOCAL_IP or IFLA_AMT_DISCOVERY_IP, which the
+# exact-length policy refuses before any rule here runs, is sent by an older
+# iproute2 that packs an IPv6 literal into the IPv4 attribute; the probe in
+# probe_v6_gateway() sees that refusal and skips.
+
+source lib.sh
+
+readonly V6_LOCAL="2001:db8:a::1"
+readonly V6_DISC="2001:db8:a::2"
+# What an iproute2 that packs the literal into a 4-byte attribute reads back.
+readonly TRUNC_DISC="32.1.13.184"
+readonly V4_LOCAL="192.168.0.1"
+readonly V4_DISC="192.168.0.2"
+
+# add_amt <name> <args...>: create an amt link on gw_dev, stderr in $ADD_ERR.
+add_amt()
+{
+	local name=$1; shift
+
+	ADD_ERR=$(ip -n "$GW" link add "$name" type amt dev gw_dev "$@" 2>&1)
+}
+
+# amt_field <name> <key>: one attribute as amt_fill_info reports it.
+amt_field()
+{
+	ip -n "$GW" -d -j link show "$1" 2>/dev/null |
+		jq -r ".[0].linkinfo.info_data.$2 // empty"
+}
+
+# An iproute2 without IFLA_AMT_DISCOVERY_IP6 may not reject `discovery
+# <v6>`: it can pack the literal into IFLA_AMT_DISCOVERY_IP, which this
+# kernel refuses ("binary attribute size out of range", from the exact
+# length of the attribute) and an older one turns into a v4 gateway from the
+# first four bytes. So probe on the readback, not only on the exit code. A
+# kernel without the IPv6 attributes ignores them and asks for a local
+# address, and one without amt does not know the link type. Skip in those
+# cases only; any other failure is a failure of the code under test.
+probe_v6_gateway()
+{
+	local got
+
+	if ! ip link help 2>&1 | grep -q amt; then
+		echo "SKIP: missing amt support in iproute2"
+		exit "$ksft_skip"
+	fi
+
+	if ! add_amt amtprobe mode gateway local "$V6_LOCAL" \
+	     discovery "$V6_DISC"; then
+		case "$ADD_ERR" in
+		*"binary attribute size out of range"*)
+			# An older iproute2 on this kernel: the exact length of
+			# the IPv4 attribute is what refused the 16 bytes.
+			RET=0
+			log_test "16-byte IPv4 address attribute is refused"
+			echo "SKIP: iproute2 lacks IPv6 AMT support"
+			exit "$ksft_skip"
+			;;
+		*"Local attribute is required"*|*"expected rather than"*|\
+		*"IPv6 support is disabled"*|*"Unknown device type"*|\
+		*"Operation not supported"*)
+			echo "SKIP: no IPv6 AMT support: $ADD_ERR"
+			exit "$ksft_skip"
+			;;
+		esac
+		echo "FAIL: cannot create an IPv6 gateway: $ADD_ERR"
+		exit "$ksft_fail"
+	fi
+	got=$(amt_field amtprobe discovery)
+	ip -n "$GW" link del amtprobe
+	if [[ "$got" != *:* ]]; then
+		# Only an iproute2 that truncated the literal is a skip; any
+		# other readback is amt_fill_info() failing.
+		if [ "$got" != "$TRUNC_DISC" ]; then
+			echo "FAIL: discovery read back as '$got'"
+			exit "$ksft_fail"
+		fi
+		# The attributes are exactly four bytes, so this is an iproute2
+		# that truncated the literal to an IPv4 address. Four truncated
+		# bytes cannot be told from a real IPv4 address, and the kernel
+		# did what it should.
+		echo "SKIP: iproute2 lacks IPv6 AMT support (read back '$got')"
+		exit "$ksft_skip"
+	fi
+}
+
+test_v6_gateway_roundtrip()
+{
+	RET=0
+	add_amt amtg6 mode gateway local "$V6_LOCAL" discovery "$V6_DISC"
+	check_err $? "create failed: $ADD_ERR"
+	[ "$(amt_field amtg6 discovery)" = "$V6_DISC" ]
+	check_err $? "discovery did not read back as $V6_DISC"
+	[ "$(amt_field amtg6 local)" = "$V6_LOCAL" ]
+	check_err $? "local did not read back as $V6_LOCAL"
+	ip -n "$GW" link del amtg6 2>/dev/null
+	log_test "v6 gateway: discovery round-trips through fill_info"
+}
+
+test_v6_relay_roundtrip()
+{
+	RET=0
+	add_amt amtr6 mode relay local "$V6_LOCAL"
+	check_err $? "create failed: $ADD_ERR"
+	[ "$(amt_field amtr6 local)" = "$V6_LOCAL" ]
+	check_err $? "local did not read back as $V6_LOCAL"
+	[ -z "$(amt_field amtr6 discovery)" ]
+	check_err $? "a relay reported a discovery address"
+	ip -n "$GW" link del amtr6 2>/dev/null
+	log_test "v6 relay: local round-trips, no discovery reported"
+}
+
+test_v4_gateway_unchanged()
+{
+	RET=0
+	add_amt amtg4 mode gateway local "$V4_LOCAL" discovery "$V4_DISC"
+	check_err $? "create failed: $ADD_ERR"
+	[ "$(amt_field amtg4 discovery)" = "$V4_DISC" ]
+	check_err $? "discovery did not read back as $V4_DISC"
+	ip -n "$GW" link del amtg4 2>/dev/null
+	log_test "v4 gateway still creates (no ABI change)"
+}
+
+# An IPv4 relay has always ignored IFLA_AMT_DISCOVERY_IP, and still must.
+test_v4_relay_unchanged()
+{
+	RET=0
+	add_amt amtr4 mode relay local "$V4_LOCAL" discovery "$V4_DISC"
+	check_err $? "create failed: $ADD_ERR"
+	ip -n "$GW" link del amtr4 2>/dev/null
+	log_test "v4 relay still accepts a v4 discovery (no ABI change)"
+}
+
+# expect_reject <description> <extack substring> <args...>: the create must
+# fail, and for the stated reason.
+expect_reject()
+{
+	local desc=$1 want=$2; shift 2
+
+	RET=0
+	add_amt amtbad "$@"
+	check_fail $? "link was created but should have been rejected"
+	ip -n "$GW" link del amtbad 2>/dev/null
+	grep -qi -- "$want" <<< "$ADD_ERR"
+	check_err $? "rejected for the wrong reason: $ADD_ERR"
+	log_test "$desc"
+}
+
+require_command jq
+if [ ! -e /proc/net/if_inet6 ]; then
+	echo "SKIP: the kernel has no IPv6"
+	exit "$ksft_skip"
+fi
+trap cleanup_all_ns EXIT
+setup_ns GW || exit "$ksft_skip"
+ip -n "$GW" link add gw_dev type dummy
+ip -n "$GW" link set gw_dev up
+ip -n "$GW" addr add "$V4_LOCAL/24" dev gw_dev
+# nodad: the address is only read back and never used to send, so DAD has
+# nothing to wait for.
+ip -n "$GW" addr add "$V6_LOCAL/64" dev gw_dev nodad
+
+probe_v6_gateway
+
+test_v6_gateway_roundtrip
+test_v6_relay_roundtrip
+test_v4_gateway_unchanged
+test_v4_relay_unchanged
+expect_reject "gateway without discovery is rejected" \
+	"Discovery attribute" \
+	mode gateway local "$V6_LOCAL"
+expect_reject "gateway v6 local + v4 discovery is rejected" \
+	"of the local family is required" \
+	mode gateway local "$V6_LOCAL" discovery "$V4_DISC"
+expect_reject "gateway v4 local + v6 discovery is rejected" \
+	"of the local family is required" \
+	mode gateway local "$V4_LOCAL" discovery "$V6_DISC"
+expect_reject "v6 discovery in relay mode is rejected" \
+	"only valid in gateway mode" \
+	mode relay local "$V6_LOCAL" discovery "$V6_DISC"
+expect_reject "v4 discovery on a v6 relay is rejected" \
+	"only valid in gateway mode" \
+	mode relay local "$V6_LOCAL" discovery "$V4_DISC"
+expect_reject "v6 discovery on a v4 relay is rejected" \
+	"only valid in gateway mode" \
+	mode relay local "$V4_LOCAL" discovery "$V6_DISC"
+expect_reject "unspecified v6 local is rejected" \
+	"Invalid Local IPv6" \
+	mode relay local ::
+expect_reject "v4-mapped v6 local is rejected" \
+	"Invalid Local IPv6" \
+	mode relay local ::ffff:192.168.0.1
+expect_reject "loopback v6 local is rejected" \
+	"Invalid Local IPv6" \
+	mode relay local ::1
+expect_reject "multicast v6 local is rejected" \
+	"Invalid Local IPv6" \
+	mode relay local ff02::1
+expect_reject "multicast v6 discovery is rejected" \
+	"must be unicast" \
+	mode gateway local "$V6_LOCAL" discovery ff02::1
+expect_reject "loopback v6 discovery is rejected" \
+	"must be unicast" \
+	mode gateway local "$V6_LOCAL" discovery ::1
+expect_reject "unspecified v6 discovery is rejected" \
+	"must be unicast" \
+	mode gateway local "$V6_LOCAL" discovery ::
+expect_reject "v4-mapped v6 discovery is rejected" \
+	"must be unicast" \
+	mode gateway local "$V6_LOCAL" discovery ::ffff:192.168.0.2
+
+exit "$EXIT_STATUS"
