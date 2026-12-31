Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713032;
	b=QY7Wvl04vSTgMMJsTwE9r95n0DeXuc/cGgPVS0HUw+F2YQ3CBxezAgWbhVJj1ZEVZlsc
	 ru4CXTimcvhdk6Y2HCY9O2hsTehM8Dfh1ycvbmjBDSja00fyXuzNk1wu0EK/AinvnLAEw
	 4gWjNAVrQ0PnAoiqyr4uaGYDE6YEt10Xq8H4pxFHh8IV13iGpmpUWbpUmlNpkVglfZVAW
	 HGEnjemFo0ImBe2pql6qrReAPLGJkkLozpvUaZl6MQberGwNU90UkwNAB7UaoVnXR6VhL
	 t4HxCM6SED0TgVKEfhngX/uEUoHiDmDiK8f0ckoQguwHwBdGHoIHShzRndyDNO0/tmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713032;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Th1SSL6RREHOJdJLTgmKZX734+D0mOmU6wN/W1pMoRM=;
	b=FRxJe9VI9IYkMWosteE+kHhBuAK+9LSv2SRZthCHK0urf1TPN2O8g+0WAzBA3MAOgqwT
	 0UHxVNBAnlWLXP//fi/3/HXeW7RVx+eXl6y19HDoLhBvKH9g1dlj30MO+wBdkxVw0y4zB
	 RCBUFJ+1wbx0uCZtcu3rdJIDo3IxKpWk+zzXy1tpSzKTPYImaoPp4tVEzlJCjAEJqhq9P
	 lzfRRlBB7pujV6L6ZcFkr48MPFZ9tCgS+d4WXhVo3RDp+0l7zv90nOleZGks6dGqBb7ja
	 YCIz/q5XxNB9YKYR2DraCOm4rkFTT9TINm+zGPvAb0viPO1WAvb9eHT59EBRO7HOc6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6MAMKuk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04589606A31F;
	Thu, 31 Dec 2026 10:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6MAMKuk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9EDB1F000DB;
	Thu, 31 Dec 2026 10:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713031;
	bh=Th1SSL6RREHOJdJLTgmKZX734+D0mOmU6wN/W1pMoRM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K6MAMKuk+CZi03zE9jpSiVYS1Gk1VQ3A2IIxnPsitBYW0nOFACX2Z2TN7fH6/Z4h5
	 LHoJ9PZcB9fKXRB+R1qszg3PzrOqRPx/9BEXA1WGLmu5Ary7rvYee/bJIcIUnsA8b5
	 QvOkzZ40SdJfid6idDWpgfifqRKJZkpcpVoEkXgbJn8WpfjrlzqjHnt/ZJd/p7uVW9
	 KD+zXUUqPuJjMWPPsWpkMx0Q75c6YTbdggYSzAhcvQEf5c9b9s3ra0YJS+R6kRzDca
	 gV/fqtvINBTS2dXjUq5ljZM0eLRTOpZT1MxdM3uWhkR3ubD1D1S022luShd4WqgApt
	 SXso74Liq93oQ==
Date: Thu, 31 Dec 2026 11:30:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ram Sargar <ram.sargar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>, 
	Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
Message-ID: <20261231-nimble-amigurumi-cat-b6a736@quoll>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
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
In-Reply-To: <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 10:22:33PM +0530, Ram Sargar wrote:
> Add IPCC client IDs associated with the Real-Time
> Subsystem (RTSS) cores on the lemans and monaco platforms.

git grep lemans gives me no bindings, just a few filenames. Are you sure
that is how this platform is spelled? Although in cover letter I see
"Lemans", so even that part is not right :/


> 
> These identifiers represent the RTSS communication endpoints
> exposed through the SoC IPCC hardware.
> 
> Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
> ---
>  include/dt-bindings/mailbox/qcom-ipcc.h | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/include/dt-bindings/mailbox/qcom-ipcc.h b/include/dt-bindings/mailbox/qcom-ipcc.h
> index fd85a79381b3..b9f358a9b7ae 100644
> --- a/include/dt-bindings/mailbox/qcom-ipcc.h
> +++ b/include/dt-bindings/mailbox/qcom-ipcc.h
> @@ -33,6 +33,10 @@
>  #define IPCC_CLIENT_NSP1		18
>  #define IPCC_CLIENT_TME			23
>  #define IPCC_CLIENT_WPSS		24
> +#define IPCC_CLIENT_RTSS0		27
> +#define IPCC_CLIENT_RTSS1		28
> +#define IPCC_CLIENT_RTSS2		29
> +#define IPCC_CLIENT_RTSS3		30

Where is any user of these?

Best regards,
Krzysztof

