Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664927;
	b=28rdsQUM3VxTs5H8gCyE3nX/167jdPh5F8x28Bdm2xlfFY+Iu5raZSgLqMrVXj4KSd+a
	 Vy4y1wJTQjagEWMVhtj6R27D3g+RH0jGipShypbPnpQT8+e/gU6NEzSRG+N/YeyreC1EM
	 iDE+TB9TFvzYwTHZzr1RPpUOCQNKHSJwCG750SHSa9KTMUX5EaMYz0liZ90VyYdQbag+5
	 W//ex1Mr7Uu8HHBeuj/Hz7GPOY0oUIS+3tQ/CDb2q9jV9qpVm3SX3xWSsU4i51FW/3xVA
	 h+wqa/PearxdNmOvNEAk9Ra/1EXLm5MXg3dqspi+ombc20pV+kxnazVDsC86dfE+0XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664927;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rJ8wQWiu2ETJHCPi3sefWaFi79E/mCO2SLIsIUV9XvU=;
	b=cNDLcHluf0bRoITjM5vDCOKIkWlgRzQkGsvORb9rgP26Lnnyk00AwRQHDP2Hc9z2USb5
	 Ze8GQ1ZOHbxAsS/46F6rbUbn8VIPeXglwjySaL0ax5pB12X9RjjybcoGwmyKx0LS3AK8j
	 byhXeDKaH5o2sH99FlKyNMqk/eV2kSY/7jCZxHAYBlaCBR3CKaDID3gOXLFwbMt+Njq/L
	 MA/N3CoQslCHovKSaqiwZZzQ029N30t+mkkkE3j37sJH0sjfl04qu2e98DW0G5dD9T4Kr
	 EP89NuSSOg+u7OSRxU7394/v1tKV+pxpLyOqs2pZLsc6xjl7nyeBdGTUD6A0UQLBEpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2OcSpkk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843E3606A31D;
	Mon,  7 Dec 2026 17:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2OcSpkk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44261F00936;
	Mon,  7 Dec 2026 17:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664927;
	bh=rJ8wQWiu2ETJHCPi3sefWaFi79E/mCO2SLIsIUV9XvU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y2OcSpkkyjJY30PJasi++GtzYnSPe3tu6WIvnDBQuzRLKZIDnr72lSgW5BtJQzITQ
	 xN1QV27n0AIqP/l2151yMdH5ZQbEAdAsi/1p4d23CjPGbdAaXIjdv9w2CHDZj5x7tb
	 +z77aZtIm1mK7KaJQPzBwIVFZUktagtP2iskObYeHqv6Y/2vtOVY7ZsXagE1Gyli1G
	 JFuSZuhHy+a2WK/oJf5FrpcEjVk7vyr+oEMOcEhV/Twz2bJUYYEm+eltmwQ4aynjs9
	 cLBobbAVan11Zgt26y0FgRHECBB6D4JaAK91Wo8XcvSmIlqMEaGd7XYmAPX3g01GlO
	 lOJAzMK9RrN4A==
Date: Mon, 7 Dec 2026 11:35:24 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Richard Cochran <richardcochran@gmail.com>,
	Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
	Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Ajinkya Inchure <ainchure@qti.qualcomm.com>, netdev@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
	Monish Chunara <monish.chunara@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	Sravani Tella <tella@hu-tella-hyd.qualcomm.com>
Subject: Re: [PATCH v3 1/3] dt-bindings: arm: qcom: add Monaco Draco EVK board
Message-ID: <179666492444.1393583.1437179167551665836.robh@kernel.org>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-1-0b603afa1328@oss.qualcomm.com>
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
In-Reply-To: <20261126-monaco-draco-v3-1-0b603afa1328@oss.qualcomm.com>


On Thu, 26 Nov 2026 16:04:20 +0530, Faruque Ansari wrote:
> Document the compatible strings for the Qualcomm Monaco Draco AC
> System-on-Module (SoM) and its Monaco Draco EVK board.
> 
> The SoM is populated with a QCS8300 SoC, two PMM8654AU PMICs, eMMC and
> UFS storage. The SoM is then connected to the EVK carrier board, which
> provides a multitude of connectors for peripherals.
> 
> Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

