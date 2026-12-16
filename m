Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433898;
	b=3hhO8qAgOJI3UT0us/9QC81NtCtKtXWp6WdBJGq3vwsgr/eD9nUJDNnuNC6/w5B6CQRR
	 tk2EaEbwNtyAs7Bm7jG51oBBi364gUIFVM6zvXda8HU0QsCNqtCdBfYXlaRMhoqDgxgEH
	 QepjCFC1mUXkZOfQw/cPYVqusznYgMNAGtbpOOSg+lOzr+GPWzzdIZrUzGGMgisRqULWG
	 yEPHPx7BWW07P515Iz95K8G6zR2COP877IrsAVjao+jURioPqI0nPtxG7oHXGsMnlrrN7
	 /H/0IRP3Yf+SqYWYuHu5PygKl+WCqDsdlETt3SiSe5s8bFkAmCjthpr0MnCzaj/m+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433898;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=1jlBJRvUshDU5CUY3+o2URJfkIj67jS7u8MBYzj37oM=;
	b=hXHecSZbyes1Tfm8Fuu5OfVOqNxVYQ+xz1NvTqVpVMfya/36TwDEAmv5oufCP1GuI2EC
	 1G3lo7wrzs9J9vSLLGoeqiOeYldIJDE2sesZH0YSOSmSUOLrnyO+CrY4f5FF5KGoDwLg6
	 ycKkNove3s0ahL2/AvWqCFGj8yKxXCEbLMN/m1CS/m5uuP19wYctQcwOhR1uUZt5wo3sI
	 /7fmb8MitJogYJAovfDIsXA9IpGkvWC2cnshnw1ehSbLwKhLMqwFc05Gxh7s/cr3196Mv
	 1aEIHn/QdQIwdLtJaDzUd66VyA7SQTEX9IS1sxJil/yKx76FXEAqekMx6Sj5/ZiXGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHUbM8rm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBD7606A327;
	Wed, 16 Dec 2026 15:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHUbM8rm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61FF1F00936;
	Wed, 16 Dec 2026 15:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433897;
	bh=1jlBJRvUshDU5CUY3+o2URJfkIj67jS7u8MBYzj37oM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=aHUbM8rm0COoAZ4x45EwgOLaECRwoPVfzTTCzoDwoES/yk4oO2mkZGbPryFPEQebs
	 a0qZy9ZeLU3gTf+uBB7JHqFMgEjp2UI4SdIvPVk/Wx3CV9ckzYDZAgqBP334V4sOu/
	 rDmF6nnlp21BdhLBULovkw4mH0nRPTWQu+Dxp9uPKYm3AZUGtLMMzUoJZkJRoyxa7R
	 VA3O6pPQBSj54FXQjgMIlge3l8ax6+ClLVk3Zi51TK82bKSkrKv7OYFai3nQvNChEO
	 v+PJ3Jb/0sXFYamMJedhmSImgtLhpGuf1QJh3vJZMwylgXuTn8lr6Luv1bUDTjplnE
	 PEHx+5o+Dl0pQ==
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
Subject: Re: [PATCH v2 2/7] arm64: dts: qcom: Split IdeaCentre Mini into a
 common DTSI
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-2-83980f537640@oldschoolsolutions.biz>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-2-83980f537640@oldschoolsolutions.biz>
Date: Wed, 16 Dec 2026 16:11:33 +0100
Message-Id: <179743389364.49586.2633323502247315388.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 12:23 +0100, Jens Glathe wrote:
 -};
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +
> +#include "hamoa.dtsi"
> +#include "x1-lenovo-ideacentre-mini-01q8x10.dtsi"
> +
> +/ {
> +	model = "Lenovo IdeaCentre Mini 01Q8X10 (Hamoa)";
> +	compatible = "lenovo,hamoa-ideacentre-mini-01q8x10",

I did ack the bindings, but now I reminded myself that we do not use
hamoa in upstream compatibles at all. Please do not introduce it.

Same for purwa - does not exist upstream.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
