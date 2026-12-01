Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086794;
	b=hDJRPA5dikdZdYGSW/eTZaBx8io1WI56L8Z9I6k+nQE4DgheEMedqxvm+TfnqIN5ZFoY
	 d/B/LwNGfHtJOyjvT2tSAqX26Dqx9jtryBRPCIxolImNuq0GqdpYl+73VvH7KlDsitccA
	 oyedCNXfxcahbhxtFu6xlvgQlYJC21FZ9QiKgRi8Ii1bq0q1eKdQrWO/UxhtKt08sMnRI
	 8ZcdoDvpgIJKiSOgpwQJMH8/SLPIOxzTjAfP1FAqiAx01BKL/3xvVanKuTZdWvX9g211m
	 G4CwBa/cLtSWRfqpeI1v+sGjd9hSJs40kDb0wZhfQ/G9F1xMRm1r9Ee6VoVtM8PDXdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ihW3EOW+qIGtLZNfp4gyCUx5u69gsfAZSUCykCDofH0=;
	b=nNsSKcYi3+JftGH9iqPH6zwOU+4GTk+RuGMbFIXgC5DEE+cs5m/SJ1wGEi3H+M7RrZBx
	 CpBM7WSSZwRKv103OqgRUuYmQJWK2uypTxiWx+6XQJV/KTEyTkJfObJskh7EDGKj7AajT
	 DE7nox6GmgpwYlVk12NPdZKDYqbRVRl8rW/IUDSF3VmiFtY+nVWGXvF7s0Cv11mJC8k5Z
	 zfBUv0AOKBbGtxlqDJwG+3vbQkdzh4eOMuR7xtwANsxovv51xZ/sgvJ0XTEZsQyF61i+y
	 2Hqs6gRJlCzbVhfgXjK/CO0r8V2vdIPtOVA1oDY5ImBGCfYqhVlief/SMTBdTOIjgGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4bxZGa4;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1592460A260D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1592460A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4bxZGa4
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso9222973e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796086791; x=1796691591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ihW3EOW+qIGtLZNfp4gyCUx5u69gsfAZSUCykCDofH0=;
        b=R4bxZGa4RbFlHrTsLxESyqqe1EBRVFJbFCqHAsrFFeqTdpOiE+XmaR8Sfx3K64xaTi
         uwX5iE30wHo0xiGhtKRG44dv943lO8ZVzmw4QozVKMnHSNPz3AiK7FLgsTuhgkTPYLKM
         jepd5748WxDHR9SFT6UrBk7i+rw2Ugpa4fmSPnIP1dVGNzrF/1N3M/Ph9KJ6MPCkC7w2
         nVUqI7NKA18GBhKIG0lRk+9nKv44ZbG3LJkVfB9PqhFH0VObkctMVgMdPfywaM7XRrKY
         MfVdo6bEClOGTnb5SLYZmMrO2c35+XF10SgnkQNVVTYT2x9uR3Msiw2uvwqaB7xeCW+z
         l2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086791; x=1796691591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ihW3EOW+qIGtLZNfp4gyCUx5u69gsfAZSUCykCDofH0=;
        b=DD557szjAGoQmd4UGcIiQ61Yt8woh0n1HJdqLYaSCC6CFRgoekCQrv+zKg+edEqicT
         /FjVPwcSuLRmVQrmrh3w8Gyfozlt64lasRsm7RhwRZFCD/cEywDARZ+3DZD4q1SXI0Xj
         fdK7iZjrq+hMfnL03COI0LVDnM+MuUak0INkF87utew43E478o5dc+ljyVVG01yVqvkS
         pQ++8jepZvzQY6I+3q4PVYV4d6FX2k5J/aOKc3LvPPf/1NZLxmgtRHzbGtW7xTvMovWm
         2p7YYBXUSYlXQnMvSoSCxS/QBg7vBPRFUN7678ybh7LCxKPxtlfxYF9WU/VP6QSJm5C/
         06ow==
X-Forwarded-Encrypted: i=1; AL+hErEXY/wvxY8bq/e9lF6cvHqLG2ONgVo0CEQJshSp0ieDSV6ksGPXnVffLbmRbswSj2NBvIE0E8IfKcf6L7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WWza5t3fH35YTJZSRWpx0s/uskaUdhSqIZSFtYqfmiIlyJy1z
	PU7/sB3GR9CHCNKvxjO5+X3T1mdyQzdUOVUsLbZL1eenrJpn73vJTaxL
X-Gm-Gg: AZFdTZcD/U++omOGIGTvKfRXWuBFO0VhS75C5wA+JVdhbCzvrrNG3WHPMr+JMPqvtK6
	rz/cX6DHAOLzbf+5sEnGzHlEyL+aKosgkjnCeICCQXHLs5FT/cOo4L4+qgG1COS90GPeyyqGu4H
	IpdXJSP7U13IVhKdczt7SNli050v3xKDARsqDJwCY2ngeTYupFvXJ+Rq16ZL4tbxcuS/ywpxNBb
	6TnzR0hnRTasTiy9V2NKu3IZvDclE2oMbFqpXkrgSYQdyDSYfpqmSnPOtlL+sR7/Y8cY1N5ozQZ
	hfJdSG0qk0Cmj5D6VBJJTRzUMXN4sH4L8FXoAbdJuv/Bu/WIPZhZA42v5Js0cnaxUsoYca/nKrl
	GooBUNuG9H1YwaRixFDa9AtKGV2M+5v7LN3ThxDBPXAa8tcd8wTllNgvZ9PIQeReaX6J47yhyY7
	elsSlWCLEGXp/9cAG1oyAu9wf4tiewOfgf7VvenC3i9IgFiDlCSvemlWlfXduAlhyW4Wzl6a4iO
	XVtAaOkPsTbKi+mCm23MD60qR23m91NtB+WQvISBKzfLg05iM4eSRl4TT5chgPl8gCKqdc9bYHP
	LwPqoYvT1LjZhr7VUJc1sJ2mbJXg3iyu+mlaMnGFTB6zk0C03zlfVF15GCbzwAq8PLq7Hq+72RG
	lr7xc/LxIgLZazTc=
X-Received: by 2002:a05:6512:304a:b0:5be:4d35:c4c1 with SMTP id 2adb3069b0e04-5c1bc844ba8mr10313503e87.12.1796086791058;
        Mon, 30 Nov 2026 16:59:51 -0800 (PST)
Received: from dau-home-pc.megasoftware.org ([94.28.149.75])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd040a9bsm8895709e87.48.2026.11.30.16.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:59:50 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Matthias May <matthias.may@westermo.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v7 5/5] selftests: net: add a test for ip6gretap and ip6erspan with VLAN tags
Date: Tue,  1 Dec 2026 03:59:41 +0300
Message-ID: <20261201005941.1536429-6-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201005941.1536429-1-littlesmilingcloud@gmail.com>
References: <20261201005941.1536429-1-littlesmilingcloud@gmail.com>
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

Add ip6_gre_vlan_inherit.sh. It sends IPv4 and IPv6 packets with a
given TTL and TOS through ip6gretap, with and without a key, and
through ip6erspan v1 and v2, directly and through a VLAN device on top
of the tunnel, and checks on the receiving side that

 - the outer hop limit and traffic class are those of the inner
   packet, with a VLAN tag in front of it or without;
 - on ip6erspan, the COS field of the ERSPAN header is the one that the
   inner TOS asks for, for IPv4 and for IPv6.

The outer header is matched with tc flower and the COS field with tc
u32, and the packets are counted.

Without the previous patches of this series 10 of the 24 checks fail:
the hop limit behind a tag on ip6gretap with a key, the hop limit and
traffic class behind a tag on ip6erspan, and the COS of IPv4 packets on
ip6erspan.

Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/ip6_gre_vlan_inherit.sh     | 172 ++++++++++++++++++
 2 files changed, 173 insertions(+)
 create mode 100755 tools/testing/selftests/net/ip6_gre_vlan_inherit.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index fb0a64662053..0d8a5ff31b17 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -53,6 +53,7 @@ TEST_PROGS := \
 	io_uring_zerocopy_tx.sh \
 	ioam6.sh \
 	ip6_gre_headroom.sh \
+	ip6_gre_vlan_inherit.sh \
 	ip6_tunnel.sh \
 	ip_defrag.sh \
 	ip_local_port_range.sh \
diff --git a/tools/testing/selftests/net/ip6_gre_vlan_inherit.sh b/tools/testing/selftests/net/ip6_gre_vlan_inherit.sh
new file mode 100755
index 000000000000..94aed82e9441
--- /dev/null
+++ b/tools/testing/selftests/net/ip6_gre_vlan_inherit.sh
@@ -0,0 +1,172 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# ip6gretap and ip6erspan can take the outer hop limit and traffic class from
+# the packet they carry. Check that they do so for a packet behind a VLAN tag
+# as they do for one without a tag, and that ip6erspan derives the COS field
+# of the ERSPAN header from the carried packet, whether it is IPv4 or IPv6.
+#
+# +-------------------------------+          +---------------------------+
+# | ns1                           |          | ns2                       |
+# |                               |          |                           |
+# |  tun.10 (VLAN 10)             |          |                           |
+# |     |                         |          |                           |
+# |    tun (ip6gretap/ip6erspan)  |          |                           |
+# |     :                         |          |                           |
+# |   veth1 ------------------------------------ veth2                   |
+# |   2001:db8:1::1/64            |          |   2001:db8:1::2/64        |
+# |                               |          |   ingress: tc counters    |
+# +-------------------------------+          +---------------------------+
+#
+# The packets are sent to neighbours that only exist as static neighbour
+# entries, and are counted in ns2 as they arrive, by their outer header.
+
+# shellcheck disable=SC2154 # ns1 and ns2 are set by setup_ns
+source lib.sh
+
+readonly TTL=33
+readonly TOS=0xb8		# DSCP EF, which makes COS 5
+readonly COS_MATCH="0xa0 0xe0"	# COS 5 in the top bits of its byte
+readonly COUNT=5
+readonly LLADDR=00:00:5e:00:53:01
+
+# Offset of the COS byte from the outer IPv6 header: IPv6 (40), GRE with a
+# sequence number (8), then the third byte of the ERSPAN header. The tunnels
+# are created with "encaplimit none", so that no extension header moves it.
+readonly COS_OFF=50
+
+setup()
+{
+	setup_ns ns1 ns2 || exit "$ksft_skip"
+
+	ip -n "$ns1" link add veth1 type veth peer name veth2 netns "$ns2"
+	ip -n "$ns1" address add 2001:db8:1::1/64 dev veth1 nodad
+	ip -n "$ns2" address add 2001:db8:1::2/64 dev veth2 nodad
+	ip -n "$ns1" link set dev veth1 up
+	ip -n "$ns2" link set dev veth2 up
+
+	tc -n "$ns2" qdisc add dev veth2 clsact
+	# Encapsulated packets with the inherited hop limit and traffic class.
+	# flower reads a numeric ip_proto as hexadecimal: 0x2f is GRE.
+	tc -n "$ns2" filter add dev veth2 ingress pref 1 handle 101 \
+		protocol ipv6 flower ip_proto 0x2f \
+		ip_ttl "$TTL" ip_tos "$TOS" \
+		action continue
+	# ERSPAN packets with the expected COS.
+	# shellcheck disable=SC2086 # COS_MATCH is a value and a mask
+	tc -n "$ns2" filter add dev veth2 ingress pref 2 \
+		protocol ipv6 u32 \
+		match u8 47 0xff at 6 \
+		match u8 $COS_MATCH at "$COS_OFF" \
+		action pass
+}
+
+tunnel_create()
+{
+	local kind=$1; shift
+	local -a args
+
+	case "$kind" in
+	ip6gretap)
+		args=(type ip6gretap);;
+	ip6gretap_key)
+		args=(type ip6gretap key 1);;
+	ip6erspan_v1)
+		args=(type ip6erspan seq key 1 erspan_ver 1 erspan 1);;
+	ip6erspan_v2)
+		args=(type ip6erspan seq key 1 erspan_ver 2
+		      erspan_dir ingress erspan_hwid 1);;
+	esac
+
+	ip -n "$ns1" link add tun "${args[@]}" \
+		local 2001:db8:1::1 remote 2001:db8:1::2 \
+		tclass inherit hoplimit inherit encaplimit none
+	ip -n "$ns1" link add link tun name tun.10 type vlan id 10
+	ip -n "$ns1" link set dev tun up
+	ip -n "$ns1" link set dev tun.10 up
+
+	ip -n "$ns1" address add 192.0.2.1/28 dev tun
+	ip -n "$ns1" address add 2001:db8:2::1/64 dev tun nodad
+	ip -n "$ns1" address add 192.0.2.17/28 dev tun.10
+	ip -n "$ns1" address add 2001:db8:3::1/64 dev tun.10 nodad
+
+	ip -n "$ns1" neigh add 192.0.2.2 lladdr "$LLADDR" dev tun
+	ip -n "$ns1" neigh add 2001:db8:2::2 lladdr "$LLADDR" dev tun
+	ip -n "$ns1" neigh add 192.0.2.18 lladdr "$LLADDR" dev tun.10
+	ip -n "$ns1" neigh add 2001:db8:3::2 lladdr "$LLADDR" dev tun.10
+}
+
+tunnel_destroy()
+{
+	ip -n "$ns1" link del dev tun
+}
+
+inherit_count()
+{
+	tc_rule_handle_stats_get "dev veth2 ingress" 101 ".packets" "-n $ns2"
+}
+
+cos_count()
+{
+	tc -n "$ns2" -j -s filter show dev veth2 ingress pref 2 |
+		jq '[.[] | select(.options.actions) |
+		     .options.actions[0].stats.packets] | add'
+}
+
+# Send COUNT packets and check that as many arrive with the outer header
+# fields that the inner header asks for.
+send_and_check()
+{
+	local kind=$1; shift
+	local what=$1; shift
+	local dst=$1; shift
+	local inherit cos
+
+	inherit=$(inherit_count)
+	cos=$(cos_count)
+
+	# Nobody answers: ping sends COUNT packets and gives up.
+	ip netns exec "$ns1" ping -q -c "$COUNT" -i 0.01 -W 1 \
+		-t "$TTL" -Q "$TOS" "$dst" &> /dev/null
+
+	RET=0
+	busywait "$BUSYWAIT_TIMEOUT" until_counter_is \
+		">= $((inherit + COUNT))" inherit_count > /dev/null
+	check_err $? "outer hop limit and traffic class not inherited"
+	log_test "$kind: $what, hop limit and traffic class"
+
+	[[ "$kind" == ip6erspan* ]] || return 0
+
+	RET=0
+	busywait "$BUSYWAIT_TIMEOUT" until_counter_is \
+		">= $((cos + COUNT))" cos_count > /dev/null
+	check_err $? "COS not taken from the inner header"
+	log_test "$kind: $what, ERSPAN COS"
+}
+
+test_kind()
+{
+	local kind=$1; shift
+
+	tunnel_create "$kind"
+
+	send_and_check "$kind" "IPv4" 192.0.2.2
+	send_and_check "$kind" "IPv6" 2001:db8:2::2
+	send_and_check "$kind" "IPv4 in VLAN" 192.0.2.18
+	send_and_check "$kind" "IPv6 in VLAN" 2001:db8:3::2
+
+	tunnel_destroy
+}
+
+require_command jq
+
+trap cleanup_all_ns EXIT
+
+setup
+
+test_kind ip6gretap
+test_kind ip6gretap_key
+test_kind ip6erspan_v1
+test_kind ip6erspan_v2
+
+exit "$EXIT_STATUS"
-- 
2.47.3

