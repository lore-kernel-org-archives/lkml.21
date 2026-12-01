Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796087326;
	b=ZrVIyEVTjTDh1NXGfxA0ym+xux2Lghaa7wSxYsthSR24ymXYaDM8hc1cR7UMvQFzzsJq
	 Aoma9e2XiD4XMSf23ONVoTaMzBAQfrHXmRMDJdzyXXu2PANkEVkOEwxv1er2KxNvBWLUm
	 6Nzh02jJ/nJs0/7Bdd6CVZbh/WzZeSkCcXkR8SAjP51/dqu4SiJ5G0snSnmNrKS2Qnwgi
	 Rb4pIwPwxTxURdY3Hup9wPbsXLyjoiyMKbx6UZYaiPk67hsg6dlBOMLvs8mSHz3T+EAuG
	 F/xOE1GBxErVfNfAjCrUoxuA05lka3zFN4u4QcbXL6+ZqkRfVZYP/HJU9aq6TV4splQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
	b=MCg/JQ3q91ENKcdUGDvDSKcHs1au0U9BicWQpS9t8C0FRfs5j58TJUJzj3vqFVpOUoCF
	 VdkzQ6+71aiOuJt98tRmik3GOxMVVCnwrwOnkQmuKMkdiWmnig+RIhLXO51GKzEvJD/gQ
	 QaJ4oR4KsnxXRbSDeTNs4h2IMc3xJAgNZpIUEkpzwPL/TlsyuA84f8fJlIKV6v3Mbdolp
	 JU8zomqDgqMGOohxCcPBoQkHWgIfxPDtrwi5R84rGwzUvu+fYTIe8VITB8KPSNdlYI+F2
	 S8SXkHD9+aeipLnSsY06ZwnsjFORJLPf6QWkDx8CQauVTvqFriwiCqban0w9TEksvkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SFcEaFwF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B495606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B495606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=SFcEaFwF
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a070755c8cso5279304b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:08:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796087326; cv=none;
        d=google.com; s=arc-20260327;
        b=lGlGvyPRkDDbQrzi3I+IPwALkOx8467ndFUnUrnaf5thaLSfaYkxm+0J+/T+54nSWE
         oUicl8ciYx3iVfixoMOlKiNgKz9zh/btW1qTRgA49A9RBew0hntn1CSUTMZPVf7nFaR7
         nK3fRV2hMvLuBeH9K1ZPNdRSeI3xdlx8Jl0EAaDNhTpKprZQ87dP+GYsJRl0IAWhqE/C
         oLWoPVAyNbwtjJAEFrxhaMIo3XcwOxZS6FZsennLjKG07CAvR3FLl0UTFN+9BbyT+2tc
         F1YChhNg73sm0QfQa+MVY7d1QRqU6DfKK9h3ubhswa63G/0euM85QQLU+1v+2AhJCDqm
         FcAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        fh=fD2mCTNF+432y9UaZy3OkmHZZ63iDJoIgZ4ZPXQQro8=;
        b=JpEC/tyyEE7EYB06sYwX6YAzIV3yMJRjeykKN/fJdVChHqE3jQ3xLxClmOB78JcU37
         tu+rVDt/ekpFWjlYzwtf7aTcwDgbqKqdGjwdULGxl5S9ElCD66K8pJ4sjgDxQmssum0/
         z5cwNZdBfYikIIG5oTI+CWy1YzqyySk143nJTBam8+aQZI9xnMd0mIt4Bt57bikJ2iG2
         kqATKmn3qjqx2vzgg8dHnUTCZvg9YnP6TeY+rd0+AHb4ITUsnNe4k/hRZpHFIpmf/ZUa
         qxIBjQJOcxq6gjhe9FlQOHq+g8wKHcyda3SJhVBdm1FaK9xLTq6CG7ULu818HifDACN2
         zG7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796087326; x=1796692126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        b=SFcEaFwFF4qFJNq758SBD6w1J0kAjRKmTCHPvC1SRulqhDdbSteg5stNBUWCkG5Gcc
         JRUosnNTq3Ef4HXL+gULQvlDqsBB/odW49VMiUvLFohs2z+nOEMWGljkrEpXTisDUhts
         6HVR5gwkAXkYMmlki3lwvNdMX5Fa/JHx//0HFKsoNf2ajOMd/YQcakivT6YojCsrKo2z
         KIiLaNFbhDaCbMCLbdpYWwUefcAlci0BIwbdS96FDi+3IxmXLqdjVZwZz67bCSLo51tq
         q5+Ih2+j64fptPInwHxQR6VjA3wxPDUNkjLdrg5vqWUwKo6Jn3M4tfs9dZ/TjIMxSkRn
         awog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796087326; x=1796692126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asPi/WiKI7sgtcKdC6HtgzW807YfxQ2a3SRG/ILOwDI=;
        b=e5cBjV97Uk34Bmpl7owjNeD9yPYFzMGB04UjI9evwIF+tawnUQLH+aZHeqsYhf732H
         uiiRQidc0mUqUm5LRcnRH1hxOHdH9nn3R3p5RL3MESUifGLsU7wpRBWdEyjjsjJOSkiU
         BtFa2UbntEd4HXbsg5v7XJe5XyhOEbZHl6gbamBOQtWoCEQuqAbGj1Uto8NGeVCaR0x+
         B0jvmmnMFsFHtGfSi9xsMnJBJ9AuxBbQFd8BK3M/sbb2Ud4V/PByj/SqFZrbBpwCg1sS
         g22MUljWDRlsfWkyy2Bn9nRyen7/bLPSc76HKfJb839jEvd5/WqFDKSZWOKFeOGypqsT
         NutQ==
X-Forwarded-Encrypted: i=1; AL+hErF40lLkyJXZW1EuP3entlLANvxKXnw5383GrCgngiarcB4uh3n/HdgqcilZI3/MsZYEdlrTSX6GzmB+fCU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Dmjy/nWF1huZ19ympBZ7v8k/I54oroqt/M8vBPBjLfYqYEiVV
	X+5/sBgUa2sUTv1ZB6C2lR2PtcO+1rlJcFqOgcCNEKmrF2C+vs3Xk8cm5QMQQ3l9NbQEYPaY7wp
	ZUda/6TeKn49VVoxMcrqAPVPexH7b2PKTH68HEX6k
X-Gm-Gg: AZFdTZee+WTb49VtJAT5QlD/976MFeUvUloZYVs4QwolhEzcUelJ/A+B/0C1AoAKmiR
	kHJHUM6JYXheBJsr28sS/ylolM6/zFAMLX0ewmZiilSNvl4ZqZ8Apc20z1OhbyupB+p4PDy8aoJ
	Q3HP5/i7A/TE4QreQHEZZwUv3vq18Ed/Du6H0FSNakuK63QlLECoPJxJ9aaCZraX3xc1jiBRSRI
	joCGFRL17NmWIzPfzAuUlzwfdAui7lMLRwDXrJxVhz3LemOh+vtzXQtQtxxDHl2Cn8/2ooqnGQ6
	aav/awWu0ryThtnCYKlC6XdAMidyA6BdRe6jRKhV6ENE7fdU3CEAcCOoK/0Q8oT51ppGogpOY1N
	yYN1iBp9islcOPUIWcInIoWTEdJNthVvb4Xpq5Vr8tIKkvvz2AHshHY1MHOF+Z0EBJmSj
X-Received: by 2002:a05:6a20:e347:b0:3e2:2234:62a with SMTP id
 adf61e73a8af0-4014c94eac3mr38882293637.55.1796087325721; Mon, 30 Nov 2026
 17:08:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110122939.45373-1-jiangjiehua1@huawei.com>
 <avMXzjF9hIcTVc9c@chamomile> <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
In-Reply-To: <b15eb6b1-6b6e-44f4-b2ac-e348a8aa5121@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 20:08:33 -0500
X-Gm-Features: Aa3M54pLV4SVl7btlSzD4znYBbWxSAQwOqWqSQVgKUGb5kV8VpzPpK-sN6utHk0
Message-ID: <CAHC9VhQpcDmim8RhVTFf==4oTsHq0aaxq8F5ug6HgnNjRDAORg@mail.gmail.com>
Subject: Re: [PATCH] audit: fix incomplete NETFILTER_PKT records and return void
To: "jiangjiehua (A)" <jiangjiehua1@huawei.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>, audit@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Paris <eparis@redhat.com>, 
	Ricardo Robaina <rrobaina@redhat.com>, Florian Westphal <fw@strlen.de>, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, zhangchangzhong@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 8:35=E2=80=AFAM jiangjiehua (A) <jiangjiehua1@huawe=
i.com> wrote:
>
> Thanks for the review.
>
> On 11/10/2026 9:10 PM, Pablo Neira Ayuso wrote:
> > Hi,
> >
> > On Tue, Nov 10, 2026 at 08:29:39PM +0800, JiangJieHua wrote:
> >> Commit f19590b07cb6 ("audit: add audit_log_nf_skb helper function") an=
d
> >> commit 15b0c43aa621 ("audit: include source and destination ports to
> >> NETFILTER_PKT") introduced audit_log_nf_skb() and its transport header
> >> parsing.
> >
> > I guess conntrack is not enough in your scenario. How does your
> > ruleset look like?
> >
>
> The main scenario is conntrack not being enabled. The ruleset is:
>
>      Bridge table: nat
>      Bridge chain: PREROUTING, entries: 1, policy: ACCEPT
>      -j AUDIT
>
>      table inet filter {
>              chain output {
>                   type filter hook output priority filter; policy accept;
>                   log level audit
>              }
>      }
>
> Even with conntrack enabled, two cases are still affected:
> - The bridge nat PREROUTING hook runs at priority -300, before conntrack
>     at -200.AUDIT sees the packet before conntrack has validated,
> trimmed, or defragged it.
> - Normal IPv6 packets with extension headers. ip6_rcv_core() sets
> transport_header to the first extension header, and conntrack does not
> update it. This makes skb_transport_offset() incorrect, so we read ports
> from the wrong location.
>
> > More comments below.
> >
> >> The helper returned early with -ENOMEM when skb_header_pointer() faile=
d for
> >> the network header, and the later port parsing did the same for the
> >> transport header.  Such an early return skips the remaining fields, so=
 the
> >> NETFILTER_PKT record is emitted with only "mark=3D" and without the ad=
dress
> >> and protocol fields.
> >>
> >> Log the address and protocol once the network header is available, and
> >> route the error paths through placeholder logging: a missing network h=
eader
> >> logs "saddr=3D? daddr=3D? proto=3D-1", as the pre-refactoring callers =
did, and a
> >> transport header that cannot be read where one is expected logs
> >> "sport=3D? dport=3D?".  The same "proto=3D-1" placeholder is used for =
an
> >> unknown bridge ethertype and an unknown nfproto, which previously prin=
ted
> >> "proto=3D?".
> >>
> >> Validate the IP version and the IPv4 header length, since bridge packe=
ts
> >> can reach the audit hook without the receive path validating them.  Lo=
cate
> >> the transport header from the network header instead of relying on
> >> skb_transport_offset(), which is not guaranteed to point at the transp=
ort
> >> header.  For IPv4, a non-first fragment or an unreadable transport hea=
der
> >> logs unknown ports; protocols without ports are unaffected.  For IPv6,=
 a
> >> non-first fragment leaves proto at IPPROTO_FRAGMENT (44) and a negativ=
e
> >> offset from ipv6_skip_exthdr() means the extension header chain cannot=
 be
> >> parsed; in both cases the transport header is not available, so keep t=
he
> >> addresses and protocol and do not log ports.
> >>
> >> Both callers ignore the return value (net/netfilter/nft_log.c and
> >> net/netfilter/xt_AUDIT.c), so make the helper return void instead of
> >> inventing error codes for a value nobody consumes.
> >>
> >> A packet whose network header cannot be read now logs:
> >>
> >>   before: mark=3D0x0
> >>   after:  mark=3D0x0 saddr=3D? daddr=3D? proto=3D-1
> > [...]
> >> diff --git a/kernel/audit.c b/kernel/audit.c
> >> index 631d6d4a23cf..c5997077a46b 100644
> >> --- a/kernel/audit.c
> >> +++ b/kernel/audit.c
> >> @@ -2511,8 +2511,8 @@ void audit_log_path_denied(int type, const char =
*operation)
> >>      audit_log_end(ab);
> >>  }
> >>
> >> -int audit_log_nf_skb(struct audit_buffer *ab,
> >> -                 const struct sk_buff *skb, u8 nfproto)
> >> +void audit_log_nf_skb(struct audit_buffer *ab,
> >> +                  const struct sk_buff *skb, u8 nfproto)
> >>  {
> >>      /* find the IP protocol in the case of NFPROTO_BRIDGE */
> >>      if (nfproto =3D=3D NFPROTO_BRIDGE) {
> >> @@ -2532,24 +2532,32 @@ int audit_log_nf_skb(struct audit_buffer *ab,
> >>      case NFPROTO_IPV4: {
> >>              struct iphdr iph;
> >>              const struct iphdr *ih;
> >> +            int thoff;
> >> +            bool frag;
> >>
> >>              ih =3D skb_header_pointer(skb, skb_network_offset(skb),
> >>                                      sizeof(iph), &iph);
> >>              if (!ih)
> >> -                    return -ENOMEM;
> >> +                    goto unknown_proto;
> >> +            if (ih->version !=3D 4 || ih->ihl < 5)
> >> +                    goto unknown_proto;
> >> +
> >> +            thoff =3D skb_network_offset(skb) + ih->ihl * 4;
> >> +            frag =3D ntohs(ih->frag_off) & IP_OFFSET;
> >
> > Are we going to add all these validations everywhere in the code?
> >
> > So we will have to validate that the IPv4 header is well-formed over
> > and over again?
>
> The version/ihl checks were added to handle malformed headers seen by
> bridge hooks. Should we drop these checks, or move the validation into a
> common helper as Florian suggested?

From an audit perspective it would be nice if we could simply call a
network helper that would let us know if the packet is properly formed
or garbage.  I would think the netdev folks would prefer that as well,
but one never knows.  You haven't gotten any definitive feedback on
this, so you might consider putting together a small RFC patch with
some suitable helpers and sending it to netdev/netfilter-devel (please
CC me too) to see if there is any interest.

> For normal packets, I think we should keep the fixes for non-first
> fragments and transport offset calculation, since those are unrelated to
> malformed headers.

I imagine that you could make a helper to report if the skb is
fragmented.  It could return a simple boolean flag and I think it
should only be a single line ... ?

--=20
paul-moore.com
