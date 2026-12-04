Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421360;
	b=hjyIWyA4sZU9c1cul06pQfoIKR+peh0Gqvwc/UVsoNjmMQuPYSKL7bhXRDUgDeg0I2UZ
	 HVBdTkZg0VaHwYf+unBAwzLWWnQ75znWf3Ng3Zm6XAIwQw/IugPVzWWc2HDnFMgGmjk+w
	 V04TtjJz7KtM5ZuvuSgHR8yrxm2vuIZ81vdYoLWjeaZ1XiZhSCqkWbQD0p7+UhB7fIj/n
	 Vtxn7IEIALfuHWf7mf0FJ5ooNm5bVy+nrbn+H7RY8PdNPLm6C/h95afAYu2oJIH+Ws1pm
	 sOWm0c74sanjoFXTmunPEYw9ufukqwR2dP7fMe3Rx28+VveDsqLUW6iIWz2Vg105q4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421360;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XyoZ1dkjsvwGiYhDVvT+TGgzj6CLOQPmeySwjxd/QeY=;
	b=DhiQX+3a7Aav7VIGhWX00zZ1iU4QBAtNkEppj5ZfQYZ1uzBHnloyVcFyyw8EOV6Aeriv
	 bF0h3LiuCg/ASD2ZO4sJTjOYpFo0BVgZ04oYcPXMX7YdhF8FBqTlVWG/tVbp5wjVbi/49
	 jToGzG/C/2N5R6OviVb/I9awR6WMI/QCSQ/eAS4aRbpKZ89mEjgFQG2epQlQ1lUyYyUHY
	 NB+ggZtnjFpxuNhgWQ8/Bu9+ehbeNnSOAbVcxl5YG4S8VeUPK65RxKJ17p8IDECxQSde7
	 A+FpCUURWOBZ4ckuGhTTl5Khu+uyNOmMgFLVydtp+o13PnX1RT0WgSdAJjxVeHB1xgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUWMM1PM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845B8606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUWMM1PM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A201F00A11
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421360;
	bh=XyoZ1dkjsvwGiYhDVvT+TGgzj6CLOQPmeySwjxd/QeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CUWMM1PMkPseJO++1VafDI1Z3SrO4R5xI+co4J9QlfUH20boyi/MOcnSpPG5a8WmM
	 70UtyHsuAwbMq6VMJyC66EenrGmcrEzj8FcF/uj6+3SUmsROSnCiI/bGydz9TelCls
	 AZ5mq3aF1S6pjC7UsN8logd5mwhAW9GqkTgzSDL29aZzfH62WGTaD2Qw0EghPolK0d
	 +PsAhc5rVmgU7tzVKiQbrtclFRhoNUzSIUfetzNStTME/ldxfyeCxsEerGEn4p32Tm
	 4ywpsxKoqrnJH4pKAJLbOgHPY6s7/z/RqyWJmABHtc6QY6bkHRB35ED6COZByioaT0
	 ClpcvU0ZLQDvQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so1306719e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:55:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFQGowMFapAdy7dF/44ScsywsKiK2+2Nex5XTlbUEi2SDn9HNwTmEcefuJCFirqCGVyXg4MM4B2D00xUxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z86NXJlK6TwRBNtjG3XetJmb1SvC8MvmJmiOQrR9QZ6vj/ANVHE
	1NH/GKpKfY7qQAZk+HGApjvHGnuk98+5tGucjSRmjpwe9Ou+h5+cisajsNqQrmWjl4PAeWiS8b3
	MsYgjGtrRMLWmAf723X3UIsjvRbwPOzk=
X-Received: by 2002:a05:6512:3406:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c3861e5ac9mr939448e87.66.1796421358862; Fri, 04 Dec 2026
 13:55:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com> <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 22:55:46 +0100
X-Gmail-Original-Message-ID: <CAD++jL=hH1q5jSLHXFCyXzR6A1UQDZOG9OUriH3ZW_m8sW9rOw@mail.gmail.com>
X-Gm-Features: Aa3M54roWhvJCyV-eSyOblAzVA6oE-Uyt6bH5vwyRoliAy94wPt26HotQrS_4rA
Message-ID: <CAD++jL=hH1q5jSLHXFCyXzR6A1UQDZOG9OUriH3ZW_m8sW9rOw@mail.gmail.com>
Subject: Re: [PATCH 1/6] dt-bindings: mmc: arm,pl18x: Relax the reg size when
 the periphid is set
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:20=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The 4KB size of the MMIO memory window is only required for the PrimeCell
> ID registers to be read, so that the device can be discovered. When the
> arm,primecell-periphid property is set, these registers are not read, and
> the window can be smaller, as on STM32MP2 SoCs whose SDMMC window is 0x40=
0
> bytes long.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

OK makes sense.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
