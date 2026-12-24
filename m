Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109409;
	b=J8uNGsM3GWyoZ8mzD8xDcwQryOnrLpLLVvPKcvuzdXzEoaN6XujZb3JN4CUfMBWmu4mC
	 fhTwfmTU1BdjDagmyIADKYTlRM3PzcuMX12xmVRWevBPCVRs1TCgLLtYZsv2E7UJhrgt/
	 70U0pXvS6zcIOQyixbQoG6v3mpbAatKD5isLDABWBh1sD50iDOIZc6EZcuY5b0i/7iPgx
	 cI5b/eqBYIr6pmIoRc4D/14FiyWEU6zK4nbIM7SEHFG4UUOx25XPTI58keZwJnUo0JPh+
	 BFcP+eNIoiZdkZ7LZUdEibnHT1kqX9c8ek7LWokZTpJLvT+nrWPCr8ke0sAyhWfZC3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wfFNXOZPJ703z5SKlEbqYa72hiXqG/qNqIfv+wyhjBk=;
	b=nWj8sGsWzIP2J9pYe1kPwbmt4p708wt8r852vj6+YMIk48IQsATrbipMsjmE8VQzFXHg
	 zauzCPv+8CmQp3Rm0d6dtqHz30Z/dGecXmyjA1jHnS05GwZgGfE0FKfIQvh1t2L1VXCGL
	 SCI7qqOuLo2JTPVZCQk50E8SE7+xOv9wWRi56VQEEK/8bGxlpKfXWU8V9EaIdl2Inyijq
	 qo3bGTcmXYXDRHIV8D93cO7Nmfv6F14dCVlO7hIFb5zG6v7rNZc3qvd16sYXTwAZk8sDB
	 RvKuFJod3FHXgQ4MZhh/dRRbWCuZ9bP4jDBC4qmZfy/4Ko2DN/PdiUJhRK9zEoktWyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJyExuRM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8013606A31A;
	Thu, 24 Dec 2026 10:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJyExuRM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E660C1F000D9;
	Thu, 24 Dec 2026 10:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109408;
	bh=wfFNXOZPJ703z5SKlEbqYa72hiXqG/qNqIfv+wyhjBk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aJyExuRMckI64fkqjqr2i9yZ8C8exJQT08cPaU0qLKKIpCPQndGCw5B+a6WUARCUP
	 l1KOR8c7vLGIDd+I7xSg70ktfAhdmEQqIsQIRnf5OANykz8cE+BsPKOOpCUnKX8EAl
	 BGmfN4Ciwy2/pt1LCiG1qJdaFz7KXCbywGrdSVgiGBzohJJ2LpvsuAx0H/Oh7sviA5
	 xfnJ9Fixw36z30y33MRE6IwUQaMjhByS9PanZ5wGYsIjODug8bXaTyiUI8iVpFAheN
	 0iIQ2NodiXmU0jEY0b84Z3HhdEuhg3kSlyc4PAZiVy0/gpL41kWLkcTbkSgTgLSrg8
	 01yznAjj8/BGA==
Date: Thu, 24 Dec 2026 11:50:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yushan Li <yushan.li@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 5/9] arm64: dts: qcom: kaanapali: Add dump-table node to
 SRAM
Message-ID: <20261224-unstoppable-aggressive-chowchow-99d3ec@quoll>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
 <20261223-memory_dump-v1-5-d2c00c463ee4@oss.qualcomm.com>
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
In-Reply-To: <20261223-memory_dump-v1-5-d2c00c463ee4@oss.qualcomm.com>

On Wed, Dec 23, 2026 at 04:57:06PM +0800, Yushan Li wrote:
> After a crash that ends in a warm reset, firmware finds
> the dump table through two words kept in always-on SRAM:
> the physical address of the table and its total size.
> Their offsets are fixed by the SoC's SRAM layout.
> 
> Describe them with a dump-table-sram node under the SRAM.
> Kaanapali firmware parses 48-byte dump table entries, hence the
> qcom,dump-table-48 fallback compatible.

Please wrap commit message according to Linux coding style / submission
process (neither too early nor over the limit):
https://elixir.bootlin.com/linux/v6.4-rc1/source/Documentation/process/submitting-patches.rst#L597


Best regards,
Krzysztof

