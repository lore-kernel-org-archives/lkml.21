Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796532218;
	b=Qfvbt3Xk4uWAsmlbmYK0PCvcsTaVd97MiDYLLvmcB7P0uoiRR5Kuw8GWr23flSsP6IRO
	 ENM5Z8Bo5svjdIWye1tRv6v4LTtTkwmnJfmQSrLd9Snq1TmoEfzHUIKhMP3vlaLhpNXwS
	 BJcHT/+oMxXN4outbog1m9Bx3Q+7B4G/JFcGoAhqm9spoD32/dcaznfMxw1jIfof5YRVO
	 Q6xOr7xi+L/W6WkcO1PUWdWxfl/ug8g0ukuIYMOh6qRQ4IY5531MZXHuL8nfQfc+kvVpm
	 upuwZPGt8gPZT5ip39w9vktxvZjpxC9XFvvYg8+HqQMa8V9nAt4Edqp/PILDjHV1D+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
	b=5rLQEqAgLmeXT7CqyreQpliKY1Lj7qwWSdRVkBfIF/1Pz7zRFYwa23BHBvIT8S6baVrR
	 2RyQ0O69IK8+Ukx0ZD6w+AxAAlIh3vMB2F21Z1NweVI+W1BNNwCSorIrNon4WWpf2Pqaf
	 /o7JSk0gG6hujoVuf+0AkxvCk+vPoyf9GxNjFfj60vWVJNN2Vj7N/BvLCdUFsDPjrT2Ru
	 MlqCgthspi60WuUEJfqzesPZRHNLcwf1AE4HClgu5QuuHtLc9RL+GFUaya4+6rYc7HqVK
	 VFQ99hYegtB6Rp4fOIgZpWXPzbVIzfITJg9utp+UUARfwTdo7eVIK3TGzoYSUtus2iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=Gig4CSn0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833FB606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=Gig4CSn0
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c554563b826so84441566b.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:43:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796532217; cv=none;
        d=google.com; s=arc-20260327;
        b=JhO6O1v1c2kii3mMkN0YlixGJQJhnPizJQf2MHbRyXZQOtEfYj3bfQbrbdEgl1z4Fm
         Ufi9xTeS2ppW+5hLG86e6HqsmjsC2yTumFbavzHxjZYTjk4PDWGwc5DW1x6tVoVha8nk
         ABHMZ8w6MRhQWMLiBX3E0BRk73F15FH5SNjFsoT40NXBpfmtuxVLfOfuYN6/1488cQLI
         CtnuM/48Mm9z8O2JQ3zkG7Vr9erJgAZhdZYEnK0d+sQxXzNd8M1R8opex77esTM72N6A
         FGY1ebFpPiziAYBqBF0AqmE6AbDzuRLcmHOMHra+KCHotSEIxnngCki2uSMpZdkDQil3
         gjKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        fh=ztnPOJy01BS/6mmLf9dljYtQKNJ7cXYatDtmrs/E2Xk=;
        b=aXpUmgCxy4st00yCF2pJNFkjhdsh9bw/UekaBMW7TxON5ZrRBLo8I9gFaBC3M4ZKFB
         s+0hYEWM7Y4CcbBc2ubFkBCpc3/XCadUN2xO5+qK7crM0fCvFBjtyAPJ8pzhZqp228j2
         OHG9a+xvhl+PUhtU92xk0yDkuREr5YQLtzN6ttCcWD+tpOgAcJuDUHX9dmSm+2fIK8Wu
         GZwcq5Rt/KXz6P5e593eoL9ur8tNAmrye77/Z3ZgXZs1DNlsHFg57QzlMPu03Q7qbn8h
         Z933pqoZqOjzzaMyQ+B+ld5fcq+WNl16IqVljsvUwGpDY6/uY7mqZ9ja6bYTUxtBxFFq
         Q13w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1796532217; x=1797137017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        b=Gig4CSn0erCK3VenQWEWmHMD4b4HR/pYoC80KGUqJmX1uQZN5Jx+Has8/pDWky49cc
         aitAP/Z0dAIKFMLV6J5d5+jIfWInzInCjiCVN+U+IRXbvOPZ3ojUd0KkOeTzg8koDfDL
         WBvw1rnwOt7ELMUKQCKLuTZFCtles95wOR+OHqq0eNEyT+XTOrR7JsYt/2u4lcpm12lv
         rmwIZqlJbg69nKXlDXcsHyffdElGW5tB8kw7UgQb62mrkpJ7KAtncCjhjHx4GusTruQD
         ZB46nrEdCtiowdmYpqpASzvqP0zKfshUOlw9OOr4pqg+k8bsrGR6+owFLVtRY1u4vZ/P
         D0rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532217; x=1797137017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        b=asLEPaauYdjdrLke5J546mbsx1/7RfhrmVYe1gjo4cbY6kPV5wZItFBisSDlv8gjqe
         Renx6WfzC6meLYGbiHRphebp4q6wbRG6dWzyh8mRsR1UZkh1YG/zkVIca7bq+W8gPn43
         ECUIbp64S2cyTwQ6hMtPIXb6JpI86EWktiLmkVXrWxcmRze3jKhD1MlgCeUjisKkdCnB
         vxyAY3EeDwAq6i4CgLjlKikRWiUuK7gujVY5plpP/vxgrge3ZVTswjn6cpoLWcsZNqWQ
         lOFD/FFtGsBVEL/38q1oClH1HlsAwtHXsCcdTFjKlq6MjN2rctX4imqBUdeMRZxbTlds
         5McQ==
X-Forwarded-Encrypted: i=1; AL+hErE6PWQB9sv5feXGEdwzgipM4OVxQ4mzV2o9JzHB95+Cu+yUNkLUNc2SFMzU0IJhSPz8bz6SpPGyIk3As2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8u5LNiN2oaeiBNwqUQPyXUYrkxVVFcYS2ZK0c42e7lZeq3P1SG
	BigFQxqwQ15YXIv30LxkxnDv/fKJoRt3aTHt7T+4TRqJVfD7HQHQPLRiK3e2L10yJQkzKD8o65p
	OEjyp2Wm4WMWB0E+d+fFgMovyu++Gqg3Y9ZH41zCL7g==
X-Gm-Gg: AZFdTZfpS298I8iD1t6IZ3gAwzEhV7kQf/qPzJJk+rVyvaRVwEiLFoBdqxNMlp9i8U9
	gO2l4zEWcBajnUn5XasAGW+bG9WqtvwMewPhI9fIjVn44zNfbrfT8dO9YoIveUBBhOzXsvdfk9K
	IlyoAkEUnl7COukGE46TbZ/HKo9exEsYdVU43GRc6wpe9+QSd5opqW8W97fSP2yUftcuab6J+UK
	L5mG2ZL6G16I+D905+O1fY4dseI+7B+coKdHR0Yl1CJ5GUAawHUTlIFaklhOIRgv3SdMPQtdlM5
	G7bxc7WSGaE2HMBKOqXTttXuS2hdRiWycgN/Sid8XD5IdQeFHPahs4K4nCLocwhwJSXtCPWLlmY
	clXa+kStx7zjHBUwASWWvE2N8Mhr6+1QUm5R1eDjxkdDBGDkz+EcJYljO1A==
X-Received: by 2002:a17:907:944d:b0:c55:27b1:2dfd with SMTP id
 a640c23a62f3a-c5527b1325amr147934966b.15.1796532216612; Sat, 05 Dec 2026
 20:43:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204100635.034361255@linuxfoundation.org>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Sun, 6 Dec 2026 13:43:20 +0900
X-Gm-Features: Aa3M54rrc1KgRXDGn7glx3M3sulfgqwJx6xaiLbW_itJ-0dGx2MVED1X3wQJqhw
Message-ID: <CAKL4bV60-xF-vDXjyrzu=xOjroncQSJyq51omwg7qO6oOqFOpQ@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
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

On Fri, Dec 4, 2026 at 7:11=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.8-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.8-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] Linux version 7.3.8-rc1rv-gc85c34bac7e3
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Sun Dec  6 12:54:43 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
