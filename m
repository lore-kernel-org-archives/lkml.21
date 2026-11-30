Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033696;
	b=ME2r5CgeX/u2fXenyUMcNuua1utPYhZpaBrQYLOheSCPjNdE/a3JSYViH01gDnz/BxXH
	 +KKTjlUEeMao0m+WIXGSkmyBlMA/opNYCrBAiqCao7bSGScwSGsoLg62RGveR4U5UJrc4
	 m77RnvDV+EKn76AFXh0jnJjAk08UBPJ81Zg1GSreEqPsdhPbf7ZhVvjehIubWcYC8fPbK
	 apgAPjyUPSbCowJsU+V0AsuZ+YJnradzY8gy4gn2UU3ISKFI3mNnnKyxgb+iLPlVku6dm
	 qD+KeneuAMRU6hrPwUvMSe0V4ijatCN2EKZZyGAatliJBXpnYxDF3E8MCtyQR7n2aeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FEBRsU+BIWM57JcxOL5e2Sg3/DekNekqfPOdp+VohD0=;
	b=e3Cx0FAgC5NQZpEswnkCZXN7Aqqdlax+WKXrFZTta1hLVH6beOcnPT81zsg2uL1r8lc7
	 AclLDs/YeCYm3+N1HVzkg3hB7Q8+4BSxCrMm1ZGN322hPJCJ0wOyZNPZWOQjamcMRJd6q
	 5AEsmHgmW0+Hwg2O9N7UTsEEC1uROfh/0+Tp5N4/QPyaK2oS1xkzz6WQn4FKWR1LBgj43
	 SIjgsqQ+DKDIL2gD/xQbpVWbm7eii+64R9A+HSNuSjMTunJj2Ia0p9NhKbiQpm7NR38hK
	 ++sMzbA79yqVnYqILF/jw5Xfilr/LUvkbzGQmmGroeTi3TI3WvglPbnlZ9HpdMfiXeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=YHZvfU6V;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADABB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADABB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=YHZvfU6V
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49355a50d11so453211f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796033694; x=1796638494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FEBRsU+BIWM57JcxOL5e2Sg3/DekNekqfPOdp+VohD0=;
        b=YHZvfU6V4+pWQycIDjISm0RTlyhszEFZkzNPNXZrmql+Yf0bxvdfkFAjGjLp4DsBFc
         8ofzCA5JSmFzSTKWohgd6ji3AOGHkdJkEy/r7IQ1OwZEuzo8s5dNWPhLCyRLOtzH/4lz
         oTWCRU2NB0QtHKqYLR2+3Xnb+jOf2gaasXqGRXLjOY63n6XXVFjcK3fL2OMOxKIicdv0
         LzmCq3m9bMlTwiFg9h1fGHWmFQe1ZbUzre+aB6NV/rZ5GTkun+ZL4gf1SHx2atOFaDyl
         aQZKumRkrNLSwIdpWxnU418rv+wShQ0W2qBMEHc0hDYa4OaNpnfCAG8HyzQl5znPeZ/o
         hfQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033694; x=1796638494;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FEBRsU+BIWM57JcxOL5e2Sg3/DekNekqfPOdp+VohD0=;
        b=GXIGPwOr1T82SGf99QAKTUbEglrYOGcPzERUx3zMF21oZuGB8JSw9KwYfWVWIiZOWk
         uau/G7uu7ZGAJRG4mvrk1BpU51LGxxckf4mnJvOOqMdUpKP04eka77xvhzfbwIFewKR6
         PX0kFjW4e4eebRlyScgXSk2zDoy5Cw7MG53KjxxXxUCNQUXECy6uwxfAZijSZRMGFabl
         WE5msCUn5WSNGZHOeegifOmrHEY7cHs3oK3/1HgYPy04+Cm5C8RI0fLAcT4h9QhaDsnL
         4fHnbPXwx0k+FvGuAwY8k/9r7COThITPtpamhI9tzi5JnKzEY4GwbK0AxqUXMIv4AEQv
         BNUA==
X-Forwarded-Encrypted: i=1; AL+hErG9zvR6jZc2H8rGEIzWko5V7IpJMkOPgf++2d2MOdTbNt56JxyYoAl2PccDbZDORBVDUPNaa/H3QKZgyYE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HBHGb/MLohxtatJ0yc2wT13AuWRG1TkPK7f1yt8/mPFUkRwj1
	rQ9i1hf18nyi/VN1g9uw72pox7Bdm0CKaRKlxKMlnHTFGHcspIHyZbmx1E6o+dSTCsQ=
X-Gm-Gg: AZFdTZcp/w3JctLSjN2COH7hCqjwk0eXFJ3YrTGmbp3149Um02DMuuCVPHAcqJ2z5Rv
	Lcu9jzVgLsKQcp6ILZ0HbvRr4oozOPHWL0qTKZuveVz6oFxXtXve3fLeau+bEaQ6ORXfWMFzoTK
	1KXa47ieu28DNgpBk/J1eMsqHmVgvWHSXywDBuMXVpX6rfaGX4RIkkAWz9Pm0OlUMjNOKWDC04t
	cdlNhChcDF+WhTja4/PI2dzP2PLB9NlDBFyfpxguFb1GTlxy3Ar6RDaRXlYnLPCtjlS8Itu9IeE
	QlqRMjSHwLIoO8dY/oibxw+JnYN2u534ZdAfLC7VFDAB2kQetiPpm92tBOfP4+1Y1DE7znWmW6Q
	ZbxRLcLR9r1bOqC8JapEcWbcFqTWK/H3UQ75mJVp8C/8ivWXiwswWslt9w7vMS3iv8cKqxA5ea3
	pq1CLyGNlxIKMLGR4bt/1eTgKy7p+15x7kbiZtY9n7/rAmLlKxvsgHKTxbysUW8uyx0qerXwiae
	F0llckTaziwDFhIiDSa22KLrYMKnm2bxJsHeG0+AjPY4iI8Jdl1XrQN3YXa7/u73ONxgMrZs0+B
	n5zxgPZeDcWeirQrIMBYmxmV6gf7TUpjpnZW0Jfg/QaNo3MHw7mgcTYBVUM1lX6N+e3h7JhsjXS
	l5BCkHQ==
X-Received: by 2002:a05:6000:400d:b0:4ab:3a26:31b7 with SMTP id ffacd0b85a97d-4b826d20b62mr39839152f8f.6.1796033693921;
        Mon, 30 Nov 2026 02:14:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm63326102f8f.1.2026.11.30.02.14.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:14:53 -0800 (PST)
Message-ID: <cf320eca-ea8c-4672-9b45-d812fcaf242f@6wind.com>
Date: Mon, 30 Nov 2026 11:14:53 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v2 2/2] selftests: net: add a test for xfrm policy
 removal
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1795797791.git.ralf@mandelbit.com>
 <467acfb25f93252b01f9f096037ae248b8826a56.1795797791.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <467acfb25f93252b01f9f096037ae248b8826a56.1795797791.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 27/11/2026 à 17:48, Ralf Lici a écrit :> Check that a connected UDP socket
that cached its route through an allow
> policy stops sending in plaintext once that policy is deleted, deleted
> by index, expires or is flushed.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>
> ---
>  tools/testing/selftests/net/Makefile          |   1 +
>  tools/testing/selftests/net/config            |   1 +
>  .../selftests/net/xfrm_policy_removal.sh      | 212 ++++++++++++++++++
>  3 files changed, 214 insertions(+)
>  create mode 100755 tools/testing/selftests/net/xfrm_policy_removal.sh
> 
> diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
> index 9180b9bec515..bdc31252a6fc 100644
> --- a/tools/testing/selftests/net/Makefile
> +++ b/tools/testing/selftests/net/Makefile
> @@ -136,6 +136,7 @@ TEST_PROGS := \
>  	vrf_route_leaking.sh \
>  	vrf_strict_mode_test.sh \
>  	xfrm_policy.sh \
> +	xfrm_policy_removal.sh \
>  	xfrm_state.sh \
>  # end of TEST_PROGS
>  
> diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
> index d4416f8bdcfd..d5d289089059 100644
> --- a/tools/testing/selftests/net/config
> +++ b/tools/testing/selftests/net/config
> @@ -18,6 +18,7 @@ CONFIG_DUMMY=y
>  CONFIG_GENEVE=m
>  CONFIG_GTP=m
>  CONFIG_IFB=y
> +CONFIG_INET6_ESP=y
>  CONFIG_INET_DIAG=y
>  CONFIG_INET_ESP=y
>  CONFIG_INET_ESP_OFFLOAD=y
> diff --git a/tools/testing/selftests/net/xfrm_policy_removal.sh b/tools/testing/selftests/net/xfrm_policy_removal.sh
> new file mode 100755
> index 000000000000..a5cd38091483
> --- /dev/null
> +++ b/tools/testing/selftests/net/xfrm_policy_removal.sh
> @@ -0,0 +1,212 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# Test that removing an xfrm policy invalidates the routes that sockets
> +# cached while it was in place.
> +#
> +# An allow policy without templates exempts UDP to one port from an ESP
> +# policy with a lower priority. A connected UDP socket sends a datagram
> +# through the allow policy, caching a plain route, then the allow policy is
> +# deleted, deleted by index, expires or is flushed, and the socket sends
> +# again. The datagrams sent after the removal must be encrypted, as counted
> +# by the SA. For the flush, the output default is block instead of the ESP
> +# policy, so these sends must fail.
> +
> +source lib.sh
> +
> +NS=""
> +SRC=""
> +DST=""
> +PORT=5002
> +COUNT=10
> +KEY=0x0102030405060708090a0b0c0d0e0f1011121314
> +
> +cleanup() {
> +	stop_sender
> +	cleanup_all_ns
> +}
> +
> +trap cleanup EXIT
> +
> +# setup creates the namespace, a dummy device with the IPv$1 sender
> +# address and the state and policies for removal $2.
> +setup() {
> +	local family=$1
> +	local mode=$2
> +	local plen=24
> +	local limit=()
> +
> +	SRC=10.0.0.1
> +	DST=10.0.0.2
> +	if [ "$family" = 6 ]; then
> +		SRC=2001:db8::1
> +		DST=2001:db8::2
> +		plen=64
> +	fi
> +
> +	setup_ns NS || return "$ksft_skip"
> +	# The datagrams only need to leave the sender: a dummy device drops
> +	# them and needs no neighbour resolution for the peer.
> +	ip -n "$NS" link add dummy0 type dummy || return "$ksft_skip"
> +	# No link-local address: adding its routes would advance the route
> +	# generation and hide a missing invalidation.
> +	ip -n "$NS" link set dummy0 addrgenmode none
> +	ip -n "$NS" link set dummy0 up
> +	ip -n "$NS" addr add "$SRC/$plen" dev dummy0 nodad
Putting nodad for IPv6 only would avoid a warning on IPv4.

> +
> +	# The SA that the ESP policy requires. Its packet counter tells
> +	# which datagrams were encrypted.
> +	ip -n "$NS" xfrm state add src "$SRC" dst "$DST" proto esp spi 0x1000 \
> +		reqid 1 mode transport aead 'rfc4106(gcm(aes))' "$KEY" 128 ||
> +		return "$ksft_skip"
> +	if [ "$mode" = flush ]; then
> +		# A flush also removes the ESP policy, so rely on the output
> +		# default instead.
> +		ip -n "$NS" xfrm policy setdefault in accept fwd accept \
> +			out block || return "$ksft_skip"
> +	else
> +		ip -n "$NS" xfrm policy add src "$SRC" dst "$DST" dir out \
> +			priority 100 tmpl src "$SRC" dst "$DST" proto esp \
> +			reqid 1 mode transport
> +	fi
> +	# The allow policy, which takes precedence for the test port.
> +	if [ "$mode" = expire ]; then
> +		limit=(limit time-hard 1)
I wonder whether a 1-second delay could make the test flappy on a slow system.
Maybe time-hard 3 with slowwait 10 would be more robust.

Regards,
Nicolas

> +	fi
> +	ip -n "$NS" xfrm policy add src "$SRC" dst "$DST" proto udp \
> +		dport "$PORT" dir out priority 10 action allow "${limit[@]}"
> +}
> +
> +# sender runs in the namespace and keeps one UDP socket connected to
> +# $1 port $2, so that the route it caches survives across the removal.
> +# For each count it reads, it sends that many datagrams and prints how
> +# many sends failed.
> +# shellcheck disable=SC2329 # run in the namespace through declare -f
> +sender() {
> +	local fails
> +	local n
> +	local i
> +
> +	exec 3>"/dev/udp/$1/$2" || exit 1
> +	while read -r n; do
> +		fails=0
> +		for ((i = 0; i < n; i++)); do
> +			echo >&3 2>/dev/null || fails=$((fails + 1))
> +		done
> +		echo "$fails"
> +	done
> +}
> +
> +start_sender() {
> +	coproc SENDER {
> +		ip netns exec "$NS" bash -c \
> +			"$(declare -f sender); sender $DST $PORT"
> +	}
> +}
> +
> +stop_sender() {
> +	if [ -n "$SENDER_PID" ]; then
> +		kill "$SENDER_PID" 2>/dev/null
> +		wait "$SENDER_PID" 2>/dev/null
> +	fi
> +}
> +
> +send_datagrams() {
> +	local fails
> +
> +	# Ask the sender for $1 datagrams
> +	echo "$1" >&"${SENDER[1]}" || return 1
> +	# and print how many of its sends failed.
> +	read -r -t 5 fails <&"${SENDER[0]}" || return 1
> +	echo "$fails"
> +}
> +
> +# sa_packets prints the number of packets that the SA has encrypted.
> +sa_packets() {
> +	ip -n "$NS" -s xfrm state |
> +		sed -nE 's/^\s*[0-9]+\(bytes\), ([0-9]+)\(packets\)$/\1/p'
> +}
> +
> +# allow_policy_gone succeeds once the allow policy is no longer installed.
> +allow_policy_gone() {
> +	! ip -n "$NS" xfrm policy list dir out | grep -q "dport $PORT"
> +}
> +
> +remove_allow_policy() {
> +	local mode=$1
> +	local index
> +
> +	case $mode in
> +	delete)
> +		ip -n "$NS" xfrm policy delete src "$SRC" dst "$DST" \
> +			proto udp dport "$PORT" dir out
> +		;;
> +	index)
> +		index=$(ip -n "$NS" -s xfrm policy list dir out |
> +			grep -A1 "dport $PORT" |
> +			sed -nE 's/.* index ([0-9]+) .*/\1/p')
> +		ip -n "$NS" xfrm policy delete dir out index "$index"
> +		;;
> +	expire)
> +		slowwait 5 allow_policy_gone
> +		;;
> +	flush)
> +		ip -n "$NS" xfrm policy flush
> +		;;
> +	esac
> +	allow_policy_gone
> +}
> +
> +run_test() {
> +	local family=$1
> +	local mode=$2
> +	local name="IPv$family: send after $3"
> +	local plain
> +	local fails
> +	local sent
> +	local esp
> +
> +	RET=0
> +
> +	if ! setup "$family" "$mode"; then
> +		log_test_skip "$name"
> +		cleanup_all_ns
> +		return
> +	fi
> +
> +	start_sender
> +	if ! fails=$(send_datagrams 1) || [ "$fails" != 0 ]; then
> +		log_test_skip "$name" "connected UDP socket not usable"
> +		cleanup
> +		return
> +	fi
> +	esp=$(sa_packets)
> +	check_err "$esp" "the allow policy did not apply"
> +
> +	remove_allow_policy "$mode"
> +	check_err $? "the allow policy was not removed"
> +
> +	fails=$(send_datagrams "$COUNT")
> +	check_err $? "the sender did not answer"
> +	if [ "$mode" = flush ]; then
> +		sent=$((COUNT - fails))
> +		check_err "$sent" "$sent of $COUNT datagrams not blocked"
> +	else
> +		plain=$((COUNT - fails - $(sa_packets) + esp))
> +		check_err "$fails" "$fails of $COUNT sends failed"
> +		check_err "$plain" \
> +			"$plain of $COUNT datagrams sent in plaintext"
> +	fi
> +
> +	log_test "$name"
> +	cleanup
> +}
> +
> +for family in 4 6; do
> +	run_test "$family" delete "policy deletion"
> +	run_test "$family" index "policy deletion by index"
> +	run_test "$family" expire "policy expiry"
> +	run_test "$family" flush "policy flush"
> +done
> +
> +exit "$EXIT_STATUS"

