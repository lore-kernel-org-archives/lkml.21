Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788066;
	b=d92nisKPCfIMR5xxuIQqTGBeFh61TAphWGQudJizZ+1TMvzdHdpPi8JCjWDLLRqt5FrR
	 b8+hYSxo708jFA3cYxLv1wYQhj0oZF7dmJn+8LpIKueJqjAGV1JoaJGF0yRnoW6cvgBLg
	 3hrWDj7B9ceyUVlwP+niGGJx0gjeja0KR+TFg2J0NKAayZL6UpAff1IZRFkThxrU7szwQ
	 LIGQSOhSHULhMUC4H6h0dxH2G5pb4Rpi8hjxnqa6l9u80EsuaHRGx4/qmzAATZBLmV+4b
	 SceDLf0nFlkiMzdE642wW5wKcR1VcFU8HG+scjuYD4JPJXFLioFD3cwPqKSkP6nwfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
	b=XN4Iv7xRxEBoTo06fuEdHrEgnB2R0716rPUZjxmXtZT5oNw5+TY+OyUjUiNCaf87bcbM
	 4xmZ6Imjm6tJ4EsyGCtyg6rQhp4P4QLhm0SzIMjj9Hg21bV7aGAyCrDVeGiSIXZl4o67t
	 TwQPsrT2488XnP53yq3jbUywvCeVeUCjVlXe44RTyY2p6zSTpHjsjW41MQEC1xhAzuI8m
	 R9+xxnwMbbXMsZmM0aHk4f2aMAyTdZMnUCiFkm3d/RCxiCGZgqcf7ore7/I/PXuqbdoqE
	 DGGXTX+O21T6jOrPNOyrPwjdLpwTYgvWodpaSbur8oYvmAi8LCzjjL+yweQmqkpyMfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LwvbzozV;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078F4606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078F4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LwvbzozV
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso45138085a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788065; x=1797392865; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
        b=LwvbzozVpOTvWpWNsDcgpoX9zbPqcZHCvzh4plyIAMkY0Gu01yTbhxVvi7s8CElXiK
         LilevwesNQ9mbDie7IxXjgLtl1Lz4o4+ZAqMWEqNGFRo5d+i/Op80OEbZOMdMxkzfwst
         /lcqmiZNb0cQnEVzIPbzDv4RyEOjEfVYo9ZPVGikvN6TY95A3WDM7qtNVemzrihYdqIe
         sN2G0Sb+CdrVikzq0Izm9tEIBIpXfKV3xOubHaRWGQ2NuHGooqvJayCzCQWcsQrhmPIl
         cZSPrZPujzs7CNlxyIppXoYOsWGuOAEMuYapN2LBWXVzjQCsauF6KZwKhTPj156sf7U5
         zfaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788065; x=1797392865;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1Ch9SSfte2giuoxGt6xZeRH9EkOIr14nQfQoA8Yve4=;
        b=crgE3Tx+vsZN41HDMuV8tsy+xxFq4enmuHz8ZUAqR9CaEqvwpzx4McOeKu2TQa5VHi
         cjzdhfZ0K7HrtacvaZijk4gpOe4RodwTLAVRqbmXItrjQUEZIG61WHru32wqlgPw7eqA
         Dmxy+xg9W+IF6Mq28STGgQXYb9PIm+RJVd7Of5cP05ylglN6gJZLC6zeFh8DSE7I1Qz/
         jh0fqNfHUJWAp81caGgkt2XP61ozg46KHZ8rMIrVdFQzpPCctoWusJ7gWDhd1r90s0Cd
         9g/EkH4BXuZK6sdLSbEHOcS+Q6ijMq1+5rcuCMTZ7vBeZ4Yx2rRu660STyUCVkdg1tjR
         Cv7g==
X-Forwarded-Encrypted: i=1; AL+hErGViznrfagym2FcHsPzrdwL8xSUCoFno9QHSYFD9+pKjALbQrMVCCZ7UrRk/yRpzHUUJjWZ8yklD2TYgCs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DgEohjnrjZWZPCDwIiHcof2xbOul9hj1NAAihFJ2ppFqwN1k/
	9FkJFKmEYW0NUG0UirEBCec8QuZa66dswhNVMux7toaGbCamrOD2GNGem5jOFUlivuweBsogChF
	TpEUor2CLGw==
X-Received: from qknvq9.prod.google.com ([2002:a05:620a:5589:b0:945:c8a5:4543])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:280c:b0:94a:7665:6eac
 with SMTP id af79cd13be357-94ac2e889edmr291587785a.52.1796788064726; Tue, 08
 Dec 2026 19:47:44 -0800 (PST)
Date: Tue, 08 Dec 2026 22:47:44 -0500
In-Reply-To: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
Message-ID: <willemb.b3adf29f006d@google.com>
Subject: Re: [PATCH net-next v5 0/4] TCP Prague preparation series
From: Willem de Bruijn <willemb@google.com>
To: chia-yu.chang@nokia-bell-labs.com, emil@etsalapatis.com, 
	martin.lau@kernel.org, ast@kernel.org, kafai.wan@linux.dev, 
	bpf@vger.kernel.org, willemb@google.com, horms@kernel.org, 
	linux-kernel@vger.kernel.org, kuba@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, davem@davemloft.net, edumazet@kernel.org, 
	kuniyu@google.com, ij@kernel.org, ncardwell@google.com, koen0607@gmail.com, 
	g.white@cablelabs.com, ingemar.s.johansson@ericsson.com, 
	mirja.kuehlewind@ericsson.com, cheshire@apple.com, rs.ietf@gmx.at, 
	Jason_Livingood@comcast.com, vidhi_goel@apple.com, Mike_Rudolph@comcast.com, 
	Jeff_Howe@comcast.com, srichard@netapp.com
Cc: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

chia-yu.chang@ wrote:
> From: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
>=20
> Hello,
>=20
> Please find v5 of the TCP Prague preparation series. TCP Prague will
> be submitted as a follow-up series.
>=20
> This series includes:
> (1) Export CE information in rate_sample through acked_sacked_ce;
> (2) Rename the ECN transmit helper to better reflect its behavior;
> (3) Add TCP_ECN_SEND_ECT_1 to allow congestion control modules to select
>     ECT(1) after ECN negotiation;
> (4) Add an MSS ceiling callback to allow congestion control modules to
>     limit tp->mss_cache.
>=20
> Changes since v4:
> - Rebased onto the latest net-next tree
> - Clarified acked_sacked_ce semantics for AccECN and RFC3168 ECN
> - Added detailed documentation for ECN transmit helpers
> - Clear TCP_ECN_SEND_ECT_1 when switching congestion control modules
> - Move mss_ceiling() handling to tcp_sync_mss()
> - Document mss_ceiling() semantics and add reference material
> - Add BPF support for mss_ceiling()
>=20
> Please refer to the changelog in individual patches for further details.
>=20
> Best regards,
> Chia-Yu
>=20
> ---
> Chia-Yu Chang (3):
>   tcp: rename ECN transmit helper function
>   tcp: add TCP_ECN_SEND_ECT_1 flag for congestion control
>   tcp: add MSS ceiling callback for congestion control
>=20
> Ilpo J=C3=A4rvinen (1):
>   tcp: export CE count in rate_sample
>=20
>  include/net/tcp.h     | 15 ++++++++++++++
>  include/net/tcp_ecn.h | 47 +++++++++++++++++++++++++++++++++++++++----
>  net/ipv4/bpf_tcp_ca.c |  7 +++++++
>  net/ipv4/tcp_cong.c   | 16 ++++++++++++---
>  net/ipv4/tcp_input.c  | 36 +++++++++++++++------------------
>  net/ipv4/tcp_output.c | 29 +++++++++++++++++++++++++-
>  6 files changed, 122 insertions(+), 28 deletions(-)
>=20
> --=20
> 2.34.1
>=20

Please respond to the medium and higher sashiko findings


