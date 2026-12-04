Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427434;
	b=zHdSi2fsb7MC2nwA36KkwfKyqHxOzoAOIRxx5LEPzBngDOxOtLVTkPqBBT9lnGUtoEBC
	 2xx5mX1qUvcgnsyy8RrFyvUhAD1tiUj73FHpu7Kslr1ugX15y+3Xm1n50nTm/gF0cwC5B
	 m5ORSOEtAtudKQedrfT47eMiBxVjqHUC4yUElKSTQcGxfCuCjXdbcgJkyHVaoMjkwrMx3
	 s5cGSDNJLVsEaYn3IYiv9fZGkjmLtAiLGI5F1VAbyWPzuSvQ4PBBqBLFfBY05AkowOOXV
	 aO2hwVyb98iNWdMTk0Z0OSj5qzU6AkBQM6Pxi0T5kx87Fs/cNag/sqYJ0595gya+VMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jwJtflRK/0zkPaN34mwgsE01BgMHJJDKzs6GQG8oEUU=;
	b=PE6cYauwSUgDwws3v/tDO9HoJ0DBloeXauEzu+/FhUhQu/TaD+IPc39RjSMQvmrH6KdS
	 GcOE3v6Ht9N7Ca6YNmCvOaDhLi+gimGZyyKQ5bbv61qatVhIvVInqQU9ZSbK+uSfkNnzK
	 c2JPNqNiheBnfsIcxbDSCV7bmQ8okETnAguK6VEgkyQ5kDNsu8qjgzYMwiMpwgzVZtMlR
	 IXnHgTovlbfeDUiPi1JqQtkvg5ZNZxhH63Ije3DGUaN5afCCUVh/EAqgmkjWMvq0j/J4s
	 kYBxFGIYzyNmn82lIupLmefkVN6EaXmQPhC2g8ntXU7QvmVQOz6hfEbP46jW47/88qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBP1t8ig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFE2606B165;
	Fri,  4 Dec 2026 23:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBP1t8ig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DAC1F00A12;
	Fri,  4 Dec 2026 23:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427434;
	bh=jwJtflRK/0zkPaN34mwgsE01BgMHJJDKzs6GQG8oEUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gBP1t8igFN3SdtbJVWz6EDoAJL+hcP7G3je04JkSCpsGUsfXzJPM8ISN+dFkarNNA
	 aH+gD/FUxIiLj6SZeOCQtw2zi60LYx2N2/1XSGOOnddMfNSZXZB6aniodoj2tW5wYs
	 F8846Ke9tm3pKbgclJiUaTUCC8sgGvz6UkFElBcns/zP/m3kmgsRk9iLVayG2GY49S
	 /vbeAS0FeyMaGWKlFHcsQJI5AcDJLoC9qH9MnNBfAXkDjTRg6K8p9eqBHmQvvjjPLr
	 4sKwJqwE8gd8wuAMeyylstZ6qTj4KG2K81/h5x66KKcCRJ3dq85DWdh2E2MWn48NAl
	 h16//SFyTzRrA==
From: Bjorn Andersson <andersson@kernel.org>
To: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-kernel@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v7] arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo Legion Y700 Gen4, a Qualcomm SM8750-based tablet
Date: Fri,  4 Dec 2026 17:36:32 -0600
Message-ID: <179642739274.1649732.2996923208286450967.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117052029.31900-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261117052029.31900-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Tue, 17 Nov 2026 13:20:28 +0800, Qianhui Xu wrote:
> The Lenovo Legion Y700 Gen4 (TB322FC) is an SM8750 tablet.  Add its
> devicetree with the board compatible, the chassis type, the GPIOs the boot
> firmware reserves and the board clocks, which the SM8750 dtsi consumes: the
> XO and sleep clocks and the two divided CXO derivatives, as on the other
> SM8750 boards.
> 
> The camera devices are powered by a WL2868C camera PMIC on i2c10: LDO1
> feeds the rear sensor DVDD, LDO2 the front sensor DVDD, LDO3 the front
> sensor AVDD, LDO4 the rear sensor AVDD, LDO5 the VCM VDD, LDO7 the DOVDD of
> both sensors and the VCM VDDIO, all at fixed voltages including the offsets
> programmed by the stock firmware.  LDO6 is not wired out on this board.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo Legion Y700 Gen4, a Qualcomm SM8750-based tablet
      commit: ca0eb21c27772d08352fa34281a7991ab1aaa898

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
