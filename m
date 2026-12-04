Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401658;
	b=RCDYuVssZ0XIEk9vJrrS/GRfV2GmLU0g8rZ0yEJGBccWVy6dFNJfcILvRp1yns2joiNC
	 /An8nnfkU3HagsLpEVQafA6z0fYOc13cH5AOUxjp0SuALSj3hpryzXcxcPVAHZ9I/1UiL
	 nqAZDcAFFBBPO89/kZ/PTbgwtx2ee6DwXFkhl547xdZwq1LECt07XiKiiWDU8KkQqDngY
	 hSEhrWfSQA2KS9RejYDhtHUVYqa/PqBrsfRNCkXFtq1zeAbVfwXmNCV6C+4+kofBe11ra
	 Ru/qMaJQ7LbwUe94R+EQ5smxIlr3d7d3NY47nbJq5z3dv6dolPWfzanLuWgdjGyXyQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
	b=PO4T9HuhOZMQMJai9Yajk5/wW0AEo1ttxPTZag5gwdEHUJP/MZxeubvn59uYlAWGG83Y
	 6hqaG9msI4X4UaswObBnxVViER29Pm3Gb8gDGBBVMHcFbQlluLRe3sbcP+b6zksjF1yRO
	 o67vc4gHB+owjaoHepcZT0Jr8/vLA3JYYEhuXCbr2D9zMJ8BidIaOI8taRNaQIBwkIrlg
	 2D5/xPrzglxNvKWiuFrJAAZGtCawLPEC5bEDZm3F7W0e4YFEdk9ubpKGolP0ItWFOab4T
	 JRxt/wknHauhT7pjTpBfcyehjYEli0Kfn/1S4714Mm+GEOA48uJQPj2wRld5WIoUM9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gKMf2XRt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F345C606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F345C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gKMf2XRt
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67df3b1ca06so1135622d50.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:27:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401657; cv=none;
        d=google.com; s=arc-20260327;
        b=Ohx5WOrROmiJ7lcDtR28r4zMwGZI1171wEH39/h3SLvjgD59enI8ECtMV5d5xihcVh
         uD1aTLRvwh+U5sAHEKwZqqSY/JiKgZLIud9J2cIGDC7lVmMvUmN0L2RazNwWgZEyf3Xk
         tGnIo7lxvoLaF3xCMrVOL00M17+fVuT0gIZAlDKj76W4dAbivq2O0MFt47olNZQqhgAc
         v1IGZnkGaG3drNIr7FoAyumr5bzf1N5VQhlPNcccazr9ri9Y0wIUOZ0ioaJ9P8ylErpk
         LNyDHt12W2Xjos/uxj1fF0Ip4rA0lfKtzozRkcoBE3PuUKjLlQEmwp0FWVzpXPQgPe3/
         lX3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        fh=RRcOVpF3AyzarhDUVa6pNjAn5dYlABZAlSJerA3xTn4=;
        b=UbjJTE6SPo0ixXqo7DooYeMS2WbT4WKwlbRxzV9mCA6Z6tE5ZzZBNLU8vHkg1iOcfA
         AR7U2BdKlS+dS7NYF04gC/IfMsKIu2okbthBSZZMbZL0V1Lm160hhcO+IHxtAHtFN+lm
         db95efDitTACqKtkc7yA/QYyebbxwfqB31/N02Ab8hRDvxxqNLjDa5NcDLD53qp1KO2P
         FoanuU0m9ouQERgP+4ehPjstaVgAi5tjabQ/gj6w0JfMMeYF91Y3gNlEd0WMW7Vr1FkX
         h1WqGO+DsGdlZZIvqz6qreFvAtqZcA0pBn1QdC23z/1pcRcOJt/QUL3AKfJdPu16829M
         yzog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1796401657; x=1797006457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        b=gKMf2XRtlkAbAude0bZg+OJ/PB+TFVYkX3zDVfLemfB9uropfQGF9y00qOR4jrgJCQ
         j3rrCChc3knZBVi92ofKf59alKrtgzy2J5Vz3NRXTy0kr4DFVkg3Q/UnXZmwFnCrBn+n
         QuOzYfOaTNnNoPa1W0NWXbcIjsQLThXscWDi5H/cF5ZC1R1vlpUHF9IqOPiXwOboe2vw
         MLr9mtXM1eX5gc5LjGVISKxhuw7C+RiF24h6hubaJWuNX1op7J0BAw3fqJa1CyqO7cVL
         XqOEMwsZuaCtaIG3x2IerAoOeAQ9vwAURUGDNtw5/1PHf8X/YDQ8z7KEFe7rQ8OHS2O0
         9OAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401657; x=1797006457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtqPpU00pxTfscVmdgYsa+fg3v829W+1L8LRemUCFR4=;
        b=qmBooEXnp9nMxPtuSA38MFN1Puuob0vRacijUJiKClpVODi0XI9+8G29Co8kNzkG+e
         4ct69j4EAEKKjRIgeV1U9gzDM/o7vliJPHGxiJyRk+pMsc/GKwgWNWuf69K21NM8vxK0
         Orpt7t/OtP0LVPXJnRjNxHBxVVmCfeYLFh1W7Az2SXfYzlKZP5JE+KAUouRolq8pMPw2
         bFEhQK6H6S2h2P8+dLdKMdl89vJJ9udqFR/5OEvqM31PNjGGA0K2nFyfVeWhTqNL3M/D
         bvbbgV08kTRCa54NRQRaFxTZYhrTgEXu60KX6PbWJgb5TCy2RWnJC48kUYaBKgQyam/8
         K/GA==
X-Forwarded-Encrypted: i=1; AL+hErH4MqdY7jbVH3q734V/OmfF/rbQJZKv8lG9+C6/YCA67VhxrEXkKirlpCnBQqbQGclZSaqPPkxBNaPRHkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpC8GGDWZ1QtqUnDvoe9d0vDpz+KNQWxLT19VWQxK36Uqs7UwA
	xvhtlryg5q5I9fIEr8i0UEsrA7ADxE7hsEa6VpUazq3dO3INgUyYd95LPHR8XF+y6tRfBmHMTwt
	LRsXUCJWbQIVuNfFOMgNjSZxiwuqVkEKEYEOgxGLRRw==
X-Gm-Gg: AZFdTZcqN1vRGhxxFttxYWSAwHnCGqpBnXrVJScYERX9IGHUy3Wk0hNpBOQXJz6AEhL
	AXw8UuOvRc6FG/bE4c3vkOaAS6t5m+T3BUqZ1TAU7rNbRKwyzWFQ/hpDTT7h51nLYjub5GtIo+r
	ougEeMM++Qch836KcgJdueb9tp+TIG7AXr2QOjTMfAJVmyssoCo9RaVZGENxRjcCynvaamsHb7l
	Nh0oZxbtgV3pa/aRUuR7K8kwvAk+rHOckSHA3szmgWk3eYpx8eDZ0Y34rC2xtbZXZ4eCCXQPBbG
	IZSb44r11Ky2bcl1kOXLiB78yyQYn1fxr+CKGIQt9TdpvOINjDn0UzRntT9VeoupbaXx0Q5u14m
	qQsgXA9X1wTOxJZCBZ1UxB+YGIkuWRySjC5RjDrBouYKDoB0mIkzgvkHxFCWDoUSNSxRda8lMzg
	Im+3K86Sm5VtVTWw==
X-Received: by 2002:a05:690e:4012:b0:67d:ad6e:f90b with SMTP id
 956f58d0204a3-67f6ec5827fmr1371554d50.31.1796401656773; Fri, 04 Dec 2026
 08:27:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-tcp-l3mdev-exempt-ports-v3-0-f875b1184f26@nexthop.ai>
 <20261127-tcp-l3mdev-exempt-ports-v3-1-f875b1184f26@nexthop.ai> <willemb.ddd823353b4f@google.com>
In-Reply-To: <willemb.ddd823353b4f@google.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Fri, 4 Dec 2026 09:27:25 -0700
X-Gm-Features: Aa3M54p4ynK__tGeoH5S9A5WdrD325YALBQF1Umab1o-ij97gvTNv8rayDRua1U
Message-ID: <CAAv61uR9z2t7TTS=oobVcuoTupUD+pghf-N2k+r6kobhsXC97Q@mail.gmail.com>
Subject: Re: [PATCH net-next v3 1/2] tcp: add net.ipv4.tcp_l3mdev_exempt_ports sysctl
To: willemb@google.com
Cc: Kalash Nainwal via B4 Relay <devnull+kalash.nexthop.ai@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Shuah Khan <shuah@kernel.org>, 
	Joel Granados <joel.granados@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:03=E2=80=AFPM <willemb@google.com> wrote:
>
> Kalash Nainwal via B4 Relay wrote:
> > From: Kalash Nainwal <kalash@nexthop.ai>
>
> > With tcp_l3mdev_accept=3D1, an unbound listener also matches connection=
s
> > that arrive in a VRF. If a VRF-bound listener exists on the same port
> > and both use SO_REUSEPORT, the lookup returns whichever is first in the
> > listen bucket, not the VRF-bound one. Since AF_INET and AF_INET6
> > reuseport sockets are inserted at opposite ends of the bucket, the same
> > setup can pick the VRF-bound listener for IPv4 and the unbound one for
> > IPv6.
>
> > This breaks, for example, a BGP daemon with a TCP-MD5 key only on its
> > VRF-bound listener: IPv6 peers in the VRF reach the unbound listener
> > and the session comes up without MD5.
>
> > Add net.ipv4.tcp_l3mdev_exempt_ports, a per-netns port list in the
> > same format as ip_local_reserved_ports. For a listed port, an unbound
> > listener does not match connections that arrive in a VRF, so only a
> > listener bound to the VRF or to the receiving device can take them.
> > Only listener lookup changes. Other ports and default-VRF traffic are
> > not affected. The default is empty.
>
> > This is opt-in rather than a change to the lookup itself. With both
> > listeners present, existing setups get a stable result that depends on
> > creation order and address family; making the bound listener always
> > win would change that for every tcp_l3mdev_accept user.
>
>      This compatibility argument does not justify adding a permanent
> 65536-bit
>      port bitmap sysctl (and 8 KiB per network namespace) instead of fixi=
ng
>      listener lookup:
>
>      1. The current behavior is explicitly documented as unspecified, not=
 a
>         UAPI contract. Documentation/networking/vrf.rst (commit b1165777f=
e0b)
>         already warns that with tcp_l3mdev_accept=3D1 "it is unspecified =
which
>         listening socket will be selected to handle connections for VRF
>         traffic" and calls out this exact TCP-MD5 failure mode.
>
>      2. No deployment can meaningfully rely on the current behavior. Beca=
use
>         inet_hash() prepends AF_INET sockets (LIFO) and appends AF_INET6
>         SO_REUSEPORT sockets (FIFO), the same startup order selects oppos=
ite
>         listeners for IPv4 vs IPv6, and any daemon/VRF restart flips the
>         winner. Worse, whenever the unbound listener sits ahead in the
> bucket,
>         the VRF-bound listener is completely unreachable (it cannot match
>         non-VRF traffic and its own VRF traffic is stolen). For non-reuse=
port
>         listeners, compute_score() already prefers sk_bound_dev_if !=3D 0=
.
>
>      3. Netdev precedent is to fix SO_REUSEPORT short-circuit shadowing i=
n
> the
>         lookup without a sysctl:
>         - d894ba18d4e4 ("soreuseport: fix ordering for mixed v4/v6 socket=
s")
>         - d9fbc7f6431f / 0ee58dad5b06 ("net: tcp[6]: prefer listeners bou=
nd
> to
>           an address")
>         - 8d6c414cd2fb ("net: prefer socket bound to interface when not i=
n
> VRF")
>
>      4. The bitmap sysctl leaves the real bug unfixed everywhere else: ev=
ery
>         unlisted port keeps the IPv4/IPv6 divergence and MD5/AO bypass,
>         non-VRF SO_BINDTODEVICE + unbound SO_REUSEPORT (sdif =3D=3D 0) re=
mains
>         broken regardless of the sysctl, and UDP (udp_l3mdev_accept=3D1,
>         udp[46]_lib_lookup2() when !reuseport_has_conns()) has the same e=
arly
>         return.
>
>      Please drop the sysctl and rework the series to fix device-bound
>      listener preference in inet_lhash2_lookup() / inet6_lhash2_lookup()

Thanks Willem, really appreciate your inputs here.

Ack, I will rework this series. I wasn't too excited about introducing this
exception knob, but I was trying to err on the side of caution to ensure I
don't break some application implicitly relying on this incorrect lookup.

-Kalash
