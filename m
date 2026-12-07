Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688421;
	b=iOLE3tfUjjidj5SqlrJTRLD93MX+7t40SCe7KBaW5dCmgFetQvA6L94NU5gcKet9csDg
	 bdSosLSEqNXBpnB6mEGcWDq/tLr1XTUckd0HrjEHOpa1u8VuTmXMz8G3eN3I5aWqBwvfH
	 Noe2kxkqgFL2HZGkw+bdXMKNnJUODKbuwa8jvUpNl657KXo4EW9vrxCw/NFGe/9jutdML
	 OXzFTuH8An3Z3W/gCOdww8ZrjifNRY90uG/WVMF8R/4f01WK2qRvseVVowODz/V6h9xqd
	 auM5vTkU27dNmKca41YBd+YU87LT8XGt3VsON+a0rJjmhS4pDtkhuonPvwT+mE0S9xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688421;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g4BpRsCrCCl0fKezMXaFKbOYDGd+MCQs0L3GMPx4BnE=;
	b=aQRGymmW943I3zAE+WcO7V2xqRLW2N3qhc89LpbRD9nO41bwmSRbtl6yS2LEW4MNdAbD
	 I6gpdR90qKkhpjgHTGaVf2uzML00h/WafLNlgZtCjRaVai+khIt2wBejA7+SJfzDa5KWf
	 yg8ACUsuxNVQ3JKpnUso7/rUaPKWwcc7UmFGUhRuf9S34xPmCT3v4fQ3pUAYjq08XxdAt
	 b4toZ3FURWyMJ1RqojbcFwY5JEwS+ScpIvCg/jy6UrbzeTRJqmUfHUKd0zelcix032J82
	 1RndH3HlFKQTdXTBX1NMdFfKyUOdJ0/GfrmmnsebwublfP4ADF6I2huTIGOd4LOlVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=AKMgFHt8;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D067C606A330;
	Tue,  8 Dec 2026 00:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D067C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=AKMgFHt8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=g4BpRsCrCCl0fKezMXaFKbOYDGd+MCQs0L3GMPx4BnE=; b=AKMgFHt8WA6JZjMZ0/Wkz/1tq4
	MH9nmTHRx6Z250Grx8JDc91lw/zHwAsrzvtOT3pK4dnHFy5rcFXG+nVwFpr7l9qLuWPZLfkmrta70
	mhrrGMIUMaQ8/tXJ5SOz7FwhZkQ14deuqSCM7JZ8Qjj3iu4tJHaKhMhwWVmpGWohMmWE6w89pwbbe
	PhGp9VCyYudF6ywN4rJGsHMjw0y7o/cxP8LAgkmPT/JHE9nJLO3C/NaLh+nc1KdSotrhTg0XonXdX
	l3wkuq29zVEulyoMbJ3LMTtRPmtywpqTPsc0lMN4igyzEPr1GpbZIsWDeWFKkKRVfAoUXddR/CXOG
	ti1RUdmA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
Date: Tue,  8 Dec 2026 00:41:28 +0100
Message-ID: <179668688575.2247511.12668320693176394319.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113-odroid-m1-sdr104-v2-1-1a1611fc4cbf@iav.lv>
References: <20261113-odroid-m1-sdr104-v2-1-1a1611fc4cbf@iav.lv>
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


On Fri, 13 Nov 2026 21:20:52 +0000, Igor Velkov wrote:
> The SD card already switches to 1.8 V, but only SDR50 is described, and
> clk_sdmmc0 on RK3568 is a mux without a divider: dw_mmc-rockchip asks
> it for twice the card clock, 200 MHz for SDR50, the mux rounds down to
> the 100 MHz parent and the card runs at 50 MHz.
> 
> Describe SDR104 as well. With the 150 MHz max-frequency from
> rk356x-base.dtsi the clock comes from the 300 MHz parent and the card
> runs at 150 MHz. Hardkernel's vendor kernel already uses sd-uhs-sdr104
> on this board. With a SanDisk 128 GB card, direct read goes from
> 22 MB/s to 58-64 MB/s and direct write from 20 MB/s to 47-50 MB/s.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
      commit: ef7231fb334a1d4a0e75b1a7ad0c805df695f170

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
