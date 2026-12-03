Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306223;
	b=Xz94KzwxQEkm2r6io242GMT+4QQ5S6QpkJ2PwJbWEONH3Qz+LgqRjFeQx1NE/miRgrwT
	 qlAYorYQLG9QeqQdW2k+wywdWAp/BcYhx24BHquOJW0dABxP6u4ihzNDgVDcGtzuCwhs/
	 ZHNIfUlgnysumMmHuBxpqaFdfjXzxJ8iBHq5V30z+qpFLp2C6M6/M1QeYib29xVJL8OVh
	 aQU/5sTf070CSkfS9p8pBVcqk+qWoHEQaqzUhou2DaeyJH0g86QraOb/J2vtNDgrU1SUP
	 uvI3VmfAsKt82l80USEgzV8Eeylpv4FhgyKtWUCOy8yK/J471njnPhza/9U2cdwJqcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306223;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=4j11Rh/UaooAJdyf11lyAeT7bO2hY6MSZhn1mzfa+LY=;
	b=SFiCpH5DqtNBBIOKPHsoOpa8aSCWg98hfeAsRaIX0tU7202/RVw2zwgJwJtlgc9BfSzp
	 hYM7iDlMT6p9h6gxIVdrukgx52IzlIGGz7EFSi89d7sbx4AOLeXRbbb18hHzllkLfIsMD
	 ZjI5MjrdGMSWwXY1iHQYRst5sgGg2Uywss6jQxZxwwLmSaWfitC+yRweEliZtKmG+60VG
	 OqHAhsf5R8ZW3QUEDt0oD9kV7G/DTuKAyekcmWhDY/gC/s72j0aSJ7IsA/dfihnL5FVR3
	 puBfBFiyNLFDQlVvq3fTklDUI42p20sqC5Hi0eU9EKaxHzaFr24rkVO8axg3xy8evqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+G9Krcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDAB606A337;
	Thu,  3 Dec 2026 13:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+G9Krcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C34A91F000C1;
	Thu,  3 Dec 2026 13:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306222;
	bh=4j11Rh/UaooAJdyf11lyAeT7bO2hY6MSZhn1mzfa+LY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=X+G9KrcgCxO1j8ztTfywqGjlTcKgMfOnhq3WYGIHPlg9AuYeR/5bmSNRiDDlI3oko
	 keZ3Jcb+EU8VFnJDo90t1L4nu1BjDZLsuQyg1MM3agnIWdGu6LFugtMmOVX5wOb4Ns
	 6nlgSVF8Fkopp89We1J2d2cvABeZ2ugzt2ZrtXYf2pxjoMuqg1ymnbhX4DFQWfD7nX
	 jmE2rvBpRRklV/pZBs/95gZr0y+pLO96lhgDO/iWZs4plOvDnOEsODBaGNIMS0dTDI
	 xv9XmFM8M7aMNSPOrJYOOyLoiX/WH4a4OnCtJ56TxesfeDCdvws1bDsdgUfU1dW8nF
	 BQkeBzMqXitbg==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/6] arm64: dts: qcom: add devicetree for the Seca
 Ride board
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yadu M G <yadu.mg@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202-seca-base-dts-v2-4-43d1951f68e7@oss.qualcomm.com>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
 <20261202-seca-base-dts-v2-4-43d1951f68e7@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:56:59 +0100
Message-Id: <179630621906.127483.3142988394030426826.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 16:27 +0100, Bartosz Golaszewski wrote:
 +
> +	shmem63: scmi-shmem@d763f000 {
> +		compatible = "arm,scmi-shmem";
> +		reg = <0x0 0xd763f000 0x0 0x1000>;
> +		no-map;
> +	};
> +};
> +
> +&i2c0 {
> +	compatible = "qcom,secaau-geni-i2c",

Nope, you do not get a new SoC for this. Especially undocumented one,
but even if documented: the entire point, agreed before and then
confirmed via emails, was that this is per die. You have one die: seca
or secaau. Not two.

This is reverting previous agreement and I see no point in doing this.
If you decide to go that way, do it FOR ALL SOC, not only this one.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
