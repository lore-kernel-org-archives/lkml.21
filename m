Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356016;
	b=iW8qJa1KdkI1a6aP9NeA4i2e/D6/hpne5FI4XJUCGnsQawwJNAfThifzxN0uPSBsMqFR
	 R2rBDrtvxofDEXb2YFwB/i0r+qPKRHZDikPlorNWUY1jCyBas1DRtb8gE0HBY4A8O8cyq
	 GBDweybd2plMv87OuZEiMNJ7xTeExik5H4X3AegYfBaZcSOcgH6Tm7ZMXCfPCgDuNAAvv
	 eAadoX8GBFuKUebZjWbygG5O/1fpC6nsx+HAj6R36Um3gJzYQ+/JN3FDOs2AhAekzJ/AH
	 M11AjkHSgOwO56AZB8wAt+OmMi2o97fsfaEaI6eGaicLnJV2c9KJox3Z0KI11ulbasw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356016;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=77ELmXubyo1Bq7J8YNttUkAPqFBqTTgDiaqHaCY+/YQ=;
	b=lqMBfseqnLQg5QBxRhR0pjB6ROiEPeNXCSxFxKvdXj25Wk5yE1K1Pm/XYNnfx4tYxCas
	 D6zc1HXf+66jGFXE1BH80fY2KHLXqvsHDWXuJq6eZ/EAiFdM5GrN7BvkMBtNFQE4Z+RL6
	 pAfRRQz1aqoxVvRFvfl8wrIUpCC03sNPoWlr7WY7btLL8/xH4e4qws3NuF4JTSp2eaaSa
	 KuDM12cQn1HxRHr03RWXi6hlezTZkcbcVQtZGg8imB6FvCN72lM727AsI3bpzedp8eKYN
	 tw/DuM93mcHlUk0Zf9ePONt4e3ksLIlC7gIrPIIdt/+BmVHriXkBTnbSV+xcGeC2QMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6MpvviW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93C1606A33E;
	Fri,  4 Dec 2026 03:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6MpvviW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B99C1F00936;
	Fri,  4 Dec 2026 03:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356016;
	bh=77ELmXubyo1Bq7J8YNttUkAPqFBqTTgDiaqHaCY+/YQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L6MpvviW1RrB79igHihFhfh9GluZZCf2jVUo3Rpf501QmBkOmebcCMXuL/MY5Jx0h
	 HW32TgYzjm2oL2etWdA22GelrV8wjSdlXFcIzkvMVSyh3WcAs2gvHGLKY48cjz/5lt
	 bX0ve+ExHIZmehEP5u8WJncmduEbOw3kxy5kKcwCeRg/2kaW82MUnpoh/5fTpVX3zU
	 3Cwyqb8+DD2tkRV7/MQKwAjuR9tUItsIroRZlo8QI2/3vXRglwwmw1a9uJhHTIBpi+
	 O8KNGIobtvqRW7H/qSWHmDsFqIpd3RQ4h808//0Wujc4QWRRrEKTniFmccgx8NDj9d
	 leWONisl9Zw+Q==
Subject: Re: [PATCH net-next V29 2/3] net: phy: Add support for Template
 Control register for PMA
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, Frank.Sae@motor-comm.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com
Date: Fri, 04 Dec 2026 03:46:55 +0000
Message-ID: <179635601502.3146.12746604591618732934@kernel.org>
In-Reply-To: <20261201094405.3036391-3-kyle.switch@motor-comm.com>
References: <20261201094405.3036391-3-kyle.switch@motor-comm.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit subject says "Add support for Template Control
  register for PMA" and the body says "PMA Template Test Mode register…

--

net: phy: Add support for Template Control register for PMA

This commit adds genphy_c45_pma_test_mode(), a helper that programs the
test mode field of the 10GBASE-T PMA/PMD register 1.132. It also adds the
MDIO_PMA_10GBT_TESTMODE register and field definitions to the uapi
mdio.h header, so a caller can select Normal or Test Mode 1..7.

> net: phy: Add support for Template Control register for PMA
>
> Add support for the 10GBASE-T PMA Template Test Mode register
> field, which allows selecting one of eight test modes (Normal and
> TestMode1..TestMode7) used for PHY validation.

[Severity: Low]
This isn't a bug, but are "Template Control register" and "Template Test
Mode register" the right names here?

The patch handles PMA/PMD register 1.132. IEEE 802.3 Clause 45 calls this
the 10GBASE-T (MultiGBASE-T) test mode register.

The patch uses that name too. The kernel-doc for genphy_c45_pma_test_mode()
in drivers/net/phy/phy-c45.c says:

 * genphy_c45_pma_test_mode - configure the 10GBASE-T PMA test mode register

In include/uapi/linux/mdio.h, the register is defined as:

#define MDIO_PMA_10GBT_TESTMODE 132 /* Test mode control */

The field macros are MDIO_PMA_10GBT_TESTMODE_MASK, _NORMAL and _1.._7. The
word "Template" does not appear anywhere in the diff.

Could the subject and body use the standard register name? For example:

  net: phy: c45: add helper for 10GBASE-T PMA test mode register

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201094405.3036391-1-kyle.switch%40motor-comm.com
