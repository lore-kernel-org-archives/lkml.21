Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624983;
	b=k5NgwSlNeWwS89We1J+CYP48uOWunqDTiYv4EZIzrIf3uKJOftN3kU7ESfs9X9FKIqpP
	 dI171/z3ITefc9l2SfepVTQwQiAudg09nZS3qBIS6OSfIcSSD2RqydxAYk7XLkBcQhSdI
	 AjgXXbef2pOlWx+ipYXpRMKlThT9R1PHbY9wrzlG3eMVUZn5OeDCkte/n4Hi/41eciZ8c
	 GKgVeSSZUOF3Y+EIZk1qgw3toVlt+Fh0OO5EAm+pHj9piEG7ovz7pKVr0DCOIVg7k82yu
	 khLRJwCFaF4LvkbAeanm7EBjRYwfnLE90BSyNY41pRxvH4I9Ly6DoFecu55/fNPOjbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
	b=i7rCVJcLvuAsy7LfP17qpuw89CsXLT1MaBd8uWNm8OqGQoc6EE9A7PhDwhnFn1E3q1ks
	 37ez50DWVUiNf4dMabpmBhlhdQDTjcx9Ys7ZprTKnkHkKxBl4l1kPWrnyF2XwjOnSPouq
	 CSkPN+lXobFOAqagB0j+pEpIIx+0D8/RdbcMZ0aEBfgQlioUyNGKrftms/ryMKF6oeti9
	 r5IS7oimdnzoW3bMiyNM7uyj7WA73+BaW6Ynm2f7jFkdYcuwuE7FMYUAATL4gnL94UGn0
	 nsNbnMPkL4UrAPMjzQhKtJGH3CV94A8EH6lI+evrLfblWtR6aL1RjwJquL2NJhVbbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s78PJHuA;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA3B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s78PJHuA
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so59954105e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624981; x=1799229781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
        b=s78PJHuAIhKx54Y7X9MTKG3Mg/ac8nWWcHscUfGx6dY54hI/yM1pJKLpz37sq/k99G
         /eL1CJ8m1xH1QYOuBzB3lVscyKe9TkVjOruAXwbh9Ndj6/As5pVSyf6em7jfGwfkFrpx
         Ebaqy+kT6RGHKGnTjjLNZs0AynHfaPiEd0klsjiw4b4145IQRHJEPbpASFDLtXDPmOOB
         1I26CRaEh3maw3+CDw13KKAO/vLoSIW1oPtXZnmFiKlMSGBBGou/4pO2l1d/Uesh/8zd
         cU9fL/14MKGWyI7ncARolkbd33IVK2ucXMMl+y1HY2pmMsIO5DH9HmvCc0J+ZhKZoszj
         SyJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624981; x=1799229781;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eq41pfX9REHnOSrwidqGjzYHdJaevg4vYMUxBbtTwDs=;
        b=UcyedGu8QsW6WOe3/u0JxghFgsMtGaIV4Ceb9Zaz+hlOeK6Rj/Gt/MZVoLFD+JgP7L
         y28vvfKFvgP3ssm0xkJxrxyhNHd6W47U3XgySUHVDII77YlYiIov+bQapkguuxAtqzhj
         /SREO8vFMKvVoY8npCfQ465ImoVN4icJ+FxJ/DReE6rNIyi5ul62WAoXSpg+B14bYl0M
         goE7q2owM+kHrEt0Jzwtp4HnoPrN+a1cmVSA4Lxp9/d+Xod8QG/08mksHNXSAQqYhs+M
         iELna6goH1c/Nn4klSFNKx0LA42HtnkvValMionAMY/79dZGPfUDRHOT6OopndpkRjTN
         iesg==
X-Forwarded-Encrypted: i=1; AL+hErG5OQIiXixi9rvYRRAwKGFM43LhFQ0zqpD8oubdBMoOXwbxhTqrT3zMS+GHRkuMmZaxkmQBNTY6t4pZy8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVYGvolt1STflGfSBrEn7sIuOTbK23/vHFHgeTTuvVagxbhOe7
	22tkB+zCpqvho8eqgArADEkEClAbw0HxLNLOSeZ+MmDIFLZwspY+9CQN
X-Gm-Gg: AZFdTZfJKF4IfokOEmKsFVT797G6n5jTT9PU0jsZfqFyjvR1KFa5BiYMbNOq4ahkPY5
	ExiS1R+5KeXQM6Ux32a5W3qnpGCuUKnFgWqVkv1U8wG/DgYPH+8dh8MjID8pRlPFHa0aUysdSLs
	ssFUsNnVjcXA1KzyGXrJIxQaY6BLMd/VPmLFqHfWTu5sVTC0+b4WI2dTLaZsQSM+x2DYi4O9ctD
	w0Pehuyx2B+gsKnMxFa8XmtYGMrz/SflNiuErOj2w5t41aOQ/Bg0JrSIKypkbyz0N3pTbJq04Fg
	E6dJ/8fWV1hp9yXtWIT4rBOSx+8Pvltzo4/LAYOlJR57my/dFfn/9ReQ3dOlu8dZVwwZ/DwmQKL
	PyNI/IuSoT0xsKUr2zFLfbaCISdmHoyZF+UNPXxon+JJwz3dmlO8mnZ72WIgJ0l09VFuo5uK3LA
	/AqSRPr3p7JZonn0QgfJpWywYV22RvZZaJ4dAAmYulKg+wafcRR0qAn8ahFFlHBU7OMS0siG2gy
	7kCxtBTj5RiOamuMt5IagQaCu9t7NhMrdwlqlZQ2F/P08xJ/UBqmxe3eVgK77cnAWk198fdfgL3
	1qbLvKDTWKuMuaSY+l96jikVUPHUaJOA1b2+fXjys8d9Jz5BJnlMwu/H1LngzfmN1Vf+qZudyDD
	NZ8JKZGpuGtU=
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id 5b1f17b1804b1-4bdcf85c52fmr422224865e9.2.1798624980793;
        Wed, 30 Dec 2026 02:03:00 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm779880165e9.8.2026.12.30.02.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:03:00 -0800 (PST)
Date: Wed, 30 Dec 2026 10:02:54 +0000
From: David Laight <david.laight.linux@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: brianvv@google.com, brianvv.kernel@gmail.com,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 madhu.chittim@intel.com, joshua.a.hay@intel.com,
 linux-kernel@vger.kernel.org, decot@google.com, boolli@google.com,
 emil.s.tantilov@intel.com
Subject: Re: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
Message-ID: <20261230100254.0b176a3f@pumpkin>
In-Reply-To: <179805515025.179043.13007841585041018763@kernel.org>
References: <20261221194522.946791-1-brianvv@google.com>
	<179805515025.179043.13007841585041018763@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 19:45:50 +0000
netdev-bot+sashiko@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>=20
> - [Medium] The patch fixes one Tx completion consumer but leaves another
>   with the same hazard.
>=20
> --
>=20
> idpf: add read memory barrier when checking Tx completion descriptor
>=20
> This commit adds a dma_rmb() to idpf_tx_clean_complq(), placed right after
> the GEN bit check on the Tx completion descriptor. On weakly-ordered
> architectures, this stops qid, compl_type and q_head_compl_tag from being
> read before the GEN bit.
>=20
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/=
ethernet/intel/idpf/idpf_txrx.c
> > index aaa3ed3b744b5..5d43c68e866b8 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> > @@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_comp=
l_queue *complq, int budget,
> >  		if (idpf_queue_has(GEN_CHK, complq) !=3D gen)
> >  			break;
> > =20
> > +		/* Ensure no other fields are read until GEN bit is checked */
> > +		dma_rmb();
> > +
> >  		/* Find necessary info of TX queue to clean buffers */
> >  		rel_tx_qid =3D le16_get_bits(tx_desc->common.qid_comptype_gen,
> >  					   IDPF_TXD_COMPLQ_QID_M); =20
>=20
> [Severity: Medium]
> Does the XDP/XSK send queue completion path need the same fix?
>=20
> idpf_xdpsq_poll() in drivers/net/ethernet/intel/idpf/xdp.c reads the same
> struct idpf_splitq_4b_tx_compl_desc through idpf_xdp_parse_cqe(). There is
> no barrier on that path:
>=20
> drivers/net/ethernet/intel/idpf/xdp.c:idpf_xdp_parse_cqe() {
> #ifdef __LIBETH_WORD_ACCESS

Why is that testing __LIBETH_WORD_ACCESS?
It should just be testing __LITTLE_ENDIAN.

I'd also hazard a guess that using 16bit accesses is always faster.
Certainly for BE you either want:

	if (le16_to_cpu(desc->qid_comptype_gen) !=3D gen)
		return -ENODATA;
	barrier();
	return le16_to_cpu(desc->q_head_compl_tag.q_head);

or avoid the two reads by doing the correct byteswaps.

If the hardware guarantees to use a 32bit write I don't think you
need anything stronger than barrier().
Oh and current coding style requires READ_ONCE().

David

> 	val =3D *(const u32 *)desc;
> #else
> 	val =3D ((u32)le16_to_cpu(desc->q_head_compl_tag.q_head) << 16) |
> 	      le16_to_cpu(desc->qid_comptype_gen);
> #endif
> 	if (!!(val & IDPF_TXD_COMPLQ_GEN_M) !=3D gen)
> 		return -ENODATA;
> 	...
> 	return upper_16_bits(val);
> }
>=20
> On little-endian builds, include/net/libeth/xdp.h defines
> __LIBETH_WORD_ACCESS. A single u32 load then gets GEN and q_head from the
> same snapshot.
>=20
> On big-endian builds, the #else branch does two separate 16-bit loads.
> Nothing fixes their order: C does not specify which operand of | is
> evaluated first, and there is no dma_rmb().
>=20
> Suppose the device writes the descriptor between the two loads. Could the
> GEN check pass on the new qid_comptype_gen while q_head still holds the
> value from the previous ring lap?
>=20
> idpf_xdpsq_poll() turns that q_head into done_frames:
>=20
> 	ret =3D idpf_xdp_parse_cqe(&cq->comp_4b[ntc], gen);
> 	if (ret >=3D 0) {
> 		done_frames =3D ret > tx_ntc ? ret - tx_ntc :
> 					     ret + tx_cnt - tx_ntc;
>=20
> idpf_xdpsq_complete() then calls libeth_xdp_complete_tx() on that many
> tx_buf entries. idpf_xsksq_complete() reports them through
> xsk_tx_completed().
>=20
> If the stale head is too high, XDP buffers the device may still be reading
> get freed or reported complete. If it is too low, buffers that were alrea=
dy
> sent are never reclaimed. cq->next_to_clean also moves past the descripto=
r,
> so the correct head is never read again.
>=20
> The IDPF Kconfig entry has no endianness restriction. This branch can
> therefore be built on weakly-ordered big-endian targets such as BE
> powerpc64 or BE arm64.
>=20
> In the non-word-access branch, would it work to read qid_comptype_gen
> first, check GEN, call dma_rmb(), and only then read q_head?
>=20

