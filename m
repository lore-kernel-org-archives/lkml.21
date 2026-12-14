Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259658;
	b=XxYY0qWNF6tCsPdAeyyxL9M2DuHgpNkO+tRuutTXWsweBd3pGVtA6uMW3kqdxohuI7cR
	 EDBLrxyARzHzzdQzqdKbGNlEhPEs6aWZHvRV9pepxi6wohWumvvMatabIeXsLAmbBZAwo
	 RUzLJzY1kHCZ5t1/sxfvfzIf89LHiSjO51Mm3jZcuwk5z8jrpapU0NrtXwqYJBE8KFiLC
	 qnoY+Sc7FhvLF0mtZuhGbLeVRo+FgI0ciJuNCAqNd874NjMEbmTu4LCrb9taBa9ve14bY
	 FS3cm1G706ZYM+arm5j/dt7GI6iILNvN+0cXMgghwauKCFT8wg5XZ5KnSO5jSz97WFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hhV+VO36isU/MXM7Pf+SVCAC4v17fH8SARE00gmU5YU=;
	b=wM5+/hSPyeKNxxZhtLbFuMPM+sFtQGps4FDMcVYSiShxWcx5qM3BihkJbeKbEaoUABzL
	 bA3b8dGhTXcl30Ece344jfutvdPSn1cR571Ic82UfLZqpxKwQ+yYZ1dkFT7S9+eQfV2aI
	 0v7ctnBFORN0QP8E/PdkcrS5ilpXmhjiu4aPzA2YfV5/XwwW+HLjPBtVmQClyEDtZ4Qu5
	 j4Lmky1cYOVLCcIRCUIIvHaW1TxsmRCZpmZDmfovBv5yMlsQzy95vlyVUYreQqRe/B6D1
	 ROmjQYqJdMKqdWO9rSzxIU65voPmECWU+H6D5XL4XH0WVZKlCOskgpnFBWnqgrdrAwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1LnLDUe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961CD606A31D;
	Mon, 14 Dec 2026 14:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1LnLDUe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C8F1F00936;
	Mon, 14 Dec 2026 14:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259658;
	bh=hhV+VO36isU/MXM7Pf+SVCAC4v17fH8SARE00gmU5YU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n1LnLDUe8zrwcRsH0O7gTO8IN9SqiWAB3IkHV+/pwVK8Uj9nl06v7uLG2iAg1k4j1
	 0z5n/PK73CrypP5InsQ2rqzMPWb/d8+aWUkcPM6f8Oj1YJPPISP4c0QiFORILqu5Vn
	 UH+53nJI4HZ0IQbTsQY5GpiAYQ6GLBeYWhUVXvVLS3s8QOxp6EvLaWRGwu5PPNq4sf
	 Bwhsq6hDQ9dBV04uTueiCXB9cBsqZd29gCPv9PhjPFkjbjiLFF0yarSFk8A11Ol+JS
	 iDyq7Lr3cw2mpxHOCk0MDDwZsWSsze5nO+QqnMoLVhmWz4sdA6EbK57CZAtt804OAv
	 /HLKAhUjLopOw==
Date: Mon, 14 Dec 2026 14:47:35 +0000
From: Simon Horman <horms@kernel.org>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: dcb: correct the enum values named in the dcbnl
 kernel-doc
Message-ID: <20261214144735.GS192805@horms.kernel.org>
References: <20261129014123.57368-1-ndokutovich@gmail.com>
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
In-Reply-To: <20261129014123.57368-1-ndokutovich@gmail.com>

On Sun, Nov 29, 2026 at 04:41:23AM +0300, Nikolai Dokutovich wrote:
> Two kernel-doc blocks name members that do not exist in the enums they
> document:
> 
> - enum dcbnl_commands is documented with DCB_CMD_GBCN and DCB_CMD_SBCN.
>   The enum has DCB_CMD_BCN_GCFG and DCB_CMD_BCN_SCFG, and the
>   descriptions were swapped as well, "get" for the one and "set" for the
>   other.
> - enum dcb_general_attr_values is documented with DCB_ATTR_UNDEFINED.
>   That name belongs to enum dcbnl_attrs; this enum's only member is
>   DCB_ATTR_VALUE_UNDEFINED.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

