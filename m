Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342190;
	b=PGXBuRM5yR7zr+sClmCtp5WpbUmPASCgC001WrZB0BttAkHDlnrW/3LggXdEo41TW32X
	 44P9NqVDawOVf1w7w76mgM9oB2A0p0GHIriE40fONmx41Q306P8W8K/W0CZ9N5AVZNW+b
	 QldGDHVRI7slVqkqX7INmhpAWMhgFxDVUWOEeV7q1opmWrtjucdnpIsUeqCkl5MCit1eK
	 lVkTd3aCuNAA+r61GPPDFIXash/HY+Xv+p0NMpvClEfMRlFxQsXnVX7M0z2J9N9o1qXuZ
	 SXJclkzk3NkD5XKUcJ2ROovhBSFJzm3a8/0xGbLn3UyHSESUX4cxkk3H/tt/a5P9Krg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ntPbOVgWidriqcYDEC7CFzSDPvypMRdy+/Gb76e7afY=;
	b=UwVVFExUGhAyC3q3DCSpDIc+Tb6YhQ0hJWW08dWFENMIvzlF4JsxjECKPv6inrJzzDw8
	 acQ7JQn5zZISS+Up9CJKcflgUc91xw1KgGqsMWIR7ChLrM0tMuPe4zH+kK12OXI2yBZE8
	 sMs9j+7c15l+JegmGdq7q3m1wjoXlw67pDKpOm5VBBa+chI99PSXq55RsGmUZmIk4Xmly
	 mfqh44NpsSiNNfRUT7O/cNtkvxNXCDoSuUOGTtzD0JqPwh6ZGMQzURtN+/QjcHzS34/i9
	 kBpjOeFAcnB/AFOQDgY2d+VU2oE/mpxb6G5J7dZG4Ap/tQQXIpFn7J6jvaK8Mj8/PAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=cLHY4Fh4;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641D8606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641D8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=cLHY4Fh4
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ccca948203aso369321a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797342190; x=1797946990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntPbOVgWidriqcYDEC7CFzSDPvypMRdy+/Gb76e7afY=;
        b=cLHY4Fh4lffP8d78tW+kVxtd5yDZbFdvhf2GdVtrieACM+pB8XAe05O+/+rG2FwX2R
         NG8PL9RbtA6iVgUP8gr+Nr/VD+gYq+qf0e9ZkZW2nPjHZqFK+V1mV5cOvZTCLG06Yvh7
         8qTYw+gQ+fRWKJ0doLkNoH1uFiE79NRkUTkXcFGNuMg3aDHLthXBgur622p9twx2jvFG
         Xoy5UOlc2Aj0bmWUOYaahsWrIcRme7+CLDHh2pAz33QoZZgI4GD+iZRzIX/FH3Q+ZJxN
         oWqo5mEuTl6KDEKka7gJjbOs93Au3j0v2ygjgPA999PdykpcHlt0waxQgz35iLBbwmNb
         llUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342190; x=1797946990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ntPbOVgWidriqcYDEC7CFzSDPvypMRdy+/Gb76e7afY=;
        b=HeinCgzhklrhvvdb+HzITT+q6U9i06ZnTfyhl4Nrruh3/4quUIDJsS5m7IZUJ4HP8O
         sYRR6UH7+2cMDvEm3b/qqKz4BLUks2wMisCBVdM224blThoATFIqU3YEHnMaCs2/itzz
         bgDE20DPfGT5u/zypB7u94O4/bQj/59Ns+1t6s/6UoQW3Z6CIf8itYZml8790RanlxYR
         M4uztz1FqWAPtF//20ts4WGl4pfxGzD0nuFfHbgI6K/ysiwkvnBcGrjny4iezWTTdGuZ
         tbJdOPuT2LVYSUKXl78Z+Yj5CAZ3JQpuVlw/0koK9exy6VigEp+o7HDFsPbSpj2fRT1o
         Myew==
X-Forwarded-Encrypted: i=1; AL+hErGE5Jsnqd1t/22ai/yg7lwF2PIfN6IkLur77cjXwpVbi7Vk9dynDerqu4pHHKknXY8vK9I7n0yYN2IE6ts=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzwZDVra9QfpxKZBY3vILW/aXrWpO0JcSiMfoLIsdGCP6h25rb
	6WLjKon2Sz6/44N27WusxAEEFIpWVjz0m2mfrmfZ3JOCi/562Pyq/ZASpfSNRu90CwU=
X-Gm-Gg: AZFdTZdYSo8uuH4VCPcgwHwu2mhEIzrmmcKWhLDRNnp3cKIshhEkt4yQw3aLP8lBWDh
	RtBIX48WKUM4o/nA0Agmi8BiInH+ll99Nv/MBw03vEmoGPmK9ISEqNJp7m6nH2T+1l6+789IW26
	eyw7KKhYgBktO9xJVoeiL+aultXHPvUEhtS4YZ1YZaGqa5pqLOYOXXxtU7Jiol1hmpF5KyGFCkc
	mYDXqH6HMChHt49cIIj7xGsxsAfjotZhnaELncSAHNAwfco4ocK9zUrEPsTbx0wqmNpidlgMa5W
	yVwhREkNNzCGqWcGpIQQIHvHiTKmA0b5ZiABDI67GNCrcxZqSYHKsdEDxe9cPeJwVtfWRM1OkLc
	J9oaCMtWHkb82AOfnRqK+aEf7itxGJj64zRc6n42lhe613S2+d9S34J+gc2H6Z9ZU8484la7tUj
	i6VV1O1eV7uHv70n/gO/ZlH3VeTIAmaqXDKybajBr7mMkf7gGvTtRqhGsPyI3oCeNt3WDsqBU/R
	NjgUzT9LfdsW7u6RbFOmNZtH18SekbFrPEVbCi0aogo+2F9va2ee8u2EpuHsoXs2937fP7HNp9A
	yGXBlVl3aLl8NF3CLeGXt8593Z5ZacMAodMkHMcBzNbr
X-Received: by 2002:a05:6300:586:20b0:3f9:9114:8029 with SMTP id adf61e73a8af0-42708b24528mr1321527637.90.1797342189773;
        Tue, 15 Dec 2026 05:43:09 -0800 (PST)
Received: from rmustafin-laptop ([2001:fd8:c304:de00:4b07:c31d:c6c8:dac4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462575sm1716639a12.23.2026.12.15.05.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:43:09 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>
Subject: [PATCH ipsec v4 2/2] selftests: net: add vxlan over xfrm tunnel MTU exceeded test
Date: Tue, 15 Dec 2026 20:42:56 +0700
Message-ID: <20261215134256.1953484-2-rmustafin@cloudlinux.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
References: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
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

Forward an oversized IPv6 packet into a vxlan device whose UDP traffic
goes through an ESP tunnel, and check that the gateway sends a Packet
Too Big.

Without "xfrm: use the frame's own socket in the too big checks" the
kernel oopses in xfrm_local_error().

Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v4: new, the reproducer of 1/2 as a selftest.

 tools/testing/selftests/net/xfrm_state.sh | 63 ++++++++++++++++++++++-
 1 file changed, 61 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/xfrm_state.sh b/tools/testing/selftests/net/xfrm_state.sh
index f6c54a6496d7..f6dda22f020a 100755
--- a/tools/testing/selftests/net/xfrm_state.sh
+++ b/tools/testing/selftests/net/xfrm_state.sh
@@ -24,6 +24,9 @@
 #  eth0  eth1  eth0  eth1  eth0  eth1  eth0  eth1  eth0  eth1
 # a -------- r1 -------- s1 -------- r2 -------- s2 -------- b
 
+# Network topology x with vxlan over IPsec: ns_set_v6x and vxlan_xfrm
+# vx0 is 7.1 on s1 and 7.2 on s2; its outer addresses are 3.1 and 4.2.
+
 . lib.sh
 
 EXIT_ON_TEST_FAIL=no
@@ -42,7 +45,8 @@ tests="
 	mtu_ipv4_r2			IPv4 MTU exceeded from ESP router r2
 	mtu_ipv6_r2			IPv6 MTU exceeded from ESP router r2
 	mtu_ipv4_r3			IPv4 MTU exceeded from router r3
-	mtu_ipv6_r3			IPv6 MTU exceeded from router r3"
+	mtu_ipv6_r3			IPv6 MTU exceeded from router r3
+	mtu_ipv6_vxlan_s1		IPv6 MTU exceeded by vxlan over IPsec on gateway s1"
 
 prefix4="10.1"
 prefix6="fc00"
@@ -101,6 +105,7 @@ run_test() {
 		mtu_ipv6_r2)         test_mtu_ipv6_r2 ;;
 		mtu_ipv4_r3)         test_mtu_ipv4_r3 ;;
 		mtu_ipv6_r3)         test_mtu_ipv6_r3 ;;
+		mtu_ipv6_vxlan_s1)   test_mtu_ipv6_vxlan_s1 ;;
 		esac
 		ret=$?
 
@@ -161,7 +166,7 @@ setup_namespaces() {
 	ns_active= #ordered list of namespaces for this test.
 
 	[ -n "${NS_A}" ] && ns_a=(ip netns exec "${NS_A}") && ns_active="${ns_active} $NS_A"
-	[ -n "${NS_R1}" ] && ns_active="${ns_active} $NS_R1"
+	[ -n "${NS_R1}" ] && ns_r1=(ip netns exec "${NS_R1}") && ns_active="${ns_active} $NS_R1"
 	[ -n "${NS_S1}" ] && ns_s1=(ip netns exec "${NS_S1}") && ns_active="${ns_active} $NS_S1"
 	[ -n "${NS_R2}" ] && ns_r2=(ip netns exec "${NS_R2}") && ns_active="${ns_active} $NS_R2"
 	[ -n "${NS_S2}" ] && ns_s2=(ip netns exec "${NS_S2}") && ns_active="${ns_active} $NS_S2"
@@ -394,6 +399,49 @@ setup_xfrm() {
 	setup_xfrm_mode tunnel
 }
 
+setup_vxlan_xfrm() {
+	run_cmd "${ns_s1[@]}" ip link add vx0 type vxlan id 1 \
+		local "${s1_src}" remote "${s1_dst}" dstport 4789
+	[ "$rc" -ne 0 ] && echo "  vxlan not supported" && return 1
+
+	addr_add "${NS_S1}" fc00:7::1/64 vx0
+	run_cmd "${ns_s2[@]}" ip link add vx0 type vxlan id 1 \
+		local "${s1_dst}" remote "${s1_src}" dstport 4789
+	addr_add "${NS_S2}" fc00:7::2/64 vx0
+
+	run_cmd "${ns_a[@]}" ip -6 route replace fc00:7::/64 via fc00:1::2
+	run_cmd "${ns_r1[@]}" ip -6 route replace fc00:7::/64 via fc00:2::2
+	run_cmd "${ns_s2[@]}" ip -6 route replace fc00:1::/64 via fc00:7::1
+
+	run_cmd "${ns_s1[@]}" ip xfrm state add src "${s1_src}" dst "${s1_dst}" proto esp spi 3 \
+		reqid 3 mode tunnel aead 'rfc4106(gcm(aes))' \
+		0x3333333333333333333333333333333333333333 96
+
+	run_cmd "${ns_s1[@]}" ip xfrm state add src "${s1_dst}" dst "${s1_src}" proto esp spi 4 \
+		reqid 4 mode tunnel aead 'rfc4106(gcm(aes))' \
+		0x4444444444444444444444444444444444444444 96
+
+	run_cmd "${ns_s1[@]}" ip xfrm policy add src "${s1_src}" dst "${s1_dst}" dir out \
+		tmpl src "${s1_src}" dst "${s1_dst}" proto esp reqid 3 mode tunnel
+
+	run_cmd "${ns_s1[@]}" ip xfrm policy add src "${s1_dst}" dst "${s1_src}" dir in \
+		tmpl src "${s1_dst}" dst "${s1_src}" proto esp reqid 4 mode tunnel
+
+	run_cmd "${ns_s2[@]}" ip xfrm state add src "${s1_dst}" dst "${s1_src}" proto esp spi 4 \
+		reqid 4 mode tunnel aead 'rfc4106(gcm(aes))' \
+		0x4444444444444444444444444444444444444444 96
+
+	run_cmd "${ns_s2[@]}" ip xfrm state add src "${s1_src}" dst "${s1_dst}" proto esp spi 3 \
+		reqid 3 mode tunnel aead 'rfc4106(gcm(aes))' \
+		0x3333333333333333333333333333333333333333 96
+
+	run_cmd "${ns_s2[@]}" ip xfrm policy add src "${s1_dst}" dst "${s1_src}" dir out \
+		tmpl src "${s1_dst}" dst "${s1_src}" proto esp reqid 4 mode tunnel
+
+	run_cmd "${ns_s2[@]}" ip xfrm policy add src "${s1_src}" dst "${s1_dst}" dir in \
+		tmpl src "${s1_src}" dst "${s1_dst}" proto esp reqid 3 mode tunnel
+}
+
 setup() {
 	[ "$(id -u)" -ne 0 ] && echo "  need to run as root" && return "$ksft_skip"
 
@@ -408,6 +456,7 @@ setup() {
 		xfrm)          setup_xfrm ;;
 		icmp_filter)   setup_icmp_filter ;;
 		icmpv6_filter) setup_icmpv6_filter ;;
+		vxlan_xfrm)    setup_vxlan_xfrm ;;
 		*) echo "  ${arg} not supported"; return 1 ;;
 		esac || return 1
 	done
@@ -548,6 +597,16 @@ test_mtu_ipv6_r3() {
 	return "${rc}"
 }
 
+test_mtu_ipv6_vxlan_s1() {
+	setup ns_set_v6x namespaces network icmpv6_filter vxlan_xfrm || return "$ksft_skip"
+	run_cmd "${ns_a[@]}" ping -W 5 -w 4 -c 1 fc00:7::2
+	# shellcheck disable=SC1010 # -M do: do = dont-fragment, not shell keyword
+	run_cmd "${ns_a[@]}" ping -M do -s 1400 -W 5 -w 4 -c 3 fc00:7::2 || true
+	rc=0
+	echo -e "$out" | grep -q -E "From fc00:2::2 icmp_seq=.* Packet too big: mtu=1360" || rc=1
+	return "${rc}"
+}
+
 ################################################################################
 #
 usage() {
-- 
2.52.0

