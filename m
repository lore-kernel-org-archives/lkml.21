Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686915;
	b=c5bKPtpArzqtNEvhgH5NPejjf9unVD57HCC2VhPwJrzogf4T+8LlYvz9091AO1ZLkrVt
	 nGlip/vw6x08KRa296h6jiniBVOSqZ4vx3VqReaj+G/Udx/pNRax7fnCDOeXatp8XsdOw
	 pMy6NTHxiRin3IMONkDkYwRTWGg1NtYwInah5KWASye9i0FjRjcF94SWpiCSvXVhEkBsF
	 Darj4Y8g/gB4DZCjOddboNyOivcvwaUszGEmJqCZb/TO9THBYNyCTlJR3fr5i7D+393Ny
	 RouVMOm32a7JF3O5rqj/pFuGA3wm4axPUX5VGvsfCja44rV6mertPZASnxwUomCJhRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686915;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PZvfKwMJGHeLW+R6a0kDadVRa4zB+IDqsIktFRVuneI=;
	b=Eq8JKgheqF4RwcwG8uYz2VdHp2+CaoN4Ki6fFxdjQGF9Xe6h83QH6i57/mZWEHOBTXR7
	 k6j2tZytrwcbBvx4Iewi9Wkr0iVWvk8p0mKrFc0F7xc0od+EJQzccCb0jT82+RctcfZnB
	 TmCG0hfXBVBpGs8GlnlPUviPlmx1vSqQ03WZIx3RUSVadjCP7w4jDWEE2CloQYMr+kA3e
	 FX8/b2m3EETeCm9JJ+CFRjzXv1YvHscvJjM2gbpHf7PewQrLSa59vKVFkA0SXLJq22Ckc
	 siPS4WxIHmX58CqMNkrbrcTKhOYNrd6v+rQ4nFhVn2IhYbJMNE8eNX0Ke4ZNezi1fiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=QGngbR7p;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DDB606A33E;
	Mon,  7 Dec 2026 23:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DDB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=QGngbR7p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=PZvfKwMJGHeLW+R6a0kDadVRa4zB+IDqsIktFRVuneI=; b=QGngbR7pyGFVjqVGyHxmv2U9ed
	lHzHbFE2ExjDhwABBfHRyhvZG3I0PcIh/OhFK6jzTgegk8lcEHnpkzZZjA1tZya8VOOwQD4z9okLd
	Cd8mSuzpwHYP3HdHwM88cAYZNXIkaLWmMpgnaBCRhwtf0dEFViV19/u+fGmplBev7GnPDEw0D9QfQ
	bV3zGUXEkH5Gkhqn6tiWxuHeTJv05RBUC3JiswJvyLfVuGgjN9GK0/M998lqVBOBMzzdveAMdsISC
	ZMxB8HeYUn5Dzbu2468QNaKcdlA6Otd5lRl//eYSlUZtoLHGRxrI3BeQ67wDjFbESmqMpR7NLZC7Y
	vCBVZVqw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Artem Shimko <a.shimko.dev@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Add the watchdog reset to RK3399
Date: Tue,  8 Dec 2026 00:41:26 +0100
Message-ID: <179668688576.2247511.4715662974868078569.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261027-rk3399-wdt-reset-v1-1-de9615abb0ec@iav.lv>
References: <20261027-rk3399-wdt-reset-v1-1-de9615abb0ec@iav.lv>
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


On Tue, 27 Oct 2026 02:20:40 +0200, Igor Velkov wrote:
> The RK3399 watchdog at 0xff848000 is reset by SRST_P_WDT0 (bit 5 of
> CRU_SOFTRST_CON20), but its node has no resets property. Its clock is
> gated from SECURE_GRF_SOC_CON3[8], out of reach for Linux, so without
> the reset dw_wdt_stop() can only set WDOG_HW_RUNNING and the watchdog
> keeps counting through s2idle: on a Kobol Helios64 and a ROCK Pi 4A,
> s2idle longer than the watchdog timeout ends in a watchdog reset.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Add the watchdog reset to RK3399
      commit: df58e045be9dcdd5a51c2ebdf93d5146410bcbd5

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
