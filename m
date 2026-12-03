Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267057;
	b=le38iTzfaOxIqc58bnRf8mZ7c/tdy81rtI1s+8RzDSNsfLvQm/91fLOhRd0dxfephCbM
	 EdgmFUc+uSdlxiEIHq6CbRilKdszsjV0RZ2WK715kVDA1wwqOOo2pZO7wezMJSzG6PO/T
	 mBoFU5NJCn2V0XwGwSp2WU5TBwEzFq+qfHzMWWLcCW30y+CY3uYPBYDMysHd2rPpianSR
	 F/W60XXF9qP+mB7kfYPjHpn6g8FTgr9gQikWkq7wNkz8ZZej7d1zUcQCDHi7Od+nnNwy1
	 3w+1EwIez2mPhr3EsDHtxsptAeGFLbvyDn2rOKKps8Zj1y1UGLdi9jZlv9ZniQECxqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xbEXpC0SvWpYMsB5PMtiPiktfLzDXVlLZVR2d7i5wE0=;
	b=Z4qOGOPcLrBGkR2Mb7wFlSYQw/m2iqBETHEmItBMVjr8DpIvYI2K5rjQZjSc97K+OAO0
	 zEuyYBCXKnooJUmg6J1cDapEN9EMnvxH21VCZ7ysXKbFb7xBwL+CacuCIXRAQKhZ/PnVT
	 wQbrhXGE0lGSHxwRYjOkxoRSALysaKUJbsM+xkM8JpiyItYcmk+M0j2ZDF+SBPY/H0KOn
	 xJnE3R7U2KDewwZjLjKTiH8RoHWwkamcvdAbPXEDpNIVHYFCVSdASLtNSUUdTO7soeQJi
	 7p3BLxrb0Z23ZHjFsuVDUXL3Qknr7WcaK5jtnw2kw81NRSSTDTcFVy0dcbIuKOR3eng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol98iTmI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE8A606A6B1;
	Thu,  3 Dec 2026 03:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ol98iTmI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBCE91F0089F;
	Thu,  3 Dec 2026 03:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267057;
	bh=xbEXpC0SvWpYMsB5PMtiPiktfLzDXVlLZVR2d7i5wE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ol98iTmIchgV5qMJcr8l3RI1GYBbY4ZjcwoYuMGYuaX0LFR1eCBampQ5ziFl3fFZe
	 ea+dq55Iwq96iX/bWHWEi38NGOLH5tiir1BhXyeHufB79s2LLQojt1dE7FcEs5Va+d
	 3/RQ9PA3HKuhm9Em3anJCXp5I1RlvRiG0XDdv/vM6Vj32ef7iJqwKS9a5xn+25xX5L
	 IpYfHWKaRcZ1IQ+3IA5uBILcJf9LDNZeiOETWcyRN66VpBUo91uyRgmZ52ot480sL9
	 inGHfbVoVlSf1aCd4hxi6P/ICuKy/hvFFzQDMSAv2xGPG6KHUnH22GppQcRo7gGfwQ
	 jC9UN1admemyA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Liviu Nicoara <lnicoara@thinkoid.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aleksandrs Vinarskis <alex@vinarskis.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: x1e80100-dell-xps13-9345: Add thermal zones
Date: Wed,  2 Dec 2026 21:03:44 -0600
Message-ID: <179626702971.392760.439962920600419410.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261022201803.22530-1-lnicoara@thinkoid.org>
References: <20261022201803.22530-1-lnicoara@thinkoid.org>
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


On Thu, 22 Oct 2026 16:18:03 -0400, Liviu Nicoara wrote:
> The XPS 13 9345 has seven board thermistors on the PMK8550 VADC: AMUX1
> to AMUX5 THM and AMUX1 and AMUX2 GPIO, each with a 100k pull-up. The
> ADC configuration in Dell's Windows driver package lists the same seven
> channels as SYS_THERM1 to SYS_THERM7, the two GPIO channels first and
> the five THM channels after them. Name the zones after that list: where
> each thermistor sits on the board is not established, and a name that
> guesses a location misleads whoever reads it next.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: x1e80100-dell-xps13-9345: Add thermal zones
      commit: 1738fe52e5fdc4abc1393112fae1c03861cd0e99

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
