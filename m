Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797480778;
	b=afV/1hMoFrGFun6fnP46qvZ/Bnk2viCRycXbzR5bCAfoUSiqRqt+gzKwLoFUJj5fGBA2
	 4GTTomoR+zmi7fK4oqqP1cwVwoQiF04h7YNHZ8NHqz35hzbUkA7NYc3stl6eMjK1i7QDg
	 XZajgj+tMKBhvseJEN2zBNTfhndQn5FDL/jKkOJIBTNp+VAKIT09OH70jxIc5JyqcWSot
	 wz18r2LxvZalR1wbSs4T21kCsL89fmbsoQfEb7XqMtUT+zabMhO2Yw4Ds7DO6/qdpIDgz
	 4iKN4dkTyGHKhEov+462TA95NxdzwXaZOjNeo3malbxuSNMqyzsgHZs87rWPj4NgLEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
	b=rN9X8F+NhixgbyelKOSSFpdmMak6Gh9bM3jR9voGq3gJLaUrfH1zo/1/WJ7Nipx0zeZ3
	 I1fWMbfv54WRsR8Rat0Wa01CszFE8EwEnLbLbpElrfXkIhi8XeYF/+eSjoKGRRyWHhKAi
	 KQdqr9pmKaplJ4syQzKOKnqqaGEe5gItzyMV2PEVkKNhFoxx26mpA540RoMo61QMjuFY+
	 us9zVIMKz6OTE4tAUYDcviDFPx9i7pch5sHJrHbGj3B79fQ3VhtqwV6z3j5Zwcaasr0jM
	 7xFRa8JWlCYPtgZVkBdRuKijfeLnjb/jsD4H9btqSrrfm6Rtp8lDH6vWlN5PPNPjyzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=I12yIzwU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC74606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=I12yIzwU
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so349910a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:12:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797480776; cv=none;
        d=google.com; s=arc-20260327;
        b=TvDOvi6RjOvQaaJtLWnl2DlObfjS2ps51dzk/7uvmod+NgLiI7Q5N88mafm4NviNOx
         +93ZC/X31XDHM7wFm4+DbokHmxphTAbpLISD6qEynR1WK/IvSZtKAIRqmwTJZUSnHN3x
         Hv8d7mTu3mKiblvr06Gk0FiGfzZR8muW5+YGY6UPXpG1ylhMwbl7dExdli2Uwq05r8Po
         PwJuiwPhFL97YBpp3O1AdWt3r4kPJzuUAAR8dQWTyj6s3lFcI1nDuPfKdQ1ZA4Ouzw2c
         IcK3IUkanQOt+Eyv31Eie+1rCAMW0vgPkmheu03+h6fbXKscYzMphN6ZFPwKvqSe/g6o
         lwsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        fh=OuqAPLbUaeegmpV9FDWmldyy2YTTI4mKUmUB+k5L+TU=;
        b=B9eVYiSURoZ3IFAaSJUXxzHvTQ8bG1D1v1Bb+pV+UV7n5KKCZKVSnD6EagaXltXeSj
         9x3qepZusm78uC7hJBJ7bC2VVuL0Dslx4PaxvcX+bx5TFraVzmN9NC44pnde07SYYWIh
         Ho/q9k4QJXaka0GgYOPGTfWZ+JuDnN0djFJxYZqeFh86hNq53ReNnMaLgPDxdWmA0Xbp
         wDjDB1bOBgRP/7MiK/NETmP6XHL1CHBfcDQHPTDgxKZOKQlij4gxRKPBkiKXFfHSGv/V
         u8I+SCWYRD3HoUVCUPX2ctSqsvK9QyuS0pqqQrYcfRgpqk/6QDs+JNfU9UJe1yRI5F58
         bksg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1797480776; x=1798085576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        b=I12yIzwU41a2MA+gPO3P/BTJkWMG7GrV2j407CeYRQEpongMvEa0PkMgRvnqMj2/cz
         bT1ATCjENcrPtt7DQYvIle8wn31mJ6sOabJJm1zmRM9NK0mFBPE2dMDqeqGRQeu3Y4oq
         lIglIsnvO65UxdWwyzm+ONTWpuwr9OCsV5d2xUaPh7GC3iJCLJWlJW/O8l54iL79lyOy
         xT+koa8+wTcI/BLRIgrqoo1BViw3zsgC8cI6JIsnD6n7E8FIaOYIhT7I/VtKgUyEHdaW
         Icc6L63pjT4CDLfXhsPWr8Xyh4E37KA6TMU+TMonhmS0aHJQVv4cPaDxoZQ+ws/2IAzK
         AD5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480776; x=1798085576;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        b=iVYTiLmGykd4s0biSaMoA6pR5m1VGwokyu5Su7vwHEPqwmsN76shOdXeiNeKRx9chu
         AClXsI40C4avt0jrNgAPrBD14CZ1/SFyueOEC307MwErlUrv6o/EI5mi7IR7h/3tJ9+q
         IsPCBZh8BTrS3jxCZdX2dPrrmfgqXQmtaaa43sT5Fy69CL/vWum50qRpwehHk/3b+FFP
         CKaCjPwgrd3hSttD+0zyTYAU35BscmULUcaFx/5kT/c+BfBCm5/O5vag9GH2vRCcuxJW
         +v7QisisuwOEAt5FUU9WcyS+fnLWu55uGXtEtsEwKTscrSiFubu5MpGGJDTPEIpXcjrb
         vgOQ==
X-Forwarded-Encrypted: i=1; AL+hErGB/+WR/2frEi3QCWygEZgPLedRHd0Sj+po0uCqRdJoJyUrJEsbMgIc0zCPCbK7MvkhZI//Zb4stpqDgZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWLNy2g7oTBKHe0N9l3Vk0QUmTel4U/jbQNixe91+ucXkh8X9t
	x9/UDoTio8/I8VLdupHkBHauC1mC9Y753rAKwa58k9TDJu3zUbA6SeG1bM8jowz2Smoxkyt2nIx
	YsFFj2K26jl/3unz9Q7HTQdVIiIUxm38y6PnwdCEbGw==
X-Gm-Gg: AZFdTZfOmnIjp1zQHFigJ9G4NLSK+n/KOtW77kiYBObn7jQzKLoi6/36HUazTGGtGop
	6L1pkq3YeYqw0Zfzc62pKG3Nk+uZftfo5hag/ZsOJrBKk5okpl4KSuzARebOSwFTcmgmI1cL1rJ
	85J/wdz5Kj6Qq129Kw1MjHdeQvCaxLwz1TLM8O52eBAXeo3swbBQOzNRMdwAg/kFnRuv3tJXboS
	nixLccCsNp63rciraClMhDVyG5H+FN4j/zGyZOwYcDmRxcZf+9GGQBDISkYSGrjpz+7wAFEgEKo
	7VMBYhG3pmqQLN3plmN33adRi4xQFaIbbIr2bKp/APc9/HSVxSjNRf+QA57n30wVddPOMox54ZA
	9/sSC6r4hob9wkGuXPVU5nRPhCw6ma4kXL3fvWWaBPJ+V30UQEGKS1ay8Kvw=
X-Received: by 2002:a05:6402:a0cb:b0:6c9:1b63:eff0 with SMTP id
 4fb4d7f45d1cf-6cb3557d473mr248389a12.39.1797480776095; Wed, 16 Dec 2026
 20:12:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216145342.712504757@linuxfoundation.org>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Thu, 17 Dec 2026 13:12:39 +0900
X-Gm-Features: Aa3M54rTo6KNOKG2BS-X2bNnMprfYCJ5bCseTqc1jgPxODbVPCV8o64KaRDXpzE
Message-ID: <CAKL4bV54HQY3pCb3jN29CCeSpkBo5n4Q7-1UyXaeucQMAKU03Q@mail.gmail.com>
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, 
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, 
	patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, 
	jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, 
	rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, 
	achill@achill.org, sr@sladewatkins.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg

On Wed, Dec 16, 2026 at 11:54=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.10-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.10-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.10-rc1rv-g8542642e70b9
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 12:15:34 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
