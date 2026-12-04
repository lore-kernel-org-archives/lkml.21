Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422739;
	b=n1BrL1uBu4L9impbQGAS8K4X0QoaqZ6GytCT4kPjIHjl3+HiM7jWtY5xzKHSp/T5vxxk
	 VDwblbvumRZvcNfBIjjdEEHXwROwL7WQo5bIjdXkwjPCQrcVzee+KdX6KS7Oyk/Te0CPX
	 ipBLbJkdJxcJltyUDSFCyQmKa6t1SR2mmu2gBC0W29MJD4jD+50TvfbHu02LHjPmBib8y
	 xn0kAFNbe9ylxfSJCSx20Er/Mj8je/PclEUPsMRNbXfYDen3mpIAjJO1MuMMlHY7JPxRi
	 DSBRBgx3rJTH+V2wPB/50sFG3z3qJ2u7yl5Z9F7R0G9VDE1eiVIShXfqC/svMMfvHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422739;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=24xttA7p0wiQHl6U5BwPTmqms38dKbGMy5bA/Ecivg4=;
	b=hMGuGMWJlRQhEUlCT2P35csJ7dT/1fzFGb0TXzd1QjjQyH39PL8kfbxbVnF/JB8LlN+7
	 MYGTgf2f3gOe8Q+tiA71M2bNNdWp1F/drRFFlCRf7dDovjrnzGJTiyb5mjWMXwZIOsmYe
	 +6gWdz/8LwJnzb+kweyfSd689gdT9Bdpoe8ZvEI05r93pqCqcwp8oCXrARfYnnx2cchkD
	 n3nE0dz5Ff3OTkgWRQxGal9XAGjhNd0JD0opnSbcNktzeaBYeodln3wZkmcGROCGCe/0l
	 Ss9aL+ecdK8g1WB8Lu1BcZZSD3hPzsb0iw2WvfTN+jCfqfvYSAmz3tS9jTn/x34Q8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KezwGnep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E99A606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KezwGnep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54CC1F00A14
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422738;
	bh=24xttA7p0wiQHl6U5BwPTmqms38dKbGMy5bA/Ecivg4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KezwGnepL3OyScoR1DNCfUCmt4Q2kIjr1K5roBv4yftuRCjy2DtGdTUyHzTLcjrFR
	 QKszJNcyjn1Il4Xou0H4G/S+bCkEo/FMxuhx1yQVWxdPgznaqlmXb/GJWPwzI23KyD
	 RG6OfFGepgGEmj+5EG54Ru4+caHKONyeni+EkCt/OZ+oKgj9YeU6QulapjENAaAi96
	 gWyAZ1RM6LTtIl51bfI+pSTvYCiGAovR3+SaSwN3rTURQAORqcNlZNHqGW7mCBAgQT
	 rL0UwaDfnH787OguIQPaqLayzM49vcVA2B8LBaSxzLRrgp+Ulrch8bdkQf//BvDCo9
	 5ObwWFIhFou1g==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1187535e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:18:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFEiBy53ivPF+SxKkU6+2bHPVp8OVRu6FG6pu7PVPD56z/MvZJp4mwOH5UgfcmgA2O2sJP2JltaPHHPDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+huXpqzbuwVJSbGL1I3bnHhmfeopmr/RvWQMYf6CPNg3yqxhB+
	uBHE8q0CEQvl3Z4AviLh0T9gB4luFiGZn3GZca/VkQMRF24Qxa+Awu9h/DW4zxFbym4hNv3jaul
	MNEJzDVlMH1+ODdLEQj8K7gwk2VdKkFE=
X-Received: by 2002:a05:6512:12c3:b0:5bf:d60a:5c60 with SMTP id
 2adb3069b0e04-5c3861aa496mr977613e87.55.1796422737538; Fri, 04 Dec 2026
 14:18:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127132550.1677771-1-mstrozek@opensource.cirrus.com>
In-Reply-To: <20261127132550.1677771-1-mstrozek@opensource.cirrus.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 23:18:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=EYazNWus8aRL7uCBdt4Kumh9H1FA_rhX+jQG95zBr8g@mail.gmail.com>
X-Gm-Features: Aa3M54psMdqfw0i6lMYK5-5DLtp_cISHHE-KfR4rVTrDOz-AVznbzaR0B7ro4aM
Message-ID: <CAD++jL=EYazNWus8aRL7uCBdt4Kumh9H1FA_rhX+jQG95zBr8g@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: cs42l43: Add GPIO controlled mic/spk mute LEDs
To: Maciej Strozek <mstrozek@opensource.cirrus.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, patches@opensource.cirrus.com, 
	linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Charles Keepax <ckeepax@opensource.cirrus.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 2:26=E2=80=AFPM Maciej Strozek
<mstrozek@opensource.cirrus.com> wrote:

> Add ability to use cs42l43's GPIOs to drive speaker and microphone mute
> LEDs. The LEDs must be described using
> 01fa-global-mute-led-(spk|mic)-mute-gpio ACPI property, which tells
> which of the 3 available cs42l43's GPIOs to use for the respective
> function.
>
> Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>
> Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Patch applied!

Yours,
Linus Walleij
