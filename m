Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269762;
	b=otKJ4bLPqTE6v7gURW7GlyeqUL7DO+KhDwXnrn7ZrAQ8jEOUmnBtIZg3ymne7EnmIihq
	 5jtDbUQhDYdEfNZAaPxDZ6dGDCXBQqtQEmgMmNCRXe0643+DOjjKMZpmMce32YZIF/jGO
	 /R8oB2JiDdHmbFQQZc8jcMHazmEv8WSA4Adesx9T0tSLNVTfDVYqSnXC5AtGn/mALVFeV
	 Tr6cLf8Y5LBenxAXWkun1qXC7wvEZW2duSQHS5LWXSpDsgqY6G4IjIoQPH6F7z5lWaF96
	 Ue3KBEgHm9T3WuGVAbeZJyErsPs0I4CrPabOW9+ikFiMQblGSrAOFPsHP2x4j4RE40g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HbhELQsbLrg304R6OZr9jBEVV5IuBqzAmYRVpAE1Mhk=;
	b=dYU/O7JqgyhLb0jv7e7IHMDfOgAnPgLz3KCmtza0wp0gBc8afSpX43KhsfkGLxJ1Hlw9
	 dxd2PzW5o5wYh7GttLOBTiR6fDwRgyaVrRhn1fh1ktU+RRWk864XubgBoNEJLlJ4lUmy7
	 EsVAj4C2NJuTkKsP8eRX7Er0EY1/t4zatI/DOslubm0tjFYFHxSyazpZZi3WMd711jmHN
	 QRJJ12FM+qoxZIA2XrBztEanw1FIEhAo4LS/KJNSGUhiZLzdb9EpxwU5V1aZMBXhsbwde
	 wTSPv48VfPd0BGNRVs9o3dt2Mg/oPyDOYC4FjBL8NFXBfw3/X6j7gEB1XRLbDb0i/2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDyeG4Fg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FD860A262B;
	Thu,  3 Dec 2026 03:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDyeG4Fg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CFC31F00898;
	Thu,  3 Dec 2026 03:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269761;
	bh=HbhELQsbLrg304R6OZr9jBEVV5IuBqzAmYRVpAE1Mhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UDyeG4FgknTBqzFj1lR7b3sr9BaRo1YQrzXOreRSn08vKxkFsf80nW8D/cOXJxfrT
	 wtNRS/79t1a96m1ITBKQOt+ejGMZviTS1mDeAcCskfJIW1GQO59YeXywe4Bq3AUB28
	 3PsMAUOl12pfpepw92yJExnM+T+Lg/SawtPVaIzXT3A2Rsdn4utm9Jd6k77CJUKxl2
	 gZS9vCtEG+Re1WoynSExeg7EE4xcEgruTwxLxAj/jbSoXPGUA/C58kIzrVfjx54wil
	 v4t8+P8zXRf5uqejwyWzzjVFrLRH0PiRJpfipJ33dbFgi0uIGgvPzQG7QACLviWZJ0
	 vSM0CFQrclaVw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mani@kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Cc: Sudarshan Shetty <tessolveupstream@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	qiang.yu@oss.qualcomm.com,
	krishna.chundru@oss.qualcomm.com,
	peter.chen@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] arm64: dts: qcom: talos-evk-som: disable PCIe L1SS for QCA6698
Date: Wed,  2 Dec 2026 21:48:48 -0600
Message-ID: <179626972583.564856.11285247809177411518.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112022619.277383-1-ziyue.zhang@oss.qualcomm.com>
References: <20261112022619.277383-1-ziyue.zhang@oss.qualcomm.com>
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


On Thu, 12 Nov 2026 10:26:19 +0800, Ziyue Zhang wrote:
> The CLKREQ# signal for PCIe port0 is not properly routed on the
> QCS615 Talos EVK board. This prevents the QCA6698 WLAN device from
> driving CLKREQ# low to maintain the reference clock during L1 PM
> Substate (L1SS) entry. As a result, the reference clock is gated
> prematurely when L1SS is enabled.
> 
> Add the 'aspm-no-l1ss' Device Tree property to the PCIe port0 node so
> the ASPM driver disables L1SS on this link.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: talos-evk-som: disable PCIe L1SS for QCA6698
      commit: f4634fe0e611158a5eb5bdd3993247bf30f47124

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
