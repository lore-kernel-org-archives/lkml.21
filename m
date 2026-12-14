Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222762;
	b=X725P+1b52YnkmoYmjo+LTYGdq5x1uRsiflvhWUH4DRZFsimXTvOtA+bGNmG2A5vvLC6
	 GWSl0mWJXNvYZ8ipW4YnoJMLk2vgnicHx7oiVJBYoY5anPjA4jV58Dfe8/5WXjndc4WHR
	 cJz4t0Ma63+xfF3SwsKr8WfwHATFw4iihZE+NjEtMJeCblOg/EFVaIw6ENWvn4oKDS3Wi
	 khp7xaUToaj5LBXPNomjvgC6r1plYgEyCrBicmhwJ+QHgaKmnO9/HQNpM1CPcPlp/EMZQ
	 Tw7K1vWQ3YlxpOnTiDun+YawAEUEvVaoQqXtfOBvarTye1dlFSNj5j4Z3g4rtFRBzVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
	b=qv09huq+33N7v1He4ekISsUujH2Wab1x9B4sbrvXje8RDXafTrjjqf5qNSSntXY+xqHR
	 s4hV4D1p8/6ojFNxzr6RbCz5beq1Li8V609uexDtpF1g2+Mgtfhkt75poRgJvPlv9xBY5
	 fLOIOipeIOg+vLn0ykCnwE0hpTqFw/RoY/drqLU5VcN45JLjdYXeBTqfy2FaGjO0Ak3cJ
	 6/tE8kCwn0doMwHMtw7pzTtnjzAfyvnLfhxiJTpj05a3o02MqDpdPV5qIHUTSjIrZEz/o
	 cNK+10HqGVpiTIdb3b/AykcYhvWXsyzVtK5baIdLfGVFX8tLnJw+LQLEJ4FUyRdCC9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA64D606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA64D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DndAeBOK
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe72aso1593122a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222760; cv=none;
        d=google.com; s=arc-20260327;
        b=E8h8RPjnV6FmzxZMD68pbKxP/d7+Uprn1LL+BvEk0Zof6vpQRbMAUygk1z29tXMxBo
         F9SjnQaC3cle2rT5vxavjgGycNMlF8vzq+4fioNkLXGEj9kU17z2iuB7/cLPdCrbMeGo
         jy7cRHhS1am6qlYsUOen3oelTCt7sVSsPpFjo5HodFH1YlbOWPxFK26wQvocCRc9oXPE
         GsAeFRr3Qs/V847LP2qLEyZ8Yd0Bl4q2ncRaKs1yRP6Or6TMWphAsZzwYyPYnib/peMV
         1mvuEgTt4cXOsMAx5qLw1aVtBQw+iZw+nBKJPiHP3ZidctUol+rp2qyTYWMOCc5jW4xQ
         BgUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        fh=VHIVwxv2jFverd9Omv/v2X3HVptHtmThYHXm8DGhpcU=;
        b=T/YwcNljbkQCDUx/bvNqjIMLaOE89nyS/5S1HwGxzEpHDT28mI2S4+lKnxRfr4dYy2
         nSfMHbUV0eXGkRvg4pytrLAQFKILGHXUSkfSnQK9irDPogWBRUQNNXL0qb2JS/iofk+x
         D72kNEnwWfRMHXA8M3fKSURLT/wk1jxmKzpJdUnuiH8RiG0fu/F33fjBAdOZQU0xurHj
         3MsX7yWjLaG5OQ75MS2mNaGUyZQ/MmPVIEfoQQhpIihHjugCtjSvtw+hxCWWoJ7VSXD0
         r99LvMKzT0/5Zl1eqTMsJ2BafSC78P1LS7OX0yQsqKH3hYKa54h/RovMd9ezPuloWMNK
         vmyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222760; x=1797827560; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=DndAeBOKhEB1CEgG//sqc2f6bKbQY1ALPqKrIexwV4YN6LixG0OWLZ13LYjaMm/cOz
         gsllAB4Oa09lW34JARRySEBzw7v2ShkUl1zy+j1lH+KQp707K/0ZpQcb3TKVwVaBGt3V
         E0RKRLsD8Ca3UY49w34e1MGsyLzJDKY2lN8ufYURWJ2SFGbYVXhSOuWxLT2e/Xmf59OO
         Y/ioBJ7RPcd+FLvKluZWF4f/wJCRJfZTX8q/lbk7+IFtWOiXvJegrbkS2kirsX8g9ynL
         U5T8900UCJE+mSsqYMzeMS3rbtIXbvzywjaEyeM56H2Ezj+ct+GYH8Te+ZCAxpiMSqTN
         Ettw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222760; x=1797827560;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yPYkgCmr9OLpsTtc6vxPAx5R6k7IxEFJP9jRCF5hnUA=;
        b=zy0g8S+SrPjXmP3hkelmpHyu3j+fI5DCf22pY3/JZre/FG1NnzeBaERVoxRddKLeGj
         NgN933oO+NJSB7DQ0qOC96Mo3q88XLSUlO7rPcKOLVI5xocQI/RBKD1K/8erk1AkSyYW
         iXXN8EPQ9zqT1N3Ja0CVyw2ZlFZttgMvffsJLpiy+GAWcsUZ3gMX13cLDrldv0nQKtjh
         GwxthT8VRwGqbWifiWynAXt9q6F9gTfH20mjHFWlunNaAnC/sF14saS3zSdteB7znElM
         9EkYtw1y9NtARrq5STH3QZ2jywKEp0TV0K7zM8vBGOFpfVvBpLIEFT8ENg4w+erWozAG
         foJg==
X-Forwarded-Encrypted: i=1; AL+hErEmTvO9i0ZyO8xxjC3/FeY9AoF+yu6hKSp66yunMmc0rUJ6Yo+m/I+v5jpCLGEzxtxicsQBn9QWzaiUveg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF66AKbSnCW0gimEW2MipmEXUIy/ahmwSGaufsCTUa9og/OVeWd
	t5Ge0qpv8FchT/2BL44rFzpTP/R0Lc5YLi0zcveCGAgMjLWgFpeSlFkVJfMESFFyPazMu5jeyFD
	tfBNASLue/0+9De9awZZxtVxGytSneb4=
X-Gm-Gg: AZFdTZeC0qNAJpV+L/5Cd3iOcTNcwW1ZQ9jg5zUMfu1uyWHFchGvxIxi1V5nqZjColJ
	10sOCQ85SHbcBlFcGBP4CTsNeLhR5WONdqaBEEyv2rVKOz0kblFI/KqY2kK2rvJ+Fc7uzeWhg+O
	gTxoxUF3kFeGPAbFrACvjda/t2Ecr4ybrwN0jtwYM5th6YdQVPbH8wstehVrILCndvTQH92mmUn
	ZyWa/Rk7Uex6coIgcm59oW9WhaDulNlxRCuGlEyj7m4E4ByA5lDnj+rZ5amNPMBa7uObo2m1esJ
	6YWbRpZTySDwI3Y9Wsxswveh4o+yKL0HMAV3dAz+qU9jKVaTYMVNzsqbOC4Apbw/fAQ+I7z24eG
	axfPtPXghP7+D5IJ4NHYcdC7DBXVv6ibg/Hf5/oJJJeF3ZdydHnjW9bAqEHGPIKQIPkJODlG+nc
	LnTF6UZZFxO1a10jhjbr6aO3EB//PF
X-Received: by 2002:a05:6402:551a:b0:6ba:728e:2d1f with SMTP id
 4fb4d7f45d1cf-6c3c61b3764mr2265731a12.19.1797222760471; Sun, 13 Dec 2026
 20:32:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722016189.1367844.8269469647512611580.b4-ty@b4>
In-Reply-To: <179722016189.1367844.8269469647512611580.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:02:29 +0530
X-Gm-Features: Aa3M54rlS-moqTEHX9UxwAvuSgz2a6LXYtuojqhKRxA67wPNxSmVe3Zd3wfWtQs
Message-ID: <CAA-+ukJ3WN_jCmra_CN2SOoZi8Uv-kneSAbVeo55Y1D3dALEHg@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:19, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
> [6/8] dt-bindings: firmware: qcom,scm: Document SM7250 SCM
>       commit: 6a303ed5f5d03d367491956d2c0cc996df75ef0a
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
