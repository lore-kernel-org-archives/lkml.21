Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255166;
	b=FSpnoSZksjgmJg8h/jGFemx5TAH2SU+51u5p7SAtxCMkyxYzmUIJtrpjuo24kxfNi1cf
	 YdQaXizi7/JlLHEFVG3pEZIPNgvOlmfPluJ4pN1LgWv8oJ3KifLoPcGb/u9RqgK5NfG4F
	 +dSYocwJEf/6GqSrc06cFuk4+TbzONG6W1aaOVhErmtg9yESghUzWPLnWpzxVlZSO8PtA
	 ZKKqKaCoEIIWRXxpFgNd+u6i69Tjvdc0prZLEx9Ej6CtDlIF1GxSP6QpeS90dEU0F/HFu
	 VIOggcf4aFggr3DwbooC/Bq9RSfPfwzyrjN3NW9tKVKaZJVs2VH0FjBUWjPnCnB43WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
	b=pqg7f0Zar99f8cbQ/dnsv7YwQ2ou9XBTPGEYoJOE4zKdsyCqZcxSCSHYjCyQ+PwWg8aQ
	 T2S3rCiBtDEdhIQGGbnXkjcAoJE5ruK/ymFFeEXTk99Jw044/fkeBOi9f/ML8FiPCzvb+
	 Phr46mk9nNQx7ajx343eRqqClgC0IFjKmwyWoc+ZG3+iv+Q/T4n8mdX26MBvG093YCD5v
	 Ps2cdWDRsfxrOzJZlN/z9xTOf4NiOpjEOquSmwT0jGSzDjwIR/MGNb7kHWwccTgmHQncq
	 e6D5RqkIGLx9cMF2fxG/TLZh2eJj8qZLE1lWZ+GWVtzGBJfvaV4UBadCowqutFQhY6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ivSR0inu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5532606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5532606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ivSR0inu
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862b76e3c8cso1584611a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255165; cv=none;
        d=google.com; s=arc-20260327;
        b=i8j1kyP75C/RNUxe18+vln1YkkuUH695dxM4IT7vegXSrlr36wDepiKh02lbDwSxF5
         1+kau/F2AD27feTc2IBxBnty3k9ClGG6QytJS6ytLM9JxgDnrHz61KwuVkrAx4Qiox88
         +OublssmTlzut/sM4mA5/FMrNekVVTD5V70/0wb/+vGPSYuo36zZaaXf+c/qD9zDSRch
         JZ239/z74KHQUcnqrmEg1YCg4Sgxe26/qLumPWj3EnlOP6RYwcFSNE5w8UH26qrGDM5A
         yEQhIYAP1VzOWMVNUoe8XQzOo3P98oXuNoYifZdrJqSxK1OFOFORWnHi6VgU4gAMWjn+
         9Hcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        fh=VUiu6WaLcAdQGfZlDdYPcz88MmxJRoURxqX6ccBrX/o=;
        b=KgHGCGZ69bejx5eBJFMvBV4HknPTdzWmVPtZ1h426FrUuWyAV8CuvapTbJdyflA1dT
         tFDv8TE8hjtgzzYRbNJv5U0a2XtmMF+nTXY+beeTdQ0foK03vH6wtKGclZRGS8Rdb5fa
         YBJ1ivztqKmDXq5Ceb/BU7RVgPuBRGq0hX5FKTHKHZbMWTMmiDTm0qSz3wpZ8ikQ8+eY
         SxmbULXu7G8Iq+NQOgRN/vi47ee7Fx8kKR9/gpd/3YrS6qWeyhyOHtxSZCvGr+C+WdI8
         Rb63g+eeUnsPumkwCfHlk5+8uCHcxIiWLmSob+qtAU+pyG306NyJ9YQWafhKOSccHLcT
         bEvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797255165; x=1797859965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=ivSR0inu7LGOzC+YRyNnddVIUy9q0WsyF9A0xRtA9u+/TIty0NQ+EBxaEKUz3+gUtI
         4IriEYIipRU6rmsjzKgNQsNgNZrLbtHe/ATSouSLFIIunskkSFJhoaLTeVtxJNG9M+mS
         aT6C9vCgfd6hvgRBPXCzIZKdAf5uUMZuYJVCFwqBdbWOMKSTTBft80gFs5H0N14c/m3c
         UrfjAD4x24s3gbObDBtAIf7DxkOWCZudyPm8hti0Ew+M3brxFKD8ECZt0dlhXMIL1T0S
         ysBGgcvg+8OwoZ1YWW7D6fAVaXXqOUpITY/lnxarXX8PU+ulW77qhmzWGxrZx24crc5q
         048Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255165; x=1797859965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h3jSgLjIO96oRS1acd082WAQRCwxot5tIlOgfttbQ6s=;
        b=npyxQwjzCEXl1l9gJ2b/MUEaMzMm8y+3yrfjyaS/LiTjzXGr8OS1ZKjiHfayjI9GHH
         TOnXE6DPYCNWXpG1CUndCv6EHBaUWXnG7X1WxW1p4KgVNiWXBxJMmwWlVl8JO0pnRzn7
         zozTcl4MqmRUU6+Dn4pB0/enlWiFgDYA0x7t/3Y5+GTS+z/aAxUPyTi1ylN8tQdHwONO
         n+UU0UHSlxhoFWVG7qp8p3qC8QcZnUzGDzWZG3LQ/zT1MTOnv8BBf0u0BTGHqCuFroCp
         kozAtb+UmpcyjQUFMey/ZZ/71hCR3brJFvf3VgiLPYfPyV3ZGOZGE6opLV96HvlVA7x1
         Wgjg==
X-Forwarded-Encrypted: i=1; AL+hErHv/F62rGkeUdmQ1mroGSN7eroxZLF6ZOdJNd81qA7Ub5x7JWxvX6lYzbK1qwx4irHGSLgsRJ/0rcdtD4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZAfxGhsU8ucYAdAYcQNOpaW6j3liDaCi2f9ILLEfJ1m4QVie6
	/fk5hkNXyd72+E+hHugu17yMWtSLITISAC+OvR4OgDoe4umTtG3J5EujeMYsFRy6FI5dJCC16u1
	zFf8vq/kR5ym9r5SJ26+VmbvoqEnK7ATzjuQ5/9+qqA==
X-Gm-Gg: AZFdTZcVeYl4lNBIACw/n4znO4Np4iZ/2c1Xpp1Ac0cnJoVH73X6ZsFDcBXfRVo5+TN
	em2iZZ5aTZODcD+YYpp7c6SWr7IZkqzsElxI3tybSTm7oFw1lo52Y81byMzYmgBSVnCiKP+dssy
	Kjm56TPud2Hn4lEkCcwYkGz7Wr5qCQh06c+pnWhDsUpVP1IpiN2ZL0xv/4Fc1FiZAB3tcWMmazE
	N/vbDKCRILPXuyieKKuNsslb1+5sSU9Wr8vUss3wM0MZfldQZCWcWcw4WYIh30W6OtnqB3RgEef
	RyrN8+B3PAt5PHIm/GgoqDiOCosnJhrfCUpb4sTI7EUBLsdxVJfBSZb0Ho88J7GZRdq8vjjpeOs
	XcUjhWW/HNbCvFkRy+6vqB7Q7/1DcVN16EioK+LxXD5X0e/yKfdKECDyGx2eg
X-Received: by 2002:a05:6830:4120:b0:864:49c0:eaab with SMTP id
 46e09a7af769-8646f5983c0mr7759950a34.4.1797255164578; Mon, 14 Dec 2026
 05:32:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev> <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
 <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
In-Reply-To: <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 14 Dec 2026 21:32:33 +0800
X-Gm-Features: Aa3M54qRtLYA--2w0y-EBC9oXKoU8tEGHCXNGTWCLI8krHQRPmmu6B_ZPdPFoA0
Message-ID: <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: Atish Patra <atish.patra@linux.dev>
Cc: Paul Walmsley <pjw@kernel.org>, patchwork-bot+linux-riscv@kernel.org, 
	linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org, 
	anup@brainfault.org, irogers@google.com, robh@kernel.org, 
	mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org, 
	james.clark@linaro.org, namhyung@kernel.org, 
	linux-arm-kernel@lists.infradead.org, conor@kernel.org, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atish,

On Mon, Dec 14, 2026 at 5:24=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
>
> On 12/11/26 7:40 PM, Paul Walmsley wrote:
> > Hi Atish,
> >
> > On Fri, 11 Dec 2026, Atish Patra wrote:
> >
> >> Hi Paul,
> >> I have sent a v10 based on riscv/for-next that you can apply directly =
after
> >> dropping the existing patches.
> >> If it is too much hassle, please let me know. I can send the fix commi=
ts for
> >> appropriate original commits that
> >> you can squash as well. Please let me know whatever you prefer.
> >>
> >> Thanks for rebase and queuing the patches!
> > Thank you for updating the series so quickly.  I went ahead and replace=
d
> > the rebased v9 with your v10 in riscv/for-next.
> >
> Thanks. Sashiko found couple of minor regression against mainline this ti=
me
> due to previous rebase errors. I will send a separate fix for that. If
> you can squash
> it, that would be great.
>
> The other sashiko review comment/proposed fixes are new corner case bugs
> that I will
> send a separate series that can be merged later.
>

Thanks for the update and for working on the fixes.

Sashiko review:
https://sashiko.dev/#/patchset/20261211-counter_delegation-v10-0-f1cf3eba83=
ab%40meta.com

Some of these are real functional issues, including:

- Patches 6/10 and 8/10: with perf_user_access=3D2, a cycles event can be
assigned to hpmcounter3 and advertised as readable from userspace,
but reading it causes SIGILL.

...

Personally, I'd suggest sending a v11 incorporating the functional
fixes along with the rebase corrections, so the complete series can
be reviewed and tested together before it is sent upstream.

Thanks,
Yunhui


>
> > - Paul
>
