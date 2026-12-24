Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132579;
	b=DOzhoABxRvt/Q4h0lTrPYeDpBt+75MSaAitRf2kn+uzJIP6ZrPbDbnlVsKBDVK99Ndy3
	 +oe6Lt9/aOt1pJXaEm98ULx3wirsmuPe15RGTXlmf90VIivjg2+wi1hW98zkZCIpR7qIv
	 1mRnJlMsfuXc6crFeIU++bBRtLSTpQvWSlnt7tlyuZ6XTV/HTx3aWwZb4KSJnF+84g2F7
	 JJyqF6Uazlqu/1MYWgqngFe+Om9Zs+S1kQv3Y16Ee/aYIholIAu+QD7pLzF03bgAJkJ94
	 8vdjSwt+SkH8DagZtKidU401My6knA6WzKPccBZhgMJowBGAU6GLykw2gQMR9I7CahQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
	b=OUW87mh4VL1XUHD3N1O8meaY5lrYSMQBFTJQd9n5w8SzkB2zG2QXMJ85ZQpBKVJnRPms
	 AnbTkC45FRtNvdpOy7LVBux3ponIQJE4dQxfg/VnWa8tMimvPMnMqsvIeI4dQga2/Isx/
	 7Cj/XLVDHzXcYFSt1eTVt10XMgLRNj8LBYA78wC6i21knNodNSerLNevNl5qtchD2hjpw
	 LkGzd4TcRMylKZpt1bTpDxGEq4Ae3IJp3C+w+UCcLORc28e2eeYBizJvtyecKQy5Dpnrt
	 bH6oZGoCGv6puuF3afE0j2C89utRaMq7eR4Q9LSYCgSfoU8ZGqGR/sAk/bSJAkemiSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PR8mwZRg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69400606A336
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69400606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PR8mwZRg
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1795212a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798132579; cv=none;
        d=google.com; s=arc-20260327;
        b=iWTvbjbTBY+UHEly7W1upXRlUpAmhjX6VNeDeq5dG/C06n12Z1ZVb09wrPcNnFtTDv
         7bbEAmAMo/1AWktfVgU1FNkkJRCk6keQ766e9pdStM3RwqVKGID8xYIFpKWCjKl6ha3s
         4MhTZFf3a6QQe1tYjg/wUFXtCfEOWl4sJzhaWbFr38nsqBYg68YjEwUwhqUPb6ItOi6P
         n7ybgFZfY8waJKK6/SghrObAmgBvT1QCv+xbu9aTXmKvj0VoKDdUSNRuo5Synwi6fnhS
         Guxc6paBseQ/+XQHqeFVxxf+ZQg0cy5JJBewtyFP9JQk+zNyFpOp3PnusNdbN5WMllAK
         mFvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        fh=ztA/WbHpXbTmlozu81vCLuml2cVGBCSN22hvrzZHEdQ=;
        b=hHUB2My2xCO2XTlXOsAei/CDZiho9zhVi/6/BVAO9viO6IweriXGFKfORYg6J+Kzor
         s/eMg8jNGH8hb86HD8UWQ/5buWOCboGa191sD3KB+BUKU4hmsnaFSD0wgewTyizoYQ25
         JaVJnEqoDu8j2NTm2W/vL7ZmlglcG16dEkQGOqjLCXXKuS2yP5a0XLuosRQszBBa+Bii
         cxuxawGdVNXdygw+q989Yg2T2XZS1AzKIBaN/PGj6noz8OeDRmBZ8cnEqAtNbSL0EuUX
         ggnfYROZ6wHS+hw7QXGH2z8L5emlmpsob0W/pYKbbEbXBIoBBgEMEZ4/Y5ZE/XfNJ0dl
         vx1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132579; x=1798737379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=PR8mwZRgu5fAkQjCFgBazbzqupKuBru8w2vsTHv5SbMRQNOgAOpSKqj8M/DZuSoCec
         V5xnTDOsW+HuSVFQzKOAeRi9ADCDB1+vVqWGL/6jdhbc8K63Fcy7KHZrwoiEK4dkhV2f
         wO1zLQ2m7sqi2k6IhufTCgvxk4JeG+y6iLSFIe8hzrlnxr+GB6LO3lJA13gXYTqD9Hs3
         L3XF9+xzR8Vwji1UEr4foKik12TLSUh6daOC73SQWkCZL/cD6/dx8kjAajS7V8fRlk0z
         pG1z7beTFVkMCdxqdxTAVs2p8dZsDBOhaDivvXMqohvd2Hc5ZXvEqGafGLYwSBn5vihZ
         gkjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132579; x=1798737379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=jH57XdFxBeANbVJpinhUpDSZlbRyLMbyo+dUobnafyhDubD1aaT4y5bwcSrl+y30cq
         kTDZb7bmwrNazd7khctblmPTcgDf69dFMbTyzZwjzsLF89c4dEVHbqK4u+1txt6u1Gdn
         0AQYPSqPTOsaBcasVfVP1H09u0/O0ifXROEwPNGzjR7Jvi1jhssC3Eh3qYt2iZomw0as
         ro/XhMY4nMWoLApCVqdesdyX4A09GbQPMFYqBxQf9YQZhjHnWIVmixDxLcpwFeuz10Jg
         M0H0xtvbEBqGrGlnPaBV4xcuv3E8M6YXlwqKqwlAWqnWJrYpQCH0tfm2H6WBgKib//c2
         UhNA==
X-Forwarded-Encrypted: i=1; AL+hErEvEEflC0FasptOj6x96ZbjwglJezut4vxH65plvzZxU4fckndjAp2E9ecAfZTKRl6MdCtO8PJ80S6ctMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhETOd143XKQvDjWKFAjK6L1Z+vj1rF0pWkz/r0w1Y1XFxp3a8
	3/t/vQZN4+4wmpSLefef/fZguJVY6PllqqSahkBZoELkgmIrjIZDiPOv4+nnzf5wdJeXlEwIfWv
	AOczEBvJ1ChD+Klgk6dliLEvOhZe/ktY=
X-Gm-Gg: AZFdTZdRmALX2Jmu822JDQUBFub3rRyGwg2aKqD/uKSNtCmYerGIoaVUiY3WLIbsr9i
	GRaWhBlMnZBsOXkr1Ggw6j89obAgEtimtibt9g8n0+Il8bEG060I9oeW4OpPy2TfExt4b2VRPDi
	/PPjOz9d3J+3iFdP+7G24WjhU9k0l3BaFI+yExm7wESwc7pqc5EHiFstt6tpA7mANksycQ//Jpx
	Yd1gp2SnL1/yo5EZ/L5UwQFScs1v+eil8T9ihTwy4mKSIIYrud/ezaDC9IeoWRoER8JY50JmmPL
	4D+WNbIwrkZlV7L8AH8W5l3fB9kzLGl3II4vFeisQJ9i6q51ua7Zk2HXBjrv8/pzHxabiX3ExAL
	qI+Xl9N5xA9xakBpoSvW+XsgABEd5QaWULNEZAznsZXzkA2B1tGrboigrJ0sr10hJSdswm6zUV7
	x6y5eyJF/HvwzJTl0dekYn+TlxxXkEWjaxzVQ=
X-Received: by 2002:a17:90b:17c2:b0:3bb:9469:3fa3 with SMTP id
 98e67ed59e1d1-3bbbb44e530mr9448083a91.11.1798132578682; Thu, 24 Dec 2026
 09:16:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
In-Reply-To: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Thu, 24 Dec 2026 17:15:50 +0000
X-Gm-Features: Aa3M54rjM0FH9d6pBKpupYO2_r_4sKchJMFpRlUjemk_oymFSNVMVB3YVA3BRfc
Message-ID: <CAAxh=js=o_fA7PaOoxkW+w9VwRtv34gRL05N1QorKbJbPh8obw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Rob Herring <robh@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Rob,

On Thu, Dec 24, 2026 at 1:39 PM Rob Herring <robh@kernel.org> wrote:
> There's warnings in linux-next related to this or something else that went in:
> [... quoted warnings ...]
> Please investigate and fix.

This is a merge problem in the pinctrl tree, not the patches. The
current for-next merge, 0ddc3f619a63, resolved the conflict between this
series (fixes) and the V861 binding (devel) with the old file, dropping
both changes.

Linus, the file from your earlier for-next, 38ba73aad949, is right; with
it, dtbs_check is clean.

Thanks,
Pablo
