Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978858;
	b=XOCvSGhmUwI+pmQL0RdjrvDcJeD+H+id1bBEG6ULKUCR1/3I+u+vcoI1Mdvu5H3sNhHg
	 e+2B+5Q06TPxKFaB6uGo0ahUSeqPBrtWKWv1VPrzCrT6KtfWR/sfjDTAZxIduIXQo6Ut9
	 Ci09e6MDjlTu1C04aVJvWgtia1Y1E1YvcFNSJMxdn1t0PBfYndOLUcg1m45KosNNpVxQX
	 IMfF8MOwwd8v2XoX/d7eMbf7sMyORdVAzElmUm0Pa6gyToUJrGl5x80NNnt8jjQgRpq4r
	 q++4EeLt9Fnl4YgUeHydVzAv0hd/kXFqVRFD/vgcrBFVOlj1U2isU1SFNPz/bOAK4HA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
	b=IwTtFXfBVd3QDAUtHdu2Lcnpgu7Z2lGD5Zji/vZJf93514kxwhQD48MMnRi2WZRgLdVc
	 Bhffo92xiDy8O2vJAILiXzKpVescig7P9OHtfSjva81LVVC0fU7Q2vUq6Hvy7eA1lbd5K
	 geKpD+H2YJIfMuDkRpjxdg2jlirQKj+CJuBRa1d0axah/Bzf0u0DAl4ZhNpHmk6IboglA
	 1veXrSsUspoFxvA+gqDIA1vHKLmm6ce/56TRVRp0wtg1k5Y4DsjP+fuWY8i1vJyvRHC9X
	 GT7Knp6/nFF6xOUyHHZFYrnLmbTtZ/h0+LgDySsLXbUoaluYf/tLwsb4MmJDSJr7Y1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIfTEoZh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C5A606A696
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C5A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIfTEoZh
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b51871c5c4so2788177b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:47:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796978857; cv=none;
        d=google.com; s=arc-20260327;
        b=p78SZcV2CDNSgLWcD573NNp3KNuP5olawNbo1k5t3bfJ0AM7/EuK8GdwU/RztG6XHS
         +aVe1CkrHGpe2RH3Nmn56zqEUswyaN1orzxJIdrRVfThBpGg95oD/ZjkuPL9Vo5wM1ge
         wWw0UIxrRmPakMzvsIZtQtRevyAWBOJZa7DmW9T9lHCaomsKzJjB14x9klR4nbLmy0XV
         Wm0g11rOCtg5rUDK0wkeSnO7RDc+LvnWo437jNw2Ekfn2w7cgMaOLkjrTP7Eu0x6M5fK
         bRqrl7ealo/KzjhQq6FgID6HnOpzvA5ZASM5Bq7hxils+bE0wgrsasDmGE4p7lt1zKzA
         RYnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        fh=usdWprz1LgViQN1NG0QQvh0QDG5ixMeAOqO60GXU064=;
        b=maCJMG/ylypYmjctKoqiIisSZqLXAGTGEU+c38hKJB9KWnzQy4p0hO3ULBeYN4guQK
         6wu52/ZV5D2pnaV+Q34fGXiCvGZCpNxEVgnvaCB1Z3cPME/E+iLItB4d+Xd7PydOD9sd
         G7J4sEtV4icKgderzMrCqOTESxMJJAVDv5DzC2kCSGlo21w8d54g9fKsHHqws2LsXJOg
         ydPdAMYIdUQNspOpjRuykedtb2tLqA8mf6p1JbMzF2C0/uPL503FRh3KPNDO3lYhT4BU
         5C7is2XoEqxfqv43/6gMZ50g3hKK1iX1ai3gth07EVkf4Au+AqHT8aLacMHO/UAfbwAb
         zGIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796978857; x=1797583657; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        b=JIfTEoZhkvU5O6y653BNVEaSWsUmyrrNaV4pL+c6u/sKBBYA7D+BeXS1mFxKjJyJa6
         LrT9DEDcZHdM3/My2d52exc6bDNBjG8afIFcJy17qBK06fNAfyc6RUhLbT/IEUcGgVBc
         Gr1KnUGBhUcApUGet7RliR9yYu/gXb4RlV/Tsss1EUfChfGlin2bEAh8ovsZpp9X0FrD
         0KW7skkW0YYNgT7ztTECaLexoSkc7fxWvmQ9BYdi/vNAwqc9rCnZTcgC84jB2jBwR1aS
         vLrMclKiwhMpdGAqgfSnoElxHVTqvsMHdO+ws4CG9kuv2J/2gemOhJA211V0/Z8Cc1fy
         /ZQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978857; x=1797583657;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88Cppywqcjbf2A5kMM2LowJL/aHkl8CGJC+y4o6TB2E=;
        b=puZTjkaBuudScbXG12ySllyZ/h90+77obyfX4gii7l+Xap8iWzKUglJF48rgV/6f+K
         NNz/tdjMHNS0mgA+6kUBMUPS87ykkc3Ks/w3iBkg+LTLpLKjgu+B54t3C2WjEPabV4aP
         GE6B9Qek7pVwEuLD57NlIq4L2t5trn5mrLkMWH1eJPXVnk3I/ybTLlOgZ+jy8QRjBjSe
         89+nzWNnQVrIIqCDerTOzX8b/48uUtSwfov/7BES8xlbw143ZWz9DDrC3MAZgWTGu49s
         PN8UYLLQMD3wXqflcJXdBG8+sawAG6/Mj2Jh/C9Jp6ogKwXPYlCkw+6n3u1b8o7cPRzz
         DemQ==
X-Forwarded-Encrypted: i=1; AL+hErEbVf2ucU6fBLXIlErTHpsUhEHHeBNclmKbeyMQnpoIPSA47dU1zvP7yKxG7tCioGk3zUh81pTusSxBThM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PE4GwNLzrggRTJ3N8rhuS3iDj73C55BXWvBco1OFXQcTN/zTZ
	2HOoh2cVreNv0rablpybduh1I0rZwg4vANL9iGqqURpz8jOGPYqgebI6vCs4ZISnsxVztbWVQ0E
	NzWkaErvSzP5KLcQd0mcPTv68vQfqidk=
X-Gm-Gg: AZFdTZdsnpGy6vgdjEP/WAiNkYjMmja4gFkPSwp2N87lMny21UaQGFOzUEsOOsrpWt1
	RGqvlByOTvj3qyj+x2FgqaANzPo14i21M+R/TaQMOwyI/DoCPoO/3ORqtyQofhlOGat4kyqNaju
	d4/neMOKXj3735qxcwQnAg+PevyPNic2gzjpyPZtuyi4H6ddXgzuv6jKcAp48AWND9XrrSYc8Xm
	3J27F+CxO57pVOausEmyuV7OGWYh+9A7Snmn9TMEUD2r0Dg6e5DihxHWka0Em1NQfsAu1JvpvMG
	XvkBKfetwGAKdvpEIOE5Mfce2kLpu6lpvJ2D+kytcuiUsAOiyA9xPEnlkvRH93gdpUUjXqEJPEM
	qp5ExNS0H3W5G1wmvK39tggFv49baf3tyqQ==
X-Received: by 2002:a05:690e:1686:b0:67e:5e9:b390 with SMTP id
 956f58d0204a3-680551dcd9fmr545714d50.31.1796978857233; Fri, 11 Dec 2026
 00:47:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 00:47:36 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <082900f0-c203-489f-b57e-ff26d8afd6e7@gmail.com>
References: <082900f0-c203-489f-b57e-ff26d8afd6e7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:47:36 -0800
X-Gm-Features: Aa3M54pYEC-zIWoI94gBtQ26PW79ztJT4FXqnV4UdgOwWrmXZT27xwI-06FpNLw
Message-ID: <CA+gYdc3pFtVdnJA3kh8RFGDhFGJENctx6eSjL_fZ3zknFgy4zQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Diogo Sousa <diogogsousa@gmail.com>
Cc: Vijendar Mukunda <vijendar.mukunda@amd.com>, Mario Limonciello <superm1@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, David Glushkov <david.glushkov@sntiq.com>, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Diogo,

Thanks for the analysis.  It explains a data point I could not account for
before, and I can confirm it on the MECHREVO JIAOLONG.

I ran a controlled pair on the same boot, with the stock (unmodified)
driver bound in both cases, so acp6x_init() and acp6x_deinit() ran and
gated the shared clock on every suspend:

  pm_async=0, two s2idle cycles: no CORB errors
  pm_async=1, two s2idle cycles: "CORB reset timeout#2" on the first cycle

The only variable is whether ACP and HDA resume in parallel.  That rules
out the clock gating alone as the trigger and matches the _PS0 race you
describe.

This board's firmware has the same shape: SSDT24 contains
_SB.PCI0.GP17.AZAL and _SB.PCI0.GP17.ACP_, methods M276/M277/M278/M279
and M27A-M27E, plus the "Wait mmRSMU_PGFSM_STATUS_ACP status timeout"
strings that M276 executes before the flag check.

So I support the PCI quirk.  It covers the DMIC-list boards this series
cannot reach (HP OMEN 16-ap0xxx, MSI Raider A18 HX A9WJG), and the two
changes do not conflict.

The report about blacklisting causing hard power-offs matters for patch 4.
I will rework the series so it no longer claims to fix the CORB regression:
the rationale is only that a function with no consumer should not be
initialized, and the CORB fix belongs to the quirk.  If unbinding is
unsafe on some boards, patch 4 should be dropped rather than kept as a
workaround.

Thanks,
MuXian
