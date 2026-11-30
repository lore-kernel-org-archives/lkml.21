Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043463;
	b=xcqSie67ip+Pz9M3xhgJfIeluC4DGd1LPt9XeWqT1/xpZVQZzKuuh0i/A4TGPqaEju3e
	 ZUxvFi56UIUKolliS7Z1Nm9tYPxUtz58YQUvc3a7WZxM0yFB9Ir/e5nzp4PgBPBQpC40T
	 k5eXznU09GsSnbgwR1BZi3/eMP2O3Jj3t1Y3IKrZrGelQkWbdqjB3LPYU2JdM/LeHjnwx
	 OeQGyZhMA1wopmahVuXzR5874RxC4oW+5xEUfjB/N9SCyWyiWqI3Iz6iz5DdkwYllowzI
	 rrSjDDtdV8/rdOobvncnQZfE2lmDzxwzHyzyQjg+xDZxX0G0FTWIXVfmvLYZiCqSWsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
	b=dxxxX/OrYmrFEw5UTDRk4oCBRMAqB82xS2tIHQIeDB0XrKppq4SAJq/lbm1e0qM69gFC
	 huCz0i3CLE6rJhh6X380NwrSSRVOQA0SSoHRa+szuMLl3B48dA0aWWNH1f/dye20poiHA
	 QInY6kW/ARNfWhV9DrN8fsc4oVxckP4QeQKri9Lg1N4C1VNjQZR/iBDrJKRr1pjQM4f4x
	 j1PNBSpf/hjGoqdhgrljIA4PD1hyfl4kIHDBjgkAK5eDXifGjbLWzQn5WO7m/bXRxjqm5
	 36jVIfTUBWmn/107glIs0YnhLJ4UdhXlbBaRy+Bzxrv1jMuHlcxEgiuOEHT0/Q5ACTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="JptebYl/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BA3606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BA3606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JptebYl/
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9212dac247aso105184346d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=cNwd8nQNCT4fVTGxGABrAchGyH/KPN692//DJFFvd+aHnqdXkGBeb1nj7oVQR0IdtV
         N58k30QvunFS/BXT7JkA9kk7KM7RMIUzjmO1c25GLOEc1w9vpMKZk3pplHUIZXmb8JWx
         4XAEljPqFUIgSn1wLMEDeNTsWb24zMnTr+Qo27uv3YGz2RUMiCzaXzCNNaZCwO+Dmn73
         Je9piCJHdcHwTHRe/hA5+MMJDr3JD+paA7gkkEmHNnTcZxA1VGZmGWhr8V3ynziysMWy
         Ej/25V3PhSf8i4RFr/+U6HXVtU23pDUkIIDWPx0dVyN4nNpHParqF8wKRPFKuv0HMp0h
         7j1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=yiN63yV8Arf3kFt/3KIt0iZSu+nwgjBi8nTXkA/T3Mg=;
        b=eWajSii+WSQ5RjAfsxoF8xLqU865NaJRPIVXoJrkABaortuIF75DzmwSm9TJDBB8u6
         N5dyv9vVlepKBZe3ZJGKPpfY1Xa6ZSB5AULQnF3VKMO3RWGyjV7xWo1ACgqjaVTpqCBI
         UM96k2LQO8iEN+KKToBIfeOjXdHp0aG/aZ+DcbjJuJZfBFgqgRjaYrW1rmREXbAXqaUP
         OFPmzs7I5fVKh/0Rebf9iKgckfPeMerfGXNpXQw/CUo0yGeSexs63U897YuI6jhv+H9+
         8EeN3QebiK7ds5qhYGv4Q6JNNxSaBIdSRBTGEjb8U1Zl3EIJSS4ZsGbDHIsnfb8WbE+j
         5IFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=JptebYl/XTDhJjd3q2knRs+p8l5QCYb/JfwwpUwHM1sFxcgSkoxicWIJA2cMU8xh9P
         g4fsNKOyPsfFkQCUl4NRNd+0CQj8WZ3uIgyEtgYjT8xnbPJ2ATgF3XU02OKKVsocJG3d
         wi6SjrcEM0J/URpoYgtkl2yx6Rfg3DD6XyE9txPrOyb5VtXnqoSh8n5GqYSvODFIXbWX
         K/3jAre3czitjokbtrtMF297ADqifVI/RTJJK/1iB5FsWayHP6IMVC1wKN0Cb/nQ+TZ3
         acGYsWxrLF7CkwPqcOqtDAwlx5+oe5p8r4SEVSTgao7laSfMqDEh3SfFVnNi72UoqeY3
         qoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=y4lsc6zRhk+OWYkjGavjHeL5Gq+JpHrv3jXicRIhDUCoAcB96+u/ah3Fc9xd5Zi1C8
         JkpEz1ZU7bJN8UmzPtIbWLEM2KY853DcRuqjnlzkLOfHmJvovbfq9W7YuzvwaUXbCE1d
         ERMlecRHy4Ev5pvjhk4rB7x8AVoqe0Z1kBeN5Dev0HA6MhPoZJnkw1hQ/J/xov6cgcuA
         lfGc8V4QAfD+r5kSmJJmMeNaCwxO0xQeQZWAd9e83UMFb+SiHbuPburBjTI3BGxvDvxN
         bizKgduIYA2gxEjXLdlA5iIIlNUZvK+s+UTEiDv6+73H8pKCgYndZ7Je3r8VdZuZW7+7
         39Gw==
X-Forwarded-Encrypted: i=1; AL+hErHx0hPpE+YF3YLxTMSfAcjcNMnDxjcBT69MaeCevyeV6FCqK7bx00Z7Bg/I51+MQs5+PG3VVesSrl+P9+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SKYZ+3SirgjQ/g45FtgBFxPl4li93IRkvInzfQ0nlW+JYFCgz
	OKiggTsDvgdzkSlgRKKxVWv0zIqOci+BYS9lbbNNTB4nznN72gbi8z/wy3ZGEiS11+HqpUGPUl7
	/Nkap/d6ov266N+FiaSUYnnwNa3q0YXTHSqOqbf6dAw==
X-Gm-Gg: AZFdTZdynbRy/uYTp1hkWN/hchgUZGjchRIDyJFfT85bGgAwWHdFX/1esy21Qqpd3RG
	j3VnHx0nkfTHZExqpovwE9aPNMm6G/rT1ZKHg88ckCcAkHami1wgupccPW86XTM7uBG3atmCgwr
	R7ycmejPlGxuRplR6wpQDsDlZ/p8a0VqO4ffInhnPilgL7LqUL6Af8gdvZ5Abrzm5M7GgnzwTTW
	zsCts8VzKiKO2YnF3MPUSiZJ1zKPc8Tk0kj8Hc//GUOd7Te2E60EC1vGUfUsJJduNVy2RftjzEL
	s/MNbxRUgnWQG7mYEpe8eEBZjdJfCzkk3tzoIhLUTRKfm+BThs8Sca9crNsLCsaDtMXmM/4J2QR
	R602MkEi8XTu9mEg6sTWc+wirsmvwtB8NJW6utTP3qp1GdhzPUqJItoZR0BFWycrxT7XPzbU6ml
	Fvp0CUKYc/aMhLwbU09jjVcvvYZZes8G4=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.
