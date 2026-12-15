Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306746;
	b=O/t79zheIFSLtUSzxekRgQgv0e11bmcs71fw2iZIRwF6SD8jX98YZaQi4nHrsLRsNiGB
	 9unTim3Bi7dyO8UE3rGDjItr0tYxDukIRpDbbhdilRqXhhwccp583f9m7PNcLFopFzwwT
	 AIGo3CbSVnQyOFCfjmE4LcIwg1gqTGubLDoJnqLG9gGtS9c4Ly68PqYduUr0yE8PBMnDH
	 FmZmq4DpFCsILSaEaDuoUjKi3nD6OsvXChhgsVGehw30kn3oWixpBBePlp3R/J+jOsJmu
	 MWevC8nt1aqXc8+ozm9KhBirieB+Ct2aZiTMPQLyMaxrVAZSf6ntgIPSI9Wa4yGmoQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=f1VfZvRYMtYxWhDBBfh5wBmxf2KgqXNtJ+MdcLDctvw=;
	b=Ez8C2ylQEuEap4UpPYm1vN5zyCbBrojfJlO2YtTubXxeT7PMlTu8fVMCMDZtuNQYWtZH
	 0zyXFgI774YGWF7ne4ConJd0mrWprvpNGwfnJlk03OedDgpn1+S2NPTaEiBNawu7Xitvp
	 jy5ZI9X+ANkDwzAPD40S+R52ahbDy6JYLe1VqKsw/hUMTMWV+fLXhHz/YDS5afVUqZaFu
	 Uzwm4ImBq+ZHe3iWjgSk9WI2hoY58Ag2VdgP41RudUfl75rf+rhHHgCX0M8JUkaZv4rIX
	 Owm9HIvJbNG59uYmweB8CyczX0wvHRp0UovS4/0z4aI7otlDGNOkPkY8KYRjm38cZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IGCZ1rfH;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B94C606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B94C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IGCZ1rfH
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so27173985a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797306744; x=1797911544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f1VfZvRYMtYxWhDBBfh5wBmxf2KgqXNtJ+MdcLDctvw=;
        b=IGCZ1rfHNpS2a7T9VdgycCcky2zJedcCghVKQD5Gpo4QaPKjgU4Ey6UB+v+lkOaXtV
         uahz7e3wt1vQN2eDZmsWKp44/Z8tMDMXg3S0SM2xe620oxKgKv26bNmTc8Sdzqs4kq/+
         BKit+XHeAOAH1VsE2vUCA4zqfgSFppPPJP3C89r+x3yXLBBJWXBw/dVRxdWdQYPTygSe
         14bjqqRh5plzH68b3N8smCM942RWHMF54W64b5p63DDJOXP3DhAiD6fZehCt5OGpMGwR
         kPJGedWI/BI1E+VBIv1d9A7LzndfVSlN5gCOvHZxI/G2t64Cpq1VG0hm4mERonqZv3dc
         aubA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306744; x=1797911544;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f1VfZvRYMtYxWhDBBfh5wBmxf2KgqXNtJ+MdcLDctvw=;
        b=vX7vDdrFLFTEHJ6qgw5iwFM8a2DOLJ+7+pPLP2ZS6/9kGXRmw3YJODpvMEgJDLdaWy
         HV9FTGlyur+ZWd+fG6oHbk6dUur/Et5VuNbE0++qLEitdlwlk+8CVL+okchNUuCh6ryF
         LnBV0RKtPIhpWaOPPvtoozQNqUbER27t7hbGa6CH/aRpTnVqKDQ5BjpTH6dI/owcReh8
         iAC+HQxeIKe6nFP6bnYUhTFtczrN+fwfXTpZRgiIBu9WF1FZ6afzTFtGEMdGWK4ggfs2
         DJ9kEJ/OMpzOd5YMvwSgvhzrHP/lkambzg9cUkQ+nv5UpTXsgWzOl3eASDRwq1RphR93
         dwbw==
X-Forwarded-Encrypted: i=1; AL+hErEE810xDCKdbsK+7uz8p2MVsNLnRzrnvxeUNo/zj5ckPW3zwCTCnmnqRVRRmZrFzLSFUZEFb8wP7xcsjyg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fY8g8qLSZvDbQfPNsn9Ffv2znUDMB787DAA1eyR87qJ9vDmax
	txL/dosSZlX0W90bMdEh6M/sb8ylxlI3UIPOOumAnlRSrUwxCbc6na1FWru7FdgvJWnxv9FuPdy
	wpgpFSLVxKA==
X-Received: from qkgl20.prod.google.com ([2002:ae9:f014:0:b0:943:ff11:dd9f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:c44:b0:93f:31bb:e3c
 with SMTP id af79cd13be357-94caec471dbmr153766585a.68.1797306743807; Mon, 14
 Dec 2026 19:52:23 -0800 (PST)
Date: Mon, 14 Dec 2026 22:52:22 -0500
In-Reply-To: <DNHWAEEB964P.2T97L7ZV2UHEZ@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
 <179698941606.3148.4300978971225346464@kernel.org> <DNHWAEEB964P.2T97L7ZV2UHEZ@gmail.com>
Message-ID: <willemb.353fa43ef41f2@google.com>
Subject: Re: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS hash fields
From: Willem de Bruijn <willemb@google.com>
To: Daniel Zahka <daniel.zahka@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: alexanderduyck@fb.com, kuba@kernel.org, kernel-team@meta.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, pabeni@redhat.com, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, dimitri.daskalakis1@gmail.com, mohsin.bashr@gmail.com, 
	edumazet@kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, daskald@meta.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Daniel Zahka wrote:
> On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [Medium] mpnic: exact flow_hash check in mpnic_rss_write() drops L4
> >   hash type
> >
> > --
> >
> >> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net=
/ethernet/meta/mpnic/mpnic_rpc.c
> >> --- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
> >> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
> >> @@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash=
)
> >>  		en |=3D MPNIC_RSS_ENA_L4_SRC;
> >>  	if (flow_hash & RXH_L4_B_2_3)
> >>  		en |=3D MPNIC_RSS_ENA_L4_DST;
> >> +	if (flow_hash & RXH_IP6_FL)
> >> +		en |=3D MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
> >> =20
> >>  	return en;
> >>  }
> >>
> >
> > [Severity: Medium]
> > With this patch the user can configure supersets of the 4-tuple, for
> > example rx-flow-hash tcp6 sdfnl (l4_fields | RXH_IP6_FL), or the

This is intentionally accepted per commit f22cc6f766f8 ("net: ethtool:
support including Flow Label in the flow hash for RSS")

    Willem notes [1] that Flow Label is defined as identifying the flow
    and therefore including both the flow label _and_ the L4 header
    fields is not generally necessary. But it should not hurt so
    it's not explicitly prevented if the driver supports hashing
    on both at the same time.

> > 4-tuple plus RXH_L2DA. mpnic_rss_write() was not updated for that.
> > It still uses an exact comparison, flow_hash =3D=3D l4_fields, to decid=
e
> > whether to set the packet type bits in mpn->rss_l4_hash_mask. As soon
> > as the flow label or L2DA is added on top of the 4-tuple, the TCP/UDP
> > bits are dropped from the mask.
> >
> > mpnic_rx_hash() then reports the hash as PKT_HASH_TYPE_NONE, so
> > skb->l4_hash stays 0. Every skb_get_hash() user (RPS/RFS, fq,
> > fq_codel, tunnels, etc.) then throws away the hardware hash and
> > re-dissects and re-hashes each packet in software. There is no
> > correctness problem, but it is a silent performance regression. The
> > flow label case is the standard PLB setup that rss_flow_label.py
> > exercises, so it is not an exotic configuration.
> >
> > The software path already treats a flow label as enough for l4_hash
> > (see flow_keys_have_l4()), and other RXH_IP6_FL drivers keep
> > reporting L4 hashes in this case.
> >
> > Would checking (flow_hash & l4_fields) =3D=3D l4_fields in
> > mpnic_rss_write() be correct here? Or is there a hardware reason the
> > hash should not be reported as L4 when extra fields are mixed in?
>=20
> I went back and forth on this after local sashiko run. The way skbuff.h
> describes the l4_hash field made me go the route I did:
>=20
>     @l4_hash: indicate hash is a canonical 4-tuple hash over transport
>         ports.
>=20
>     PKT_HASH_TYPE_L4,  /* Input: src_IP, dst_IP, src_port, dst_port */
>=20
> However the way skb_get_hash() is implemented suggests that the l4 hash
> is less strict, and could perhaps not include the l4 ports at all if the
> ip6 flow label is present. I'll hold off on respinning for now.

Indeed, when it commes to hash entropy the flowlabel can been taken to
contain the L4 bits.

So IMHO the less strict interpretation holds. As indeed seen in
flow_keys_have_l4.

