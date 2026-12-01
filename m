Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127775;
	b=nX5m5JCgLbqFUYu6p/Qhl0eGKBKrduPZRVo8Jr0kulOS+rRTgLgJyKwvVlqtaSDJIFdJ
	 r6cd2zkKkZ+M957SVtu4oz8xPBj4AiOEW3dGJCCcKY7G1ygEB89cXI1n3nvA7K22FJxYB
	 U83hLVGbf1geh46zHycqmZZGKXlf6T8Eb8oyzCTL+D0kYA7+cNuNvsrag/5Lbs2z9de3M
	 V+XQm28YT7zJqLBOEo6m3JPNCwPPgRMj05bUcXAieD7900bDegdV8VKKnxmPLMPyNVTCT
	 7mUuEqo6HCEINErysuIJlkxz4baPXTuddKclUb7v+U4SEnHrLpPpMzb1uAJdUz1NO7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gJeHxsEyoROCcqKXMs8+rWAJxEkB8PmZRpViWbomfEA=;
	b=L8e96JePVjh4A36IVgjbZ01q1J2i+JIOu7SdChfYN5WGBCxkmznaQ90M51dN6jsVzEFA
	 o/4nc9Ny1QASPOjUFdXb+O3FGqdC587/zkpB9/11GmjVQsUWfYaX78MlrkMhTaCwBVHO7
	 d2HFm50DKT09NSvc5kEYpSyP01Uc2VLSnXCE3g31V4P++Ynlr5TDt8Ul1oqy3ZJ8cx4hO
	 QTzi9n5F6HrkS80zUUNWlW2zQQh9+Gwj7iCt3nqi5bNfTuYd7sfl/ltcEmfD0oahtMfUC
	 bzJi/67hLtYo+RbfV03v6qwY6fNQvGaSBeHbTlWoyNwaXIpS2Ai/xUX14IrrIXTRgkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1+lMTsn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2056606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2056606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j1+lMTsn
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so111094a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:22:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127773; cv=none;
        d=google.com; s=arc-20260327;
        b=eFmIawn8ksTTHRRtM3Qy10Hx26ENpwVxi51opim4C5+VkBs93LxKD+CoAb1NXp2WEq
         kD2QqOqExtxupcbTY0BAm492KXDwxC+eKX0byC+6n3YvBhwfG0bI4jbc2L9JFCjYzNVw
         Xulx5KQLEzRMceVnEb0+Ejy5iq29/yF2bemXXAkY9tfYxrHCjrLSSKjq4e1x1JamSOtN
         WJxJhlKfH0ZNqSETY5YSanb7YIlIyjxBCuCQn4XN7+rMR2akPDYarD8Ty8Wx12hCeeJU
         AF3OiQblKfJ3WySA9OYxiG3lgwYGdgDZ54KebCtTPHzvMbiPkGcnEr5cmaYH8Xskfcjs
         ixZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gJeHxsEyoROCcqKXMs8+rWAJxEkB8PmZRpViWbomfEA=;
        fh=GQATlBLnI177NjEUavEoNzjh9mTtfESHAM+KO/Imbds=;
        b=AkS9BtAS1c6hV1JQD30NNrPQ+eeINTk1zKeDyTJklpa2zvo//GG9tlkNhezBINPI3a
         vPomezRZqNnhbrPtzKlksgTjr4bew5KCECdmsQvOiYUS7uya0gSpVAGaPTK3RFgg4iZJ
         Df9TIpyG0G/kvx/G0jgxS6n6v2C3f5ag7AHwUTQ2zqMGJ/QRZlXefiFi7SgYlEVZPiVI
         Mb9neUbgSAGHSe1XpK5rvqRfP9d/oI/SOR5OyexoH/UartrwPMvsz6zPtcHDsFbI7AaL
         4zskjzCHpxyhPM0JdOKfZOpLZg959z0uyJyMvvk6lq4x9t8YTlavIC3vL2ECtTh2mwfV
         RUXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127773; x=1796732573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gJeHxsEyoROCcqKXMs8+rWAJxEkB8PmZRpViWbomfEA=;
        b=j1+lMTsnEpPjYZZ9UJ++MkCUeTFvvwbnN6nO5+kO/OH/7kMMzrRMW6LUcbX9KS3U30
         2F9xImNVPkPU7sx15abmkvXV2my0p29hdXctjiIIhfuH2ME7xNUE1qNrvhyzZ3e6EK6K
         JjkVtkaAeCWNWnbkiTU2TkrBVKioGsCdCeM/LLohVkYUvNVOR8aPuIKrZgJF8AsI8ZbW
         lcBNOv2PeKkLoSVkze8/P22W99mqwzIjkXZc8F58aQG8wJlSHGlDKFep4URyzsbNj/AR
         pM/zqa7B99nHfaiLiz48nsfcS38YX5OrAQx3i6oP+g0l8IZdYbXUgMm47RHrt1iEJBi/
         1NIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127773; x=1796732573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gJeHxsEyoROCcqKXMs8+rWAJxEkB8PmZRpViWbomfEA=;
        b=TTMcC6VSvJdN6ta3sIWtImezXhZMRyKNWgEM8yoC63qNd7MjR8d3qMAznh6k1Ufg8C
         TPbtqosJ1tcVrFQQ8EdTWmu12OlCKdhM5dqLRu5nkML+WdGhrTwEBvZAWH85exWam+77
         J3OY0fxMU70+s7OBgbUHC1Tcrp1A9PyDYsiHdzwWinNCMENOAECQwjj7xBJg0oCnrNSg
         FEM5/YbX8ksbj46qO+TDkgfyRyMg2Jcx5Fvhw5xnhXSXurN4HDn9Gz2U+bVJR4e9vUim
         uoZ88jMeo2t2NRYM7hYjmfgkfwgmv2mugxq2V9fN7zCBFXMM2WAuKY2X/mCerEz9eBFP
         jtLA==
X-Forwarded-Encrypted: i=1; AL+hErHLMj8Mr1AEoHm58IIpH1+e/au2LvtljnP+12zih+r9wfhxYL5sfhPMiIzW7pyHdcoxOtJVdnp23zy/1Xw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pG9+MHfJnBwRJbxD27RydXR1cb2tXLJUQIDARLEfK7TvNKcL3
	rztiJfOPONzXPK/lkKbAGTz1gB/w9BIz5j3LrILIh1NPicQ23xNFAyNT/tS8DE7vOedr2x4alaG
	2esrZeGT5QqmzLApHa/Ryj94yiHaYKnJ/Mx10XCwr
X-Gm-Gg: AZFdTZcUZaYrgWVne/hQoXoa0U0khJ3quGVIvvr+2gughEcAzO0XZ5e6kFBb1KuaI0t
	MJS7T09Dk1zOHgz5f2T6awwqGBYyltYMazjuqgkvBaisUqmmw+nA7ZLuzPjwO/JxNg0U19JzWOd
	s7LXGfvyXXgfM6YLK7C2QEiHhGGUrpbQ3cuvo3R2E9KAJyLztK5ntG4zHhgcj3G5IbiS07fHW9p
	2FaVn30XwWQcGJazTgpWUxharVE+aROUkjFho0TamuSHEXU7chD0CvI+itf6IucaZHZE0s1YnT7
	OeymfUyqDmshMIJ2xWtbdMfzME1B+R+I84YdVKX+BiH6NIok36uOzHV9lIFZgqL5A5pbWBFteFL
	8TBydy0rm1ja/e020qDQ5v2pPsVhM4QWrT1UE
X-Received: by 2002:a05:6402:4019:b0:6b8:a64c:7bae with SMTP id
 4fb4d7f45d1cf-6ba65b60300mr970340a12.6.1796127772649; Tue, 01 Dec 2026
 04:22:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130164628.3170884-1-smostafa@google.com> <20261130164628.3170884-2-smostafa@google.com>
 <aw6oAp4Q1Ca7Ww4W@8bytes.org> <aw6sQWcQUKEithht@google.com>
In-Reply-To: <aw6sQWcQUKEithht@google.com>
From: Mostafa Saleh <smostafa@google.com>
Date: Tue, 1 Dec 2026 14:22:40 +0200
X-Gm-Features: Aa3M54pl_Rpzb-_9M5FV4NOPvi1jiDEqK95toF9SVFQ40RBchyq3zlk_ZkGGNhU
Message-ID: <CAFgf54qgT2zU9RA-uKXQHphvpzyYUWfYoJmM5iks76RZ6MwBZQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] iommu: debug-pagealloc: Check map overflow in a phys_addr_t
To: =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, will@kernel.org, 
	robin.murphy@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:15=E2=80=AFPM Mostafa Saleh <smostafa@google.com> =
wrote:
>
> On Tue, Dec 01, 2026 at 11:57:45AM +0100, J=C3=B6rg R=C3=B6del wrote:
> > On Mon, Nov 30, 2026 at 04:46:27PM +0000, Mostafa Saleh wrote:
> > >  void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys=
, size_t size)
> > >  {
> > > -   size_t off, end;
> > > +   size_t off;
> > > +   phys_addr_t end;
> > >     size_t page_size =3D iommu_debug_page_size(domain);
> >
> > The __iommu_debug_update_iova() function has the same bug.
>
> Sorry I missed that, I will respin.
>

Looking into it, this case is slightly different,
__iommu_debug_update_iova() adds iova (unsigned long) and size
(size_t) into a size_t. All three have the same width.

We can change the end to =E2=80=9Cunsigned long=E2=80=9D for consistency bu=
t that
won=E2=80=99t change the behaviour.
Also, looking into other IOMMU code, overflow checks should use "size
-1" instead of "size" so that a range ending at the top of the address
space is not reported as an overflow.

I will fix that for v2.

Thanks,
Mostafa

> Thanks,
> Mostafa
>
> >
> > -Joerg
