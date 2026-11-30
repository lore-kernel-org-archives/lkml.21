Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066828;
	b=PP9gIOFqntF/sahgykSkSNLignKXvh9ng8+uoTfgTuB/p47XO+c1689xnprbRqIuQm9s
	 Ds85afF2QsHZt/EpuqX1Lj+RgwEnE5lZ8Ys//KFOknbYdKxn0fvJiJOMOUefVpVjHtob/
	 dnWc5LdqHXedN9GwnP24/13GIOHeCuFfPnyhu7Cbi4onNgH0RJsb8ENYzTKhVGYbX25H2
	 ShDje4ckI6Dr+T0VcX6v/vjMgdMRR7lQCSJySZoJvLxscnnMYB0LjtcjUHUyz1ufTHRDR
	 cpDoTC9QD7ia4GUL0K1CqyXHOh//R9VnEjdb2NZYHJ/DtCAcwlWX5fDzphPTE26xZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066828;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=SNkhNvPNnNE11MLc4dlOENF23/f6RBYEER5CRZsAHdU=;
	b=yVbgPH4xPtZJF535fuqO1A+BSELkm0cYmEAwmtU2IIXhJU7rZXJWq0rgoQ5dw1v3RGlG
	 uuJYloGA2rOAAmWuia+6b2qXVtwot8LCargGKty6yEWK/LcfMYBWvxCL/HZVfO5frFTKg
	 QCzOOyJ09+cPVR0jRNLnOXSc7iLTJ8hRspsuDa1C7m0T7/tpWO4V180oDo7OhBqXdXNHw
	 f+Ogi0o4nMZGvzGh6BwfTdIPLkaNGy3UWu0okZW56Ed+i/ELAnmm2vLSrjL45xpL5HeqL
	 t0O48Im2F5hNqiiw0a54jfbhptouL4F+2U8Ns2GOQJM7nfEPmJ+grLDOKepFQ/S58OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=RCr7lUZV;
	arc=none smtp.remote-ip=66.163.187.32
Received: from sonic308-9.consmr.mail.ne1.yahoo.com (sonic308-9.consmr.mail.ne1.yahoo.com [66.163.187.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75B5606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=RCr7lUZV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796066826; bh=SNkhNvPNnNE11MLc4dlOENF23/f6RBYEER5CRZsAHdU=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=RCr7lUZVf4p83VFRLDiZB5bhubqnjIWSpoiW/MA5L3MQnYTou8npyTiYiTpKqdH8DhXcfaGehFQDDZ8qB2jIgvrm7AZl8ML0NPdWm/6tHQFXhgQQtXBuv2WejlRMSo+fQECh8/wXtK4U4TbBZeH9LLs0OxXyLeJ99mT/aoQae0V+QiQmB4y8jhdlk4fpnH2ptaafboFjB2a3wn7TeA7Nm//VVu8+Yy8geqWaDnvsxIfYU32za27jwmTE9pcsHlOIUaAk/6qC+I/kZHr+qMNqR0i8ry0viEgBdpzsOVLob5Yh1oUHN59FUl/HLTUNhQcKmQywoR7KXv62W3TBcmuPmw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796066826; bh=uBj7PZyfRcefKnJoh0BUVKjAkJCz459DgDL/HfusEW4=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=WzeB4+dChSApOR41+q5DBWV32Spn7pjfLfZCxzZCG8cLoUII05DSbZdxRMjyVD9QVcJjnCDpI6fk9/ZeZeRUr6KQ4OXqK3ktHZxUJUYyZscRHrov5MtN6NOdTB8kHSL58hreK2Ve6Chhy1w6Xu1w9qVdMGdSUIqkXVCfGtC86RLmBj/ZkTWKE4q7etYFOvsXTiJ4+YdtlYUEHZuFSvQCFqBQYNGlW/XG7QsgOapqNh9OYjZEcdueE9xl9kHbRauJLvXn2ohYvPH7+YjBaLddLklU2ldJGO57cxVtQrJt+1BheYJc0XwaNBtEQewjz61Hzq9bhynxSzl4sTsYVDHphQ==
X-YMail-OSG: _uW1_1gVM1ki_IF1kGLGUV1QMV_MQNRPkSKE1cuUnMh52KB7nc.gcE7Y36ImXpu
 Ff4G9Kznqipw2WOd.Wzh77jbO26C485FvYzW3346UQW6BXZAsSKvx.EZm05JZxyR6L8ShSPA5Cbw
 vBc0IwSmVuhK4PbLgZRApqQUsbXU4jER0e6CAZJBU8dBeJLiRsF8LFUU1cJEpiUOU6TpS4URKRnH
 yQbtlAJhtKNNuVjCfJvOUNDuM391iXKq0wlHdI.FrOIAsIpkM6.gRCBZI5JYU0UEbsfocaPCHznQ
 bZzNO_AlB5qX5zm9wSEvzzFL8bkdsoom9SXuIqOsicPY_KOPdCzKe0UOvuWYDBrsttH0Oq16Wo3G
 6s169zzdj_aWLn9GgZasZ1Smm6uGgKV1h7VVHoUUpPAfOnGCmzY_QqlzBvbcWjGGA84gq_lhpcww
 xafBxENV3R8usMrd8mIt0WLPFqzmUhDg8spN8QD1ZxfuxPG3nVA6lS5ooI86vXWOjqGrDFaB1snr
 mHiMvMMURSvdlQuYi9rqa2UZJ1OF90UjF2A1yh50aPuWjTN_23r_J9iHKVkdZJGcmjlp0Yaqdx6d
 BIq.1o6yBQoy_G1dRhEHKpuQnWMvAlsMYB3l9RItpYM7jWwAJ7_nYGcp9K2fjqmweq2nzwziMdNj
 LC2w7WwJS49p4s0ZSBnZbd52niny__3_h.I41Fo.lH6FrL4Q04gSN3d3wt0Hd88ovknH3cBgqEKD
 .Kae1PEae5XiaRXzi680.muhPc4LUgWttlOJMA3bMZowsVtsIWavmMSc2lfwlDm.tFOb16FkWEkn
 JE2aj37JydsOekmkI0CP7if4lStfl1WC3Nx526Ep.O6HtF24DTj7HLnMcBcWIV7SqLc8vUv_t71S
 WCEF9XVsDJxFCxMpkXqnDldRIGkeNbDvcoWYsKfODSf.6RveCst2dPqYz0PLkUxhK.7qhrmp_sXy
 jnSMwmTr2.nkXu7KFpM4FRh9MnTAlWzsuTRmlav8DvO.fICuXzpV2gLZnZ358nF65pciXMm4uFt2
 hw67GkufFKdC8xLlE3cl09zqtHj_SY7kc2x27SwtnUXddsuCehcZnMEzuw5ftJx3rP9MrOxs2Q2r
 3059E7Z0lXfAkC_h5UN4CwSjqBwxpmf4Ct5eZQqHoqFUsf39YJkREhiGUZWPE1RRS1jPYkc4k76x
 grjJgZYKcz2MVzZpkIJ.5TlAnKtlZ3rn04f0oKpoATnSd3xAfB66Yc3OyqZHltU25Dr4_RGEPKPA
 n5PyPaLQl.RsOJ6e1QohXSCBoc8bzbEn1dstKnWPJub5UTnyJpFme1oQULGZJrL_AvGnbWcmY_Tj
 LqTCsuR.F4Lj2inm1tJ.pPmjcw_LI50BtGKn9VZwSdfIVwHxSEpjHC.Yf.rF4Nc9WBTBEihdP8g4
 GNmgjlth7bZ0ENmglBl_cgzRsfDOHbFjdpkDriVZDP7EIYEOCxbMgQqy8WxAV306.3KwN9KlgBdb
 r.RHEy.tJbSsdIIu6_g34IdipRBeb37LUUmo8L4pmEsve9mLFm_M8VublYfOGzkVVkR1ou3KpCPx
 C5CmiFeYjNK6sGI8T4NMWyFVb_afFCe_4SMgTaGCyb847DjJ7ME3tVMGf2Li6p78Ryn75XGjHFFz
 T9GnVUt8zZuCeJWAo0Lhcqjb.NEmDgeneCozlUhGIq5v.ZCHBDLA1kSYw5PlVTrfkrF6tu39IFuX
 vtvxu48aSHOrqbDCagOROhi2LHi6pwAywrPe1mXiSgJcALzshwV8vED0iT1PZoG9BvqBJXD2KfBg
 LteyptZq4WN8pOBRHzvxQ6dDZszUmsTytlmxz6LPl1bmBnunlHia7u3CTwUFAxlN1LUUEcXyg3Bn
 puGVD1S0oGgAQkKzf4daKOlPJ35Vd3XqF1LC.Ko9FpZHFj5ClD1151AZFVQLDRSW2ZkXkn44iDro
 W92o8tqo5imwbTjgXCCwdLWjxUe_TiY5jensh_X.0WLnHC7R2Qa1cKJdHigkKR6cPF1c8_eKkWW3
 .B9IQC7n0P3zfu3iZyg3l.saJAGyA3UpSgw9WaYd46puiXcTfs2DR9rTK2ZgoxjwR6s0T4gbDhGJ
 8bf5P.bLgRsP7idL3tfREeP9YeMeMo2iz1Sw6EaTOdlWM46j__zg4HXTFjZ6A7rOYyBwvFaPgIxb
 mOQqWGiGNsjSRhZ3viFDf6nttf6qWaEUgbYbXvj4x9dd4fBDLoOunLLMb9GYL1LB.xbCSbT2N6OR
 tsYWwqTTUJVGeWW9Zx2_SbCShIbJbmqMoRg0gu9xr55G64IySoNbMVEt9bGXZE7TG.nJSVrv7_RV
 ni7INSf6O8TGxCXshIXc-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 7c666573-e60e-44a6-a8e9-5b2445eacce1
Received: from sonic.gate.mail.ne1.yahoo.com by sonic308.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 19:27:06 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ea182d04e46f1a38662f3438087ccac2;
          Mon, 30 Nov 2026 19:27:00 +0000 (UTC)
Message-ID: <067018e4-c661-42a4-98f1-08caccd3c554@yahoo.com>
Date: Mon, 30 Nov 2026 20:26:56 +0100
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
Subject: Re: [PATCH net-next v16 07/15] net: dsa: realtek: rtl8365mb: set and
 get VLAN 4k for family D
To: netdev-bot+sashiko@kernel.org
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <388e3024-0731-4113-a25a-1e739d6a0c39@yahoo.com>
 <179605156446.3146.2067251065745661227@kernel.org>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <179605156446.3146.2067251065745661227@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

> > +	dsa_switch_for_each_user_port(dp, ds)
> > +		rtl83xx_port_fast_age(ds, dp->index);
> > +
> > +	return 0;
> 
> [Severity: Low]
> Can a failed flush go unnoticed here? The commit message says:
> 
>     After a successful switch-wide IVL_EN change, flush the dynamically
>     learned L2 entries on every user port, so that none learned with the
>     previous SVL/IVL key remains ... Such entries must not occupy LUT
>     slots or become visible again after a later toggle.
> 
> rtl83xx_port_fast_age() returns void. When l2_flush fails, it only logs
> the error:
[...]
> Should this path also flush the user ports? And should a flush failure
> be returned to the caller rather than only logged?

rtl83xx_port_fast_age() implements DSA's .port_fast_age callback, which
returns void by design across the DSA subsystem (any underlying bus/timeout
errors are logged internally). Additionally, if a flush error occurred after
all active 4K VLAN entries have already been updated, rolling back the
VLAN table state wouldn't reliably recover from it either. Keeping the
standard DSA fast-age helper here is intentional.
