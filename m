Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214341;
	b=RQyXOsmqa/Lub5OCb4mz37tpUmlMLZH6VxWPSrkViL8Dh9rMIZBx4Iblyfe3ib9YXc9R
	 Jc+gSr3zvcWhPjvBcMOzyndr6Jvb0Eq16NDKnwhpfhwlnG7MGs4B5wTsqKwj7z+bT5svM
	 61wwbWlUcbPAml5gj3B+K4QgDKyUzdTL53ru8HcrGKcD4PV/77rXcmt3VCB9BWt8dOH5y
	 K9WZ8Tm/5w0TrfzjAUy18n+M40CKQG5ImyacYGjAUemoGnzTOhvHjDwkl70spmY0PCTLx
	 BQKanKnGgF+MzggVmu/jbeR/wONvU3SRrw354GNHe0ejywJvXvah6K9bSl+TIQACjyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214341;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
	b=1Tub6A0g3yI+PnCNbAMF0aDjaMTcjzQDSX6bsF7GP8ONVwC0CRtoWVnuvlrH+cDq9xlx
	 9cAejjRzM4LvELcLahhpaxJvmhxN2ZFzLF4pGOOfZPwg0Ttjw0Eg3k2+a/H6YiYFV6LjX
	 Mfw9ysEe2albCnCJLukqkUXTfs7NDBN7C8qOisiol785u5CVEwnjPo22Jz1HnIGNXurgC
	 VP/NFy046mSxdlVRigv4RKzmAa4py5B91Wq4q3G06SZAB3jhPAT5BM4umGfTETTH0aVKO
	 rxMzlDniDn6VsthAtUM3tAV4wD77yuxMWEotP18SfmaysvCIn0THmQG2rn69/dHaDTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RJVGDmor;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qt+2a1Rd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D69606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D69606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RJVGDmor;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qt+2a1Rd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796214339;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
	b=RJVGDmorOZSIxiPDvChD4olMlZkHcS4gYgO6sLyHZfbLXal6UxR4rlGTMFngdh5oLKyWOv
	Q/3LUE7f4XoItJmbAemHvhwF7loVQd19yxuQFKY+c+RZApwEPpQkEbQhA1QQIdIMeA5po7
	UvaQZCheC92G/OXaoubr8y9StDtac6o=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-35-KI8603IiMD-F8AqCz4yfpw-1; Wed, 2 Dec 2026 12:25:38 +0000
X-MC-Unique: KI8603IiMD-F8AqCz4yfpw-1
X-Mimecast-MFC-AGG-ID: KI8603IiMD-F8AqCz4yfpw_1796214337
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50b0de2139so898738066b.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796214337; cv=none;
        d=google.com; s=arc-20260327;
        b=spLr/uvrycqm/OsCsqfwd342PheWiDt4ciduqynAPH/smcQG0y2O2O9phAQX2OgQMT
         RkTJgjaZIwBEtf0my5KjVcQk2daABeiMg6hMOKGjp4M78gvoUUzaPfr3L1pnd1z2glfh
         L9OPuDAf4WqHuxcvyUsqUHCrlgz6ULrDqqZgUZLVRROBBYjyIHiWZemW375bDxbPXrcW
         q+72xIbpap/FkHsZQyxK9LXZanWlF7Lc7O5ukJN+KPt/1vSA9bgSGgQWEd1wRbne7T6b
         rebgii7LLMwMF57jsFOBh4+FSqdIuaVZTgWuAGAiXs9PR4aSUEMBwQHIXO37lV851Ofb
         XYhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
        fh=jGYyBo+n14UbOnL8xkQ2h9Q6VLWO1+QHxul2I32rsvk=;
        b=RunasWE7ru25vI442RPCFKAkiLACkXWTViHb9gjkBudhf76cKENj1h7ADiPKk7YDj3
         a5K5CEX9c1ypqmBnnObAYFRoqIN+1dkQtAelNIRuwmAxIDtWVdGUjF56mVuVC1zt6gwX
         cSzEc55F0yVfWABRh12S1fdIdreGH4hlCQxAxyUqKmi/ciuqR1dzoE0FL5Vpdtd+AnYH
         drUch8rHh3wPowgRRWJPgIr43JXdQtk5gWUxyAAdag2+5R9QN0hTN9SBGAe439Esz0zH
         xb7iuIbAv/RWNx7Fl7ZOTGKu43iG8Q9dvpHnwX1GMWyfM2C6bI6PuE8TkDTJaVy5ZphQ
         43Kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796214337; x=1796819137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
        b=Qt+2a1Rd7iqj1T++bYbmzCZmhu5BO3VVrNN4kqGQInZpAuvZtGHSzOC9XpGaQSLazD
         yD7NNtLkShKTf1z3Kpsm6tY3lrVNIHRU4L5vue1NsBblQiASpggWPvFS8OtXDNLCX6zv
         eR3DYgr6wMyB/H2x2XChQe6f4Clmtac8YHtlDTcozbb8s8YmMVdXTdbVROpkRHaoz+7s
         i89uyikHAYu0knSfU1h83T2G8p6LkqVfc8kkGvfe935fLhg/WcGfS+7w5/cwiZxuUwGH
         OWE0eYSYlcyD4ce6a1g8COb6E2wS7RQ7pKXlJcz9+5xoPg7CIQq2MOOK777vktJaRXuI
         6wEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214337; x=1796819137;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xlq+VLYf1Gx567wGOI2Hob2jF667GWQM+KLB9+voZEk=;
        b=kLkzy82noibl2AfeeOp+hQ2/iyY7892cqKLdsADXlEEtVJsh65WhSonNALZfryB3fh
         Ey1ome/XRgkiPoiLN/UAK4uaZMnbI9IkqaiBTo2g6dFYW1KI878WOYx4zPVOj7EBFUNu
         xZZBOV/43IvXJ5mNDzdm/7ZEAF+TZToMM+2Z7LFQKefZXx+f3gXyxQIt/tbKJ3VSqPGN
         1C7H7aMcYEc+A6jNN4an4xNelYIVLvM/qbGaZowKpY8Wm0uPs8yb7vg5ERYuTx1bIBae
         C7w+hqwBmoNICMU8SLtXBF8B0jaSVWke5gN1MuKaA/vOXt8wOJFEGjfEY5WqUdryfG/M
         sEOQ==
X-Forwarded-Encrypted: i=1; AL+hErGclRs7SRBGnM+4vTqg7Jhve6pwJN7RexZOI9gU+0Y8Db+ypbzuhH/dUVro0t720WrebpMmsJSK4BDdKdk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pzNTgjg1AfCFkhFRtqWrgNxwUec0SDnjmo+ZqIjkoUlRwe9wG
	W30KDNfG9D1UMad3TTP59/J+Dgj32xTLu4o1Ng6G9SO/jsxhKMHKYs5qIdj6XU5y+qkRXAVIU41
	LOPQCjhMNbdJ4yBZW6I/1y8Sj2SNXV0Jsl15ZSqQZnx2nL8+WNhoqpqxJgWQvrMJgQACpzeGq2s
	k/QAB9B8yojp/jezhZylnkr3RThsQYKqcETyJOyWVkJhIoxU0u
X-Gm-Gg: AZFdTZcVhFJkl3ay34pIZpv3BjiQEAOlKPj959vmgAR/N1WoEl3FUmn0fkC3ZjyQuex
	dOvN/Tb3+gT3zTu9wmzX5vBvdW1AKC1k/r8w+rH9FaLlkDHCgWSOS0JusI3ebnOlxrInkvKJPuv
	0fYPMk8ptTGVkeKYsk+1CK1VNLbrrtWZwtH3GxiqvxTfaIAln1HitRuqxNczB7xg6fvDJYejCmo
	wOxK8NYsDxJ5Vmd
X-Received: by 2002:a17:906:d0cc:b0:c50:48b8:22bf with SMTP id a640c23a62f3a-c513aad45e3mr2499887866b.36.1796214336757;
        Wed, 02 Dec 2026 04:25:36 -0800 (PST)
X-Received: by 2002:a17:906:d0cc:b0:c50:48b8:22bf with SMTP id
 a640c23a62f3a-c513aad45e3mr2499884266b.36.1796214336262; Wed, 02 Dec 2026
 04:25:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axAE9uEUKpfsus8Q@sirena.org.uk>
In-Reply-To: <axAE9uEUKpfsus8Q@sirena.org.uk>
From: Brian Masney <bmasney@redhat.com>
Date: Wed, 2 Dec 2026 07:25:24 -0500
X-Gm-Features: Aa3M54qKKuuXb1eW4XXzoz4zSNE_96Wy9FOqBKhRbCHMdY7dzTVRUpbeg6RNSwo
Message-ID: <CABx5tqJ=AOigmM1FXW1yn7mQVV0g2QpyQV+4z2EXDrzP4RE6Tw@mail.gmail.com>
Subject: Re: Missing signoff in the clk tree
To: Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-next@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ Angelo

On Wed, Dec 2, 2026 at 6:46=E2=80=AFAM Mark Brown <broonie@kernel.org> wrot=
e:
>
> Commits
>
>   6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_clk_clean=
up_pllfhs")
>   a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk_clk_re=
gister_pllfhs")
>   2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set/clr re=
gs")
>   4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops to mtk=
_pllfh_data")
>   7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/clr regs=
")
>   b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay definit=
ion")
>   efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off sequence=
s")
>   696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offsets")
>   e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related symbol na=
mes")
>   294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/base cl=
ocks and resets")
>   dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-binding=
s into MT8186")
>   833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-binding=
s into MT8186")
>   09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-binding=
s into MT8186")
>   3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 compatible=
s")
>   cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells' requi=
red for MT8195")
>   1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells' requi=
red for MT8192")
>   51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells' requi=
red for MT8186")
>   24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock IDs")
>   8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock IDs")
>   afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen IDs")
>   3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
>   dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
>   8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
>   336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask width")
>   351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask width")
>
> are missing a Signed-off-by from their committers

Hi Angelo,

Can you take care of fixing these and send an updated pull? I have a
clk-mediatek topic branch with just that pull from you and I can
easily rebase it.

Brian
