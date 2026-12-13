Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187201;
	b=XU40QSwWVcops+IYDw6fybD4XuAmIAYP1aJ4bYuSjOzDybS65rUMAyKDKP0hx5txG2+e
	 vjgvqOQxS0oSF5mVjcI/AY1Cl0JsijuHQRWyoNNklexGj30z5WGqpfckPHMaDcUuMgT2r
	 lyh+Al7Swmn1Iz+WqTU0lSyAE1K02FHKI/dcKfTBLxZcIcTOgM92ZSk3KXC3zsIf6j+z0
	 PY6DfnpcQ15AMYBkC+yKe9E+wRehQNemZp2J53LuipjKxCmF65FVMc1bGd5NJOELa20yp
	 aZdMslQv4XOyRjRF9oYcls653hi3a8QxbVEJjSGWbdb/Y7NwYuUrJLtt+qsYHFTcpCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187201;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Rd4iGvOfh0UvYw9di3VI1xhBm3G2kadW02oEaLaJgpY=;
	b=vDHM7g2s3/TZ755CbpYL7iRNYAC2kfOwgNjiYbISATgkJ84pXNqdVefzB2o7f6iqGI8F
	 2esgaQDqZUr9oibZNm/u4ESlewUeHL5LOCRknUBlj8kDJbWy+NrmiNboXea6tgs1SB19X
	 302ycnahTtoD/vM5qUVHjWLwoCvNDnE2S/5cP1+3qjvuimeH5OZFPm1+VjOhDUozowtaV
	 5Svfo+uvc7kuEeUlIGpLl392NpCMLB5ruAdmY2Nvd/o9/nqaGg0ygtlTUfbXE2h/5d6mc
	 EMYJz/ey+Aca74uKEzEh+3cs4dUOKlaM72pCnTN/NF8GizFWe5gBHlrs2OhTr1+JeTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=kL0xFfuJ;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B482606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B482606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=kL0xFfuJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=Rd4iGvOfh0UvYw9di3VI1xhBm3G2kadW02oEaLaJgpY=; t=1797187200; x=2112547200; 
	b=kL0xFfuJjuFkOB/+/adQDomn4cENloL2eFHqzMdflkc+LC8YEXPic7gIxNU6b7rQJjr5ttONImY
	CAuL52zPj8cKgIsxE8r0EhtMSO4kXGwoKt6zF6MT0vYu/OxZOB/sK/uyWVqXIyXPxA5MwEHQH4SKY
	XA3QoM1d786aUTTh+ebFQH8mwmUpCkln6YqLCpBKwT+nFdDcToF/JNR6D/gdsmlH9otF32N9ukpgm
	Pxk8/hq95jkfJ/054Z0VnN+s0buNYFL6vsB44EG1OosqUoqwc2HBTn3063G/BoVsDvBbZTQwI8ohV
	JOh5n1H667ilFhoiEUpab9ybcVdi0OOsnBvg==;
Received: from [179.93.15.111] (helo=[192.168.15.3])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xcoUB-00000005ZCX-1gDR;
	Sun, 13 Dec 2026 19:39:51 +0100
Message-ID: <d97a58df-e68e-116b-26db-b1ae9a1d3051@igalia.com>
Date: Sun, 13 Dec 2026 15:39:47 -0300
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH v3 1/1] pstore: Use match_string() helper to simplify the
 code
Content-Language: en-US
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org,
 Tony Luck <tony.luck@intel.com>, "Guilherme G. Piccoli" <gpiccoli@igalia.com>
References: <20261211214256.1687283-1-andriy.shevchenko@linux.intel.com>
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <20261211214256.1687283-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/12/2026 18:42, Andy Shevchenko wrote:
> match_string() returns the array index of a matching string.
> Use it instead of the open-coded implementation.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> ---
> 
> v3: left headers untouched (Guilherme)
> v2: fixed typo (LKP)
> 
>  fs/pstore/platform.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/pstore/platform.c b/fs/pstore/platform.c
> index 1ad6e40f4952..62a7d9d86b17 100644
> --- a/fs/pstore/platform.c
> +++ b/fs/pstore/platform.c
> @@ -130,10 +130,9 @@ enum pstore_type_id pstore_name_to_type(const char *name)
>  {
>  	int i;
>  
> -	for (i = 0; i < PSTORE_TYPE_MAX; i++) {
> -		if (!strcmp(pstore_type_names[i], name))
> -			return i;
> -	}
> +	i = match_string(pstore_type_names, PSTORE_TYPE_MAX, name);
> +	if (i >= 0)
> +		return i;
>  
>  	return PSTORE_TYPE_MAX;
>  }

Thanks Andy! Feel free to add my:

Reviewed-by: Guilherme G. Piccoli <gpiccoli@igalia.com>
