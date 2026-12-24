Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106369;
	b=Qcbn/Pf81SL6074MXUXfiaHqN+/ZfsAhYs2vQ0wnio6jELrH6BIW94O7P6yY1RCgiMdd
	 b2HgaZQXNotdFKzRQ6wq2XIyJGU7BdK1BQqp6uhFdxGDll57C0ch+X5L1mpavZtWr4lIJ
	 cVl1YQ5GjZAHBL10y24l9ZMi20nbNp4zJW43eL417ucPIv5zoZgGzCbClSIkUx2oKyzkj
	 GJuSIZnmKiVz/410517Gfvnc/HMU8GvdfUKX0tfuYjcoXgkWZOUy9YE/MC04J9k4A/EZW
	 oIBvDuJk+5Fy3psCWPNCdGaIPE4CvlWx5gQ89iXOxV6A/1VjhJAkPUG1TgW7g98DEhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HKphgnnkFILVKRgk+Q9SmQMQlYU/3XrJmwbxLcJb2TA=;
	b=cOg5fEhtXi3BIMjnepwEHc9PV+TUJfVyPu68AOitu6kqjQMZhRXY0YGTdYnfMOlZRt9t
	 OAqOb8a3i5O0lgvUYy2LReb9hUOj3Kxsn1cSyuU63ofDYM2k6eOh1vBdT8cNCqK0oztL7
	 D9kZFpEbC+UCXWvOy1wCRW4qc2+tAK+HvbRgTpl7RyU0hU8Tj481gtKCuDeu2qh1WhsV9
	 4KC1N9TeIykU9KKGp01Q7mXbEWLHNQIrsq1fRLIWQCcu+A7SPLvJQMhFxP/E6CEv7E8Nk
	 75BagGgN3qro1CT/hzZNIZ2QXExU5AMlk3BdGS39iSov/wGlUKXDm61rc3ptZkNxQTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PedCskRi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67B9606A324;
	Thu, 24 Dec 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PedCskRi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313101F000DC;
	Thu, 24 Dec 2026 09:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106369;
	bh=HKphgnnkFILVKRgk+Q9SmQMQlYU/3XrJmwbxLcJb2TA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PedCskRik2uhERN01YmVzFE71hGD4zaV9TNNrGSvveTUirpwtGQ0usan8fJwV1k9y
	 YSg5DxypTD0yhIciPenZ9kkJl5RvYktXei9O7xtnLCK76ab1RkFgD44a/vdnW08GJF
	 8s12uaKAjQS5sXdQDTnxX4aTaEB1M0+AxKCMd1p3WCXt4HTWdW/3vjKxJMA1VCAFy5
	 G1sCIukIbqg8JSKZM4BVtCMW6+UFeqjw29svWxp10ihTyuCmhb8JUqcztwLgT6QZfi
	 omigjXtl8Hkb/ZaP/SqWm29rd3kqMtZaomZT9xR2KiWBrBnGUPNbgVgBwrt+SxmC0L
	 Ptzdp/cIrTnsQ==
Date: Thu, 24 Dec 2026 10:59:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	Jakub Kicinski <kuba@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Robert Marko <robert.marko@sartura.hr>, Paolo Abeni <pabeni@redhat.com>, linux-kernel@vger.kernel.org, 
	Eric Dumazet <edumazet@kernel.org>, "David S . Miller" <davem@davemloft.net>
Subject: Re: [PATCH net] dt-bindings: net: qcom,qca807x: fix the
 tx-drive-strength type
Message-ID: <20261224-camel-of-scientific-popularity-9ccf55@quoll>
References: <20261222190355.3200152-1-julius@bairaktaris.de>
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
In-Reply-To: <20261222190355.3200152-1-julius@bairaktaris.de>


On Tue, 22 Dec 2026 20:03:55 +0100, Julius Bairaktaris wrote:
> dt-schema defines every property with the -milliwatt suffix as a
> uint32-array. The uint32 reference in this binding contradicts that, and
> dtbs_check rejects every PHY package that sets the property, for example
> on the 8devices Jalapeno and the other IPQ4019 boards:
> 
>   ethernet-phy-package@0 (qcom,qca8075-package):
>   qcom,tx-drive-strength-milliwatt: 300 is not of type 'array'
> 
> Drop the reference, the type comes from the suffix.
> 
> Fixes: dd87eaa13787 ("dt-bindings: net: Document Qcom QCA807x PHY package")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> dtbs_check on qcom-ipq4018-jalapeno.dtb and qcom-ipq4019-ap.dk04.1-c1.dtb
> reports the property once each without this patch and not at all with it.
> 
> I used Claude (Anthropic) to help write these patches.
> 
>  Documentation/devicetree/bindings/net/qcom,qca807x.yaml | 1 -
>  1 file changed, 1 deletion(-)
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




