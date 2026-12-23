Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035944;
	b=S4Gejz8RezxRWz4axkW4swwFey0bdsuguuPYetUqaWId4QnERCQVhXqVM5+X6J4v1dmw
	 ZUGKjJcLJhTuE0RzyOLEW+msN6Gj2bKFdCnG3fZmGfxwD5ksHBmqPCydSJqNwofoHMYcg
	 zUna/b3bi05k6vYq1VvqsUZjHJQ6BINTVWvfxSkVHfBm9R7LdeSbbLa/oB6bGXRPl64Y0
	 yhFfeoJ7RWzpnKVsof85iCVANU3FjmGtM8hT8Xyp+UDzoOFt5Fcm59pJrdLTcWCzM5CrK
	 gjG0U0tXp1jiyfXCculF06+ZvZxtJT4RXx83K8MnOVqNa5g0Gq+NnQlOVzo7bHqi8Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035944;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4bG7Sx+f5phOlbT4NyuJCM18xu1QKooicEDsodL8hro=;
	b=pwlSzcIrM18ePAcWFTSuqRU/dSmmdxHcXufQnE+cNdoIds63eoiGMq4i41QM5SJyycy3
	 k1U40bFup8gzOqWbehzjLB9cnlTtSpUguvpktJX9d9A/jx4xZwyb2f8zUFbWu3VDRUgEg
	 yKr5zlMI0WBhicHgDe5x+Jf0Q2IW9aLZpm5xD1NwcIKDJ8l/Qb5WtP/B4mnakl5kBMukP
	 +l8StG3ZxgJj3PewGYzVMVrmLPC7SH3/2L+rMNpzmeUuS3DPpWtSEJ+QS+4mimFvpAoMF
	 zbPZySKuZJVVOwyeCaFfqGzggLh1+0EyA6MIy8S6OSjnr8WabB0KdjfYx8UBR0GCBTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh4fEHE2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8594E606A31A;
	Wed, 23 Dec 2026 14:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh4fEHE2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976EC1F000D9;
	Wed, 23 Dec 2026 14:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035944;
	bh=4bG7Sx+f5phOlbT4NyuJCM18xu1QKooicEDsodL8hro=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hh4fEHE2TZwDguswF+yRP/7/yJP8+MfXvUvIdZALYepPt32caQn02jvMut15UQ/qD
	 jcXzzFWVYaUE+yGbGY377dK+6yO4wwerN0g+m65lIPIox5adQNOe5DANZIs8OXkXay
	 aVnBc8xF9SQKOvlPwFbEfusvBUvW3Bzp/daqQBNbu3RTwRIzsJlXvRKbBinIcOXrBr
	 P5V8b48IrklBvV2fH7GSQSn7ns5U+FxlIzR9IJYZ/bSanmhnfnhiBwiXh0qEp+9c6j
	 HpRy5itJwl6gXvJxQ13T5OIqotFM8e88eXEsC4VhPxwtZw7NphwyF78hGPo1+fnNAl
	 uEKWiiAkqgs4Q==
Date: Wed, 23 Dec 2026 19:55:34 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Joey Lu <a0987203069@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, Joey Lu <yclu4@nuvoton.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to
 dual-port with OTG support
Message-ID: <ayvZ13ZoRXRjclVd@debian>
References: <20261202014001.424366-1-a0987203069@gmail.com>
 <20261202014001.424366-5-a0987203069@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202014001.424366-5-a0987203069@gmail.com>

On Wed, Dec 02, 2026 at 09:40:01AM +0800, Joey Lu wrote:
> PHY0 and PHY1 use the same power-on/reset sequence in USBPMISCR, with
> PHY1 control bits shifted 16 positions relative to PHY0.  A separate
> driver for PHY1 would duplicate this logic, so the existing driver is
> extended to manage both ports.
> 
> The original driver polled only DEVCKSTB after releasing PHY0 from
> reset.  When USB0 operates in host mode (USB ID pin floating or tied
> high) only HSTCKSTB and CK12MSTB assert; DEVCKSTB never sets.  Polling
> exclusively for DEVCKSTB in host mode causes a 1 ms timeout on every
> phy_init() call from the EHCI driver.  The init callback is changed to
> accept either host-mode or device-mode clock stability, whichever
> asserts first.
> 
> The init callback handles PHY reset and clock-stable polling.  The
> power_on and power_off callbacks only gate the HUSBH0_GATE clock shared
> by both ports, so it stays off when neither port is in use.  If a PHY
> already in operation mode does not report stable clocks, it is reset
> before failing.
> 
> A read-only USB role switch is registered for PHY0 to expose the USB0
> role to userspace via the standard role-switch sysfs interface.  The
> .set callback returns -EOPNOTSUPP because the hardware mux is fully
> automatic with no software override path.  When CONFIG_USB_ROLE_SWITCH
> is not enabled, the registration returns -ENODEV and the driver skips
> the role switch gracefully without failing probe.
> 
> Two new optional device-tree properties are implemented:
>   - nuvoton,rcalcode: writes per-port 4-bit resistor calibration trim
>     codes to the RCALCODE field in USBPMISCR.
>   - nuvoton,oc-active-high: sets the UHOVRCURH bit in MISCFCR0 to treat
>     the over-current detect input as active-high.  When absent, the bit
>     is cleared (active-low) regardless of the bootloader setting.
> 
> Signed-off-by: Joey Lu <a0987203069@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
