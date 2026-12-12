Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093003;
	b=JtyjAXgg9gkPXmQK9zWualojYrPm4aZAp9wYIM4vBLoawc0tk9ZAs9L8q77Aj32skwTO
	 LjAUUtL5CE52hbSH3IhIqpxOKak/tadYthqF/zNVFloQ+qS7F8+K/FMlbjGlTAjTEpaFC
	 pDq0XtNv/BhlLuJbnG+I5FTKw23m2tqhPErZq0dG+JvNF0BKGruBqJDXvOISWrNl8jAf5
	 8SoOneCjIorGqi8WmpjLmCS6zt0lz3aKu9CrCkV6pKHIPEN/Z1GfydO+f31nA2zyzyMRT
	 GoRlbN69p6OzmbxPC10xbp/9Jugb+VvQIiJvG3K0zXaqwEXShxxJdf8cXsBJlfP3R4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
	b=KkqBObvbXpOq5RmSFdp3M24EGw9DpLrFDrm3Vl/ilShuScg3vj3PTTd0xP05Rvkt4Xrq
	 hdSI1L/Wu4giOlVMrqg5Du+8AEjz+XuNLPzLbXTaxstKmmU/AQwGDOPw20qNfBUBgGIdN
	 lcdebOnyVzTMSgN7Iq2VsRvcn4uEpeO5CEAetMYy/c6Hwc/BE67vsvlNBIwOmw2Uu+VPg
	 5baoOBQt2++nRyCa54g26D0lXz7IzVSzEQC+PExUllxQdqOlrSfWPavUPDd0EEln0FWMb
	 ATu360rHJUsLvMqMmm9XzyToFCQpr3fV1lqTSlDlDmzS+hS5uDjktfNgLfZqXHhTwxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iSXd8sxP;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C248606A331
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C248606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iSXd8sxP
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c553eed3da8so264805666b.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093002; x=1797697802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
        b=iSXd8sxPSDvVPpiSijhPy4qOcTmk87+LvGKNBc6S/agiFx4dvNz/JnrRdlnQmQJumr
         v0UqINKgrOeY1CghXSo9XF4vdhDTxmgMW0So2zw7qr1/Iabo+jQ3ZWEY8GTSvrm9cHSY
         o+UftdIhu21il+ncH3EDLL6/Zrg6QhTALJBdADir1WyuKzYHeBjxoRynAH9xpKhuYrsX
         Vl93cLppICT31uzkChVkyZzBBi1t2g90kjl/Ut5eTyW3TYkIARKm4M2b4lqslDov9xxj
         H8YRQN6JONH7P89o7tGcnAzvyCP3kGhdUz78Vg0E/wpCkUCkedRMJv1wjjUSpYLxxXNe
         2I7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093002; x=1797697802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
        b=jIsWlbtvv5MWLsgKPzSEtArPWrgYVf7H6hBoNb0+STcNwE72qb6Pv/Py32aLS3qunP
         ePB0N8IydT1bAXZrk2kVN3xjSV5VO9p4icJ4ENiqwdo1lJWOSdAmZrHPupMN4MJ1SxES
         HcLuHBo0azbdiWDJnkeBb9vjWRnCOAFVBqS9Ch0q73bTy7ta636rKt2zaMemWGH9uVO6
         6TAeWpQKoTHtujEQm11Zflr0zuX1W37Zm9mu2ltIcX4dowsfViHPmERHZ3CV+QW2MQny
         ZAKH/9y3bwS92TK/QZPGxgV0NLGwngj1J3qTxBfeYK4bVogJNWLR20OOpO/0tp6wcdMS
         8+9Q==
X-Forwarded-Encrypted: i=1; AL+hErHNATNWx88mZRPCPAvIiYPCMYrjPDnFrOvzOUg/dx5OG8tqrKJSTmY98kZi3HWyKFuT1S9Mq82mFxs7Xd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKdxtC9Dh2W4XNyNhPmST4v3yBbkWLv5YnnlJjZD1RcP0MAyPr
	S2ywOcLNPSSF7L1fBr91KYkD8SMUAHq6elA/TEvmIk3J19uETooAzDPUTGbqU1nPVA==
X-Gm-Gg: AZFdTZfB+1zuwxjErb2u6axvobsL/gTOFemfmx0mTw/R5o1lYX5cPUDVk+z2zmbrQjZ
	wFawAWYGQutAH4SDtJZs/3hFaqNaFTXUIvxjUyiPoO/Favf1bHwpWAGpZfScfI+ksk4R441/kj6
	fI5s0gBKKGeuWzeNN4DYOcj6BmJ/8d6RMlom9jglMvi+rQrE+UCY8Y2taJBk6INS8mDTip0K0j+
	qWOkc6EuDE2R/ArbnRirDhGeFatK+pi/rF8SEYeWevFI4fEOnKTx2Kuy45f/dDGdLVofHOrPY94
	kDH6gqh79tFFfHJCtW22UrmgukeYgZoYUge7sPgUJrpRJklbKNbjEss17JNFrSxCrctYyDcvu2y
	glg0WzRMioyCctBpFEsoewhp/nMlY8iZXz8gEuF2pzCW2S3KGd8lpe00UbN2xQBT8WVp4IcmqOr
	cGRke7pfqGxjcdnhKAQ7uzDFrMCq3DTDTl03KxyhkJh7qU38eSaCWsBUqz/tNI29OdOCn4aVqOu
	UAb5urNQsvjSRh9VBk4OP/lps9ne5tfcdrq0JcOjqdWC2CmSTsL21fUrYYuSC+bdUABdu5wQ/Md
	5H0t5G+1elTZVZdVZtXfPr0XCoSD+2dLCqMAy/uEBodyNigPYYw+XDZL2Ixx7gus+V67AwZfXzw
	fR6V1xkIGa1eOh3C2HXYH2kintrAJDEBKf/zaJoL5dyb47bXfMXoVDvlEAUIG2dLWzI9UbdJs6r
	PLht0U2fQdH16zcwDq+PqoM2hHvux44XGRSc1LJxlq54MgjAArzM1cD7qIG8oecs8TrUlHSDlAL
	3NTlIk9IeTs4X3zVbt8AkxKSn/f2x7jZalgrMZuyYwxh+S2off/qg5RJgbzPg2d3qqTJBZJu+yt
	ihltGVBhqGs=
X-Received: by 2002:a17:907:2d22:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c55f39a4107mr96309266b.22.1797093001727;
        Sat, 12 Dec 2026 08:30:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:30:01 -0800 (PST)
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
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v2 2/2] selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA
Date: Sat, 12 Dec 2026 17:29:53 +0100
Message-ID: <604817b15aa767c433938b75f058de99426bf006.1797092914.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797092914.git.julius@bairaktaris.de>
References: <cover.1797092914.git.julius@bairaktaris.de>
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

Add beet_gso_ipv4 and beet_gso_ipv6: gateway s1 forwards a TCP stream
from host a into a BEET SA with no offload device. veth passes the
sender's GSO packets on whole, so with the ESP offload type registered
they take the ESP GSO path in software. A case passes when b receives
all data, the SA on s1 carried it and s1 dropped nothing on its egress
device. Without the fix TCP still completes through retransmissions,
so the drop counter is what catches it.

BEET carries no inner addresses: the receiving gateway takes them from
the selector, so these cases use host selectors for a and b.

Add CONFIG_INET6_ESP and CONFIG_INET6_ESP_OFFLOAD to the config for
the IPv6 case.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new (Antony Antony).

 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 70 ++++++++++++++++++++++-
 2 files changed, 71 insertions(+), 1 deletion(-)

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
index f6c54a6496d71..2238221bd577f 100755
--- a/tools/testing/selftests/net/xfrm_state.sh
+++ b/tools/testing/selftests/net/xfrm_state.sh
@@ -5,6 +5,7 @@
 # Currently implemented:
 # - ICMP error source address verification (IETF RFC 4301 section 6)
 # - ICMP MTU exceeded handling over IPsec tunnels.
+# - TCP GSO packets forwarded into a BEET SA (software ESP GSO).
 #
 # Addresses and topology:
 # IPv4 prefix 10.1.c.d IPv6 prefix fc00:c::d/64 where c is the segment number
@@ -42,7 +43,9 @@ tests="
 	mtu_ipv4_r2			IPv4 MTU exceeded from ESP router r2
 	mtu_ipv6_r2			IPv6 MTU exceeded from ESP router r2
 	mtu_ipv4_r3			IPv4 MTU exceeded from router r3
-	mtu_ipv6_r3			IPv6 MTU exceeded from router r3"
+	mtu_ipv6_r3			IPv6 MTU exceeded from router r3
+	beet_gso_ipv4			IPv4 TCP GSO forwarded into a BEET SA on s1
+	beet_gso_ipv6			IPv6 TCP GSO forwarded into a BEET SA on s1"
 
 prefix4="10.1"
 prefix6="fc00"
@@ -101,6 +104,8 @@ run_test() {
 		mtu_ipv6_r2)         test_mtu_ipv6_r2 ;;
 		mtu_ipv4_r3)         test_mtu_ipv4_r3 ;;
 		mtu_ipv6_r3)         test_mtu_ipv6_r3 ;;
+		beet_gso_ipv4)       test_beet_gso_ipv4 ;;
+		beet_gso_ipv6)       test_beet_gso_ipv6 ;;
 		esac
 		ret=$?
 
@@ -394,6 +399,18 @@ setup_xfrm() {
 	setup_xfrm_mode tunnel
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
 setup() {
 	[ "$(id -u)" -ne 0 ] && echo "  need to run as root" && return "$ksft_skip"
 
@@ -406,6 +423,7 @@ setup() {
 		namespaces)    setup_namespaces ;;
 		network)       setup_network ;;
 		xfrm)          setup_xfrm ;;
+		xfrm_beet)     setup_xfrm_beet ;;
 		icmp_filter)   setup_icmp_filter ;;
 		icmpv6_filter) setup_icmpv6_filter ;;
 		*) echo "  ${arg} not supported"; return 1 ;;
@@ -548,6 +566,56 @@ test_mtu_ipv6_r3() {
 	return "${rc}"
 }
 
+# a sends TCP as GSO packets and veth passes them on whole, so s1 forwards
+# GSO packets into the BEET SA. With the ESP offload type registered, they
+# take the ESP GSO path in software, without an offload device. All data must
+# reach b through the SA, and s1 must not drop packets on its egress.
+beet_gso() {
+	local listen=$1
+	local connect=$2
+	local len=4000000
+	local dropped
+	local recv
+	local sa
+	local tmp
+	local pid
+
+	command -v socat > /dev/null || return "$ksft_skip"
+	modprobe -q esp4_offload 2> /dev/null
+	modprobe -q esp6_offload 2> /dev/null
+
+	tmp=$(mktemp)
+	ip netns exec "${NS_B}" timeout 60 socat -u "${listen}:8000,reuseaddr" \
+		"OPEN:${tmp},creat,trunc" &
+	pid=$!
+	wait_local_port_listen "${NS_B}" 8000 tcp
+
+	run_cmd_err "${ns_a[@]}" timeout 30 socat -u \
+		"OPEN:/dev/zero,readbytes=${len}" "${connect}:8000"
+	wait "${pid}"
+	recv=$(stat -c %s "${tmp}")
+	rm -f "${tmp}"
+	sa=$(ip netns exec "${NS_S1}" ip -s xfrm state list spi 1 | \
+		sed -n 's/^[[:space:]]*\([0-9]*\)(bytes).*/\1/p')
+	dropped=$(ip netns exec "${NS_S1}" \
+		cat /sys/class/net/eth0/statistics/tx_dropped)
+
+	out="${out:+${out}; }socat exit ${rc}, b got ${recv} of ${len} bytes,"
+	out="${out} SA on s1 ${sa:-0} bytes, s1 eth0 tx_dropped ${dropped}"
+	[ "${rc}" -eq 0 ] && [ "${recv}" -eq "${len}" ] && \
+		[ "${sa:-0}" -gt 0 ] && [ "${dropped}" -eq 0 ]
+}
+
+test_beet_gso_ipv4() {
+	setup ns_set_v4 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_beet_gso_ipv6() {
+	setup ns_set_v6 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
 ################################################################################
 #
 usage() {
-- 
2.53.0

