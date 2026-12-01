Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133334;
	b=CUg57Ot9bm1uAe+e388gNjwssKfYkU4PN1IJW8Hvw/ZQgZWnNySS3cTdzWUlqBpdV6Z5
	 tGDe3QTJuZUFO11N2K1nSjNe6TjtesSjktgKQ5w8bUadz+88xiQGk310nHHn+wn3Ujave
	 Z/mnq1oDxfe6cKqy0p96DXgMx7Z8s84RvnuI9LfDZpCTU35JBUlA5jBMWJRnTcu+7FFM+
	 BGnBQMOCsj74qZxLx0GznKh8eLIxf0ZUu8LV7MNkT28P9Z81qpx3YbewHs0Czhh9Y6gVc
	 vdFLLtmybE7roF+Sz6HVLP0Hs6hYN0QbWLd6iq10UjcG1ZJsT4xLgROfK76B4Z/HGBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133334;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rJsxKpwF85BTCMOsZ5SLLHHvrtxE0u1Wl1lfi8aK+Lo=;
	b=V8Gn8IZctd4ZsEHiTrW2ns0lS3nPLMgJOj5b1nDzeOVpViFPY549TYgpZ8x6eoJH1Hir
	 WOnzKNJUkZWZhkveuAJ19oo+YMsFvIbTeGDbF2Bl5bQj4Pl3ynX88k3GssgYkhhq8GRp7
	 1UsSK2Nlu8cFtQbMw/Z2kkrJBbHFrMTKcQdeKH4lcK94vOzyIffrAdCTeEzAMLDRYbBZ3
	 VkJ7M8MXCN3/yCKbXUn6IQsnswVuSBjo41MNAc7G4m0lrkZYXLs11MIQgXqjuDonLwS3g
	 Yf0zQdnQgNEmBkml9UHduTbb9Kx7907wfzQMKwzvRo3hJjwE6eas2xtW4EEuNmRCsSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="led/OX0v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C704606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=led/OX0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6201F0089F;
	Tue,  1 Dec 2026 13:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133333;
	bh=rJsxKpwF85BTCMOsZ5SLLHHvrtxE0u1Wl1lfi8aK+Lo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=led/OX0v8jfioveYEyk5wNoq0jVF0WV711c+3axo3ZmRj11atvrjCntgl3cgeuz2n
	 A6tEHdpARl98I7FDmYV6VFAJMo+zu3NzN5elvNmSAIt8tKOrVtZoNBevcRq65TpMro
	 Y0jWsx/NC/KYBDI1wElIFaNR9uyzoYB9b+FdG2Rmm74Kwgn1+XfmDTsLcoxvISgRkc
	 EH+v5OQU1vQH0T4OSDa0/C0bezUtkRnb/yJ4AyiFTwOYdL5ezSCdPnfQ80wjFaPoiQ
	 Rppf16TZe0HEjZWOab7BQRrhuWtaC4+QYJsuV37UACKpTgcNwyWZ74WmxwQxw6lmJi
	 oKui21DmGz23w==
Message-ID: <b5ecfda4-4cf1-43c0-9e90-81a1fa8c9906@kernel.org>
Date: Tue, 1 Dec 2026 13:55:31 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvmem: brcm_nvram: don't cut NVRAM data shorter than
 its header length
To: Rosen Penev <rosenp@gmail.com>, linux-kernel@vger.kernel.org
Cc: Srinivas Kandagatla <srini@kernel.org>, egc112@msn.com,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <20261129215551.20747-1-rosenp@gmail.com>
From: Srinivas Kandagatla <srini@kernel.org>
Content-Language: en-US
In-Reply-To: <20261129215551.20747-1-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/29/26 9:55 PM, Rosen Penev wrote:
> brcm_nvram_copy_data() sizes the data by stripping trailing bytes that
> equal the last byte of the region. NVRAM content itself ends with NUL
> bytes, so when the region is padded with 0x00 instead of erased 0xff,
> the loop also strips the end of the content. Since
> commit a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access on malformed flash data")
> the header length is checked against that size, and such NVRAM is now
> rejected. On an ASUS RT-N16, whose CFE pads NVRAM with zeros:
> 
>   brcm_nvram 1dff8000.nvram: NVRAM length (2600) exceeds data size (2596)
> 
> Extend the data to the length in the header when that fits in the
> mapped region. The buffer still covers every byte the parser reads,
> so the out-of-bounds protection is kept.
> 
> Fixes: a67e2c323a47 ("nvmem: brcm_nvram: fix out-of-bounds access on malformed flash data")

CC Stable missing.


> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  v2: remove Assisted-By tag
>  drivers/nvmem/brcm_nvram.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/drivers/nvmem/brcm_nvram.c b/drivers/nvmem/brcm_nvram.c
> index 1935fe64e7ae..e0ed18890f83 100644
> --- a/drivers/nvmem/brcm_nvram.c
> +++ b/drivers/nvmem/brcm_nvram.c
> @@ -66,8 +66,10 @@ static int brcm_nvram_read(void *context, unsigned int offset, void *val,
>  
>  static int brcm_nvram_copy_data(struct brcm_nvram *priv, struct platform_device *pdev)
>  {
> +	struct brcm_nvram_header header;
>  	struct resource *res;
>  	void __iomem *base;
> +	size_t len;
>  
>  	base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
>  	if (IS_ERR(base))
> @@ -89,6 +91,16 @@ static int brcm_nvram_copy_data(struct brcm_nvram *priv, struct platform_device
>  		return -EINVAL;
>  	}
>  
> +	/*
> +	 * NVRAM content ends with NUL bytes, so when the padding is 0x00 (as
> +	 * written by CFE) the loop above also strips the end of the content.
> +	 * Don't cut the data shorter than the length in its header.
> +	 */
> +	memcpy_fromio(&header, base, sizeof(header));
> +	len = le32_to_cpu(header.len);
> +	if (len > priv->data_len && len <= priv->nvmem_size)
> +		priv->data_len = len;
> +
>  	priv->data = devm_kzalloc(priv->dev, priv->data_len, GFP_KERNEL);
>  	if (!priv->data)
>  		return -ENOMEM;

