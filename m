Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314996;
	b=FpORj8/TLfRFHDfl8LQB9ZPrlE4n+8N86V1EqQkgbmXK4qcCuIgjUnE0WnlyTTzJzu72
	 wRDF81B5nhrAnvgr5iPHZC/gbNMRrtWCF8JWeJ7vV70Oew4H16lEifRyL1PDC2cNtcSiG
	 M3NQ2hbmo39xZOgn26nbw5n1AJrXWDWP5Z6Zgk31hOZM+pHmtCPVl6iqWjqzMnCb+JKTH
	 +l7e6fbIlgxein2LX6QHmPSWWmbV+1w+dnHb/b4qkmlfuXaElBrjvcGBOSTLOYjcpRZle
	 oCuRyiMX9RwHNnRjQcIhUmumEuolrexnONGO/b3z/Z7wS0E0zSlYv2ZW4DYCFosLOpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314996;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
	b=paJr0WQp/7P9Yer7jTX5jZ8UYbx5w2qCp8645onI0Y7oNJftW0PyX2keVH4JhPVQdhfz
	 oNNWKncT6zmrvJVN1fcAbXqVjzE4odqw9D79Hnt5SfbCTsxlVeH4I0KGY1ApPBgd2kRQj
	 K7dghTW7b+poyH4YVne3gRX4TDoTsdjEgEkeHNlR+l7KMrm92C+QXh33Yi59XFIkn+Nbr
	 029zA97EyCM5U51lC+mlfjZ52srmdsYT5zqVuLZ+HWxX/vxWSNNq+L5E6damBV9UumOVs
	 PXzzsAQLXiXKMrs5XRz4hdhYVldh8hJzd2U4g4O/LLM+CQbXq3PiTb8dyJ3o0ojI4kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AS184E27;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TOOlzsjm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559B5606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AS184E27;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TOOlzsjm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796314995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
	b=AS184E27VBiD+hn3oefCV2RQ+TVdGE2fXNYoZfTzE+r6PBNz5N10xMppYwGL+2WB2y3tbk
	1WX7hjwZaMoSjH9f7ba5b41Xyn0UyClLUTIZ4j57fwzv1xA0E71anYZa0Db9ekS0Pk/3q3
	LVzs2i94Lwv7C3APLIvnjUMPR0t8t9Y=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-230-a_IXP9AIOneeRQPF_JyGIg-1; Thu, 3 Dec 2026 16:23:13 +0000
X-MC-Unique: a_IXP9AIOneeRQPF_JyGIg-1
X-Mimecast-MFC-AGG-ID: a_IXP9AIOneeRQPF_JyGIg_1796314992
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c504991a35eso2706266b.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:23:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796314992; cv=none;
        d=google.com; s=arc-20260327;
        b=LnfQjRl7jbrS5xq5lgfN/2rlqoSPGBcOQj/G2GUHVPrxlP/4wjFHeP9hAtczEl66HK
         nl+iXMnxonU60yNXSJB3KEsAkkW64XVPD1eOYcE52/AK+EaXYnQO7DJWC7i4n8liCqiR
         M/xC6xLrOEaN+xO40PWMIEKX4ztoE2LyGcQjBYh6vUNca7YYAi6AkpglUp2ZnhgmgJnJ
         a9BwWfeDZOoxHE+WBNfquEnvXUEK1LApNh+5R7a1dgcRSQehaTYYUkhCEsKWRt3j35sk
         k9igvacfZxguMmDUMhh1qBy+hzV62wmb/KofG4ZTFylJaxD5/b0TJZ9mnNi2aMjye2QE
         qvQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
        fh=vJzdcfqD9Hx6zZ7yOSsK7o4IjOkmE5WjxZrZTQvdRGA=;
        b=bOWQkSfshRuQBav6FfLb3s1SM8Bz9eaM6hyaB3zmoolw/BDKqnJ/A77VhJpOAGLtGx
         dLtPPk63jT4iivVD3bj7Z7o+r6kiymdRXYTH4bd+ZMhgxNsyNfdMSt6NiD1Cuo1687R+
         ZMm7AM3hW/Ux4l38Qg+crMo0azWBPYgbmemNm98rqQWVXSjhuHB3IFEhturxcHLYxwnX
         L/7bucDP+1beCfDhSsLeawPuA4Y3X7knlweLD3weIEPV3yd26wfy/raI+rihpzRdGkzc
         u9GlGhHVaChyKS71pyRP0wLGW5ORZDhZYLaKQMHYw9lUop/MUzMsXsuloTjlmNrDsulc
         LVdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796314992; x=1796919792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
        b=TOOlzsjmHpAkTIbQXge76zHv5wXes947qZOcr89cdjRYNTllJf3ThGIQepZdqxEKuV
         47V5YgSLtoXiKA+uo/q1NurC+yggKfBajc3lLwI25Xy5f7VV0TgCw056vchpylF8KfWL
         Wx/Yi2Ouz5mXrma+mdaWEcyZZQedT+1RxduAqkpK+v6KoffcsZgmu6imU/hF0X+No5nF
         KsXSx+iTv/ZABGynXj5hoyk/NNEheY+LuZ6iQ93Bd5r1CK3QABRWDCWdMPJmTobQuHQ/
         9VgQcN3eAfntTdDCLGbFbPkREYQPvu5aFO9XpqH/VMJkOkrDrWwGBUktLyfGsU0+tNnN
         aZPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314992; x=1796919792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HkfsfIu+r0fIH4L3hCwi2QvODSNvDD3tgSOuRW1NLsI=;
        b=K1nxOiBFjhbI3ywhQumlPh5y0mujSnlM/jTTBTnRwubu9HZ6wi8HUy9ZTcWDVzzBNr
         K7gn3WnrmwYC9DpdGbhHH0cwp809F1Tu7Q5wLy1mZOKpS/44v2B6HhNMj9SJQ54lFqnY
         iLRe9pgisqlaP/Ifmp5ZoEQt1Dk4om4BHSWmvQAIxuGhWhbo68UbVgJkwMAVPhX3BFje
         9EPMUXQ+B2MpTaVaWY3luwL8TRhPrn7Cqx6gIlgILeqD91OpylsxuIwqpMiJZcwgvnZ8
         in9Yp4mMsLWWcqg6RSnGRbpC88VAl8kJcwXYPTOQLtrQJ7F3YjSUn638GcomvcugUHZ3
         Sq0A==
X-Forwarded-Encrypted: i=1; AL+hErG/KEQKB1kG8JvhM/+r3K09M/Il6I8dO81DHrDa+gdkre6HLtq4MSWHW5uWjmzqweV/qhFikxn3s6/C5h8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AGJW5L8Un2qtc90/p21dk8q3oYkwmqZsVi7lyXmkNQQXatWXz
	4UTPHRNVl7X5dPNacHvA3wjx9hspLweeNUyi/6tN+soL+ZXcVWBBx0SJuxFNc/+07oc6LyemweX
	8jzwzrj46brhO+/QecO/hWYVA0mIGVoo3QaOpNisjxURbMxgyqyVs7pH6RIYDYI9Gj8f07hvFDY
	x2yGlhc5hooty/pKgiUtUb6ZRh4Ft7hYah7qJr5TjuLoJRlGwt
X-Gm-Gg: AZFdTZdWxjM7o0ExxsHBLUff4O6MCRPpFIUoXBQ76zhawh4+5HJyy/1Wj206mW1ZrPJ
	1Jt7FoCxCwpPz8DPzoeqTLMSvPLnizTgfqkks7mdnve7HXUfdyFyub0z39TIriXzYbWfRkrpZ1U
	QFTpb/UrV7IZw4CKupZcQPRnmBB+a2MzAcNHS9Zfs78uQgn+1MXfqT9Afq/2mPi1wtGY6b5S9tc
	+dGdDWr5KpGuLSa
X-Received: by 2002:a17:906:d54d:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c51cbded0bbmr2179315866b.17.1796314992018;
        Thu, 03 Dec 2026 08:23:12 -0800 (PST)
X-Received: by 2002:a17:906:d54d:b0:c51:cbde:cbd7 with SMTP id
 a640c23a62f3a-c51cbded0bbmr2179311866b.17.1796314991403; Thu, 03 Dec 2026
 08:23:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axAE9uEUKpfsus8Q@sirena.org.uk> <CABx5tqJ=AOigmM1FXW1yn7mQVV0g2QpyQV+4z2EXDrzP4RE6Tw@mail.gmail.com>
 <ebcbc945-20f1-4f32-ad33-7a3318187661@collabora.com>
In-Reply-To: <ebcbc945-20f1-4f32-ad33-7a3318187661@collabora.com>
From: Brian Masney <bmasney@redhat.com>
Date: Thu, 3 Dec 2026 11:22:58 -0500
X-Gm-Features: Aa3M54pe5uyeS591hF7CDE9c4rJSLI9L91_dJ03c6AOjW2e4f0tq1c7KQfDwjH4
Message-ID: <CABx5tqK2S2fcgBEonUEU0Y-_nih_jakwrmnH7SjFqFXbYmEiMA@mail.gmail.com>
Subject: Re: Missing signoff in the clk tree
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Mark Brown <broonie@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:03=E2=80=AFAM AngeloGioacchino Del Regno
<angelogioacchino.delregno@collabora.com> wrote:
> On 12/2/26 13:25, Brian Masney wrote:
> > On Wed, Dec 2, 2026 at 6:46=E2=80=AFAM Mark Brown <broonie@kernel.org> =
wrote:
> >>
> >> Commits
> >>
> >>    6fe7aa32b1063 ("clk: mediatek: pllfh: clear state data in mtk_clk_c=
leanup_pllfhs")
> >>    a3ef44f33667d ("clk: mediatek: Move fhctl_parse_dt call into mtk_cl=
k_register_pllfhs")
> >>    2def5260f4be1 ("clk: mediatek: pllfh: Add ops for PLLs using set/cl=
r regs")
> >>    4587b6170ea5f ("clk: mediatek: pllfh: Add configurable clock ops to=
 mtk_pllfh_data")
> >>    7cbf375f78def ("clk: mediatek: pll: Add ops for PLLs using set/clr =
regs")
> >>    b7285135ac890 ("clk: mediatek: pll: Add PLL stabilization delay def=
inition")
> >>    efa27fb633420 ("clk: mediatek: pll: Factorise pll power on/off sequ=
ences")
> >>    696eb5f8af066 ("clk: mediatek: pll: Add BAR reset register offsets"=
)
> >>    e998b6e82a481 ("clk: mediatek: Harmonize mtk_pll_fenc related symbo=
l names")
> >>    294637d60bc0d ("dt-bindings: clock: mediatek: Add MT8189 system/bas=
e clocks and resets")
> >>    dc3a6ae2eeab9 ("dt-bindings: clock: mediatek: regroup MT8195 dt-bin=
dings into MT8186")
> >>    833dc5fe7832f ("dt-bindings: clock: mediatek: regroup MT8192 dt-bin=
dings into MT8186")
> >>    09b156611b0a8 ("dt-bindings: clock: mediatek: regroup MT8188 dt-bin=
dings into MT8186")
> >>    3b372542144aa ("dt-bindings: clock: mediatek: reorder MT8186 compat=
ibles")
> >>    cb47a7976bb5e ("dt-bindings: clock: mediatek: Make '#clock-cells' r=
equired for MT8195")
> >>    1a2b86804febe ("dt-bindings: clock: mediatek: Make '#clock-cells' r=
equired for MT8192")
> >>    51928be3081a2 ("dt-bindings: clock: mediatek: Make '#clock-cells' r=
equired for MT8186")
> >>    24bf5189aadf3 ("clk: mediatek: Reserve missing MT8516 top clock IDs=
")
> >>    8779893558124 ("clk: mediatek: Reserve missing MT8196 MDP clock IDs=
")
> >>    afd8231b5a434 ("clk: mediatek: Reserve missing MT8173 topckgen IDs"=
)
> >>    3ccbdb37d10af ("clk: mediatek: Reserve missing MT8167 clock ID")
> >>    dbed26f4c4895 ("clk: mediatek: Fix MT6797 clock onecell IDs")
> >>    8dcfe9e6b3cc7 ("clk: mediatek: Fix MT6779 clock onecell IDs")
> >>    336f7db3af40c ("clk: mediatek: mt6795: fix the FHCTL DDS mask width=
")
> >>    351444cd006ef ("clk: mediatek: mt8173: fix the FHCTL DDS mask width=
")
> >>
> >> are missing a Signed-off-by from their committers
> >
> > Hi Angelo,
> >
> > Can you take care of fixing these and send an updated pull? I have a
> > clk-mediatek topic branch with just that pull from you and I can
> > easily rebase it.
> >
> > Brian
>
> Let me check what went wrong with those... I have no idea why my tooling =
didn't
> put my SoB tag in there. That's something to definitely fix on my side.
>
> Will update the pull right now.

I pulled in Angelo's updated pull, so things should be fixed up now
Mark. Thanks all.

Brian
