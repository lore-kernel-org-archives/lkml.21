Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852824;
	b=IEMT/blZSHbFP2/xBgGLs0BHj6AEt0d1Am78bDnUks83EdNZKX5p5xrwb9c1KFwjGRma
	 WnPrVLgaI0vmKKNdFE+edsPaVKpDRK2GbQcEmzRMI3HiXVR1FRQ/BdTz3vs12iy9YGxMg
	 UqL1YIcIZLOhgQ9bsTQBAu0RU3cLHX6WqvreMR9jKp66B2U0t/GOhfY3IcpO8fDIBIZYr
	 xO3Jeze/YiDjf/WIw29wEtZK8KYpabrjKtWqdSMz/Hw02ckvaP9j5UpC3aF9+lturHQfY
	 lYbtokylLaeEwJspB+jpIotnTFjqTWHMhwNaTCH+ihyVTIsXPyKUjrY3CRnU1u4oeyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
	b=xzzqDn4wv576wRq4JBLfNCSCbnpc2/6s870wd4DsQkR1uqIf6dBzpu6BVKLmA9nHVLS7
	 NYASNZWzgK6MP9ym/xwxeocivgKBsSRBBDLFgmBBufmRnFsIjLAQiSTFRaKymJDURT1wz
	 MGOl+Vr5HBfJRccxHZV5BCjUnkMuieO1GoSQlduCo6L8mwUjdA1J2ubOkXi7JS4R4IGpk
	 /nxKBEEDtNx8ePDfPpewnjzZshL/BQ1E4h0yTQcV2NLbxlAFrXCugOfjooZbtH3fndP//
	 uuO4ccryFkqV7HFlxUfr5u0WdPkVymXjIaOqFXWwXwNi8BFAVeEBg/Vic01vfWGfOow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=z6NIH2Zv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3CD606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=z6NIH2Zv
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4706978a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:33:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852822; cv=none;
        d=google.com; s=arc-20260327;
        b=hZapNlgC7PEEoqRBV5O7rcYaTIm8OV6XgDXh3+hpvqOa4D1TIoLp8jXbqJuI20MwYc
         hPnum2rIObHDet5MYr/tWef5+lDJXcw3GQcan5iZTD5F2VTQwSdR0KDpmxb9bHiu3EJS
         sZo0hffF7UuQ/VJq+pYN3pTFHDK/MNDj8DAQrXuXup+f7Id/uLslpqmoMv8wuZjyjQeL
         zUBDY/Q57fveHIrKBuoczG1BFIoTWJ0PkqX8dEY/R0J3ANeHksVk3PnFIjA+MG9YR9wP
         ihQkGnuKgxTZ+o/vik2ytry8gKHZZRk3S/LlUA38WDB49Z9uLTsZ24oLFqsO4RJAYSvF
         nFvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        fh=3dXEGIOmChnJVHhf/1dCtcCXb/WW/V8PJh0rYXsZDf4=;
        b=Q4vrFKrZknVI4LZiYxCGig2E9AFiQAfGq9hKwg3FAUWjJvI2ASydd/rF0wHZi4e+8h
         uYydqbt+OCQxRwcMw4x04eCLhASaEwm6O5NXJb3G9KpgwdaAWhImNLARmbDqwJkc47gp
         CSQmMgrY+Z4d+xWo+DA7V/MLJgyFAcxaLA9dgBG4LraghUw9aIYGcQR/3ivPLAo/zkyI
         PD24fvtWI/wb5gx7yC8Px7VLOyIoQp6g0LpaUU8zSSZTbanKetZeT3ciyLCYr37yOZyo
         y+nxxFjFt6yjVnl5teDp3R3XBG5qQ1BIUGp5/MXlEcuHhwsP3p+q0kvVPLBB7ktL3cKD
         en2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797852822; x=1798457622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        b=z6NIH2ZvRHHkzGrMzcZuNS9KyuJsLLWj925jRjlGTk/S468nfuJ3KPmXnE8LS26iei
         ddeANNbPA2bKLI2UJTvW9R0D5USaq35vHTeUXYKL1UYkZ7dNSlC5T6MJmtq3Qb8+Da5p
         GfaM2KN7OAFnryLD5dAn8vyHu7Z7lSeOlOWsQKm1YOBp1q1fsLmEEFYGmgOnGl4J9W1G
         1Eth+F0ComqUy2MeZRu9gFtP+V+YAAkESkWPgnAEMCXHgcBKGGZD/sr8plH7NPtFHf8F
         lxiKJXPijERvkwbaBzfp7Gk/Vg/2J2vgQ8zTLLxP4VSIW3lrd28cKLJjR3+DUtOUd9vq
         dLdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852822; x=1798457622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        b=XJyxrTeNigJpi6ooXMjDPm/xDfBF2yu7hohAC4C0TFUZIcpWxXLC2Fro0p4fpqganj
         1D2+clQZcH+qV6MP+Pya74yhyngise/mXl/F9IwU6pJs3+i5y6ytFOcomHJvHfH1bTUL
         qS8L2EGBn9x8xp7hoeRs9Q27TfhYAKqjbJhK9PxenbSEPTgdpAIF+KfsLLZWrXxh7Es0
         ThxHyN5cHx4Eh92TuMKYQEACLs6NVhEnLnG+bflLamU9dnQM/4c5UPcrFP2wsVYSho5Z
         m3IoNSlDUl/Q/+k06t01Q314oIbCyj+VLRkWsNLtPP7HAyLNb86ZJP7ZTt/dZ9qoWZ1Y
         EPwQ==
X-Forwarded-Encrypted: i=1; AL+hErHDaT6/GDREYmB7mWbJS8y8PUOmbChZHRVBaSlH+8w2J90G+AiOvBAcdPGg8Dm+AKAu3hanBqSutfUEGy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh2y33q+FVl/1nliUWhZwMwkRi9EW7N7+oBBuF6rAsguact0nd
	AbbAwslnaLVYsXMYWEKNYTkS6ojAe2sC4IDyeub5RmbisB9avk1IiN7Oewd0Ei9k/HzVBL8LjPM
	LGsdtR4FmB2MHIVkjXn2HT6C1f7EeTobUkWJPXsnhiyWHkpHjWn26
X-Gm-Gg: AZFdTZd0s21qlOcU+X14hnG5HoCP9idU2FjnRD3rydS+rUN6oE/erHg4nUqtS5XJ6rn
	UEcb6yibgYK7VBIWSVJpxmErffNwMvygH9D9dXovjin/nxH2G2sJt0Kkylb2ov1sV7BeLkyk9bk
	jUnTfr2n5jXQLvE4nUvCt1H1KT3ZB2xKIT8KuA/1H1Srqn2kwn1ZUTrIKvzMW6HBMwrfx5ibTOj
	/+4GNJGdizjNn1OdyMxL66dIQiqpm7VO52+lXHdlndSPUZ+mxq++mHQTnNIr4Qv+FkD1ubgk1Vj
	7E7hOy0LCZiyZw/Zrpki4JEOZCyvQBFY/LoekL9P39W0ZoFFZfVGfpxpNWFxXHIhHPJznXieG63
	AF+aE17AhBZEt2cN/CD3btkyMuCjrA+PppXKwgmeXqtMFoZ2oPzGCFJTLWOwv1EQFx/edyX+MqW
	5AYSeqohq4llqGOr9A
X-Received: by 2002:a05:6402:a0da:10b0:6c8:7d56:a0d8 with SMTP id
 4fb4d7f45d1cf-6ce646a3f51mr2812064a12.41.1797852822370; Mon, 21 Dec 2026
 03:33:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com> <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
 <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
In-Reply-To: <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Mon, 21 Dec 2026 11:33:30 +0000
X-Gm-Features: Aa3M54pjE6YndqfdTnbtvUTKAlSIgtp0xpHkbcnR84MZZ4BcFgTqPK7pfWfImcQ
Message-ID: <CADrjBPo=6GUUQM0VM1qOmWbjfwcMHq1+c=-g42QkFCsYC17=ZA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Brian Norris <briannorris@chromium.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi folks,

On Sat, 19 Dec 2026 at 14:14, Krzysztof Kozlowski <krzk@kernel.org> wrote:
>
> On 19/12/2026 08:17, Tudor Ambarus wrote:
> >
> >
> > On 12/18/26 7:06 PM, Brian Norris wrote:
> >> On Fri, Dec 18, 2026 at 03:46:45PM +0000, Andr=C3=A9 Draszik wrote:
> >>> A dedicated mailing list for Google Tensor SoC development is now
> >>> available at google-soc@lists.linux.dev, archived at
> >>> https://lore.kernel.org/google-soc.
> >>>
> >>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> >>> alongside the existing lists.
> >>>
> >>> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> >>> ---
> >>>  MAINTAINERS | 1 +
> >>>  1 file changed, 1 insertion(+)
> >>>
> >>> diff --git a/MAINTAINERS b/MAINTAINERS
> >>> index 08f70fe7acaa..409e4e1b0fe7 100644
> >>> --- a/MAINTAINERS
> >>> +++ b/MAINTAINERS
> >>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
> >>>  M: Peter Griffin <peter.griffin@linaro.org>
> >>>  R: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> >>>  R: Tudor Ambarus <tudor.ambarus@linaro.org>
> >>> +L: google-soc@lists.linux.dev
> >>>  L: linux-arm-kernel@lists.infradead.org (moderated for non-subscribe=
rs)
> >>>  L: linux-samsung-soc@vger.kernel.org
> >>
> >> Since we'll have two soc lists (Samsung and Google), does that mean it
> >> doesn't really matter if Google SoC stuff all goes to both, even thoug=
h
> >> there's a pretty distinct line between "Tensor built on Samsung design=
s"
> >> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
> >> etc)?
> >>
> >> As a developer of "Google SoC" stuff, I don't care -- I probably want =
to
> >> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuf=
f
> >> would think differently about the non-Samsung-Tensor work.
> >>
> >> Or maybe I'm thinking too hard. Information overload is the default, a=
nd
> >> everyone always has to apply their own filtering (manual or automated)
> >> regardless.
> >>
> >> If we did care though, I suppose we'd want to split the MAINTAINERS
> >> entries.
> > +1 for the split, otherwise one ml entry is enough. The idea for a
> > dedicated google-soc list was to not pollute the linux-samsung-soc
> > list. Keeping both under the same MAINTAINERS entry defies that.
>
> I think the problem is merging GS101 and LGA SoCs together in one entry
> as well. Or rather having two mailing lists is the result of that merging=
.
>
> Years ago I was using Patchwork to manage Samsung SoC queue, I stopped
> it probably somewhere around 2020 but now I am back to it, epsecially
> after b4 review interface. Since GS101 patches are sharing Samsung code,
> thus are supposed to be taken via Samsung SoC, then I need them to be in
> the patchwork.
>
> If you remove samsung-soc mailing list from GS101 entry, I won't get its
> patches into the queue, except being CC-ed.

I'll send a patch in a moment to split out the entries. I meant to do
this after creating the dedicated google-soc mailing list anyways.

Thanks,

Peter
