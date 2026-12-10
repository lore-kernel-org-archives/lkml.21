Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894149;
	b=xFJN/n/0QPQQTIKUmxUHC3uSm0AMFfYk7ucfG6QONkx/Le+mBiFXcbrf7QivH72jQiqv
	 egRmcO6sFwRCGYy82L9i/Z89zMrW9ShJg2NwlqMEIWc3FtAimo5RMoqByZBpeKYULgRam
	 Kv5whPjifgzn/APn6TkdyJ9uTUSr5T8eWgAZCZ4adXlKLpHzdM++8f2gjqYolFvL10/+6
	 727p2stcwRV6JBQmj0HeycSZm32Pao84eDuFCuVRGVZLYF2VqvEdk+zEuP/10FR7ZLSok
	 WeqVa3ryAuf50ExRp+CZwMQnFDc+qYjWHekmXlK+UzrPqwnmOvODAY6tlUrDAiHP9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894149;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1ZvdA4SzcyepCh2TAie9EdfTNEz9y6u13IE7fAOQDKo=;
	b=I8brpeq3xr2SBN5x7/CpXRfGgrBUl2wqgIV/089q2wxySPqmCioa8Pztf8gFO2uFDCmn
	 6dnop957y7MC0c+HaUH2hSQqBA6tPouDh0l+t3DZLbto2uqP8JoBkMsNREvKqMkG9QUtO
	 J1XimVst7wFOUSdznIKDv0f0D9bsSfkd2L0mKJ3kbuafZgiBWuZnAptRpBfNIaEubw+/I
	 qAixEb9OkJUVqYvGyrvTyNkRsQNMI722nJ9zD8FslODOVVcycX6ciBXfwbHo8diiblUhN
	 N9YCbfRUWnY/54N1XHy+913IUktY/wRktlNjGwHxgjkxUEnf/zXKuu5pDDLbwZ/BvNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuuAyEfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A475C606A31D;
	Thu, 10 Dec 2026 09:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuuAyEfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F76D1F00936;
	Thu, 10 Dec 2026 09:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894149;
	bh=1ZvdA4SzcyepCh2TAie9EdfTNEz9y6u13IE7fAOQDKo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XuuAyEfSVJbqsAwWzbxEEBdFoFJaoKUJ3qcSkkLxXJPM1nkW17u8QpINLUJavNPGO
	 hNa2Fc9PqyD+4BIa+pjHKXhoEMOKjrbO+xx66QLruYP457y+SqxRY5YEneZ8TAjUDU
	 k+r45dA4NHY7kyDGssJJc70bRITgNycJsdLzqbNZ5ZGEjqaLNCHuwSKYjb9zCdT2Te
	 KpVHWETxjj8spR0KBNlxB7pvH5bGHZn/VM+0oy2oyUyT5nhTK8M+rocoLqmrYOkzR0
	 hhpCCLzqHsuepbD3UDwMz8+nILWc0Q9KmDt64YdvySQ5kfcvEew2GicPGfPqlifvL9
	 9QgAij9MZddXw==
Date: Thu, 10 Dec 2026 10:15:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: arm: qcom: rename the HP EliteBook X
 G2q Glymur compatible
Message-ID: <20261210-translucent-taupe-velociraptor-1b4067@quoll>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-2-6b44d2dde1a8@canonical.com>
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
In-Reply-To: <20261130-hp-elitebook-split-v1-2-6b44d2dde1a8@canonical.com>

On Mon, Nov 30, 2026 at 07:19:11PM +0100, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI is available with different panels
> and SoCs: There are both Glymur and Kalambo models with either OLED
> or LCD panel.
> Rename hp,elitebook-x-g2q to hp,glymur-elitebook-x-g2q-oled and keep
> the existing compatible as a documented fallback so existing userspace
> continues to identify the machine.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

