Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492123;
	b=GzdYc5zvxo1FCF3S5GPowUeiFA6ar9YyEG4RHmr0wsz2krnbOXGqD4qq5AiV1LWNReo5
	 9rfSS9t/gN4QToy+6AAR/7rBCV5lHbXn8qNaKAX95s/MjQ9M+g35iXUUN5947itjTHjEz
	 OdIxz8bhdYrOHoTdA8KKqD3t5o5srC0XUzFZNU7ncRAJqBErGwBdXwbinCCX4Smin944Z
	 sCDExqhw5i2ArAH3QXbnFhKfH+sgDuRhYJrJCZFmNLwPzZAlxrGl4DPxPiiNwdEROxVF0
	 YgMhg2HC9TJtnDi/piK45h+QMjdRXLpf+sm6BbHj4jXZDdHx3mRDCWd9RZpL1q1Azgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492123;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lI7LOVxX1m81ZSjBc1pKYQ5y9R9X8haKQ6f70Qhs3zc=;
	b=ZLhmH6csvZlmxHZua31olF4A5XUtxW6Tbe4h8ABCr7RcStBGKvzFZSh0+UcQJEN3IQMy
	 J8r0CrQ/WMZom7J8TenWhMsd7/EFGMKRzEEFMGoWYxU7gP62QabZ56zSESkrRyIYspoPZ
	 yRB0diStRrEji9vTHU0S4BypkpiC4OnG42qwbBlQaByDmjLOY3R1APFuHBH4Uh9ORcDFN
	 Rulr5dujt/W/h/4rZeBf5HAasDmelmUEWGpvONpE90Agu4X7IfbHIMVmR4KHiBXqGQDW+
	 I2/bl4m4Wx3LpWSkajNnxpm1AshP0TnfkvS1NICzxtwBSYgOciv01iQle59xBBmbakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4TNCHge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B04C606A32D;
	Thu, 17 Dec 2026 07:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4TNCHge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE55A1F01569;
	Thu, 17 Dec 2026 07:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492122;
	bh=lI7LOVxX1m81ZSjBc1pKYQ5y9R9X8haKQ6f70Qhs3zc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f4TNCHgeOcEU+b6zwxx0ArzLhIEeOPqkeYyud+8nbZ3ZVyzxdTsTYyQ+M0HyZcCwq
	 /kxsbIAm5mgjtF39PhURk0NHdh9NpkMbBp0pIUdV6MtKsIGuZ6RtSkhkn80SJwuMVl
	 X8wsaRnPZk7/7sR9zKfosbonbYw1UkHWtd/lt7b7/Y/Pz65bWR3TwLnhKBIMNTXW80
	 3FkcEC1YPMUBL1+S4B52r2zX6H59EiRN1DDPsirVhkxCSe12pUnXpPODAqxfUtchDQ
	 FB9eI62P+H0h66xhROsjNusv4kIgsGBo/bNg9dd0mO2Rc2FqPMsit97JIQKVh94XKr
	 RVM0gwlxzdVPA==
Date: Thu, 17 Dec 2026 08:21:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Rob Herring <robh@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Lee Jones <lee@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	mfd@lists.linux.dev, linux-arm-msm@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v8 3/7] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
Message-ID: <20261217-nondescript-curassow-of-popularity-399a72@quoll>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
 <20261215-pm8010_i2c_support-v8-3-bcc15d4e5c75@oss.qualcomm.com>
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
In-Reply-To: <20261215-pm8010_i2c_support-v8-3-bcc15d4e5c75@oss.qualcomm.com>


On Tue, 15 Dec 2026 20:07:51 +0530, Kamal Wadhwa wrote:
> From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> 
> Add macros for the raw mode values to be used by the PM8010
> regulator-allowed-modes and regulator-initial-mode device tree
> properties. Document the values in the binding and note that they
> apply only to the I2C-connected PM8010 (qcom,pm8010-i2c), since
> qcom,pm8010-rpmh-regulators uses a different set of mode constants.
> 
> Also constrain the regulator-allowed-modes and regulator-initial-mode
> properties in the qcom,pm8008 binding to the values of these new macros.
> Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
> constraints to reflect this too.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 40 +++++++++++++++++++++-
>  .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 22 ++++++++++++
>  2 files changed, 61 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




