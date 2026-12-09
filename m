Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834344;
	b=eR4hgo3YoPbdAteiaN7oGgFwJPcui8cnecCW7h29bQflm6oDjnUVj3A6N6df2m4cn7Dl
	 4yfNfjwdHqy2TPOriZOZvPyX5F9gjs964ZUGx49EbG8BSDpIYOFNh/yBOREHVLch2Ew1E
	 GirxCXh+02nM/vcsH42py9Y9Rf/82Tng4LQXhmAUtcgueyXZQ5FAGbQGtUi5DMme45jIR
	 xsWPbvdN1uaDRczJV9pvB2Sys6x6HuWTH+jaI2uD4d6MqEtEd7gF6ZNRS3va+sqQ98TsB
	 T5/BYMxH7ycwNllILPRkYdbwP3TvIY75O9hxypwfQbSqJwHXr/HIqAy/Ib4Xtbu7pVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iiSJKfrG1iqSBFDxIWsJ1xHzao3rGxen7V2t2ghKB8I=;
	b=kl/RYyheB7v4ZExdiamYygWAhDVIuDyQIZdD/1wblvdVs7fNIaO5Fyy7rqIXPTfVh0qg
	 4ZN0+t9SpIKKGSUldAWQZ8gdxw4oOASZAbv9GT2ZlBaBa4eQ2W3N3JQwIiuGIsAmd6duK
	 n0wFNtszi6YLdmKJZk/Ak2IJsCcY33JnMFhMQi7tJoLLzKK+CbdAzvH429ibI5tqT49we
	 m7c7r1wIqXGBYCunMWN9cgK3XIti/Fw3ySCDYNYMLlD4JQTQIFSd4IkjIaE3D6UdPd5hV
	 KQfHrfQuX00cgg7XYU3CTgbnBxsJMrzFMArHGYm4WfjBF0Tk4gcOSulT749ocfXI8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hID4i8Cd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33E4606A69F;
	Wed,  9 Dec 2026 16:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hID4i8Cd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2171F00A15;
	Wed,  9 Dec 2026 16:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834344;
	bh=iiSJKfrG1iqSBFDxIWsJ1xHzao3rGxen7V2t2ghKB8I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hID4i8Cdzi1OoTLe6/Rgq6uNKQ2f2CAbXWu7ZgCZpIC+K+6mncVPD7SWCvfSaqa0s
	 FvYhR0bu1FyfSptckhet8Px/+o+VzI3eDupoqqchPPbGlle8Mbz4PTCpeFclXCM7eX
	 aAtLSIvT+rLybwLGwUPO6IXZ6CM6Np5hRd6kl4HnxYm1FmtbMGYMZvqXXAl5x3n4Sh
	 4YYGNdzZtKm8sQ5hdO9FxJtQO4W4CP5urytJmmV+gwA07aVXz8QZYIHYm5iCP4/aat
	 w0vG2Nk1vTUHzJdGCvSMujz7dUsI4vzft3qyEeeUl9uEujaU+JUHHhb37GDiaGbFrC
	 /5t2Wh83DbiDA==
Date: Wed, 9 Dec 2026 10:39:01 -0600
From: Rob Herring <robh@kernel.org>
To: Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/5] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add
 vdda-refgen and refgen supply properties
Message-ID: <20261209163901.GA3115511-robh@kernel.org>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
 <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com>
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
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-1-5ec36ece6dc6@oss.qualcomm.com>

On Wed, Dec 09, 2026 at 03:28:34AM -0800, Qiang Yu wrote:
> From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> 
> QCS8300 and SA8775p PCIe PHYs require dedicated vdda-refgen0p9,
> vdda-refgen1p2 supplies for PHY and refgen supplies for QREF to provide a
> stable reference clock. Without these supplies, the PCIe PHYs cannot work
> properly. Mark them as required for the affected compatibles even though
> it breaks ABI.
> 
> vdda-refgen*-supply is required for all three QCS8300 and SA8775p PHY
> compatibles. refgen-supply is required for QCS8300 only, as a workaround
> for a hardware issue where QREF actually depends on refgen3 rather than
> refgen2 as documented, so the PHY driver votes for refgen3 directly via
> this supply.
> 
> Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
> ---
> This patch depends on
> [PATCH v3 1/6] dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add qcs8300 16 GT/s PHY
> https://lore.kernel.org/all/20261114-monaco_ep-v3-1-7fe227cdfac0@oss.qualcomm.com/

Also, please ensure this patch is either merged with the .dts changes or 
after the .dts changes are in next. Otherwise, transcient warnings.

Or just don't make the supplies required. Presumably things worked 
to some extent without the supplies.

Rob
