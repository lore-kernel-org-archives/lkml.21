Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944573;
	b=j+rEcr161GG/eY4FPE17JiNooVl0CKTB9qDucxScwlEtgVstOzlOVihcjhSMgD2T+73Y
	 ddXa9u2DmT45KBOL2LLtAR9zDc4qd2jlAmPHdoL/+CLq+3m9IZxpM6i7eXjgVJdXH7sH6
	 wVV8GwctfalblHT2EQbsKoIBii3y7UEQjPsTbSetv639Uf4hsUn0eQDAfS80SPMGO3YaE
	 /WZ0MJMJ0nNEeJmN5HQFy+jetV+w8HxJ9aKY5guKm40riUwDNBGGX/RPyqrn0MfzKlZyh
	 yf/e2+k2pVjH6bb4Hv4i0cFEEU+kJ3jL+wxP8G9Yr471dAKXT0Noyqf4tghoXhao5mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
	b=W9W28uKMBN0Cflp4sXrk9nwtFoyf8zrxVGmRDj2k5hi06EKOjY0QMnt0yFAv81SidgN+
	 PRBE48OPiy6EDcsnkqkhr+STRP+t7ZD8X7l3NK3b7D0PwZx3XgUdKQB+rUIik04dx4vtg
	 1gVGhHjEYFZCSNbFiqmGAla3ImRm7GeFh8HUaWDOAXlQEAhMYSNJGHZEaFwE5pWuTLs4z
	 iNHva9cH3AgH+1aOAWBXbHrUcR9/+jWSnEuM5RXcGKjkUeyeojcG1DshDkV1L1lMcax71
	 x6PAc8ZKQUl8i1PVTx37syKRXH84P+y654Y5NJNLJjO0fhZVlhuLlvSeusuFYfT6bUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=rif3gP++;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C6B606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=rif3gP++
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681d7999c8aso641202d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:02:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797944572; cv=none;
        d=google.com; s=arc-20260327;
        b=AeSmkYX/vDnnNyP3gv1igBqR0ocHBo0q2BsHfRTf0mqmxrh/yhGFY5Q4/4KJSip+jY
         HQBge+Kf8xLcFGFdRIf+KNjTYzqsc/fOol1+ZgpNj9UxcG3GrdDshLJRoeWGfwh3+fRw
         meIqwQ6fWKj6S4GNw9tFvWT4EOZI8iQXU7qOXQNSNJa66faXWAWGq/8fZyzA7TYJIOjx
         QgJhTy9v2yKx9V/0B3aFU7KlyCryM4q3y+R7sg+b0k5kq8nJmr6PDaMJaPsr4R/AIpHr
         jchUag3/ucPTmOTNzlXCATiipfKHvDoUBCrMdvnl/wwGl2NX31ZhKnOUwYqaIHVBb7Ca
         sFXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        fh=ytA7mK4e6qeDpdeY5o4dPZDFAiTPI2oDRIDbcCBMs3A=;
        b=LAS8M1JmNrLQnDsU/pDbBe5HwZbraPYhLYaAUXZHM3awq4bSfARnrfgyT6PdtNrykZ
         dHN6HMSzuzAyiBqCqxD6IsWoCfkL4UNHeNZ6ccKrmNQohMTiZOIFFIfaBindxkXkfOGV
         GHMO1GRuyYqj8Wt415kr00KBmMwG3ES9d1nqs9l8eVcWigDJoEAvWc5YGItymx+N3+0z
         VKjzKztw/75dZZdIBP7RCfpK9V3fC5BG0o5swPHjy4YcTv71LX2atSpsFBj3VJ+ENtfA
         5GTHFsEY9LY9foK86i3qYZ8RGSZH39zrrkOxkq/dldyGZcMohlZtLT839DtXL1koY/qg
         5g9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1797944572; x=1798549372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        b=rif3gP++Koqng5EAtJVM2GGqvzSXfA5cLsZKcbAfkF/JbJDlo+71iO3yVKt/BdG8Cg
         4tbai7wQG3+KgWbUJ/FWzD7WDgOZh+26KfXW74DxAcX5SvPX2Lml0FFEZwpnf4+Y6NO0
         M0hW97tergYCugrvqd+tOmHn+W9jwqoqpcbdhWp+NcSYvQ6TlfGTKJh5jQdMiqotm2jD
         oYKW3W0SHGT52s/0b2H//L4e4sU4sC9u3XoZ4y7RPmYHSEwSc55MTQMQn9l5Ot1MVcsu
         dgcj5GQMg9C0J39OFfD9vcw9ecbVoOZaLodvTqrtILT9PvguWANh05JtOTMAywWO+ut7
         Ur+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944572; x=1798549372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        b=UnYfV2XwDb1jo7vBUkx76OYdZ5sB0AnecBXIhkMg0gHGKnBZW6zrkQIDXeG2rzfqNK
         9uYkR5WmV5luDkaZ3TdjWHOuCWcXBAYRAMzxlt/P/bPgPi+KfDvpBOhA4omHMDey5gQt
         7ykGWBTzxJSn4kawAuVEkQw+JygK0dSrdXtKSM+1M5NAvTXokknZwgFQfMwy2tqvjIqv
         a96jBUHJ40SOkdjZB2PosoE04TsXZ3yJOYayEJS4Cqfnsy7oKPnGpX9lEhQULF/DMxK/
         5J7HxezyzfUzDPHz5rxmgXopC97uc6OEq4ZsT1hjLngxFDPbnKU3eUrNiyK8BAoIZgbr
         2t2A==
X-Forwarded-Encrypted: i=1; AL+hErF78rAopv7AKQIfPjOxyzubKp69/jViLV6RfG3Th+AuVfvFtYSkC1cNxAFf0EsyEf5nloul+WVIqfeqrBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFMbMKOdjnMqc87wjbNTcEmMR23Y9sYZD6Vc65KZtiuILbZQfY
	gY3iK0Oz/PNoXpIPwSfu86opF4dcPWFqBd7OouIHukjECyWWDBfyEaGf0ZRQ21mCsoxSMHharIh
	wp8j/ElNakEMbRuq6EtgC7BUQJkzICuu4rZXw4JKhoA==
X-Gm-Gg: AZFdTZemb3y6BmWcffiwfIXi0pfxOFAvc+7gR51y3opiqNKeTQlvDk8dFpQv1Nl9tL9
	ZciyNaXfBrsNpuvk0pCAcnt88JyUhDwUwkcckGkGRCx6eQQdCMHjEojlsIdAszQ0z/R0apRDt38
	R7i3rL48G9gMb7WzHGpTXeRxysNUeUeeBPp60ry452i91m2VI4UpnNajGvEGDJiXTvQ9/uTnH+W
	zovivapckmOEfJfQysez+CUPILwbygiXaKV2WPLVZrYfJSBMUjHW/Cn7kX4che6iagVE7Jv5x3I
	iSEsKlihmuekyckCz1JBL3Nqy9ZRyvXRdFCkaJMN7CP7t5b91m674z0qKbrsKG02i86nVvTPgGF
	WUPaNHpP3sGDc4gqTUl4ipLvks3DuMz3RRUjjXUHc5pM=
X-Received: by 2002:a05:690e:138e:b0:679:a65c:5a98 with SMTP id
 956f58d0204a3-6820eb902c9mr591734d50.59.1797944571998; Tue, 22 Dec 2026
 05:02:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221155105.993400613@linuxfoundation.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Tue, 22 Dec 2026 22:02:33 +0900
X-Gm-Features: Aa3M54rkUFav7uL6k-5Rr4QhyTBGWsCZQQ0KjCyRKGopmNIUIBQIhDKTm91JXVA
Message-ID: <CAKL4bV48oi2pFHP8vD6G=0_UDofxca6Y+3BzKjmwgOPS-zhrQA@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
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

On Tue, Dec 22, 2026 at 12:55=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.11-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.11-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.11-rc1rv-gf81e55b84457
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 21:37:49 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
