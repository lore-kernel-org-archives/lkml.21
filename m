Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246157;
	b=ofozrEDeliUhkkn2squaLU9oEupy7uGb8plu3kDDTrDEnsCwub2k/FGLiWLnqk0s3b/c
	 8V2e9GUpqhVwnu07PZXh9dRniZYs0hgIi6kLwSkUQ+GRNS0XSeXdTf+OCxQPbRskiDHL/
	 3+ndHGhYR+auCRSabZEcDg3zY4bdRytktUKpx1ugpb3Vr4fGeA5GbCv9xZJDRBG7T8XHZ
	 b5BctP1VmgNlg5sAy8YLb8zpaFWxlGWwVpYTCbbL8YnS1UZA75CQyyWjKEkPap7VbSeGP
	 I4S88h2l9YPvMQp+eQ9dVIz34Cah4qVAGb5BCB1Z8ebp141GO0U6/PAPjCg5Wlf6itw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246157;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EPH6zAFEnXG9jaMgUJFZ1TDWjKWQjgZHsMWRczhP7Bo=;
	b=zxrWI/ZKCMO9TgK6q4nzjfTwe5b6NKmbhiWd787tZZaCu5cfwKX0Ccfl8G+/YrkkVipb
	 lWLwpV1NZA4RMR2paa9x9cMKIpGy5m1IPAHfNGV8PmpruIWYXbw481QGG68a6lq/XwaDk
	 Hsi0YspXwo8qUWkAoXmEPlD4QZCbpa6ciIBZlD5tXXUDeUhE1b2XFL4zUVL7pU2EvVlhU
	 AyV2nR6/dIsuXPYYQT4fy1vo0KGP6QOOD0amL4LOGIfTJ7L5TYmkmL2Fnh0GJwsVcs1RS
	 BWNr2u6h2LRBISHQ+yP5EPeFdJufICIJ0hdvzA9a50LJLsDfYiyxJhWeDiztQW8gVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKFFxtG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42CB606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKFFxtG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C0B31F00936;
	Mon, 14 Dec 2026 11:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246156;
	bh=EPH6zAFEnXG9jaMgUJFZ1TDWjKWQjgZHsMWRczhP7Bo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ICKFFxtGjtHnwF+rc7Te7X1UXqlC3h4Kz/EhPAxGuLtIIF9mCkwAVyJVFPPFdGojl
	 C8gG6cV46EX+Bo/aBSKRYgW7E/mrSO4UrbCevUaRYEJ3Nfj+7cJGMX38KWA4bg0rdX
	 47S/t/8Pc3vXeKVnrNtpVWWOPtRcw3gUBhr/7LRdokCoPeEP7GNCnPfZ7MJGo3+x7z
	 I9G7wHQOlxNp2Ama+moGPDtF4R4yJ/DAVilJypqjWVzKQLfG3GbLHwYDjCSHtwbsc4
	 VqqGG7CLvkg0aco0LZ0AYlkVJUuPmI7srM64tVUBqxgTvAvehZqTUN57gSoF4RpxO2
	 veTcIDFajHP/g==
Date: Mon, 14 Dec 2026 12:02:31 +0100
From: Thorsten Blum <blum@kernel.org>
To: Francisco Maestre <francisco@maestretorreblanca.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] macintosh: windfarm_ad7417: fix coding style issues
Message-ID: <ax_Mx--R-BnumkLa@kernel.org>
References: <20260503005723.68888-1-francisco@maestretorreblanca.com>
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
In-Reply-To: <20260503005723.68888-1-francisco@maestretorreblanca.com>

Hi Francisco,

On Sat, May 02, 2026 at 07:57:23PM -0500, Francisco Maestre wrote:
> Fix several coding style issues detected by checkpatch.pl:
> 
> - Add missing space before open parenthesis in switch statement
> - Fix duplicated word 'a' in two comments ('a a' -> 'a')
> - Replace bare -1 return values with proper -EIO error code
> - Fix alignment of dev_dbg() argument continuation line
> - Use !ptr instead of ptr == NULL for NULL pointer check
> 
> Signed-off-by: Francisco Maestre <francisco@maestretorreblanca.com>
> ---
> v2: Resend as individual patch, not part of an unrelated series.
>  drivers/macintosh/windfarm_ad7417_sensor.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

[...]

> @@ -63,7 +63,7 @@ static int wf_ad7417_temp_get(struct wf_sensor *sr, s32 *value)
>  
>  error:
>  	mutex_unlock(&pv->lock);
> -	return -1;
> +	return -EIO;

Please separate the cleanup from the errno changes since those reach
userspace. A failed sysfs sensor read would change from EPERM to EIO.

> @@ -141,12 +141,12 @@ static int wf_ad7417_adc_get(struct wf_sensor *sr, s32 *value)
>  
>  	error:
>  		dev_dbg(&pv->i2c->dev,
> -			  "Error reading ADC, try %d...\n", i);
> +			"Error reading ADC, try %d...\n", i);

This would fit easily on a single line.

checkpatch.pl shows a few more warnings, some of which would fit well
into your cleanup.

Thanks,
Thorsten
