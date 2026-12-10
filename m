Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796881822;
	b=Mg8VFcatBnooJVsVdE0VkpyJxDd7WC+1SlWmhhAtJ0bhC0h/ySB/RPNWRC1uSAtIsd3n
	 tsIcCvTE6tQzZBpZ72E5DDN7/C4MHZm29XHi1obvvnocuZYMRlRYznkASSlOpoR25TMuI
	 E8kZ5ENcd9iAPzd224bLZ0+LufguQaDDYv5IUZbTD79WF7+NHgG0UqOaRCUnsAktYiJl2
	 cWGbTHM6IqXekPhEaIg6gskI8Qi3BSvhvg84gYuqlvqEFjNRXhIvCL0wobgOmnjkksAaB
	 f9ptndDrXCJWLi7iK5qrzukHeUfyXCuHtqAhvIe9u5STIUPc4hL7kSswsSFVdMMjaHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YBnxIsZNRULluXe46OUqFtZBYuivRxy29xLQWAI5RiE=;
	b=0oiXUc4okKN6Y9pTYesMubYo+VJMzm/fT83obIZo1GKxtZP/wlfI2coHsnkYfno0U3B1
	 uJg/ugDPJcjyCpbaC+lJAqItFhG2MmHEu4UVkNdqHjWQC158t79UvPAiJve+1SXLrNR8W
	 +rxBi39qanuNGnu8tFjdksRwGX90Mgom8YOeHKrqTpsNA1aMSrFsS2JocGa7TAB4X8oow
	 /4KNuUjdrx2MwKN3WQRp7yX6hNM/ZuEU8QZ9XD9/eTbCauu1+zlXik4bCApo4HYG4jpqB
	 +yDtFRzqlabtpEyRfsc7MfYCgCcGsaXTsjSY9r35Gn4ox3r8cuyFHJB/DVc3AXriNUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoIJg+jh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404EB606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoIJg+jh
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so326237a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:50:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881821; cv=none;
        d=google.com; s=arc-20260327;
        b=RmDurO5mNLy0jCMjRLgXaYYpztjVRVv1VmLs/WLNFwAAteuCgM/DxR3SGqQH90GfpR
         HV+a80NTZ6iUA1jKpR4pblsgGqbTHP1Ew/cPXbScraBv2ocfaOf7PLksg1Ow6ZmcMkif
         d12F2ut0ospqQ2wvjjWt0CQHJNDfAL1ctpi0AIBxJGozOppid4o/YNsxgeoMMAWSIuz9
         zsz3G5nwH0Nf5jN+op05cWnkC1xan2sGjmcLIXdg9ANZqBR5xZcNW8PUkfDA2twWXD6b
         E9XspZbTrnKhw8RA9IApkCdvgbNytspuLsig1r1HJgrQRcLQ8I/PwMsC3dmlp2jgl0sr
         s6Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YBnxIsZNRULluXe46OUqFtZBYuivRxy29xLQWAI5RiE=;
        fh=nLjS4DB5RgAemb1bNBrl1kPff0hJ7DzyLzeQya+fYJo=;
        b=jCyaWR2K70jLJn/uq+oMyTp7ptxHSzlGzGB1RA7ooRML4yxUIOwwPNDuhKsNxFGcFk
         nnEfbjz2ZP1jBw+5VytxWIJMtPnSkpwkHlTIDLfHDnxTo10h3czaPEx3wH7mIA64NlKR
         ZNGEkRirHt12kFw+O9ami2V2aCfz8zf7keIBSQVa+oSpS8AlNZWDwf3qHkB7r5QdkWun
         kxNjsclkD1UqEr1uo6ql1SFr5nM1aIroKXcxJE+PtKBEhNGcZOrGedyuh/pH3floNz3v
         YcQNveA4tRVvsMAV6vcLwiGu9ecAJJvVbHFgTqtF4gJdX2X2vT4NMZveIX2IvghkGjRq
         P6Tg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881821; x=1797486621; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBnxIsZNRULluXe46OUqFtZBYuivRxy29xLQWAI5RiE=;
        b=JoIJg+jhY2fsSoN/bgePLZJxdvltT33YdClHKxbvo3sAudVkWhinb21CKVSnbq1hrg
         LWQZm9nxF04bM+JU+rLUS4MZRIzze/GZqyGj5nm/XLjoFpAj6LB7H0jGbhFGrFrTNadJ
         NYpdwEh9fqyARY1jaR879GRMRmIQqZZU/xNDR5QA6ltiSVYPH0WQ0of2zTvUKQX9KArr
         dUZGkTgCOwcjFUWrWrpwiUb3fMFn4bO7dtOCactWJVzNY2/BKHfit0Aqf76A4IJY71NC
         XtnOX+tWFuz6zuFPE41rs3KjYC/DSl69CaQl72TH7SzA0uOT2k17C941pUw2L7yEkaDZ
         hS5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881821; x=1797486621;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YBnxIsZNRULluXe46OUqFtZBYuivRxy29xLQWAI5RiE=;
        b=k7pKrEImQ2XaUuFxOd4ckLmIdA9daRWjYGuMHtzSxViQzmJ6f5Vh80zgBc++Zr26ID
         +ElF7wU0gCPz+K+hynmAF4UYdVIB8/fdhIuzatgmMllvGAexHEt8KwUOErEuNmthzsPm
         aV4znXME+eGEw9iHl1mIxQc7k/IUHUfAvRvmbZ2m5heq3aJamAS8M5KUvWhWq9WCoYOg
         H90lmyXOAsdvgCJzDAF+Hlaj1Pa5r/XX31Gj3e3e4Jrz/3O+1AI9UJWYjhcQpGesgAYE
         xd/936xrnKHaiyI1gCJAXOjx+QKSMjieMn7ZRu/UvEa31gzrBW+Lwv1bCw93JPmfmAGL
         tuRQ==
X-Forwarded-Encrypted: i=1; AL+hErF91Igszk9gfWlNj27P4gVempoKfakw2u5CnaFqIimwyaCrriik4g3ShZvaI/EPc9s+uBCtcHUocOlwrXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa0nhnBDmrcjHfB2IbcYM+vCZvVKLj4tmYdkYgTRSUBxCdbfcU
	uskBceggCrGLwj1/44qmrBymIosAg9jYPMt4k1NxCGrCIzp19p/VbO744bMkyyeFH1ogG8HXhVC
	mtUd9lcD9y6+6D5//6G6dm5IwMyBhCzE=
X-Gm-Gg: AZFdTZcVrnIy3wzeFw5xECtgSV3hJyW6baFBsPDrcCmCl5eHByb2awzuqYAa5NSZ/W3
	WCLHSjh3KqKrRJ6qICv5a65AJaooPzstoLKFlK51JX22BNd4vcGpMQdne8vshLQenQb4mjO8OQ3
	Z5yLEO5V6F1LaXXTAJDRkTSUCxIMNv99lwGt+nCKqRs1Vofxu4aF/1lUqlH0pgagPoPhGGBeWbc
	kv8REVzedI4+t4u0Jiyo4U1eR8SqE2eDKMQ8Em6nUbcESYWwUtoldi6BDyO8BZOcFT8n91bV2sZ
	sBYuz6dr4u46EwBz7c53RRBuogjIQ3VYNhv+5BjDq5GpdAga9PRxJr5zG5b4sFqX0189TLHsvdm
	c2k/pj19tkXj3TjKNeEhvYcMjbPEYdWd3sw96k1bRzP8ToUz6G+sLaPuHmYUCO8datCMYazM5JZ
	57J0WOIRDic5xDSQZvr9evdL/UiALC5wwlB48fENr3aiCr+FSt
X-Received: by 2002:a17:90b:4b8c:b0:3b8:70b2:456f with SMTP id
 98e67ed59e1d1-3b89cfe9e3amr1060462a91.29.1796881821603; Wed, 09 Dec 2026
 21:50:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133619.1215-1-phucduc.bui@gmail.com> <affdf41a-6d96-45a9-92ae-1269930a8cd0@amd.com>
In-Reply-To: <affdf41a-6d96-45a9-92ae-1269930a8cd0@amd.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Thu, 10 Dec 2026 12:50:09 +0700
X-Gm-Features: Aa3M54orkj98Vblvlh3jt4kIkT3V2nnQC4cjqw6zm5K_GMxWUEwRHry6ggF28KQ
Message-ID: <CAABR9nEToz2c10vkWH7Gcfj9tZ0RRyBgORcL1p1QQnm1+yJLDQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/10] ASoC: amd: Use devm_pm_runtime_enable()
To: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
Cc: Mark Brown <broonie@kernel.org>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Syed Saba Kareem <syed.sabakareem@amd.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, wangdicheng <wangdicheng@kylinos.cn>, 
	Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mukunda,

Thanks for the review!

> Minor nit: The redundant register writes in patches 03/10 and 07/10
> can be dropped. Otherwise, the series looks good to me.
>
> Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

I'll drop those register writes in the next revision. I don't have the
hardware to verify this, so I'll follow your suggestion. :)

Best regards,
Phuc
