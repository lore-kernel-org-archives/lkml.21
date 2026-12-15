Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346991;
	b=ux22g6vBTHIF44+LsjgBbApgij8sErPwVj67Ty5qYyYRJ92lw05X3iazPLZ0PKD0DE5d
	 SdC7afke3uYqMk8xO79MEDgSr2kKPO02rTRft16BhiYy8w9ZcY429eef9hcOGrkLluAwt
	 d4FGLqfJnCQQ6wBfKM8c98OjX5wF2GuY/0Kag0j4HddmBR4EFjpRWb52Ov7T9osIPugH8
	 ay34Y3nU7VUOQF5+X3eLuCYOn345xwbTSGi5LtETcrKexaepU5pXQ9dnax0YuUxjODSum
	 6GaX0YROy9O6Jlbpoe3nD420r4NwjY4MrLhpq/mwH9oavHnPZHSB8XsBNJJW+RpceIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=FGhxLcaC7D33ro3QPpRvSmCaSSLt1OWgRqVqJYxjDvA=;
	b=x725auLKNmK+smuhRWRF++0DQg37+OLqhEcpliuVpv/uUJA9zca50OVodCcNwHVbjLfQ
	 MZ8xm9abydaju5audiyRp62Lwu9/Zjf6RxoDoftNyPXZX8iIPHK7sBNYGAjh9rGEFATcI
	 7oO1JomcOD4TBdNRj8vewgpeBOHTR6Khgk+ZkjY6MBr9mj4PzMaXqu8dEdt30q5Z1ru2H
	 kQgl4k20hKOhYjjOA18Qc6uVsxchwVtopLQ71tEwZACdUwPD9FjHXiCToiyyC0ceDELa0
	 ehZ79cG1QDIXAOk1iSt5HrhuYEuaDgNX8XQzyylpWHUTwsxUvzYzfeZPALI6ej/ljqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=gFdOXIuP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MMoUjlus;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D63606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=gFdOXIuP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MMoUjlus
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 4D070EC02C6
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:03:10 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 10:03:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1797346990; x=1797433390; bh=FGhxLcaC7D33ro3QPpRvSmCaSSLt1OWg
	RqVqJYxjDvA=; b=gFdOXIuPBwUIB9CKbuNm2mr+/05xc8FD/rsg5LCJBfSTu+g7
	5vTUeGvOSYU3KYaXkMkJHscpw524icru8ZTInCvT57HkBKyA0z7kbOfB7HwZvnd8
	rJZdmzAzKxuvpduqd99xmbLt5gECTX5PhNss8qLD5HqmELHIQDsVYSW09cy/353t
	u68hwWq+mcWpaZ70hHkW3FLTOr8la/Jy1TMs/hBEYn/l3o2A02+cyKE4YyRtxXGI
	qV2hzZzg4GZNM8lBkdB6O6yAy9ZXyHiBZztRj5jCrcD5nDE96DLEUEnT1lHH7oXe
	rGj+5tLwaWzYSK1LwM1UEmJRL+EMCCFjX27kZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797346990; x=
	1797433390; bh=FGhxLcaC7D33ro3QPpRvSmCaSSLt1OWgRqVqJYxjDvA=; b=M
	MoUjlusUg20eSTdcqBV4ayuWse/2dqa5oqz0ekv0Aa0AHhT2WR1ZlMVcYe38xTd3
	nB3hvpU+uLl5ryeTKHGH94CowNs4crqRavbcTC+D9mbASL25DWV4XJa45t+PkSg0
	FEaMew3cglRFhOUChqMkXodjoTuPwC6vDAxikl0GygbCXhfk4igEEucuKgRvTqQI
	E58zcc2Xaxa1gFlz5uCWZIM+Ad1GZj0dsnYvty99kB4sd06ALQP3ol48mOHBQf3D
	t/HYhH2Hki3QSicJIYnYDiaixcov6EwrX9exw1Y8ZvavYgt1AruBXqX/gKcfXlmA
	j1xKp18a2k7b5dJK4OUBA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797346990; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:uLTpXalZUaiW99GNS95XjgWHQmpZ9l2x7p7CmE7TOHgKPSr
	Hlhqx2MsRHMH2o82BKFwgJ4Ebuxv5aZFSvB0YsJDDSiFALhcEieZmkmE7gdZi+P/
	nC4rAQOWxkSTJi7A88wwQlSe2H56buxc/IQsMLM73fMQt5lxK90YXkzLTaHmb6qC
	njix3hVCpviwnntq2Ht0ZW5FnpDp2xO53rsJPeN2oCQTznL0PckXfnQkAoOIKsXA
	m93JLtdDbSEDzzNGUdlT3MmY4KnByzdtPRx3P9o6JMKDtsJCdN0NBYYy7RY7xUJF
	WR/f4JSpj/wD2X/CJRDqrJPRm+AHEXJILGbuv1A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SGj6K1ONNi3A2bwO6AJicQ9j/oNr1ETSJ/FwT/WDEXI=:2//ayNO96kSiLrZp3PxsJXUAjFrtIjOrAhbpkOoT1/8=;
X-ME-Sender: <xms:rFYha-PZB-jqYrQ5nP8drMsXG3Rwe91DqWVDMFUx-AzK7NHr1InYQw>
    <xme:rFYha941lsybUhtD0Rb7O9FkN7vEdzE7JG3S_HrrLXikx3IFnUG1niAjbr967SjvK
    PG3FzbnXI000C2otTjD2OTjudxMNCnBS673vKlb2mR4isV9g3N8qydW>
X-ME-Received: <xmr:rFYha1lprxtzdIGP-Xahwg1H-7UAAddRMKp7-KgdqTR75VpzXjqdyKAp9jU>
X-ME-Proxy-Cause: dmFkZTFDaLRA61/Mdi/zhdLIlTCzfNz2EKHHYLJLyIaM5yw284wuwVIGjmRxLO7wLzyZfY
    qHfNVK/NrkYQwyJ/fPXFeOxeTZWM7ykv3HGkkl0yHCCkUJ1jzd02hiUY30SOaFYOu8kUMC
    Qf+Ofbb1YClpexvEf8BkeOqSygNS+2rCTWvhx9dxCHpD4oITN1vL5tGm00LpFA5utl6DOP
    Mtlcr3L/2irc3nYPbjvmPH3WYKvMMITHTYDosKJj78Jkkjp3KhTZuwn5ucU9xBM31M0Pwz
    foZnoJ2sJ25IKSh5cINJPhs2bu+LAzOxyFEecx/xN3W5gNEFrw5wLyMHe2gHy7/L/sJQXS
    XhHCG4P9ECEgp8MGrvMtf+dStZPTOu2n2lzM5UA4RTaj7JjQbGIV8vEEymb4YrqEZF/FzF
    r7RNyhU72yJxkNgEzRDa81cd645wusTj6aq+vPn+qux8o/WGwltTslSvr2huRxcmB33inl
    j1Z+seoYcVGWqDmozukFdAR/ZuXZlY+MVKgXgyY1wKli9lzqX9SPmSTPOZwfGvoZzKDRC3
    hlGNbI1Mn2lwoBhJ/evrqhHFQczgAAPQsazlL4bwfC1Z0EZW0zQEGrjh5vSi6SlYBGLkw7
    N0ZyhfzAAXaTqBE9WMOR9OV/Tts4w46+Q9AsVEjcW7I6yKiaz20lF0PaEVqA
X-ME-Proxy: <xmx:rFYha9Ka41uRlWda43tJpsgeeKHzfcfgT4bmzAvqcvLgbcLZS0EruA>
    <xmx:rFYha9Q5jyxjMJVFgW9SOT2WSyDNLhz3s55gwSdzPKhKWdml8k9A7A>
    <xmx:rFYhayvWpBdzAmOUY2JT4g8rbqSugVN8xivFmJ2H3jlXD-Mbgky-IQ>
    <xmx:rFYha49uH6ar6qsBDeA-ebItAjv4k5Q6Qd2PXJqE0zm3ukaZCfUmCQ>
    <xmx:rlYha_ilr98zwJl5UfnE_bj_Hgj1-zmiCLo2lrrJ6-c6UH1Ydv9_TR1h>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 10:03:07 -0500 (EST)
Date: Tue, 15 Dec 2026 16:03:05 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
Message-ID: <ayFWqb2CbFa7azzv@krikkit>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>

2026-12-09, 11:37:52 +0100, Ralf Lici wrote:
> Only xfrm_policy_insert and xfrm_set_default advance the IPv4 and IPv6
> route generations. Deleting, flushing or expiring a policy does not, so
> a route that a socket cached while an allow policy without templates
> matched its flow keeps validating after that policy is removed, and the
> socket keeps sending in plaintext although a policy requiring IPsec now
> matches. xfrm_policy_insert also advances the generation before
> unlinking the policy that the new one replaces, which can still be
> matched until then, since the new policy can be linked behind it.
> 
> Advance the generation once a policy is unlinked by a delete, once after
> all policies are unlinked by a flush, and after the replaced policy is
> unlinked by an insert. xfrm_policy_delete also runs from the policy
> timer, in softirq context, where the IPv6 bump, a walk of the FIB, would
> run once for each expiring policy, so leave it to a work item, which
> coalesces the expiries into one walk in process context. Until the work
> runs, an IPv6 socket can still send through a route cached while the
> policy was in place. This also applies to a hard XFRM_MSG_POLEXPIRE,
> which goes through xfrm_policy_delete as well. The IPv4 bump is a plain
> atomic_inc, so order the unlink before it. Socket policies
> only apply to their own socket and are left out.

This looks correct, but some comments:


> @@ -1589,16 +1608,13 @@ int xfrm_policy_insert(int dir, struct xfrm_policy *policy, int excl)
>  
>  	__xfrm_policy_link(policy, dir);
>  
> -	/* After previous checking, family can either be AF_INET or AF_INET6 */
> -	if (policy->family == AF_INET)
> -		rt_genid_bump_ipv4(net);
> -	else
> -		rt_genid_bump_ipv6(net);
> -
>  	if (delpol) {
>  		xfrm_policy_requeue(delpol, policy);
>  		__xfrm_policy_unlink(delpol, dir);
>  	}
> +
> +	/* Advance the route generation only once the replaced policy is gone */
> +	xfrm_policy_bump_rt_genid(net, policy->family);
>  	policy->index = delpol ? delpol->index : xfrm_gen_index(net, dir, policy->index);
>  	hlist_add_head(&policy->byidx, net->xfrm.policy_byidx+idx_hash(net, policy->index));
>  	policy->curlft.add_time = ktime_get_real_seconds();
> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
>  				return pol;
>  			}
>  			__xfrm_policy_unlink(pol, dir);
> +			xfrm_policy_bump_rt_genid(net, pol->family);

Depending on developers to add this every time they unlink a policy is
pretty fragile. We can't simply move it inside __xfrm_policy_unlink
(at least not in its current form), but we at least need something to
prevent us from re-introducing the bug because "oops I forgot" (yeah,
sashiko would probably catch it, but ¯\_(ツ)_/¯).

It can be in a separate patch, but then there's a 50/50 chance that it
never gets done.


> @@ -4318,6 +4352,10 @@ static void __net_exit xfrm_net_pre_exit(struct net *net)
>  	xfrm_policy_flush(net, XFRM_POLICY_TYPE_SUB, false);
>  #endif
>  	xfrm_policy_flush(net, XFRM_POLICY_TYPE_MAIN, false);
> +	/* Before IPv6 goes away. A policy deleted by its timer before the

I'm not sure what "before IPv6 goes away" means, and why we should
care here. It's pretty obvious that we need to disable the work when
we kill the netns, but this comment is just confusing.

> +	 * flush queued the work under the policy lock.
> +	 */
> +	disable_work_sync(&net->xfrm.policy_genid_ipv6_work);
>  }

-- 
Sabrina
