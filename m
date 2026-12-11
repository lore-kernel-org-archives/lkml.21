Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955393;
	b=FS1qbGcfOOhFJTZEqAGs/Xaym7cUSt5dWE/OUN7+Za6WqS62/XFGR4sBmU85erMqtVxd
	 TScLiN1pqpkRYhoRveNC/NRAfA4ov6khG1j4jzAfK/BPt3UmXqh1OnMhtahlG00+7LYj1
	 CYBsR8llW2PBu7eh/JgyVZOxVr6KXsog9P6b2t9OkOySWZ+yXsbcm8Ku49vkzDnejafkf
	 sHDLp3TdivHxI+JJ6TFplYALiSsVPpPSf7roMhay2CkpqA7gS6fuUn+A2ppOJjH0fy3y4
	 +3VrpBLfCeXIAoJaREAy81b6jjJvVhMjU59dXGF4wJXTjoKz9G+LlVJltAiuApv28uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6kPkDBRcqJiOtGXw8KLfv2FOYVZ84kq34uynDRTYmB0=;
	b=Vwf8jK0Qv9hkBUdvczG0G6NxGYl7vJmh1sy/SoDYBFZm8AIbfM+jylDcz662C7/0VGXL
	 HD8vQqIUintjAAMPiFhMb52V1CQFvYCfA2z7qXJ3YlQthDyRHAk/p2NigLF7gd/Ey3TcR
	 Kuo2EbdTT18xCm/ch0ujU9rqchxv4XMmNPB6ywzMUQqHQ+w41W0ep4LQyJ/aIRsALv0dj
	 s6bhgagfEfvzu/tgWQNyXV2VhkUTH/a1JE6PoN0sfANryP+LgNtC1XnRg1dRGQs9zAzhX
	 VziI6fLlwLdTDqDYCsO4Jn4LPjC3TbPC/0BH5CbOCainYZO5F3W7K/tWEimiGUpw/sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ANVdZnOD;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADFC606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ADFC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ANVdZnOD
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57ce46ad0c1so322837b6e.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955392; x=1797560192; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6kPkDBRcqJiOtGXw8KLfv2FOYVZ84kq34uynDRTYmB0=;
        b=ANVdZnODkefHGhY0RRpZpKrNx3f3/bO+Np/L1sYc2N2yC6QU+YkZ6sdaizINgmdnLN
         A3yOEg8vP5Zaj1QdMC5BgT4ecSKrbKOlzzsBfUHCXH8IlTBqHRjWPPFhKWWKdt41vnxS
         DJA6JExNltQfjWk/a+eABO3k+IaZD6paVk8Mhq91VeGHHEFDTwVa4ifZpUDVQ89wARGC
         dyougnFWs1r00eSmpPBFrRO5Y/ViAsOXj8sdwtRgNt4/F+Rzmp6Bn+P8UU2e2lP6jy+G
         0EZTtYpqNSvL9lwHs2eK97ri31DtE8wpb3vVu2HU6QGYFTTaQ+ao/8ygYaEettfMk/YY
         zBig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955392; x=1797560192;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6kPkDBRcqJiOtGXw8KLfv2FOYVZ84kq34uynDRTYmB0=;
        b=w42iHC2O4uNnxXpndQtkWmgbdq0hsgkofSsHAqBP86zSIJWgiZge8rOztNnrZV1ZdX
         LFRIvqtmYk0aeq00VkpxuvmA3Fr6NLQ/nJIp6E1SKJOjilu8wAilw95/KZfTQb+qO9ip
         u+J7idvQM6kIaxUjp0aV79zPbameAw+9PrIyhTV8cyGuPntmNTaDy66UzAAfIdaMKfCs
         TBYjM+2Fq+ARRdkjhwTOdmMw4fELSJ3hcD96PbsliLeHQKaCgR+LTS4f2XLmvXSVUudd
         5TTqNaw2SqYn0FCk7Zl7APz6VHVw5HDMcJkYm9+hPueMHJMKQ+wYCpdUfXMbvVyclaDF
         gyZQ==
X-Forwarded-Encrypted: i=1; AL+hErH4h6GzTdubyansFZCNFVPOHs8PfWdPpcyvCaN71NfhLX1ByWP4k/hLtBbtkkAO+N0j0s/5+BT0ZiILn1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ctW05C1Soj6Y4LJ/vDcDkxnnRrrnArVxeoVqaZTCdSYhnKs1v
	fwd/62Jkao+5hYOxO2x65igvMqNmyDQIgIcl4EfiCkLx5ReAwFpRAt5o46XUooHpQlP04MoXbff
	4y/EMXijlnlwh6W9p8A==
X-Received: from ilcjd16-n2.prod.google.com ([2002:a05:6e02:84d0:20b0:51b:fd41:6806])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14c7:b0:57a:b753:fb4b with SMTP id 5614622812f47-57fc62b716dmr1481313b6e.54.1796955391959;
 Thu, 10 Dec 2026 18:16:31 -0800 (PST)
Date: Fri, 11 Dec 2026 02:16:17 +0000
In-Reply-To: <20261211021618.3608436-1-starchang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211021618.3608436-1-starchang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211021618.3608436-3-starchang@google.com>
Subject: [PATCH net-next v8 2/2] selftests: net: Add arp_no_learn_l2_multicast test
From: Star Chang <starchang@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Julian Anastasov <ja@ssi.bg>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Star Chang <starchang@google.com>
Content-Type: text/plain; charset="UTF-8"

Check that with net.ipv4.conf.<dev>.arp_no_learn_l2_multicast set:
 - a broadcast gratuitous ARP does not change an existing entry,
 - a broadcast request for a local address is still answered and does
   not change the entry of the sender,
 - a unicast reply to our own request is still learned,
and that with the knob cleared the broadcast ARP updates the entry as
before.

Signed-off-by: Star Chang <starchang@google.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/arp_no_learn_l2_multicast.sh          | 145 ++++++++++++++++++
 2 files changed, 146 insertions(+)
 create mode 100755 tools/testing/selftests/net/arp_no_learn_l2_multicast.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 4409ecaf0..fd4cf7308 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -11,6 +11,7 @@ TEST_PROGS := \
 	amt.sh \
 	arp_ndisc_evict_nocarrier.sh \
 	arp_ndisc_untracked_subnets.sh \
+	arp_no_learn_l2_multicast.sh \
 	bareudp.sh \
 	big_tcp.sh \
 	big_tcp_tunnels.sh \
diff --git a/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh b/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh
new file mode 100755
index 000000000..9ec0fd9b3
--- /dev/null
+++ b/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh
@@ -0,0 +1,145 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check that with arp_no_learn_l2_multicast set, ARP packets received in
+# link-layer broadcast frames do not change neighbour entries, while
+# requests for local addresses are still answered and unicast replies
+# are still learned.
+#
+#   victim (veth0, 192.0.2.2) <-> attacker (veth1, uses gateway 192.0.2.1)
+
+source lib.sh
+
+VICTIM_ADDR=192.0.2.2
+GW_ADDR=192.0.2.1
+GW_MAC=02:00:00:00:00:01
+ATTACKER_MAC=02:00:00:00:00:66
+
+ret=0
+
+cleanup()
+{
+	cleanup_ns "${VICTIM_NS}" "${ATTACKER_NS}"
+}
+
+setup()
+{
+	setup_ns VICTIM_NS ATTACKER_NS || exit "$ksft_skip"
+
+	ip link add veth0 netns "${VICTIM_NS}" type veth \
+		peer name veth1 netns "${ATTACKER_NS}"
+	ip -n "${VICTIM_NS}" addr add "${VICTIM_ADDR}/24" dev veth0
+	ip -n "${VICTIM_NS}" link set veth0 up
+	ip -n "${ATTACKER_NS}" link set veth1 address "${ATTACKER_MAC}"
+	ip -n "${ATTACKER_NS}" addr add "${GW_ADDR}/24" dev veth1
+	ip -n "${ATTACKER_NS}" link set veth1 up
+}
+
+set_knob()
+{
+	ip netns exec "${VICTIM_NS}" \
+		sysctl -qw net.ipv4.conf.veth0.arp_no_learn_l2_multicast="$1"
+}
+
+seed_gw()
+{
+	ip -n "${VICTIM_NS}" neigh replace "${GW_ADDR}" lladdr "${GW_MAC}" \
+		dev veth0 nud stale
+	# Let the entry age past locktime so that updates are not ignored
+	sleep 1.5
+}
+
+gw_lladdr()
+{
+	ip -n "${VICTIM_NS}" neigh show "${GW_ADDR}" dev veth0 | \
+		awk '{for (i = 1; i < NF; i++) if ($i == "lladdr") print $(i + 1)}'
+}
+
+check_lladdr()
+{
+	local desc=$1
+	local expected=$2
+	local got
+
+	got=$(gw_lladdr)
+	if [ "${got}" = "${expected}" ]; then
+		echo "TEST: ${desc} [ OK ]"
+	else
+		echo "TEST: ${desc} [FAIL] (got '${got}', expected '${expected}')"
+		ret=1
+	fi
+}
+
+send_garp()
+{
+	ip netns exec "${ATTACKER_NS}" \
+		arping -A -U -c1 -I veth1 "${GW_ADDR}" >/dev/null 2>&1
+	sleep 0.5
+}
+
+test_bcast_garp_ignored()
+{
+	set_knob 1
+	seed_gw
+	send_garp
+	check_lladdr "broadcast ARP does not update entry" "${GW_MAC}"
+}
+
+test_bcast_request_answered()
+{
+	local desc="broadcast request for local address is answered"
+
+	set_knob 1
+	seed_gw
+	if ip netns exec "${ATTACKER_NS}" \
+		arping -c1 -w2 -I veth1 "${VICTIM_ADDR}" >/dev/null 2>&1; then
+		echo "TEST: ${desc} [ OK ]"
+	else
+		echo "TEST: ${desc} [FAIL]"
+		ret=1
+	fi
+	check_lladdr "broadcast request does not update entry" "${GW_MAC}"
+}
+
+test_unicast_reply_learned()
+{
+	set_knob 1
+	ip -n "${VICTIM_NS}" neigh flush dev veth0
+	ip netns exec "${VICTIM_NS}" ping -c1 -W2 "${GW_ADDR}" >/dev/null 2>&1
+	check_lladdr "unicast reply is learned" "${ATTACKER_MAC}"
+}
+
+test_disabled()
+{
+	set_knob 0
+	seed_gw
+	send_garp
+	check_lladdr "knob disabled: broadcast ARP updates entry" \
+		"${ATTACKER_MAC}"
+}
+
+if [ "$(id -u)" -ne 0 ]; then
+	echo "SKIP: Need root privileges"
+	exit "$ksft_skip"
+fi
+
+if [ ! -x "$(command -v arping)" ]; then
+	echo "SKIP: Could not run test without arping tool"
+	exit "$ksft_skip"
+fi
+
+trap cleanup EXIT
+setup
+
+if ! ip netns exec "${VICTIM_NS}" \
+	sysctl -q net.ipv4.conf.veth0.arp_no_learn_l2_multicast >/dev/null 2>&1; then
+	echo "SKIP: arp_no_learn_l2_multicast is not supported"
+	exit "$ksft_skip"
+fi
+
+test_bcast_garp_ignored
+test_bcast_request_answered
+test_unicast_reply_learned
+test_disabled
+
+exit "${ret}"
-- 
2.56.1.987.g2ec0ab4260-goog

