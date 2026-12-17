Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520962;
	b=Ukd/6sK1j0dARgVr1ZRkQs8DEFTGcy1II/dbS5FpyK0fOpMQZEdjjTEhbs7zpAGF/dtt
	 LmY40ClVCTx6oHyacUB+qebN6n0ILqbfFTBi+/iMjxOOUqx7k9lPMSrryCQagRyiGKUrl
	 btHqTO7+axKFqDt6HzJuM+ut/a0mQs98jALekbZb+GJg1zSzTXlsHsoJ4IirDJo9F9B3n
	 KOje3Ba+8QPp5DdMtfuoTeiZMId9JZOGwOCPCTl0Bc9ATKFvt7dc3WOc2h9Nnq0q9LFB/
	 ZJzwpqe0a3uvA91BzedUb6MTMAOgcDah/tXDksKgmoSxRuA7Qh4XV/tHyUPqvNd/sOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520962;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FqxIUEDl3wJA9fc7E9g89p+Gr6z0xs7U00DjCRXfwbk=;
	b=B3FjHnu1WpqJhGRoRcR/INSATHlONDwu30kidUTnfj86axfAInnWuRJJy4gzl73oq7sz
	 Mw1fAUMUStouMrnhxvt6dDzivSU6JYFY3T9IAoF8ZeTAPubRDlvcrDoiDQ/iFmFjUR59H
	 XgloctqPj2ameOT+n5zTIdVnRC2b+Nm86txOw9BW1E4WLrh+qroYQEcMfTdJaPxZQ7rg/
	 MBw8I5bwoGE/GOcnrkUku8EuThDS6FoSly5ov4zlMB1fDlQADkt/H+ddv/FvGeyTeCM6U
	 LM6JvxqwXL65IcA1cZXyKGqrEqnF73PPyogP0sC6O2g8J3hyZ8l0ymGwhcpPQMBlplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZxnJUNpL;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8D9606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8D9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ZxnJUNpL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797520949; x=1797780149;
	bh=FqxIUEDl3wJA9fc7E9g89p+Gr6z0xs7U00DjCRXfwbk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZxnJUNpLNqFO6VoePHAXoRc4PB3ZnDrwS93ZJsymLv/m0MUc5dnLc+TlpAU4MidIF
	 7Hu48xhYRuyuuR3ijGBAN1yCeQkC6EPRzeK0jKCdU8ze5AwqGW5InX3tRoqKaJWydq
	 49IX2wG7dvZ6/+nb4RvyKh38QjjguHMM0WuAOzDgwrQfvPo8S40+gR8gUVpWFM+l58
	 kC2e5wzCzB/1HGr6UKCxhsVnrTFiwczwVDMXWzGBcSdg9fJsylG4njF5A+V1uUsj39
	 iuqsuvvrsAURms4Dwx0q3mH86N9+AB38Sa0U3eZIo/U0wx8WbDLS37q9mnpw0+qam9
	 I/CNXy78om0iA==
Date: Thu, 17 Dec 2026 15:22:20 +0000
To: Rong Zhang <i@rong.moe>
From: wizard28 <wiz28@protonmail.com>
Cc: Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 0/6] platform/x86: ideapad-laptop: Report battery temperature and manufacture date
Message-ID: <eQDpIY0sfMV7MmO0D0IDLTUy_5kKUU6FiQWi4VjNlLXMmKxVJ5J-ozYrXfXYr9cqVgMHIfUXpdnSTigjzAFaTbmo39wrRPUTJ1A9Bz63oC0=@protonmail.com>
In-Reply-To: <fafcf9089ec8a313daa5adabb815279f05b80924.camel@rong.moe>
References: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe> <fafcf9089ec8a313daa5adabb815279f05b80924.camel@rong.moe>
Feedback-ID: 34868085:user:proton
X-Pm-Message-ID: 7610427ef2be28837be0b5c0705ef82912caebd7
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thursday, December 17th, 2026 at 12:00 AM, Rong Zhang <i@rong.moe> wrote=
:

> I'd like to
> defer to Sourajyoti's feedback before that.

Hi Rong,

Thanks for the v2 and for keeping the co-developed-by credit.

5/6 and 6/6 look good to me.

I built a full kernel from the six patches on top of for-next
(e3a6a03b2eae) using clang 23.1.7 and LLD. I booted it on my IdeaPad 3
15ALC6 (82KU with BAT0 as the only battery):

  - BAT0/temp reads 230 (23.0 C)
  - manufacture_year/month/day read 2021/12/13 (unchanged from my v1
    testing)
  - charge_types is unchanged (Fast Standard [Long_Life])
  - dmesg shows only the "new hook: Ideapad Battery Extension" message
    from this driver and no warnings or oops

The BATx to GSBI index mapping for other batteries is untested on my
side as I could only test BAT0.

I'll test v3 on the 82KU when it is out and send a Tested-by then.

Thanks,
Sourajyoti
