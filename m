Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798018576;
	b=3BXmKcK2nklCx8PXCbPw8/EkUdOBUiiYzURsHb4VJ51/Kz46n2nhpiH0j8AX2RuatVVM
	 l/X/4+6sGTUAnYHL6fu7ibQTXizVcvapQVjg2rgw6oi9MoYPb02gCi/sDRLjNF32gTXMJ
	 yeXD+OVDr2QPDe0iP08ZZK3V8IUcp+cdtra/mjm4Q13eeO7H4OWFu/xWUOE5Qy36+mca/
	 YJhOZzsA3BYVFav1HtjzKmlwihlxbxtxd0buWESEzTyat9PmRlngDgp9p3vbi5Ep4iFaO
	 aqDGy0UR4xlvkF7ZEk2hSMahg2JrK9gTbTPw7i4SCdHApF2iKELYlUOhdAt6lUVfW5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
	b=doxs9A1gbURJZ+l+RpAwxubOZsfq2ZcjI2UX7ebf2nTV852IYIgI7Us+RuLfB5zr0l3z
	 xfgHn/zt+hv451nRWxaans8ffH1E3lJzvylJfN2w7TSP7QKPQ1E6ydOyTSFLSbN0/g7hh
	 0jZn6CWBDziZbLv6Yq/awr8cJhE+gEfSa/H0+Lu6zH0+BS+gd1OFDq+5IUPC3AZiDewtc
	 0+OgMnNpfyEHST7WIiIoqVqpsHzniy3OFFt4MUaDP9VMXrk32249FA0LvmWHbsNfmcWo5
	 k5GoIG4e1OYpr2tlz0hKICfC7WJVetQxdlFpfdi5KgS2ZT/CaPcIEHW9g6yQZO6IzHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkHcIPqo;
	arc=fail smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C350B606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C350B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkHcIPqo
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b90fc39805so16166657b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:36:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018575; cv=none;
        d=google.com; s=arc-20260327;
        b=p5Pjee/yCBFBaVTdr385JpuMZDOexR5I943QKvCz1i73663ViVv1xRKZHIDXXUucPk
         Wk2guRCTgslvu5sQ1Mrl43LYUsulKTFOj5wrV6n6hZm0CrBfBNU4vZWZhiJmp3zKGc/T
         WaTnuMh0s/GfHamJOGyAgMmyqcviYQFtBLFEAYHFAq6yPtcB2v1FlKX6bbKa5DMcR9e2
         dWen/2/+EtaWgxaOUEbCIBveMIJ/Aypk55BBdoiSmC6RQgTjJORYEjyIQV2Spn9OI2z7
         1pzQa9tY9xmfZ6zGF8wSU3NqkDSQyxUKyspLbnZ81XuyZXyezVy0yqT71nlktq+sQtwz
         c1YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        fh=GJJX3TMikA+/AzegvITUJ4RNYx1Z/2jIQT05KQiYeTM=;
        b=foYBN7+OyBSVbNVBCV7N2Cb058+Q+emefXHak3oD37jLhlkJXVpxxkgAWFZtIgnmk2
         US53V6SuitEgNvr8K333AkJcHQLfJaJQh4sbltS1VC6U3TmgXujbGwpuZuewWSHUL9F+
         7lXG3tjamVFBpGAKtPtyy40IV2yIQvXvCPFZ914F6DB0y++d8X44+EFEan2UrS1VXeJS
         4b3SGxf4LkQ2km/xbSOrxOvVft1gQPd5318YL9pkaB8ogz5+QT+z64K+pWdrl/ROqN6A
         2Wqo2Ausg4UBnCoQU4k/mPEWcY9gyZuydPST/dpNitYsI6LhSkrB4Z/j+vvCI43PCyBq
         ncWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018575; x=1798623375; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        b=jkHcIPqoBu4b9uDZdp54x40SkM1EUiUZwYKwFY6OaOJAqqb2fwC+knEasJTeHRrk7B
         Y/vgxvNDaRCVAs1tAHqceSfMvZ2J6smDKeD+n0qPRaXbF2vNapLiwpUDO+kUXj6NTEb3
         cqhETLWr0bF5Hd6DXd3B9pd+NOuUitJb/gcdyYL98f95D3aD04bbucPoXzL3OlT8tis0
         RMZ1ZqKgFOiFG8VYratrdPmd+IzsH7vDFuW2/fNEuM0sUU2Bso3ad8mG4UALRBPWOYah
         0r3aIo8v9EwghPH2DbHSrizXm6b7crQLIEmUdDqN2BN/rd88ClrnPm/54LYtFttOdSm7
         zX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018575; x=1798623375;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=70R5j2VNBSxDOpr8uexIzrirSlISwB7LUaWdXrsOILo=;
        b=PmcPByFIoeiQAoppJTTtVpl4JolU8e1iRCL7UsKtFtDwhG2Ta1/1U75Mj18kQcW5Ug
         WlOnbzfWQgWQ/GO1pZDMd6ZN7uRR7YjLr5VzaTqsjcHTI3ec/bYHHvppmn7wBX5ifEAw
         WwtH6p3Pd2EFxs4VUESB7rWZHrNJ/xkN6JyzDinKRntTBMB0a1qFTYGsk+9vEhgI9jxX
         95ERnoglna7rMMPk+JUXKBwo5I1tnz4UKgqwD2xOEQDOVLfzHZW9Mv2qN+26rtFylozF
         HgD0aoYsR35lt3hONhWzK56VI+vxWWqxEUnMbzEMd/LhcUhmS4DL0YQpLRH8VV7/thfE
         zEYA==
X-Forwarded-Encrypted: i=1; AL+hErFLGeh20dCyUjND7UhDL56sS/zdzwjKUKsxBcpMSCLc84cf4R4bF/xB/AqAhDTV1cBTzsTI0cTOl6kUIIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxhrchvd6JKS+Yh/TfZqP3OIBa84MUL3RFVNF/VCFHVi+UhQH+
	oSiwob93GK3FLxWkFra+D3/OX0RtZQ4UBubIE3T4sinrrDFrttc0iwD633i2ET5Y6o/NOPq8rjO
	jvVighdg1BFDtxdRd7bXn6Ep+9NJpAXE=
X-Gm-Gg: AZFdTZfzNpMQSKzKcjq5ZQdb+71BW+BbN3I2bK5eupDSPy6JhhmZKYf/RPzlscYsTBM
	obmA/LFA5Jqv0lI7T7r2LlJwme0gy5XK38tNPZrl3QxPlAKctKzxbmffFy9JHEnu2LUiu1PqsrP
	dzUzaF+PGmjponif0+9cguwCHDokGlIIA9O+4gKMWKy/LLlCC+wVvnozhM+GHovsNTJqTazE2QM
	K5hdnvLxASrjui1Md8Fq/yMvTtVjNe6v/4EzHDX3qcaJweTfcnxTzkFZWgg9ND5OmFeO2C2UmO1
	WCxln2QZyFNbxVN6Olx8dZ2WVvSgoO/n5h60Ds9fdTFZdiz0ouP6PMJqcrlH8FmLyvXkjbMmJ1z
	kujDQD44+ShPq1lifDkJ3hK/MUjyRIthNkUTiPoZkPgWVamjJE18R1oPaB4KlMTHJlijbF3rw9P
	+wXL/o84wpipT4gPMTqg30MWaDoQ7Pen0kQ/6BB6JjrX8x7H/0iybXZRiSuP89cUw8MrLCqVFq+
	16J37G5XndavqnkSGaVGUVe9fgAfiFTyjyDIOv4wA==
X-Received: by 2002:a05:690e:1408:b0:681:ef45:b312 with SMTP id
 956f58d0204a3-6820eb5ee8emr1589971d50.38.1798018574594; Wed, 23 Dec 2026
 01:36:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 04:36:14 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179801612757.3287.5526043399293969789@kernel.org>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com> <179801612757.3287.5526043399293969789@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 23 Dec 2026 04:36:14 -0500
X-Gm-Features: Aa3M54pIDPJP4o0qTNH2vaWbX0o7qSp9z7a61t3CdYqXg6h3wsB40frI50RwKN4
Message-ID: <CAKb52USZtcRc-BPcrcpgWA2FFJCMGnjmv56fcq_QLu8dQt0AMg@mail.gmail.com>
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance PPE resource lifetimes
To: netdev-bot+sinfo@kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>, netdev@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi,

These findings came from LLM-assisted source-code review while preparing
the MT7620 PPE work. I have now compared two WE826-T2 RAM kernels with
the same test-only trace points for hash bucket allocation and release,
first with the three resource fixes reverted, then with them restored.

Without the fixes, both driver removal/rebind cycles left ppe0 in
debugfs and logged a duplicate directory on rebind. In each cycle
neither the old L2 bucket nor the cookie bucket was freed. With the
fixes, each was freed once during removal, ppe0 disappeared, and both
rebinds succeeded without the debugfs error. Network traffic resumed
in both kernels. This tests single-PPE cleanup, not multiple PPEs or
the total amount of leaked memory.

I also found that the allocation-failure rationale for patch 1/3 is
incorrect on the current kernel. Since 2d22ecf6db1c
("lib/rhashtable: guarantee initial hashtable allocation"),
rhashtable_init() retries initial allocation with __GFP_NOFAIL.
Its parameter checks cannot fail for mtk_flow_l2_ht_params as defined.
I will drop patch 1 from the next revision.

I will include the discovery method and the test scope in that revision.

Best regards,
Gleb


On Wed, 23 Dec 2026 08:55:27 +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
