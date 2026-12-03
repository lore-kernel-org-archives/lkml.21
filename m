Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269748;
	b=vekygGkWAvo37/iOWyTxus+wTy01bgcJOR/+lexFgXZfbH9Qj+L/9u4acnpo8cudDibE
	 2ECn127vzE7q+Ne623vRPKhuLqXswI48GkkZx3oS/331Chi5LzQ86qFNFc1qfIFP+hM1z
	 UJZSu2tTEdxUOmtrQUBUs3D9yhuS+eMKQ9at6yevOv0beAYRz7VBndxpNgirXqkdZ3VbF
	 cT4gVjDLgTxk16ltp7oBLGh6uvjc8lHe1NicbGbN2PcxVj6985V1rBhY/7CDFzdiehJqf
	 qUv92BsndB82ui9ga/ux1tcymtT7nBzFcRi+5iir7Vwdmc67K3Zm30q8LP5DczAKoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ru70qgn+1RvKYAgZHHneQ82dADZGxE1Gqb7ndbaAMSM=;
	b=wsTxz2YZazoRyJ+OZcs8qEtnDbbedtwFz454JMbQ9/7/N5X9GaewhglXNSD3BaNhWVib
	 5Ev1zz8LqLm5ul9zl3UyiLctJJ0GuwUDIirEDc5Z8a8i750QvJsGXo0cXn6bo3CYbSgnC
	 m2esEcqnPXR/QQcdzYSdgOtT8MPZD4R2SB9XJs6uTT0gzAfqIQhDy50oHU3s0OczOdG0o
	 PjwbTXF6UOqGqbWtPD3K2mdUYt4vfq4ncOqGNSGH2lnfHVDoDRo5pUKXGQYLeivGDdQ/M
	 Dxqn/BEdgB5em/LbGA/Pf5ytAP7XNT/78hPg7DTG4axDzr87YXN0hTVKRZ8AL1KLm0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnuFm66V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC9A606A336;
	Thu,  3 Dec 2026 03:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnuFm66V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F131F008A0;
	Thu,  3 Dec 2026 03:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269747;
	bh=Ru70qgn+1RvKYAgZHHneQ82dADZGxE1Gqb7ndbaAMSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EnuFm66VgO3EytyJMrqhvWT4lWzuHRn0jB0zXC7P0LuqW0Zcy5oCkP77P/U5h68yW
	 U6iB/YvBql1vs2/EnrxXyQcOOwEtybchD0ycMTACe3JiKg8eN1RpxboXKeGe/JCLC6
	 gYWO/LHuU9G7iyN4gSWBi1rCvhdVGHTNNUGRRwhQ2odA89eNrjwhUa/NW1alMRMrqp
	 kjh3DqJjQ/vh/ovlNa34ZWJgMNV77qz1WekFTwzXylsO2W0p59kobawZhwvqk6MVjV
	 PY+2IJ2Py+Er+FpUOnrObzpzA8vwCMfixfBnd4xL53IgFJqCzahpIEclPq30ZUtFQQ
	 Hoek/1uf5gGdA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: mahua-crd: Enable DisplayPort
Date: Wed,  2 Dec 2026 21:48:36 -0600
Message-ID: <179626972595.564856.2273967404711774065.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261109-mahua-dp-v1-1-c1fdfb8eedb5@oss.qualcomm.com>
References: <20261109-mahua-dp-v1-1-c1fdfb8eedb5@oss.qualcomm.com>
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


On Mon, 09 Nov 2026 21:20:00 +0530, Nabige Aala wrote:
> Mahua CRD uses the same DisplayPort configuration as Glymur CRD.
> Enable the two DisplayPort controllers associated with the
> Type-C ports and define the supported link frequencies for
> their outputs.

Applied, thanks!

[1/1] arm64: dts: qcom: mahua-crd: Enable DisplayPort
      commit: a1f14615c352cc3bc7ada4ecf49d91c9538a443e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
