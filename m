Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989597;
	b=3CzWssbTr4yCfYzDTqwerNaZjZcpN+tPTLbQVLLJIYMbynGEzkBTwsRJtItMdwp5MFQd
	 ji2dTeGcS00RjsmjYgEP979WbfNuh4INyCDj89vr/cVfR8z2ry+DuPLV2gZvLtK4869eO
	 vGgu4yyH5rSLl3sCut2n3WxWTcs0p1E6pbWfnjvPZvgaDb+uJVnGAlJAXhFKCXaUn5ZBZ
	 pv6yHjuz3TziIysIS8fbGrPOkSCqlYvKMHRzFqi8v6QR95aR5R0qlBIjpajXRbzCyJCzF
	 yqN7mbr54Koq/bngXdR0L21R2fFHZWyJZCNH+KfiTOImjdlFoq6qklC3ZYxKb/ry+Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
	b=haA6IZeg/UyFjvbuqYebEORdZtR8yL3L6q9roxIX8H4FLPLxT0Fsnl+LTttS3gUCuq1c
	 W1KLquytyTwOxuNG5BGeHHBjozy223hgrl6iN0cpEnce58hB47Lv2/0Zf7s/9BnPKAg/M
	 eNTRdlSBTMV0kvf9ffLZkMUeM80fzODdO/LbQ0fSMKu+TBbGZEkMh3hzP0o7wM2cGOS/s
	 3NqY8jEVGQXKEHj3Q5iQB9v4osOPwDPkSX+MyOWOZQ9TBqmzlDTzgFpTNe6NCw5a3edPW
	 XOzWe+E7zs6GpavAiY0IGdCaaDeH777w7FN5QCJ2Ifuhi0M4zXx8C1Ec4XIWOBgWOwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=KQbF9kyh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A697C606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A697C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=KQbF9kyh
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5336a723adso108226466b.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:46:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989595; cv=none;
        d=google.com; s=arc-20260327;
        b=Us6yFHP30EUgXp+x+S3XQTyf0riUeuqE33rWh6yyeGQpwkA8XAjZFGqNbtTd3ZPvmy
         oPw9wapgGyGcC8gnGOviEYJ08zsPaY7lSncvZ2JkXzaxMgga1zyDnsWelt/kPSHfPDhn
         D2xXlQBozpKGNccuKfjDYCnHVglFLM5u2MBx58DrVKxmr+47JWq6UZSGDmtYJ3c8KPi3
         hzgC4P1i68kWs6AAroI/ZtA7wV975g4FyqMef0eA86h4GBTsYeHoJQrqpJUEQzsoaItI
         7BZxH0pfLvfcjoTfwz8Bj71KqvFnRlrifwdu7riHX3AZiXoJpsSKAJ7zcfEC/cIRq1F1
         qXGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        fh=Qon6LJxK2P5RafBr/QK7COUJXEHWAkpFtVa/0PVEK3s=;
        b=lcQlhAIxwXm2/LgGTL6LRSWujevBP7H9hHPF7CuPV/QymI6tv4P785RHqcQ8KyGq6Z
         33tyNRjfUKpZF71mX/zt4ESk6PNphqCcev9yB3x6VrWKPL9T52TsNNksBCSclMkT6GAT
         jojD71b4TGTaqulS6oMPakNcnBDCEEBxNjLztavVQdzyM+tZdLCMoM4yGGjLOOSj8VYq
         xNsJj8/YnF2YPzXApIXC7y+sRi9mG4zSQZ++IXWibrxJt/dpcgomvBrt+IqPyghXOv+Q
         OVR1FRwgl75gHTte1qlK54l6SGzmy4lr0UvZAS7hNmPU8AORBTBR0ApcShsRgsSp87BW
         92tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1796989595; x=1797594395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        b=KQbF9kyhF5lG4TPUnpB9M+GGB8Ot7FuDT7q9vB2W+4v0t+bfCTiis3ITsGCMBgocQd
         xoTG1LjdjXzQrYlHBP460Zbl1MP16VbNeNIE4IEuEDufGy5m84qL0WQtL3wmknzjDVzh
         TTIhYKt1LCPa/QQwBteJI0mPxVNi/sqHuP4YIr0Slwdl3UeyPChgQTPbAiF8HWXq/Oce
         IlbnkMLpJ5U6pQgzfCMkjIEDOmtU5LZTVCpWqY55znfcR1mCNHCeXV7wDpX6pEwbhZBs
         ZQ8oTd6XikT/2u2bY6JZwWVyGH2HERqHzRpdDTr8W8Mcu+t7tEe8ndzD3SmN9L8eWRjc
         P8wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989595; x=1797594395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        b=w84jppxZ481ogD5OTO21ahWKkY5MvTR+lM358swL16zmkGClJ0vkqji9EblDhoU4j+
         SYXcHtw82VKkMZ5pKKU1uQpp17R/SEDXUEF5VcOvTIuuP6LJmOW7OkWYanXqymA8SLsY
         VPxaCUeHz53to4kBMplh+rnWlNCEcO9wwjSFQ8aUTPuzrYRC+EwJUxlffwjSuCN8Q8SU
         yQhRtYm9AEXTvQe7BHadynu55hJy2ChJTZ3oSnyrVAGOkUEJUDEP4uw6dnL2ISUqoiKQ
         ozox7QRHrqiO3h7b3UYhn0d2PaA27FJDtyRzNyUO7jHc4O8lTKG5mdR8UUCCsVw1k5vx
         4uuw==
X-Forwarded-Encrypted: i=1; AL+hErHugcDuNvSFauYxw6n+qLbhVoyxhI5RdHhzIDOl6v9TBGSNfCfpkzqKZ3+va74BtJEQVoswK46dil9hbHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/4H/Pc6J0OqRO+76nuUS3sGd1+10A58xOgYGL9z+v/ZsWI5zV
	c+SAIfC0WLc2KzRs9SYIbMoBMqImHiB70QtCxpAhfCn366JZuKBRrrOzMQ7vYRiC7Mk0cnur7IH
	L0wUs10HzhkETEUKyxeBiNQ4kUUzMPQTep4+yLTAySQ==
X-Gm-Gg: AZFdTZe03HlOe1Vy1IUK+vmPk44KAncPEjfYL3opIQvRDYWB+XefSonk27xdfB+vXIA
	qgX2DmXUS7Z31GgURxyjiDEjZ+b/YGSRXRYIz4OwQqPXIQYgB7qB2WO5zyh9qGO6f3N5UFw9PkN
	7yY9ohatxOSwy0zAXpAgNyd9S+pm93yM1pJ4GycSBJcpvHUBLvL+bblk11edtILSJ00mLcKxsSi
	fOD7Nti3BwvDAri/U7Bn46hk8tZIvLYAkco84UyeOTfkK2jHFkEYSN+RQndp+uDkgKRcrMD4EiK
	jCTxndfl6xUbTiVDU7GzQMbt0y7ThECDStuemKWs5wTMdTjJEHgNV03KTQGg95H/HPY0Gafa4b8
	yu7ytgizHTgov41VgQVQmwL1SNhdQ+m7pfITz
X-Received: by 2002:a17:907:cd0d:b0:c55:7261:595f with SMTP id
 a640c23a62f3a-c55d150c6b1mr151767166b.41.1796989594810; Fri, 11 Dec 2026
 03:46:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134023.226654407@linuxfoundation.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Fri, 11 Dec 2026 20:46:17 +0900
X-Gm-Features: Aa3M54qVOraRAvpi34tALJ7YZH82ddo5k9iLV398F8aaN5l1Rq4rgN57VFDSnFM
Message-ID: <CAKL4bV7OJ1TuQuAhiY1LxJpqgWaEDEEDnvioFAC7vFppnagh0w@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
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

On Thu, Dec 10, 2026 at 10:42=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.9-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.9-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.9-rc1rv-g3bb2a594139b
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Fri Dec 11 19:24:54 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
