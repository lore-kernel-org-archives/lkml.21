Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537162;
	b=LvkneTpeQNLuxhnDi+U8ivTvAvhNS9qzDsZlt9kdaOPJXXuWxfnlgWJzvc73rrnI9DeZ
	 UGRe681eIgM4ce4MoN+7nS6Q5NaK4o6KygQ05n9zZTVHlICrF8bDvKZEfb5QVEza7gBoa
	 iorL/Yy5iN+RJGseaxYTh+83unI3ge5HC0gy7vxOdjaff14anaeLQ4R6+H9j7ttzamyOM
	 GRnBS72wR5qwEIs7q2mpA/pdJnEYhfpRpJbJmWL+SW+ZpkaxlXSteM5nKuSZzGUZYMhqL
	 kHtRCODmJC3SyeP3EXeslDH5WfbFFSnWZg5oubIIBjgV8IKMAycSPK3Nn9ZqYW7glFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q6iSMYrlIYcn4g4yqXZQztIRTleCwHd81F/oWHPsMNU=;
	b=jhLG/QMdGlsakRlpvJQI8ben69BoN7/T4gHutwTbbtumCVasyEyWjy8bgYIawbDitgNV
	 JF2MAoZYjDBpTvZvCdRmapBYpD8QmvTo1G30Ku0Ummb9pPtXCIIdwc4/vZn0rHq9retGo
	 3EYz37pyjPefcgnTnzj4kBSdP0TTndzVCBnuSBwXjptRph6/QiIFCnNm3Mj/hLZoLpVLO
	 E2RhBXOH3Ux3DTPJ6TN8gIiVro5JgB/dzUmwm2FjJI3khOzhJ5d/xAd0mE/ScI1a26TvS
	 0eW4xPiROyssUgRiXlRQREUA1vgvlydrr9yXiMTjR1Ie1lmNC2Na2/larwdfWekjwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cYK0G6Wl;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5B0606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cYK0G6Wl
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so3644863f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798537160; x=1799141960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6iSMYrlIYcn4g4yqXZQztIRTleCwHd81F/oWHPsMNU=;
        b=cYK0G6WlVMG5/Vl/9iNW+tnhtnXLr7ZwJ0xTb1ZbmNNEXpr9DwZ1Bbs/PCGAxuue1a
         yj+OKiIFxIiP9NiZOjtPgpWXkjCFD7e5KdThgt0hq9JyQviqNUeI3K1W3/X/EuQmtncE
         9YYaP1ZRU11yjmOtjaLY+1Q9vMFU3/Adha+6/8DqM6MzE02/hoxRPJ8SNE/2WiLbJ42R
         KCtuUZmZRgH6WG+TcRy7pYap3ZgCluRFLqD76Ly53KkdPmtXmKBsHkyyns75nilcLpjI
         iaf8DaSneTL4TXI2+1AHp9W+MSS4wxYiro7a8Xssz6NDZjqSh+8RZDA2veokFF4cW9un
         Ycmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537160; x=1799141960;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6iSMYrlIYcn4g4yqXZQztIRTleCwHd81F/oWHPsMNU=;
        b=FLNbMnCSYP7v0OPB+AsU5AMrTecWD7Vo+qvP0DPQahkHZbm20UeDb4CeRjv65NJ3ef
         dI1dBww53cJXShfwKNT17jJWSrGmsyfONH09HYz2zLKu/5HLKtN+ZiMtvT2SwMl0b/ZQ
         h3M7D3TTzh5I9gXxDrPaHLrnOAjY6mnOi1Ejv3QrDb0GYpvFOjrwT8NSmVbISkAjhrO7
         lkIMrSOllHV5J4OOf5msFYNwXQBmrgAhP+coFhciqVyRRKwLcimCkOQUVOHFIxmOPbVv
         6irUMM7DBXB/FI5RJI6pk+oZp/u1NL1TFM7nY5109l09G7/T2UGoTGQpKhUPp9VUis9X
         nP2A==
X-Forwarded-Encrypted: i=1; AL+hErHGaTqeFxgpnhm+PzVd7Sld/DNtJ3nb26+SLv/mCTlERS4qYtCYFsRT5lOmyNr0cQGpfld5MFdAQ6C4KfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFJBvGp4Tp4QNfIF0nET8X86aIEn4STCnOSqFujsJQbXEYtSBm
	Sfmb+DwyQuAV2aFfw+kza9LUAnIJ1yqnWR6dnPHhu4yRYl9VjPkpn+S/2ega1MvU0xk=
X-Gm-Gg: AZFdTZdfyUmEjKITJf4E+A1QGKOUoalQ0o5SzfObTvq6Qgd4QkioiX+8om+3Gzx02O2
	h9I/FhSG1RvFEXlPS+6eXs5OfboTZttY+VFsE5WcYNCONailad2+xObYNjQ2CrHtLRm6nuM32rA
	e9Mh2g3jx+JJGLWSUIPzve7hGDfusSEQBTsyA745RrJiKf6nMtgB2KmuZVMJQZkahz6Co2Uf6jD
	8fwN13F7MZNMJ/449ctSLsCzPKvQ6ToJAWUXlCoHtrYFY86b33ySRQBIuvueUZ4uFW+wO/UADbP
	+SWSy9tz/cA+DcSx3MKsw0XMM74BoK78DNW8yMm633sylm59i9Aj+OyH3ZsGj8DmNffdBh2DejM
	lTwpwt1gE+uHCMy45NJ6LFd6bF/f+r563ySUGstbwx+IsLIcZmoUcoT8dIccx9DU3z0NyynqOPi
	n6bkPqT8r2uEd8KGDvRncpGIfF6FYEShOnTEuVFu1smdIHwFxagKokLekWrFaDJMI8o8oFiUEsx
	6aCCsdpxTqV6+xizxWViJA0EirOyqj40eeT+R5ruFobEBbIjDqZvbzjCr4QHWQq9oIKszIAiamE
	USU4zZafxfpwumTn5Y/GPVeKDAs0ZQ0IIrMmKXkSmqZqUGPDmH+EqUGEAVueraeMgzljM6qlWbi
	n
X-Received: by 2002:a5d:59c4:0:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4effbcca405mr36209036f8f.43.1798537159877;
        Tue, 29 Dec 2026 01:39:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm31010089f8f.14.2026.12.29.01.39.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:39:19 -0800 (PST)
Message-ID: <f010d46f-7ae1-471e-881c-defd89609f81@linaro.org>
Date: Tue, 29 Dec 2026 09:39:18 +0000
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
Subject: Re: [PATCH v2] perf build: Allow NO_LIBZSTD=1 with shared libelf
To: Dmitrii Chervov <fary.ru@gmail.com>
Cc: acme@kernel.org, adrian.hunter@intel.com,
 alexander.shishkin@linux.intel.com, irogers@google.com, jolsa@kernel.org,
 leo.yan@arm.com, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, mark.rutland@arm.com, mingo@redhat.com,
 namhyung@kernel.org, peterz@infradead.org
References: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
 <20261225013548.2599790-1-fary.ru@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261225013548.2599790-1-fary.ru@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 25/12/2026 01:35, Dmitrii Chervov wrote:
> When libelf.so depends on libzstd, disabling
> perf.data compression causes the build to fail:
> 
>    $ make -C tools/perf NO_LIBZSTD=1
>    Error: libzstd is required by libelf, please do not set NO_LIBZSTD
> 
> I discover this issue while investigating an
> unrelated problem and testing different perf
> build configurations.
> 
> With shared libelf, the dynamic linker loads
> libzstd as a dependency, so NO_LIBZSTD=1 is not
> an obstacle for the perf build.
> 
> Keep the check for static build, where the linker
> needs libzstd to resolve references.
> 
> Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
> Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>
> ---
> Changes in v2:
> - Improve kernel message with more precise details
> - Explain how i find the bug, and the patch goal is to
>    fix a technicality
> - Change the identification of a static build to
>    make it more elegant and align it implementation
>    with the file style
> - Link to v1: https://lore.kernel.org/all/20261222150821.2074925-1-fary.ru@gmail.com/
>   tools/perf/Makefile.config | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 78423b0dcc73..71bc44465c3c 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -563,7 +563,9 @@ ifndef NO_LIBELF
>   
>     ifeq ($(feature-libelf-zstd), 1)
>       ifdef NO_LIBZSTD
> -      $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
> +      ifeq ($(findstring -static,${LDFLAGS}),-static)
> +        $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
> +      endif
>       endif
>     endif
>   
> 
> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165

Reviewed-by: James Clark <james.clark@linaro.org>

