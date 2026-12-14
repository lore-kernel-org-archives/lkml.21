Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222688;
	b=SzhtTW2SNAgaR2CuCfUE9RzK7aaY8c9hLvFfV4CFzQG9F9hMr5fWHYxltXmNF+HxYJnL
	 yDrMD+cGmm/MA1aYf9UKGsnNLU852SeUs3QMmb217r3I7DtakOqxTonwEU41LeEqyrTUH
	 vmLpSQhNVwHmuZpgrREbmF+neH9W4XgOTVqVG3cC0N0ouRSwi5r5EpaUc4DW3f5a4rGGJ
	 duzDybVOs4WZLJsLlGgVkRR0IULG+gx5FmxM7vjahDzxhxf1IhF02jON8p/+NJzdLd4MM
	 w2PKzlL8e6+C6XUvrsOcCFzYe/TXLdaF7CoqpiiW8dFIPsVaQO/Hixih2Z+yYk9HqvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
	b=y9JntB2I02uMJ4Rh7f33bNkKvybSm9PIheKZ5ZWsFe7jvUoAB0gmTwpDQu5nuhe/wP49
	 Ohec8/6F0HH4b5weatL4csxJht/L6muzWYa69Gbaq198cpvj/hzs459AUjJwhmh4NEJ6y
	 UZKPduMoD8tf4gPSk0y3xQuwhZVxhD6fCh/zUxrd2pwKRM46wOWpg2ZtTlRbYp/z4mfoN
	 fQp2tUy19JRC1+rKFnunnZPZQemA2yr47kJNPL/0yHAft+s9NiZ3Oz41OI0iZf25tJALp
	 VT+UIyfN22+hozN+PdCU6GY6ywbvIOmWoYsl361Ly3nOdQ7GS0Nhi3EliszfdX/kypQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88564606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88564606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3191717a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:31:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222687; cv=none;
        d=google.com; s=arc-20260327;
        b=Q4xhehhXcUGdHGw3YV4KlpUkJ8Wp6iEMkrvcdTfD42vsZHhlBl7Hae1Zu+L08+NsQ2
         F1hTF6uIzOP6XGnSIh9jAr47VIxJX5jPmA840JqtkRkQN4B2eyr0kJpHjzSmbYhFdKdR
         Hgxglv88O7PqcROnhmsio667RwQDcoTgGSnQYOnf41HjiY8E2p9Rm1UQUW4NaXXbKlxd
         OnqTBnoeJjjhhlL9EmSJwMmhm7aypY0ArH3C3ICiTmqcnze2/4Isz7FEgJxhSGp8QTcM
         NKj1zL+oSsa4UQkBrLCrnqu6SQSiSMBZwuVQbsSklbeW8TOmp28jI7ARUHX3K7QKfI4Z
         8bgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        fh=Zux/02FE85WPUYDilnFpUgpL+raPQXblmbGcWJqtZEw=;
        b=Dhz8Y7v9t55f4BdGJYjNK3DaFPOY9A9dUpD1zXbGe1z9761vbKKyLztwaZkOPKNOb3
         rKQsnBAiWqa4t+jhl7AUvMAQm2LG3KKhlWovkocFOVmFDLJ9IUbgTgFLTRwV2D66i6lN
         zs0kEE43XVX7Y32CSCUDi5ewHDRXP4dU9i0I5XKRn0kOaKZypfPauAIA9HRPRB12yHfq
         Ac4zt1WCJY0Dlbvh3WN8fDiC09VF5TeiP6pwCNl0fLdhCwYdNs5m3Q1nghgKpj72BLPV
         psM5puqkvgvrzQuwy1shnStuQjOgFTjY9gONG1VJi/8uey9xJUuY5K/bkaoB/uZUqkC6
         Gkfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222687; x=1797827487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=IyM9LeVBFr+xq11i86T1q5JvaBF+49YlS3MpCx1M8PQIGZXOjYQEu11vNAgXW6syu2
         tOgYk25ivztYt3H5JEHrOPhP5ruSBEFB3/bgA/uhwiXE5+yXBreO1hH9m08yVnD7Mm7Q
         kd/tSU/eGKDGvctk5JZ3aa+jl6lxDTr2cYGqCTamiXe6iX38l0B/VRodqwix4LaaO8UZ
         dQZ1iBp18AjZj8mMeZl8i/ISDsnrU7kdZ78B9Hu8A0IcxeTQ8ChHt7TbRB55g8Sd/nH+
         e5aw+97NiyrH13tK6NSNZk5a7Z5BKMWuZymEKFopnwX1CewGKYSHmEwB7+MfGL8Sl6S6
         dq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222687; x=1797827487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=WL9Pyet1KMnDuOKsfN5hJNdDmRo5YK6Kj/g4Gp2IHlp5CCTbNjAVIBO7tmVclJzGnA
         vAhw45N65gXmC2IuZiuvl6TeoHPY9N3kABrnaHFDi3HezXIKI6hijEDDOO6T0PHSIpL8
         Z1uLhg+/1EX7dMd9DjnFzcu2ASDNuKcKyOwtHu363sIjSyQ1RFW9uvbsj3HM1w8PzRbf
         DRZdlLOus9Xc4nkA6BgUJDfdrM7iJzMjKmHX06bN3XXmrxc00jnBrE3D8DYXFRGDNtMs
         SOXNDaVQxjQhcV5YvfJVfTLErMcAyrkmlqtZW4bdGQbiHHuUllTzbyONmATyukJc7KbS
         VsLQ==
X-Forwarded-Encrypted: i=1; AL+hErE8Yh6zsdWU8BxKiEir2AiOL4X/Jgvr8iABUsrTvZGWQ9fiMpEN8sv0HGvfjyFDHATpPLw7kfP66RA9TpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhmr7ifX9mP+LYxiTK7bJGh/FyIESJ6KCkdo3ascbr0cxh2ic8
	yygc6YF/yHCL/PrFM2pVZic9MUNDgGyROaqnK9QMTous3yS8hvkOd6/OxsetcTMyPkUZTY7uODh
	+zpBCmJzUjlhwtfCv+GmvmwNwpqgZOXk=
X-Gm-Gg: AZFdTZeMRmztatQyYJPnfsoaRt3PtsFuyQ5COjDPGlmZ8PkaMwVaN+XNcF2vHziy17P
	uG+dvj4Dv2qPLFrhDO2S2d9lB3t4XqcAYbr6oNx94maRWKb7ptM8SZKBiytFNq8oEJnwu/45XE7
	n/J4aoAppvxXrHW6i95nuOsoVMYBF3wDTiFa51JnnshcoWNQ8Qc7sFtf+TvYHRXcJlXWF86VMkh
	DEPlzJx/+4AzMSlKmh7M06LIW0oodNpbqRcxgKlJWR4ND34OEaWbPUeC/XHdMMl8eCXviD8k24F
	wCbXQsJdXwpcrwkOJgLkihkoEx7QKjGW0pd8O5X6ce113ov6rku4KcY22QkyiNHy3EJVMICRd+9
	ox+M/ErNiK3VJBmIS2SfFlw8iYtQKiuECOthYOYH9c8vFmGTFL9tUoZPEF/6nc9y7uPFqGCOKMc
	4tA+P83v0hJg5qDrex71SHRStqLGQ=
X-Received: by 2002:a05:6402:2b91:b0:6ba:b340:4d1 with SMTP id
 4fb4d7f45d1cf-6c3c7510a2fmr2476112a12.21.1797222686629; Sun, 13 Dec 2026
 20:31:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722005695.1366814.4337619772375882019.b4-ty@b4>
In-Reply-To: <179722005695.1366814.4337619772375882019.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:01:13 +0530
X-Gm-Features: Aa3M54oBJJaYiPZZPIb3B6oREGBJtamEHLWGGaTmOBcq6fHhxW7GRaBnvR6cLhM
Message-ID: <CAA-+ukJoeKbr8sphqCtRCmf5R+0SGGEcWZg6L3UwanhTzTvGeA@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 at 09:18, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm=
 SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featurin=
g an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cort=
ex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
>
> [1/8] dt-bindings: clock: Add SM7250 global clock controller             =
                                                                           =
                  =E2=96=95
>       commit: e0c8b7ba8cdac9cfd28a96139d2061d70c28726b
> [2/8] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
>       commit: ed1e900a76e022c96be0cbd9254bec998db1fdd3
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
