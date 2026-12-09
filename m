Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825277;
	b=LaQ3Rc/1mM8Idg32ywpK7rMZ06LAqU+onHuxR4RPgflAy0SKFOA7bGdBnrpqhpeoy/ni
	 +sE5u3UQDjhC8j7lX9GvLj79MKsN4eMoItymCCTg2IHIna2D1NLvx/MQDazByjIZyIybU
	 CT6RpzVag6ilWAzQ/mPbXttVyioEcumAo17ZPH6+v8abGtNjVVDc9fvCij+s1wt9sYo3J
	 sdiULE0FAHGEoVYz/V4YbYT3/sDPk694LYU4AlEruasy7T0/ZLCa+KqM4Ym2Te8J2HdR3
	 Sjw03WlVxn8zLtL9N6nIS/wBldlhQ8C1NglYYpZzObSZ82PjNDo/zsJiklKGsstTGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
	b=jXjUlFjQB+6sgOY23B4DWkK453A/ZP2WlyBrAuwj/dcqZ5fOzNkOD0M/ljpgPv6sDBkD
	 yYqyK4ufy5FJD3d4IhZytkUdlA05UIqJMQ7b7lIEp5ypzImtwZa8xQUr8VXUMvh8RK/YL
	 mEkjkpIv09sgb8cbtvipt/ng/rptOh8Te23sjBm8EaczCc3RmphH0EXKEP1TNK05bwAw/
	 Ty1i0J+HUlCRIozDTWG5uTOi4QEPJUp+IOmxI8rHpgVro/+2k8dwDhEi6y5W9m3rwaKYC
	 V/BCUZ97nzgtk4PbWGqlSALVL6NjIbEDKeE2gQBFKb8CSzzB7UJoyrCi/FkLv3jdOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Zo7Om9qH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD87606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=Zo7Om9qH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so1301605e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796825275; x=1797430075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
        b=Zo7Om9qHirh340g2Px2bs4D5kU10IwRokT0XbRRssaBEV2W10zXiyBI97iLCUx3cGF
         ukihYKx1ugWUICpF7WsynCqRaMoZjJwQjWn6uWpSCPpezPcboUltFq4xIanHdUaajV1z
         cFEcbF7OWtL0vjx7FZ8TZUFpV+VcxcED79YZubXWl/0ESZSm/B9Qwvg5oq59h4VUYrWQ
         oRXLlmsaswTgCM2n1utEX969CYe8J4QzmJRtAYfrMowJnwkKaISdB0ORCd+rGDlH48FH
         Hnac2/b7eiQE5D/Z5+TOLpBfZKthxtELC1gqoBMomcMKfSZ2OYoWdSZkSM/4ImMkCE/n
         7xvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825275; x=1797430075;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=psxSxJtc7kpTdOxf6m5b4vdRINbmS3rih7jKTXxSXe0=;
        b=QQSoi28qy1xzUzYmtfJ5sb7hrGsvjprgm3BpdiAN/LZBdE4skeHRZXce1kq3VjOJcW
         uZJTPBDnEPIS5/CoKmGAaBD0JRM8/Wjo8jHt5cLlLA05DjivD1D+NWAElnmD88IAKQeR
         BONS1OEaB+/+NHtb9Qk9AVXeFf2dfO2XkZ+lL4vsnwynyoy6vTvwlEzCHVuDuyU1Dr/d
         v6U3p1axMVyYiPW7YKixkPjXqh8EEOXTd6KiQHPXuViJIsiYs82nXy42x7498pdWYFF3
         /YVVn4q7HG19OGrCelrAP/YhR16zRk7JKqvrGzCMIup0m1UvIPDdygtBAER4Raj3/jZs
         5noQ==
X-Forwarded-Encrypted: i=1; AL+hErGO2nln+JinwUqEiWNDFNqUhUk3YtZDKq4HFpPHOcTCHpWtTqWT8RU4o5l1AiidaZo8hMl9OkIVjMx5auQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iTG1IE3mJfh6GVRfElle/hyEZ3npGIfTKOLR47/9NIhAxvvmt
	dxedB2y1EXdHBjnscVy4ASWsVDw0Oz0LpKnk86X+2Sa4RVjj2jbWgB/JJE1t9lEhgiM=
X-Gm-Gg: AZFdTZeuV5qt3deb/KotiXbz2i569kcG5i/FIXRCC/0iKq8Jx+mo1b82Yo7VCD/FxiD
	0wIheW2FuqrE4dkWNmhN1WM2A6T8KA3CUbPd29cf/9fiAKK5zsmiUWsUEcocDrgldpsyPbaxsgt
	Mu8nV71xl6BTqRwlx7n4uZRJ6ObVHSoTXafO5/ZKSpOPiWx8MniU01tM7fJXA1De5zOnm7C+2Mk
	AgrNVybEzA73exPnzAQoM2FmiMkkSGxGE531MvWBWC/oci9TPQ+0F/mGTdbe2N6e5UqPkS2QaRK
	oReA/8K1g+dEwmYdEyjcHB3w45r9wD5Yi9KyP+wP1Y3IKiw5K7GQZ0AVNVnrSsFwdJQD0ZvnEOP
	+GxmuvGUeCTazZog/qSOIcBsKSoez7hR+VQpbBtUDKN4Hs/Yb0bM8au58IQm7Ma2GGjgIzcNKeD
	VbLV3AZLuIRbqVTTmhR/uitoD7agvbncKnktA59TX2lFeRtOVq+Tfd9qqzNDoEwhOqwM/ijMpjF
	KEXPkOD6pDqt+dyLNHVDrCT9vTpEprsdu189kZXj0QkXG8OEZ7bFelxQgmU9jjb5nYITkxOxmtE
	20aKWN1vHUQhc00EAwznfYIjLmC7AHOnnvd8Bc+k7+WhDqP5G3RR+RzHrtpjlUBGb5uUbIemAOc
	slkeN
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr19514225e9.2.1796825275113;
        Wed, 09 Dec 2026 06:07:55 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d05415sm38719235e9.12.2026.12.09.06.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:07:54 -0800 (PST)
Message-ID: <946158c9-fa70-4806-8034-497c37468d46@6wind.com>
Date: Wed, 9 Dec 2026 15:07:53 +0100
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
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 09/12/2026 à 11:37, Ralf Lici a écrit :> Only xfrm_policy_insert and
xfrm_set_default advance the IPv4 and IPv6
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
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
