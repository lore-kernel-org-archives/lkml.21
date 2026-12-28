Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467891;
	b=C1s2cKHxGJBhBY5z0BBGu9DpkAcqiX4r429WyZg8oGR8usJAQVMRexvd6YXViG3Eqy/o
	 T6ND4K3CsP7k5zwaMP5NJvPVEezTh2i/jBBmK5yP36foPAQ59dE710LnKcbcMrv8AWoJc
	 G3L8aNLQ7bRZqk8mhvkJUcnD5ywWFyzzKCHyRuttIBpWbgTbr+VHtvyDmiv3m1DMJjaG0
	 gfpacBoPtbjno1VwQvgeaFvFQY1fqAVqOZSdU47B9Y4g6XjCy/zA9R8w9sh3sjpwy4S62
	 dGXVZLVQB5D1EM4KBXKbAaut1EahDSa9YKl0hLnHUrt89/o9GzU4UE/etecf/qmC0SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z05zLOAnAqp12yoUeZwr7k5kz1+N9lxOEsc0q24ZeVg=;
	b=kFqgf8WqemU4LSwWo0c7tCRKWBS5Y+wNrphc40zaZ9nrSoxaqAO14CjSwBTNltBvotuw
	 U8UUlSmxDASlDi8NC7/rtIQw6Qeo8QEkAZ5w0CyAUC+i4bnh067QVMO49B1kA0s/7dI+4
	 euN8BsKMyyWwaCZOISu2CtXj+sEE2YfVkPYsLWeTIWM3HPsU6pY2yh9jkbNiMtFSoLXbH
	 Z6dN5KmqLIR6jp/rVzGrKPVDVbfH6wG1oqngdkFAZk2wOf/AOsG/Ina6kchhyZ4f12CaQ
	 xzcTHM8ikU56UNmfZ1sP92LLQma7aRvtlgnG/7dq/yZeL1V2sAWy0zb9VCPsv0aH4Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=N9+kr0xT;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6C1606A6AC
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6C1606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=N9+kr0xT
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so6429113a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467889; x=1799072689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z05zLOAnAqp12yoUeZwr7k5kz1+N9lxOEsc0q24ZeVg=;
        b=N9+kr0xTs2dzjtkPlJyjqUpKPlJqbUP1Ff9KEMmt7Il9SAxkMrk2nhoosKI0M2vSPF
         R7zxFrlkTCb42YGvi4i82Oe/bPkUZxeKBOn1XOUbCFSo4Xjti94d9LkhKfxC9CEbQeSF
         oL+UkV9TOwIqO0TbUeXyFyGhh4I0sADQ02+sRtPSG0w2H4BwjIVU4uxKk8Yng7piwAnn
         j7KqWVXM2sLweQetTewol6DQvInE25kR9oFaVnPIjHe42LUU+uftpLyg2ewWgJtbOJpG
         aFfs8Qf+00RP3IJYnyE5hTxgD7VNYI5wq5Lp1+cJVSWwiAYDVR39wn+RxtxLUTb+i/1j
         /gTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467889; x=1799072689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z05zLOAnAqp12yoUeZwr7k5kz1+N9lxOEsc0q24ZeVg=;
        b=iw4AoKdI/aeg1nCOPl2SDsBEk41gRGQYxUgCFqWhIkAs9tZXoOchKbgClBnQZuHYGd
         QWWk4bGaIWc3BJowKTq4vG8sn5ts78odVACQ2pXUgRVWuXodksara6qMIa4xxUr8B6vl
         2NJsjX5GWRdkDMjqv/3piNv2cGLghFCUqRfnHAC+ICbsdNW6H0ezIjN3T+1KUZmBgIkG
         SuLng6fNyAbZYFogsWhldqHmjOtzllhtWShHW7pzgyQTTYB0mEYz6xl9AyzvAzwVCpX2
         98os8GVGeEgwtXRg/n1/20hoWwKrgkDCZTFjAzW/LulM9HR3WZEIOuGyZam6ERNiAiY5
         CK9w==
X-Forwarded-Encrypted: i=1; AL+hErFnWk09Bq1ppZPUoLRez6PujH9GrlrYCndCVCeG2zh7QMZaqr+SO7ZVlYHLTH+ubGGePagtawkV0tK+weM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLnRdrdP0WuIXyu+l80IDb0D7ytic6RkXXROSm0EzU2Yo90ybx
	HjhjQOZ8jUUH8y0SsKMpqtO5jKtg8ma/kaAMPDKh7G7CavApLYtxcQgP2t0pAS891w==
X-Gm-Gg: AZFdTZe4M+hvhO9fKPswnvps5IdRxZFEja0PvJlWX+iNYr6KihrUeOOhLmcz3kilc2I
	2xWonOhZ+78x8QN3qNPOTpYIuH3Iu3nVip52JocDloOcS34ti9ruHRNP6almLudkdi3pRg+SkRz
	+mCYK0RW38o3BfC0OymQDgAKDKSXDK2by6n8bQDKVSLzT0B3m48SrDvT6V4Ir41QsUYwFmkRLwP
	gPKwTlAkiflN/eKBqwjaIxnNdqRlirfXQj2LMkX7/w+hI6Eo5RqLc2nL/Hpq3+aEr26aSpwjEdF
	FaLAqmHXPbbj44Tqcxpgn01/AUcTG+kFFlp5RbwMpU/XIXQ1Skok4HKowbNTn96hf9MJfqgltzL
	ntqJxfcnFv+BU7G2uu/puyg4zu2rzetRgaOZo+DIk21frvtoIPQnGjNnRKnjkUARpq+3RfmOPvP
	HJfCIlsPmDNuNxlhmvNaWWWhGRUeHHdwlDD4FJhJBuS7BfG8Hf2yMo3x1rrxhRiRqKjk4C52QTW
	3Vksen5VOa0UTKcnRO8UoMohLJKDTHYhOKKLkmHpzG0vfW/aK+kVu0NF/CrYhkd85o6KsjeA7wm
	fFGRvvtlTlPykoTAzKqPj0CDgGiLEWQ9Eo0giDnWuRhzQwABxp4iXu/qcdPOY9B+OqqTnMDqpH0
	Lpf5I7KzAKxoq3McV9vv3Jal7GQgLeVXemLdkB8SD6f9+RuieWBYInORR6rOQZoHhQ6E8uXmKHl
	7olR15bkYX7nOS3+yrGX7FDsSVndtYdk8iXewoXDIF9nysYp8pDfB9KbJoOZH4gEehhe+JHwvmt
	XzzjNLxBIAwUstxeLStlnTzYNTZ+4kxPC13d0km7YGvWb/EKT8Prrk4VfigZbaPUcm9X27ykXz1
	UWCn/bOTlyKs0cG617xKdxftZABKcVAT5wYfhd4SNteV6ddLN2DoOd8vhZxzIi0=
X-Received: by 2002:a05:6402:548d:b0:6da:7d63:98c5 with SMTP id 4fb4d7f45d1cf-6da7d63a2eamr3312680a12.24.1798467889545;
        Mon, 28 Dec 2026 06:24:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:49 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 3/3] selftests: net: xfrm_state: test TCP GSO forwarded into an SA
Date: Mon, 28 Dec 2026 15:24:41 +0100
Message-ID: <348d1a6354f018c95a31aacdacc6fdf89dcc3e6f.1798466595.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798466594.git.julius@bairaktaris.de>
References: <cover.1798466594.git.julius@bairaktaris.de>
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

Gateway s1 forwards a TCP stream from host a into a BEET SA (beet_gso_*)
or, after it removed a VXLAN header, into a tunnel mode SA (vxlan_gso_*).
veth passes the sender's GSO packets on whole, so with the ESP offload
type registered they take the ESP GSO path in software, without an
offload device. An SA takes the offload type when it is added, so each
case loads the module of its family before the SAs are set up and skips
when it is not available.

A case passes when b receives all data, s1 dropped nothing on its egress
device and the packets that the SA on s1 counted are larger than the MTU
on average, as GSO packets are. The drop counter catches the BEET bug,
where TCP completes through retransmissions, and the packet size the
VXLAN bug.

BEET carries no inner addresses: the receiving gateway takes them from
the selector, so these cases use host selectors for a and b.

Add CONFIG_INET6_ESP and CONFIG_INET6_ESP_OFFLOAD to the config for
the IPv6 cases.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: add the VXLAN cases; every case checks that the SA counted GSO
packets; new cases placed clear of the one that ipsec adds.
v3: load the offload module before the SAs are added and skip with a
reason when it is not available; reason for a missing socat; stop the
listener when the sender failed; remove the temporary file in
cleanup() (Sashiko).
v2: new (Antony Antony).
v3: https://lore.kernel.org/all/b7350686c6608c8bea8b2fa9afec7f67c4b7c98d.1797588978.git.julius@bairaktaris.de/

 tools/testing/selftests/net/config        |   2 +
 tools/testing/selftests/net/xfrm_state.sh | 127 ++++++++++++++++++++++
 2 files changed, 129 insertions(+)

diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index dab62cdfa27ba..88fe78da843ad 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -19,6 +19,8 @@ CONFIG_DUMMY=y
 CONFIG_GENEVE=m
 CONFIG_GTP=m
 CONFIG_IFB=y
+CONFIG_INET6_ESP=y
+CONFIG_INET6_ESP_OFFLOAD=y
 CONFIG_INET_DIAG=y
 CONFIG_INET_ESP=y
 CONFIG_INET_ESP_OFFLOAD=y
diff --git a/tools/testing/selftests/net/xfrm_state.sh b/tools/testing/selftests/net/xfrm_state.sh
index f6c54a6496d71..3b1b51669ec6d 100755
--- a/tools/testing/selftests/net/xfrm_state.sh
+++ b/tools/testing/selftests/net/xfrm_state.sh
@@ -5,6 +5,7 @@
 # Currently implemented:
 # - ICMP error source address verification (IETF RFC 4301 section 6)
 # - ICMP MTU exceeded handling over IPsec tunnels.
+# - TCP GSO packets forwarded into an SA (software ESP GSO).
 #
 # Addresses and topology:
 # IPv4 prefix 10.1.c.d IPv6 prefix fc00:c::d/64 where c is the segment number
@@ -37,6 +38,10 @@ tests="
 	unreachable_ipv6		IPv6 unreachable from router r3
 	unreachable_gw_ipv4		IPv4 unreachable from IPsec gateway s2
 	unreachable_gw_ipv6		IPv6 unreachable from IPsec gateway s2
+	beet_gso_ipv4			IPv4 TCP GSO forwarded into a BEET SA on s1
+	beet_gso_ipv6			IPv6 TCP GSO forwarded into a BEET SA on s1
+	vxlan_gso_ipv4			IPv4 TCP GSO from a VXLAN tunnel into a tunnel SA
+	vxlan_gso_ipv6			IPv6 TCP GSO from a VXLAN tunnel into a tunnel SA
 	mtu_ipv4_s2			IPv4 MTU exceeded from IPsec gateway s2
 	mtu_ipv6_s2			IPv6 MTU exceeded from IPsec gateway s2
 	mtu_ipv4_r2			IPv4 MTU exceeded from ESP router r2
@@ -95,6 +100,10 @@ run_test() {
 		unreachable_ipv6)    test_unreachable_ipv6 ;;
 		unreachable_gw_ipv4) test_unreachable_gw_ipv4 ;;
 		unreachable_gw_ipv6) test_unreachable_gw_ipv6 ;;
+		beet_gso_ipv4)       test_beet_gso_ipv4 ;;
+		beet_gso_ipv6)       test_beet_gso_ipv6 ;;
+		vxlan_gso_ipv4)      test_vxlan_gso_ipv4 ;;
+		vxlan_gso_ipv6)      test_vxlan_gso_ipv6 ;;
 		mtu_ipv4_s2)         test_mtu_ipv4_s2 ;;
 		mtu_ipv6_s2)         test_mtu_ipv6_s2 ;;
 		mtu_ipv4_r2)         test_mtu_ipv4_r2 ;;
@@ -390,6 +399,40 @@ setup_xfrm_mode() {
 		sel src "${s1_src_net}" dst "${s1_dst_net}" dir in
 }
 
+setup_xfrm_beet() {
+	local hlen=32
+
+	# BEET carries no inner addresses: the receiving gateway takes them
+	# from the selector, so the selector names hosts a and b.
+	[ "${s}" = ":" ] && hlen=128
+	s1_src_net="${prefix}${s}1${S}1/${hlen}"
+	s1_dst_net="${prefix}${s}$((imax - 1))${S}2/${hlen}"
+
+	setup_xfrm_mode beet
+}
+
+vxlan_add() {
+	local ns=$1
+	local laddr=$2
+	local raddr=$3
+	local addr=$4
+
+	run_cmd ip -n "${ns}" link add vxlan0 type vxlan id 1 dstport 4789 \
+		local "${laddr}" remote "${raddr}"
+	addr_add "${ns}" "${addr}/${prefix_len}" vxlan0
+}
+
+# a reaches b through a VXLAN tunnel to s1, b answers past it.
+setup_vxlan() {
+	local a="${prefix}${s}1${S}1"
+	local s1="${prefix}${s}2${S}2"
+	local net="${prefix}${s}10${S}"
+
+	vxlan_add "${NS_A}" "${a}" "${s1}" "${net}1"
+	vxlan_add "${NS_S1}" "${s1}" "${a}" "${net}2"
+	run_cmd "${ns_a[@]}" ip route replace "${dst_net}" via "${net}2" src "${a}"
+}
+
 setup_xfrm() {
 	setup_xfrm_mode tunnel
 }
@@ -406,6 +449,8 @@ setup() {
 		namespaces)    setup_namespaces ;;
 		network)       setup_network ;;
 		xfrm)          setup_xfrm ;;
+		xfrm_beet)     setup_xfrm_beet ;;
+		vxlan)         setup_vxlan ;;
 		icmp_filter)   setup_icmp_filter ;;
 		icmpv6_filter) setup_icmpv6_filter ;;
 		*) echo "  ${arg} not supported"; return 1 ;;
@@ -438,6 +483,7 @@ cleanup() {
 	# shellcheck disable=SC2031 # fail is set in subshell, read via trap
 	[[ "$PAUSE" = "always" || ( "$PAUSE" = "fail" && "$fail" = "yes" ) ]] && pause
 	cleanup_all_ns
+	[ -n "${gso_tmp}" ] && rm -f "${gso_tmp}"
 	# shellcheck disable=SC2031 # fail is set in subshell, read via trap
 	[ "${EXIT_ON_TEST_FAIL}" = "yes" ] && [ "${fail}" = "yes" ] && exit 1
 }
@@ -478,6 +524,86 @@ test_unreachable_gw_ipv4() {
 	return "${rc}"
 }
 
+# An SA takes the ESP offload type of its family when it is added, without
+# loading the module, so the type must be registered before the SAs are.
+esp_gso_check() {
+	local mod=$1
+
+	if ! command -v socat > /dev/null; then
+		echo "  socat not found"
+		return "$ksft_skip"
+	fi
+	if ! modprobe -q "${mod}"; then
+		echo "  ${mod} not available"
+		return "$ksft_skip"
+	fi
+}
+
+# a sends TCP as GSO packets and veth passes them on whole, so s1 forwards
+# GSO packets into the SA. With the ESP offload type registered, they take
+# the ESP GSO path in software, without an offload device. All data must
+# reach b through the SA, s1 must not drop packets on its egress, and the SA
+# must count GSO packets, which are larger than the MTU of 1500 on average.
+esp_gso() {
+	local listen=$1
+	local connect=$2
+	local len=4000000
+	local dropped
+	local pkts
+	local recv
+	local pid
+	local sa
+
+	gso_tmp=$(mktemp)
+	ip netns exec "${NS_B}" timeout 60 socat -u "${listen}:8000,reuseaddr" \
+		"OPEN:${gso_tmp},creat,trunc" &
+	pid=$!
+	wait_local_port_listen "${NS_B}" 8000 tcp
+
+	run_cmd_err "${ns_a[@]}" timeout 30 socat -u \
+		"OPEN:/dev/zero,readbytes=${len}" "${connect}:8000"
+	[ "${rc}" -ne 0 ] && kill "${pid}" 2> /dev/null
+	wait "${pid}"
+	recv=$(stat -c %s "${gso_tmp}")
+	rm -f "${gso_tmp}"
+	read -r sa pkts <<< "$(ip netns exec "${NS_S1}" \
+		ip -s xfrm state list spi 1 | \
+		sed -n 's/^[[:space:]]*\([0-9]*\)(bytes), \([0-9]*\)(packets).*/\1 \2/p')"
+	dropped=$(ip netns exec "${NS_S1}" \
+		cat /sys/class/net/eth0/statistics/tx_dropped)
+
+	out="${out:+${out}; }socat exit ${rc}, b got ${recv} of ${len} bytes,"
+	out="${out} SA on s1 ${sa:-0} bytes in ${pkts:-0} packets,"
+	out="${out} s1 eth0 tx_dropped ${dropped}"
+	[ "${rc}" -eq 0 ] && [ "${recv}" -eq "${len}" ] && \
+		[ "${dropped}" -eq 0 ] && \
+		[ "${sa:-0}" -gt $((${pkts:-0} * 1500)) ]
+}
+
+test_beet_gso_ipv4() {
+	esp_gso_check esp4_offload || return "$ksft_skip"
+	setup ns_set_v4 namespaces network xfrm_beet || return "$ksft_skip"
+	esp_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_beet_gso_ipv6() {
+	esp_gso_check esp6_offload || return "$ksft_skip"
+	setup ns_set_v6 namespaces network xfrm_beet || return "$ksft_skip"
+	esp_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
+test_vxlan_gso_ipv4() {
+	esp_gso_check esp4_offload || return "$ksft_skip"
+	setup ns_set_v4 namespaces network xfrm vxlan || return "$ksft_skip"
+	esp_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_vxlan_gso_ipv6() {
+	esp_gso_check esp6_offload || return "$ksft_skip"
+	setup ns_set_v6 namespaces network xfrm vxlan || return "$ksft_skip"
+	esp_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
 test_mtu_ipv4_r2() {
 	setup ns_set_v4 namespaces network icmp_filter xfrm || return "$ksft_skip"
 	run_cmd "${ns_a[@]}" ping -W 5 -w 4 -c 1 10.1.6.2
@@ -568,6 +694,7 @@ exitcode=0
 all_skipped=true
 out=
 cmd=
+gso_tmp=
 
 while getopts :epPv o; do
 	case $o in
-- 
2.53.0

