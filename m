Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664626;
	b=wYa/txVxKnZslgmcm6xzSW9ofeiD52N4Wb5DOvI+QMSTFNNsgBB/7kYboWomK1okWbBi
	 AxPUA60jac/GScIHeid+XzmVEYlvnPTmwzfHe3Xvhx2T+URuZJGaXUj7h9OJ8QP/gRc3k
	 F7efhVIJN4oPO4/+pDsC4sUZyMRChrCcGmJ8v3fyGyJkPEl5wg16gNGWI/hTVgic8dval
	 FN1yQHxIe0Gk0LGkVNcXCbzjouekx5EUUZMzZ1M7A0AFpX4DQOEeQdT5IFiD8jyjG9991
	 mjEDG3mr8DwcqqkoKY3YwBzyh+PvBpGGoV6hdhLJsqJdGEolGtOhUrImX/vSvAwYMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
	b=OPd52yZXyM4DtUp9jb2WVcpdxOMiOyBWyQQjWh96ZYOG91GpK1OyfZQLW9/54SDvG44V
	 VSwkpurzxK/5nLOrA5/DgkU2CFcItz0IH9CHp2vTQAewxim302iHHxBbL1JpPxAjzKBXC
	 DN4yJspSysWQQaa3kgkquHv+XLBTNgN409F8IEedYzvR5N68scEFwLWFxOmL1BE+ENYRe
	 CkU6kMei2lmRdIfmSwT9whk/1QOK1nSOBIZj2l/JGBEhijQ5BSZ700uyZL9NVLt3bFrOn
	 10bgPJtCUYXOp1xx1Gs80oH9LMVKZgd8IiK2fkni7AKkMOaENMJTEdLR7h1DBfdY3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="cGG8ns/F";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC62606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC62606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cGG8ns/F
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so746008f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797664623; x=1798269423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
        b=cGG8ns/FUX3EohCrLpoWAbGVGkZm7ZHm7lG4FySDgbriz7mYMJK3ovg5M/NvXMnb6u
         Dv/Q0rHfCrTD7ET8FQkHHcNauXPYnc1920MzPQjFFV1nTGt1eq1qCjBrZpAax+4ibSmh
         2d2i4/nyIbOvWnHbu0wC0gtHanmfKI4ukLUkk0JRMZ0UKHDxdhv2xHf2GxIwRm8dpXYn
         g4hv0F0LtpHYw+9+PFsBCoqw4ySTRVXuHsnr26nvUMi2hTlm9pLgrb09aPSEi6bTj7dQ
         uSC8uBI1xdHd3pRYcxSdo8jiz5N3ZL6JzgJ/DNYKCHH73nHlIQblyzOxD7FgUwgCNBI/
         1HXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664623; x=1798269423;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
        b=fmTtjua3pMOAioAs2K/LYaPU6RK9AWt0sNqzgfrnwTKiuQLXzW51hLwEV4ZRGIr/yK
         8zFgzv3Fw+te+MH0t77dz3SxOVl/X/wFHor50F2BGpYOnvUgQjxloBImorQe4wDZz2gK
         u2VZj6RTetRm/7c2g+DTuhL117ehBQ+BW+Y7c51wS3ktDRAeReahUE0cpQClY2XiucZf
         ++ChNP/hYiNgLxwzP9mpvs2Gp2956GaBJXS/nnwxJT/E0UxArBAa3sLICly+ULWUnfBt
         eFSnPaNhNr8zTYpY4cA/HzdbXjA11Q4+cuehkKP4T1GQ8IfVipeNdJKnA1ln89pXLWEH
         TkqA==
X-Forwarded-Encrypted: i=1; AL+hErHr55p3Wy+MX3YMmfMkpxP60OlzzYMJXi9BLW372362n5y8/c4miI9o3StAvqF+faLnHG9t/g0aOMOjshM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdcV2JUQkfn1JaBVQG4TAc3OyvGwFmDyHIO8QUJtOPwlhmStLP
	5KrbcRZCSzCi7p/44XMcIZ+PZmszYN12CpMMumo2iQ6Scf2STnh13Hlo9trcYZ8cY1Y=
X-Gm-Gg: AZFdTZeRoiqdCq705lZ3s9CaaESoaHcHhTevzEWd6RY6GPGN3szWWNfpsZB4+lNGKkj
	5PSxrbbVFtlXtJRannlrLBuAaB4mBRtczeyZqFh8tTYzl0UWELh2G6w9uHTwtD+cqyKXuuvcXeE
	n5g5d7D3kE3mK30uvFgbNL3tvlbIf0gckVuWWO62mMCFn3xCl5Rb5Ho3N3nHWxI0OD1VKYAAAff
	lGwRgyg/o0mtTfbSCdKKCkRu93LD73Hw7wRUcV389JmWQJf/RXzgARbgB5FF1R9yO9BX5gJobvh
	NQTLqyo6Z2Ix73bgUwVx1gVh+GhfN2pnnyqdRHp0E28ngpOPAwBqorB7shC6oNOX4PD0j7IN8Yy
	FbCCaoN/ExgNJFEskNaPjaqDfOWAoGFhYP6V8vyFIWxhNREzlXStnKPtrysz1qIVBnqPL5Qz6TU
	HwO6Mnb8QVLvXryzQhQYjzkYc9Yrm3BETvSonpcHRTejBqbWY2s8ho4RNw8TV9VhhFLMOCyVaaC
	wygEvt2gkgmNk/SeIbkNIHkPg8BNtpXF2OvoX5cT+M34pbQdKdDvxH9ySRt8Bx0K6Ma08tPXLBI
	lRbvHRuGtzckVU13y1eDfIICppoOH2mmxraHouaT6nmE1lPiscgRow4VjBAt
X-Received: by 2002:a05:6000:3106:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4eef6cd2beemr1020972f8f.31.1797664623159;
        Fri, 18 Dec 2026 23:17:03 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm1476730f8f.23.2026.12.18.23.17.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:17:02 -0800 (PST)
Message-ID: <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
Date: Sat, 19 Dec 2026 09:17:01 +0200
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
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: Brian Norris <briannorris@chromium.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, google-soc@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <ayVn_tMn2vUQ8Z0C@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 7:06 PM, Brian Norris wrote:
> On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
>> A dedicated mailing list for Google Tensor SoC development is now
>> available at google-soc@lists.linux.dev, archived at
>> https://lore.kernel.org/google-soc.
>>
>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
>> alongside the existing lists.
>>
>> Signed-off-by: André Draszik <andre.draszik@linaro.org>
>> ---
>>  MAINTAINERS | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 08f70fe7acaa..409e4e1b0fe7 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>>  M:	Peter Griffin <peter.griffin@linaro.org>
>>  R:	André Draszik <andre.draszik@linaro.org>
>>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
>> +L:	google-soc@lists.linux.dev
>>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>>  L:	linux-samsung-soc@vger.kernel.org
> 
> Since we'll have two soc lists (Samsung and Google), does that mean it
> doesn't really matter if Google SoC stuff all goes to both, even though
> there's a pretty distinct line between "Tensor built on Samsung designs"
> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
> etc)?
> 
> As a developer of "Google SoC" stuff, I don't care -- I probably want to
> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
> would think differently about the non-Samsung-Tensor work.
> 
> Or maybe I'm thinking too hard. Information overload is the default, and
> everyone always has to apply their own filtering (manual or automated)
> regardless.
> 
> If we did care though, I suppose we'd want to split the MAINTAINERS
> entries.
+1 for the split, otherwise one ml entry is enough. The idea for a
dedicated google-soc list was to not pollute the linux-samsung-soc
list. Keeping both under the same MAINTAINERS entry defies that.

Also, google-soc is not a subpart of linux-samsung-soc, like
linux-samsung-soc is for linux-arm-kernel.

