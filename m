Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949477;
	b=I6pDENn67z+OJd9wb4SD8lMHFqnbCI5ouXiYdR6izqJ1PGLw8eltG94NLrwxlODSW0zn
	 mlgJAlFFG73SePbXMhXFWH5psuCFiYcYrXc4Sj9MaPYiHKQPNXlOyTVcTG0aYsuGDBCOv
	 gn9R7VQQc48F5FItKYDt8HHzbkIg3uvgb4Ll3VSEgsGUWAgHGQwo6wA5NYYXVcMeRAqVb
	 VsGu21WkBQjMKezd+66dJ9ryRpWTq2QFYdg64R5/1wphdOczOjYZvHgTOMCAL8CftgXYO
	 p+2cVfeJlAiNhpJYgfRhB/WPpTjN82uZTa6BzOcKZw20iNKreDD+7Uj+V6bk1ezX9xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949477;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nPyC1546TntgDYYEsdpL5Uai6WfQ19hkfI07DOsbsjs=;
	b=iQsz+GCVGRMnpNLbVzlO5JqJ5zw43YetkpG4K7UFAcE2Y+Npzgfexn9I4v4Y6PR82lcG
	 Ofkiugmch5+Rio8K9skNZ84w8IMDqNDw1Ry2QGEuklqq2AVjqfphgWCK8A94nTn29eXPc
	 EEgaSm+EPD2qTu5nr9rMqenCd2OV7DqoQXgWqtJm2M4XjZk0SOq3yUEbo03mtjzfT7gCy
	 laxjqg2eLCglGd4nORMFV9UPgEUCut5JBYAiUa9nLfkKyFsdeZSTOvbR25H0c2SJIkELX
	 5Ra9HeYqLuj3K8/JcygpnSEGrHWOoDKOKuzWWO7NDckwwgdjDh6uaAS3u+5df5lNcgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxMFJLtz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F985606A31C;
	Sun, 29 Nov 2026 10:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxMFJLtz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8D321F000C1;
	Sun, 29 Nov 2026 10:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949476;
	bh=nPyC1546TntgDYYEsdpL5Uai6WfQ19hkfI07DOsbsjs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SxMFJLtzcnG8kuKyoA8XZO+B9PK0oqVOJHswKZk2DktvTH1hqMwbXwLERZOg30K2l
	 HR62eCz7eBYqf2E3bNWS5/B3sOLfnuyRq/0VfD/auMOiYxR/a/SbohNfJfg2Vbu3/s
	 vZTU72T0nb2h3+cuIwy1dXTibOPUtVI9o7nr1OtTVcd2XsdzC/nWjN1Z8vusWRUc4a
	 lYN8Ix8/SlvhpOID02ze96u47qWsm/1Hzh3EyfB2h8hxol0uVeGT3mNuAdGBZVX50+
	 ezJgif5Pu+jxkvbye7dz3gzcagZyKoNqQpoheuUtSoUtdnp6mZwn7+0tC5bADqIUfL
	 aotjDE39LyIMg==
Date: Sun, 29 Nov 2026 11:51:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Maxim Storetvedt <mstoretv@cern.ch>
Cc: andersson@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, lkml@antheas.dev, marcus@nazgul.ch, 
	marijn.suijten@somainline.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, abel.vesa@oss.qualcomm.com, johan@kernel.org, 
	konradybcio@kernel.org, kirill@korins.ky
Subject: Re: [PATCH v9 1/3] dt-bindings: arm: Add Samsung Galaxy Book4 Edge
Message-ID: <20261129-grouse-of-pleasurable-criticism-34c36b@quoll>
References: <20261122184337.6551-1-mstoretv@cern.ch>
 <20261122184337.6551-2-mstoretv@cern.ch>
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
In-Reply-To: <20261122184337.6551-2-mstoretv@cern.ch>

On Sun, Nov 22, 2026 at 07:43:18PM +0100, Maxim Storetvedt wrote:
> Add the Samsung Galaxy Book4 Edge compatibility bindings.
> 
> These were previously a single entry, but split to accommodate for the
> two common 14- and 16-inch SKUs, which differ in several areas.
> 
> Signed-off-by: Maxim Storetvedt <mstoretv@cern.ch>
> ---
> Changed in v7: the single compat binding became the two 14/16inch
> entries below, one for each of the two common SKUs. Re-review
> requested, as the tag received by Marcus was for the
> previous single-entry version.
> 
>  Documentation/devicetree/bindings/arm/qcom.yaml | 7 +++++++
>  1 file changed, 7 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

