Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740054;
	b=viAtW+YLeY7RZQHZbJL8FBp7tsSOOOBUc/vXKMxlfl0JDrrPSl5D7F3vZ8IzOBlIkhbk
	 Tnwx7zRsOylyI2sXHUt0MA12pEDdMpa4HKoY2xGZ4B654XK8cNkbzpAZ+aGL8+QU9iP8Q
	 lBDS2suNiyRa3+wmMxkjaQS4lGiTa6KLxuPaNP5Nu+2mldbArKsmBsLX3KgzZnveUuiEP
	 vfJojabe9fQickG4RBRWEyj/Tw/XM0YOuUjVN0Y+LwWa/WXyuCvyeTZAh3Qs39EMh970C
	 DOmH1z+wyQ+vD79JD/pg2vvHOLmE0D4hx/J6isrpH0PMN3v/wYrtt6OQMAfU06hlNMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740054;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ziuoMgc/ey1ywwvVpWNiw5KiP0jnbcZyfomPc/+SfgU=;
	b=faCWFNVh0/U9mAqZpIb7ThDXO4yVK0SwDJOy0f/Gi7khAP8jLBvp/F/nntpQVT829mUs
	 tLdVVxldGtKXDaJaW8BOcTkxlNG6jNRcq69Bxf/CJ7pwNygRbevV8uKshECpaAP4MoFSo
	 chZ9hW06l1F9YaLrj7zuUnULz5HiiRBl7KwRyN+lsk5KCDigqkzRGc4W+cb2GEC6oKWXO
	 gnYbfLkZ5TLXmegeVfXL8XTICSJZs0JZpYb8+6rAvznSe2xVrNE5ZK6c/dFUGe5vZ6LUP
	 C4ajkszaGJ16S6XnlWmACpmtoYzBAiQQiuVkqvuzgcfCWJMmNMxIQM/5wvexmw91jqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=zIElpwkz;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8CC606A31D;
	Tue,  8 Dec 2026 14:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=zIElpwkz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ziuoMgc/ey1ywwvVpWNiw5KiP0jnbcZyfomPc/+SfgU=; b=zIElpwkzdu2O9Ndu68HDbZkk+f
	99SYuMY8W/YM7VR5MaqiMtrXF9hJMHz6uRVOAy1BNMdf3Znv48QQOY4F9e75GDziXXatBgdcxWL0v
	umL48V7j4cc/3U4y/pBTLVQ8cDlsuIFysiCRhFdFO4rYdi2DspowPVXqQ+X2IsiEsawryfEK6lAnZ
	RoKech2aLrYlbOGLC5482SEGNmFYG2mYW0tzbNO0SXU7lNQx8JP+3W/94Dhv9kCpJ0P+aiwW0P4me
	qlkJjfzYDjX0dL/9e/B/EvzW4YKke/t62QDaHlULiCwaLnNbMSaMZxyq3pEy47RzYOJS+uXHP1Zf9
	O5jFGB8g==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Diederik de Haas <diederik@cknow-tech.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND 0/3] Add support for FriendlyElec NanoPC-T6 Plus
Date: Tue,  8 Dec 2026 15:27:17 +0100
Message-ID: <179674003495.2345310.9202137807295153802.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261104110640.1132917-1-diederik@cknow-tech.com>
References: <20261104110640.1132917-1-diederik@cknow-tech.com>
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


On Wed, 04 Nov 2026 12:05:03 +0100, Diederik de Haas wrote:
> This serie adds support for the newest member in the NanoPC-T6 series,
> the NanoPC-T6 Plus:
> https://wiki.friendlyelec.com/wiki/index.php/NanoPC-T6_Plus
> 
> The main differences between the NanoPC-T6 Plus and the NanoPC-T6 LTS are:
> - use of LPDDR5 RAM
> - addition of an M.2 B-key connector for a 4G LTE module and a companion
>   NanoSIM card slot.
> - different audio codec (Everest ES8389)
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: arm: rockchip: Add FriendlyElec NanoPC-T6 Plus
      commit: 63fff27f6d0b37b09ccb8e081f1800e6ade95b15
[2/3] arm64: dts: rockchip: Move sound cards to board files for NanoPC-T6
      commit: c95d6b7b0ce910073433dc6b80f672593ef55364
[3/3] arm64: dts: rockchip: Add support for FriendlyElec NanoPC-T6 Plus
      commit: bd0f93580d52299aea79df31ecafd4e5b2f8e79b

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
