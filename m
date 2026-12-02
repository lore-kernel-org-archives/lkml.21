Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230650;
	b=NWhi69WEFkCskTonqmW6BY6jyVErxDfjy7wb+/yv9XD3JYHarNh/fu0gVFj6ufpFt+z/
	 TdbKtLTjfJiHbBk/yKtYVuvgOgl+E1gHqTUZHqB2OS27F/uEt/kg3QN6xjTH4PpnXYMZP
	 GfIcHV+YKv40Bu9SLT02KLPhEYUpH3ggPdpJskMXQfFay0KrO26i8Pp0+APz1bVwVbaWS
	 S208NQIjcq+/jAXpq0jwlkwHVsyfEzMOZKb6PAKfPGrNiY7Vd1h7OFDvxvAvIRfgHx/7Z
	 ClWSTL1nJimL9zlHSJ/sl72M5xTD74LEnYpk1fvtG19ar0GDTO+us6ddURkZbC18Waw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230650;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zz+cilqVEA/cAuzMDKbb1xieRetQMseh4qZJhHhVWeA=;
	b=dKJC0py5LyMrypnInTpiCZGQF+TeI7TgZiKMDCz9TYVZ2JAfEk3+XoHZvwBYg/tQJcGm
	 nQOUOL+MaGb3Le9vMs+CYwOih/4dUxEIMQbN7iv4efBW8AEPxo257c+AAU6Vad4CwEz0Q
	 0hEhnrIkhkPUPxlaS8dzM+vomAubudEh7nWR3QEk8+nX+xSfEdE2hVHCKpFrEkX326PcX
	 2ICFc67z0G2WWz1hcbXJCxD6CMREZ34RYHMmr7pmAJXbk3RykO3naEbtQcCjOVjzncG/u
	 ASX7UsA3mJl9nnaBtctaXPRVL6K3g70qwY2fInP/bQXf7DgJCy/dSxog78+bA5PuhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeBHq3mb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BBB606A322;
	Wed,  2 Dec 2026 16:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeBHq3mb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6631F00899;
	Wed,  2 Dec 2026 16:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230650;
	bh=zz+cilqVEA/cAuzMDKbb1xieRetQMseh4qZJhHhVWeA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jeBHq3mbrTmkzRFDLNbNjOeTe85SgJ4wTqkqREo/xqx+KkqJ0TZIjjoV5egW6yDOI
	 /niiOXNmidDN7/3D7yj8Ig5yZYg2waHRs4IWPDiKJti3TeY5+c/OEesjFheSBeON/H
	 PTX0ThoLQo2rSp64QDeBhIzwIiSFm4US8fdnMF3AgXGMB36lQIeDvOnNBUsdJvbSPJ
	 eINX6WcbmMsq/ilkJKiWV8DggQ0lqXzkjvh0Fd8G6aFiGWPyoFyksABCFc2Yxf5Yta
	 MbMMFjYhNKiMEOww59N9vRpid0kj3Kt9hWiDonUy7fRG3dugdEpdm3T1cNDW159S4X
	 b+6SfvRvIY6zw==
Date: Wed, 2 Dec 2026 16:57:24 +0000
From: Lee Jones <lee@kernel.org>
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
	Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
	Christian Cortner <ccortner@gmail.com>
Subject: Re: [PATCH v5 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
Message-ID: <20261202165724.GO43081@kernel.org>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>

On Mon, 16 Nov 2026, Jishnu Prakash wrote:

> PM8010 is the next generation PMIC following PM8008 and has similar
> functionality, providing 7 LDOs that power camera sensors and associated
> hardware, with some differences from PM8008 LDOs. The series also adds
> support for skipping interrupt configurations which is needed to support
> SoCs where the PMIC's interrupt pin is grounded, such as Glymur.

4-7 do not apply to for-mfd-next.

Please rebase onto it directly or -next.

-- 
Lee Jones
