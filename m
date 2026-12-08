Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758832;
	b=D9OnVjZZoBhyL37Nhu3jPh1HDgZPZhItAYiUQ2gwwYaYo5JbcvSr52SCjvG7aEcZoRWn
	 cFSE5Xfkp+ZWxpWGN3VwJnb6Bx/bAL5RaO120aZewVGv1AcER7xym9dyGowzpFadLvuMF
	 f+NyZqTTOWz3Lrv6BD+holuuKhj0DC2H6pKPmfAZhcNE2MNwq9X0/m5B0jWyqDWz99Aut
	 9gEv+tcq9pAWY0GPFDmmVv8Py3MdEsTuqnRgrv3OT38B5Qtyr5hSKmy/VivhthTWbXBMM
	 48o2e2MqiY3sdK5aoBsP/kwnKfrzFclqB+eDT3dPQpm17TmoAZ4GiUoe4tqFyiq5eQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758832;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mdKyuHHbdM+4xC0PV5dw+6+jzVlmQjVuie7dcCtFd/s=;
	b=r7NpQUg+ldmaFfgonRdubJdohRMwTAcoVVzLlYVNOPGDAfmlkqhxYT8QieNXnOOvVi/R
	 4bmqPSDbA40hF4qur42moTH6I2Iox93BGnTQgrJwg/+qJGmjm8TyUUUH+Rfz+AHc6HeJ7
	 acONGXKrjvWvStKTduILR1ZcvTqkT5l/oi9oZo0NA35PD4recZ+pPILhUQ0oCnxxSNDVE
	 hWukXwmMrjPmFvLsnozSUpQZXm+3wDd/wrLv5jR9jPg24bhQh5ReYW/FCCiEpSY0lo6OJ
	 osD5qB3oIeDDPdF2x3L7RseuM8QsdcmhQUg1IO3OR4I04roAjYQfOwPD0oS+sLNbPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dSeYZK/Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37AB606A31D;
	Tue,  8 Dec 2026 19:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSeYZK/Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E00F1F0092B;
	Tue,  8 Dec 2026 19:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758832;
	bh=mdKyuHHbdM+4xC0PV5dw+6+jzVlmQjVuie7dcCtFd/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dSeYZK/ZvKMvHVTUh/aANw6jm3nB1IOIO6gIWd7WiuRHvh5I6xqM2sis5K2FWmQ21
	 jgqaltjJTXN6mfZNpvNYhsgy4RNNgPrVNqXoN6IkbFEvtB8JUjV5FrQhEhmUCGPNMJ
	 +3QVVvrztEkd+viYgu5GcqpV4clLJGMrbgAaJnZX2vgPmXOq/GIoMBzIkT/9wPf2x+
	 I0uyPc8HlO8MUfVdtdT3Tu0AG9ebMG7TtJThU+2aLtSwXqzIMZOYywqutMdT4pFzMb
	 mGXyiQIz2HCRpv1KL7rGk/d0wxHHD1gDqLMUGe1zqCD7MohY+yGEh2GW84cGQTv+yG
	 JeWm/ynPI1sNA==
Date: Tue, 8 Dec 2026 13:40:30 -0600
From: Rob Herring <robh@kernel.org>
To: Maxim Storetvedt <mstoretv@cern.ch>
Cc: andersson@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	lkml@antheas.dev, marcus@nazgul.ch, marijn.suijten@somainline.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, abel.vesa@oss.qualcomm.com,
	johan@kernel.org, konradybcio@kernel.org, kirill@korins.ky
Subject: Re: [PATCH v9 3/3] arm64: dts: qcom: Add hamoa Samsung Galaxy Book4
 Edge devicetrees
Message-ID: <20261208194030.GA2206218-robh@kernel.org>
References: <20261122184337.6551-1-mstoretv@cern.ch>
 <20261122184337.6551-4-mstoretv@cern.ch>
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
In-Reply-To: <20261122184337.6551-4-mstoretv@cern.ch>

On Sun, Nov 22, 2026 at 07:43:20PM +0100, Maxim Storetvedt wrote:
> Adds devicetrees for the 14-inch and 16-inch hamoa SKUs of the
> Samsung Galaxy Book4 Edge.
> 
> These use a common dtsi derived from nodes that were able to work on
> Linux from the initial Galaxy Book4 Edge DTS by Marcus [1], combined
> with the patch series for the Honor Magicbook Art 14, which shares
> device similarities [2], together with a few more adjustments on top
> of that again to get additional features working. Special thanks to
> Jesse Ahn for helping expand on what would eventually become this
> dtsi.
> 
> [1] https://lore.kernel.org/all/p3mhtj2rp6y2ezuwpd2gu7dwx5cbckfu4s4pazcudi4j2wogtr@4yecb2bkeyms/
> [2] https://lore.kernel.org/all/20260629154812.9066-1-mail@etehtsea.me/
> 
> Co-developed-by: Marcus Glocker <marcus@nazgul.ch>
> Signed-off-by: Marcus Glocker <marcus@nazgul.ch>
> Co-developed-by: Kirill A. Korinsky <kirill@korins.ky>
> Signed-off-by: Kirill A. Korinsky <kirill@korins.ky>
> Signed-off-by: Maxim Storetvedt <mstoretv@cern.ch>
> ---

> +&panel {
> +	compatible = "samsung,atna40cu07", "samsung,atna33xc20";
> +};

> +&panel {
> +	compatible = "samsung,atna60cl07", "samsung,atna33xc20";

Not documented. Now warnings in linux-next. Drop or fix.

Rob
