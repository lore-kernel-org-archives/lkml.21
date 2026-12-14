Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233422;
	b=CzN9CfUgJQoMIRaaHWnuBSlkYOF5d185sR3eadqstCu4Z5W8/pzoO9vNIJH4ucHxwpTj
	 gwQLIK/hHG0y9H1zS7C5HXIsubGlBxL+x81jaUQ355dx3I26OV/ko6cUxztx0L4jUD6fs
	 oQSSUY0bI/5e/9thRs8LvK1TkS1pV2hCdRfxZ+h5dvKRxmTjuvja79YErYYVT4i0ZdErL
	 uNrLhXY7RjXnVEd8lmToqZeJ9Dv0xIvhhjIxL8YPSKna6jRfdM3KAfhco+1omPchaTHTH
	 13cqSMEEwNqhVI6sZypoNVYCGwgwGFkobAihG7k0WfNCuo2VgWoezdxPz5zHAh88yww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
	b=Q+3SHrjZTbfvVxvFTYJvVArVcTswMeBIoxK9ba057hRnFiIQ0caqcYVmy6Cc3hagdReS
	 HHSuglS2lZfeFur66za2s68h3PMv7QtDKiUIuTGPnJ42YULEn2g04iRmbJrhneboYV3ED
	 NqhIv8eJpXAujoP8dHN9x2bxD30wI7VlPPFs0QqH5pLHm++grmk7YPTAr0QHHIuSJfXdp
	 ho7pur7IDsGlbNgVpC8PdCklzZgzlZM6d5+0ahCns7GtLmKgXMoEuzVDjejWuSBpPP2FX
	 HVaUpo+7FjJBuh+byB1LYFvSHut8RlJ0F6hxdBHbFujKphvTuo9TAuKp4O8RqTqTnrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="MczlOZr/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41137606BD12
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41137606BD12
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MczlOZr/
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ca0025c1so549358666b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:30:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797233419; cv=none;
        d=google.com; s=arc-20260327;
        b=ABjaD5wne9ImWjbiBT85iJFaUULsDRjNBRWTzIfBlYtx5cphFpd3PS7Q0tDqMvT39c
         Ij66sp3CBpPY9F6VNzKlxhgm00f4yuIgs0NXW/srCwfol3XQJk0xAlARtdsSyCBgqwpr
         +BbZslui0+2EvkBKbeddTDspe0G1cclXX9osld9yV659z9cDNvvjhAigKyQCVvL+NmE6
         Kb/iSuuopDytFD+jwQcBqKO1KPLlRYaVYNXijz+2uPFSQ0OFTdEp+TbtwLn4pPX3Ffs4
         LoUS9qhzUiRgXY1Kch36lqfSh7qCpbjHZyHyKU4mQxKg7b0uJYswtud6HedKKDDynZfZ
         hhew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        fh=PWcjrav/z5LSQJ5dbMDb17vznR5jzEydLSrPxJkyzI0=;
        b=bHm9SSjoMAi5wB3p0f5bqbC4RyAveBnTVWmWVtTVR0eMT4xGnPWnFkutXNuicK2sK+
         sS9gRupjIiels1QURAmRjOrylWuDEhGfHTJO68xXQOvIgMzUdTnwB/slOhj/8viioEhY
         89R7vhSqNdrnM8p4rXm2v4/jaf9iuZfWtFSD1EROIEghr9eoGKCjCJ/pdGFNR0Sj75lt
         w8pxH36hVbf7K90BBsVcI4zjzxZupaZx6Fve3OSN9qDkvNnt/x9enD2pRV0p9Ljs0/Qq
         fU1UVQIhPW3TVxZitZf5wDcQuxg/213DkMcJjIin6+NeC0FUo3vg2N3npflyGO2DhEwy
         thWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797233419; x=1797838219; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        b=MczlOZr/wRYTRo1M+vMkN8//oy7AdmjJiz8zOT5LO4Lm2qfHTKXbqpHdwNSXf/To42
         +2U1/5rGgP0vcafYCwtZECulLyzzlzISjQoIfqJ37MQBXWTJH73gnHcJ/t4IVFrbeapj
         Gw0Ie/EvN9lwbmrcYKfW3mtbgz1Y99MifpaFwIfyDDffCiVZKD+b3pZ/hS+wVrErccKL
         k4FFBXS7ajEk6glkiQkv/cutIU6zchSSjk6Z8BFwvDOttL5ps3l0QHnd5kXpYvuegmFT
         tlQKUmgszQneP9a8Z7OU7n/10FGmhkvkS74DmJrGKQrtJuFr0woTaT2jlf/VwvLLXJBQ
         V23A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233419; x=1797838219;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        b=L9qNoZstAEgUCqDh+9Gk9Dl05gLYGXNK93kDXpVJH8erv5QCNwgX2xcMubPLaaEp9k
         AqYA2jjIxB/faO8hn+n+6GqcZd/CqJpBcAxy93az2It2y6m85xNFIv0BfuJ399H+ZkB3
         GcRFRmZoe7+NxXEi9no0mTbHWv105Cxr+pNSyULd4/M4mn9q+7DBDeOjaFuhk5L0kwyI
         +5X+O3lvBQW+09oqdoKWEsLde4fHiw6p/EC+FxYDSUeiRX5Y4o+iGc/dv8moFLCVeaSs
         k/92wt/gtTYmMzziGavHDV5YC/5Fd6jEtSBjYYwFxo0VNcHcW0ezQILmcUGGyaerolb3
         m0FQ==
X-Forwarded-Encrypted: i=1; AL+hErGQVq4Rnq47x1EiKx7230bgNAiU4mNHHy90sE59ilgrTog6oOVSfnbPNO2hToKZkBy1VUnwDSEqTX6fk7w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Wo8vrygXNRn7tzqT3cbMShae+hS5gfdRNeAf2Fat0HeWW/2Zx
	FYicvfKHHmQ/31J25KYRAjYpLcBb84qmXUQYzQqWIHmaPdEQ08AW2d4aO57wxunhhAYJ3Y4G7bq
	w/3Ip+WlIQC16GxwiuRUElwCc9HHU+U2UrkQeJjmQ3Q==
X-Gm-Gg: AZFdTZf+Xe/fX1jJ3+PH3kElmAN2FEVHxinq5LoIeX0t+uesGfpRPs/l/yPfuC4/iZU
	43UJN8kqnKj9ZlkcxV88cORGCr+dBAeBeHxSuRMCfb7t2WQ2+CZ4FSO9y8z88A/Kp3orc5kxfsH
	bfh3iswDtLJK7FSoWcSv4woLoOAQblbhw2qRx/cPOSfpkdt49lzqe5pwv9+Q7QZw3USzDIXHUzx
	lGbLAcCGXlYpXWO4EOv+tj43/U9U9tw9hxcBNvtz2au7b1fcVXsJ2PDD5Y6/b4SL/AkOZ7BDC2v
	4pPquKMZ5E82RQJm3Hy+SUbq7VQHziM1T624VuOmd8dY+rXocVs0q0CnGreiPXNfDW+pPu/8HPA
	ze5dyYuJU8vEaTNYFj9l485VzNVfJ1nBcZQkc5uNtzIhbcjtG80s4kRfjlXkpp4cMYcXq5X+uxC
	l+cryKs4iEjyLtGESQM9aJbmGB4Uc=
X-Received: by 2002:a17:907:3e8b:b0:c55:a0c9:740f with SMTP id
 a640c23a62f3a-c55f39b6db1mr288343266b.40.1797233419580; Sun, 13 Dec 2026
 23:30:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
 <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com> <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
In-Reply-To: <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 08:30:07 +0100
X-Gm-Features: Aa3M54rtJDO8_gm1HmDPqzHJiMh0pzekpc7DLCu3QBfk3RJQbLLXYh7ulQbRans
Message-ID: <CAOJNxR+ruQa-H4WVY_sXVHgrfhyhj0XN3Oq9Q_bdzmjKZxuPAw@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

You can wait for Alex's update on this and then do it together then.

Thanks
- Xiubo

On Mon, 14 Dec 2026 at 08:06, Anh Nguyen Hoang <anhnh.4work@gmail.com> wrote:
>
> On Mon, 14 Dec 2026 07:19:22 +0100, Xiubo Li wrote:
> > So what reaches user space is mostly a kernel pointer; it may be
> > worth saying so in the changelog.
>
> Thanks for testing. That should be in the changelog, and since the code
> wouldn't change, it can be added when applying. I'll send a v3 with
> that sentence and your tags only if you want one.
>
> Anh
