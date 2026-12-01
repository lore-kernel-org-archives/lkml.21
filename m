Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150742;
	b=yMcQc3C4PY8xBs7FQoKQooSzyMWs2Kmm0BQcHwfgF9XuNKJxloMgSjSi6DMo2GmFlxG2
	 Eu52JOn7TnTVlNLLGZuOCZ4Z6XN8fK2WWGbcLxKo3Sj1KVuNbShCJft6IXCNt4jprhlKl
	 nDCHTTm5oCFK6DJ1Sw8xkqDlXLZJaeZLhAFdVoZOncUd603GOXvbf//rqcCkp2icN9JGe
	 oDxajvmzRNqMvOlBwvx0QdIQiyElNKy/6A2+H/kSMj1GWnn8wclvVeSCrCXDq7+wYj6f8
	 oIpdrsdmDvodVNHsnHQcvzCIrbnrtSa41Q9WiUDo3aj0cYlQcDMyAG4aKnvSM2WmCbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CprN3gDQjqolvlZTG0d6cLHNBHpKY35ARkoNZQdpxZ4=;
	b=gJqqZKEvP8Vz2UVY2ViHTqikUO7wSZuFI2vxOoLl47iEfgr7mMzSA10Nb1tXgx0QLpY3
	 y9IGrLpP2iUyXH8HUpm4fMC73qh95S/ilOavYUyyTFw5SNYzhRaondfuhsawbms4Jepmi
	 RcPZJy9cMpf2Vd19NRfkVcG5tSr3LsH04SV00RDSW4frYPmm75izTilHeslp10ex/nwHf
	 SGQBDG7i/7uUffaQ9/HocEpnRpM59OQQpnv1P2L/CSW9Zjbu/vnZU12GlI3HXtLXnW2lp
	 L+47FMYCeBVkrQbo6JGWd4Okt5Lg3lkqGsOiHMpXLv2iJaje8oYJK5FU23eDkA5R2jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDbFzL4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0955606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0955606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDbFzL4O
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91e7fc8265aso73618456d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:45:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150741; cv=none;
        d=google.com; s=arc-20260327;
        b=fzC+URfnu1pP374cysbmFobj0uveU7Zx5DBw1d4Ae7/XPcVRShmOpegFhK9xqOWxuv
         58sMYfadr1VeqIU57mLs0r8WN3t463zvFuMWkmw2c0yPwJpsoGjl+4p+e95gIg9+Ajtj
         macj7lJkiZvfBwE9a95mBemfUQ4WlHddb+GFsXQFXKF7JQSE8Yc/j5WOUTLbPy604m21
         1n/PU4mGWwSfIyuYspQdEoEjEr27pMJjuppivVe3qe0QsSchWyQlknPkfXp8sWBGi9r7
         L8xZHro0SMe83ENU/djQ0icnGuyO4IKW4CDgf4Lx5JqlCUsUt4dYLs2t7dntCDyqT42Y
         V1bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CprN3gDQjqolvlZTG0d6cLHNBHpKY35ARkoNZQdpxZ4=;
        fh=BndSvIoiw70ZzkzK1ToUItC+eSi5tnUXcFTNHAm4hQk=;
        b=lUwr8RS1Cj+lUZpqPx3zQNjsbuPQczt+iRM1u6cd4tQH3O15Y053Q5IZhmSfLx4gUt
         iTdnrWFGqQMZVQZPsYfbfE8UYnfx/YMUkKPf4cwe9T8BqrFRH5UGDpi1dQ5lWrIDND+c
         bsBpU2rQ2SRgYe8j3ivRHdPnxQ2CgRShfSxYBrIooGAGdFIyv0wBoEBpB+6Lp9mBUIgm
         q9PiCyv/rZoTixQih3/yxTfOY+m3Dh98fRjPx03hSZWmddOkCYJA1ksdzbfFX/yIpd1v
         suH3BdZMB5GWaY5fNrKRtnpxndxavYBJOLTPxoaK4YS7QS9nKcjlE7IQeRv9x52KfaNK
         whDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150741; x=1796755541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CprN3gDQjqolvlZTG0d6cLHNBHpKY35ARkoNZQdpxZ4=;
        b=QDbFzL4OoAcobG5qkqTRIaaOYjVYxZJh6pCgiLh0uCYf5o4TlcYOEj8/e1YcHUB7UP
         B6qKFeL5CGdgsJNJ1itYlDGin/OiPB4QpKB00++OXafJgsPMTbrpBqwtbsNCigHt89mG
         5t8d126kDKw1Cs/qFN1PFR5olMp1e/deslAuVr1SmxVouOnGTQVTGG+IzGxCi/+a70eI
         ab1t/7imJ67eDPiexexPd2uIUjzCCWY8v9seImTx47MvUWcWTbY6g2JBTZYcFaHUxJo2
         bZ97RsoP1oileEA7TXxNRuoHEMtmqR8ORo1UTWydRzpYSv9csoakuLM9/H8myw20vQSw
         YNqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150741; x=1796755541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CprN3gDQjqolvlZTG0d6cLHNBHpKY35ARkoNZQdpxZ4=;
        b=ADOvLAMU2V0fO0w6BYdvYZUHf2Xy7WoVWAF/L5ptBxKeqgRIcL9nWRatw/ZO+AMPmf
         12vKxKpGDUtlkiT9ce4lGVci15GGrYJAXZB5mc6Qi7qVUg4mpBO4Ga5IeyyF4cXDSzZp
         HiBfpJB7k7+ja3Ruu5PHNiZSetDtVBYZVzZSQD9W3UTW1+j2cZr9tXwXjPJ26OgKPSom
         fIhqzkHMgtZBYzzpvCTBS0iRVa/rs/O7/vlHEpsPgnpkFdvbp8zj2r8hn8AvBPYZMdNa
         IMg7shK3xLMqNKPq8xS3g1Zsa6w9JrQhjweMxQjIn3MrtkBgSvGIauG7cElJicJb3S7w
         GHww==
X-Forwarded-Encrypted: i=1; AL+hErECnRAOejp/zycFug+6VIUSwboU8AlzMNc5Giw0Pk4+mCC7gt05oWW9BSY92VPRhVLq1+3eXaqNnrjCG4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jJYoLX5CeaZjRhDTz2HrinTrR6aM8mCbGZfbugjttz4lNzQjr
	IkEsu3nB6tBmcwdI+sx9L5VSyVAIdnwRSaifoMkiI0im3C8SEKhAh3+4odisIsdLcae5get7x0G
	S0tfDLV6Gpv0Y42EN5hjSkmeL8/IwclBVy52F
X-Gm-Gg: AZFdTZdf9RWmMRMl5dXlkydVVu8efGx9xlSViht1G0y3p4Sr2uB8SMSoqwkX6DfCJkh
	YSL0OEbRpjF91eYGU/jVfj/GdHlc1PbYDBAQtQNbTm7uv9TPZy9hivyfky8NH1ySu5MyuduT+aK
	dTVqPnjRVZnyY9sBK/1MKWWkS21tfbbXKWAtRKgaveTP3v7gPmeyRLqiVqjjOtYn4xaLk6bPM4Q
	7tbVc56gqoFX5nJPimUVVtDRCIvs9GuF9kNRB+CropJgA7Ullamd57CM9HWktMWmVRcEix5Qou7
	puMxBfKZhD/g3PBkAO2hblBSiAaUBqQlshobcNfOzdvCmsK2c67trM6dt26l1tKsS7zBUYNDJe3
	gFUeXRRNzVP8yrYRtV8Zd90GWl0SQiAc9ZyWA
X-Received: by 2002:ad4:5d4a:0:b0:921:337c:a5dc with SMTP id
 6a1803df08f44-921b9b63cacmr71198716d6.44.1796150740748; Tue, 01 Dec 2026
 10:45:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126214433.38317-1-artem122novak@gmail.com>
 <20261126214433.38317-5-artem122novak@gmail.com> <CAD++jLnD=uzq83w+x4CvY=1YwvnJZyqghFRxRLd0wyyBkAiK2Q@mail.gmail.com>
In-Reply-To: <CAD++jLnD=uzq83w+x4CvY=1YwvnJZyqghFRxRLd0wyyBkAiK2Q@mail.gmail.com>
From: Artem Novak <artem122novak@gmail.com>
Date: Tue, 1 Dec 2026 12:45:28 -0600
X-Gm-Features: Aa3M54rDX7Dn_wvMDwjfEXGYw1vg6ubbydUPUk_f-guoAp7UDq7wf20C5o-JLg4
Message-ID: <CAPufuhYkB3dmq_Y_WHND9g9vuJmpcnUu7naLNU5v63xOC3nd2Q@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] ata: sata_gemini: add missing newlines to error messages
To: Linus Walleij <linusw@kernel.org>
Cc: dlemoal@kernel.org, cassel@kernel.org, linus.walleij@linaro.org, 
	viresh.kumar@linaro.org, linux-ide@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

On Tue, Dec 1, 2026 at 12:37=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Thu, Nov 26, 2026 at 10:44=E2=80=AFPM Artem Novak <artem122novak@gmail=
.com> wrote:
>
> > Terminate the SATA clock lookup error messages with newlines
> > to keep kernel log messages properly separated.
> >
> > Signed-off-by: Artem Novak <artem122novak@gmail.com>
>
> Reviewed-by: Linus Walleij <linusw@kernel.org>
>
> Yours,
> Linus Walleij

The v5 series were applied by Niklas Cassel.

[1/4] ata: pata_arasan_cf: add missing newline to warning
      https://git.kernel.org/libata/linux/c/05b02318
[2/4] ata: pata_pxa: add missing newline to DMA warning
      https://git.kernel.org/libata/linux/c/83b0d498
[3/4] ata: sata_dwc_460ex: add missing newlines to error messages
      https://git.kernel.org/libata/linux/c/1d28e4f9
[4/4] ata: sata_gemini: add missing newlines to error messages
      https://git.kernel.org/libata/linux/c/d8f7cc53
