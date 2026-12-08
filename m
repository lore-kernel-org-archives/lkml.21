Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705896;
	b=VGeJ5KtV14DqwYsaHPf1/01ntokk4tv/oaGdrklDQYN0RQ4PBkPlBr+YkTROfpSHlAtA
	 +KkVClpecQeTjL0iGQ0tEdVzsZf6NJAEsUw8teYT6kjMRSLhlxN33G629HC3ykYe0xl2n
	 dUrWoi0bOCLCQA+H6nHv2VLXe4T920bq0LrAHM93xWJoiNw5SaGfR6lB/hTcojCKVQbfs
	 bMacV9+DOEUFmODgvVwq2R8emhaw6GyVhQBKCTQChhq76zCtzo/6VNtOyRncRl9T07uZR
	 0MqTYJq2f92+0zFnz6MEsGifdHAHySR7JkhAXigWhZVuy7yyPwcP232iyK+hLN6e9Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
	b=RX6MVKa9gVAc8pIrGhUgc2A4ZPZpcAWDvBdyLUjO/J2Ggqsly0qSd89hKuMpZdONuXKw
	 smtnauR/XZRU8l1b1WQd/DCDpl3xnTlWyY0t1DduhNHceTiK+xryGptCfyCZrEptYozuV
	 zy5t9+WAcS89sDUY8jICwdvOk+Qf286BNJ4LW6FTExcYq2Oj7gnoZWw1QGeJS+OoHiTS3
	 ZSQosYRrWaXq1ZFsSuVAmaTAX2DJpImF8PWnwlPog8yelzTfRtl0PNsmtRruE7befvj+3
	 oTSl7zqT6PcbZkbsTqO72tu32+SGrDYi2auwcFGmzDgBOPj/HbdYo66lpOjJMcHjGIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Eg0sAAQH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDAA606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDAA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Eg0sAAQH
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55410acdb0so379008966b.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:58:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796705893; cv=none;
        d=google.com; s=arc-20260327;
        b=iZJ2Ww318KiNZ74bdmOYYj2aI0pxmBhLq0gYkE0cE7Qq2ij1FYP6ZRYOQhzTyWDtHa
         x15KtcU9q06nBuK1km6VVxQcPji2pN/g9p90SUgQJMRGrzqZhXWSz9QxLo3lUBwMUaHL
         3MghcDCyJ/gCWF/4BJuyULmx9B5uECxT1tO7oKHKC7NZKNAQ8ajIVtv2dnB5Oop7Ci5Q
         grwQCkRZ8rlLcCouq7P7Zq4+1yaYEsfeBrRs5vFqxodRAPMWZRlv3i0Pnsv31gHGLbLL
         0OxAsHR4YIiT260B9gtN0cBaceME6d7kSX9Swic3VoNjFyFBZuCy8NKwa8+QmnR6TjKG
         09NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        fh=cHul6M/9Mcd4CqKRESWWVwWiK0oYOo9tPGiBf2Vx10w=;
        b=rB+Vdkp+MPH+bPRvfK7tN2c3LaG0PTyDT3R1M67iTPAV6IpfzYZtDve3cFP+W9QzEB
         ZeXlQIq7SLasZ14A1AXQZFULj05Y2VpsUddwygk6iIWZzQpBiRn6LzPUd7BtdHVJQWfX
         qJPCHyc2ctjQFlaP3pjXzc8GHPPUNe68j65krdkIDgJQmJAibJbLnyGgUjj34oiO1OuY
         Esx1eS/rX0tmaMlLXaV17C0TqJpsELbtFbHpnoWZs7saPo27DHAiHeHRwzaztMdSq11l
         gsS+4LoT5tW9XseCaQeFNy5Hndy0cDStT4jyCz8ml6MZ4Xo9UAgVt10qgRGP1UcDPHS1
         4KYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796705893; x=1797310693; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        b=Eg0sAAQHgHQG2TXI7jjTfI7uajiW1dog+7AZjhJeWjzrVM2VZ52l8AskHTLo4OIoxS
         YhFWkW6+F8294F2tsq8+ju/RQUtg+KA60ri4UyuR5LGOx0euDDPSdwrNUc6UuiAz6+7t
         IFdwJJ54weVewA15/TDAGYLzLQrwgNgub0QOJHsaM3jKkPp/UM1GRWdr81ZTEHbWh28l
         f82o/Vj2mZVChlo+frJu5iEYz0bGBdKxwpd2Ly86LTWWUVS7g8TmruF0FANkBQXjTjl3
         sHL1ajDYgUl0XVMSX5Mc5hPRcCbqpZxMMju74tv0o5qwlm29mTs4F6z8Rl8rgBt4q4XL
         Gwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705893; x=1797310693;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PYyS33+3+FXPWKJN6PkXHfBChcKmlnAcFv/BN0l0Wws=;
        b=CYgFUQAZnKqfpgiP4cEe1YSdVAbpFH/POqGvz7nL9lWZEqwoU0aaRbGoRSfv36/Wqe
         IKDiTOHMx+nrLwvU5EjqqkiDmsjxpW1mPOf1C6xAB9dArxjE2lghf38b3UH0Q+NpAe1d
         jJvHwNbJSN52Cxl+JzTOX8AXC4L/6gDaSkqeHvFSz8PpDyD1MXu37vyCvNeAzYGoytyP
         jp9lsN+kcK640TEByOVrxuOej3xqBNjvuOcRiYytD4mE8qSiMzijWrkMdagvqmTPyLTB
         K8TZIbWGQnFZOCdJLlnw8g2hfVsu6IHtaZn1LajPht+SfdvH/0qln9gycTQbhGUO4/sj
         nplg==
X-Forwarded-Encrypted: i=1; AL+hErGeZt2S1nzDrLMzbFTiBRAqorTtG7vwmCJM/YrST8DF7OUWPowgZCPmqbEjcUJP3RNAPgq5i3XlCuzaT7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l7iNKSAg/t/pfaZibb3CLDTFMJzcKOQ8L0y6qZk2w1UEk2QJw
	sEx7RjxD3MMo9EfkF31Oir4n+om6AUj2kc5tF3C24JO2jVqgWdwvRERR+BcD5EGnA5W5BkB4psZ
	I7M1FM5vpiWcQpjbf8S7xgB1538XQSe9shPr2QYEyflKfubsEbgihbIf+/g==
X-Gm-Gg: AZFdTZfZ/NFt7hTFqBIj8F6kvYMW/C126DXYkOMswI8Da+dS/t3lH/I0XzKfnVGmN3Q
	KpHG7io42Pbt71IdqvTOtWer0sIKsBu2R4ZSQsD8M0QBynx9F0sqS01tWrxS0475fq21+QqTj+E
	zB6trEgBX9XBzyA8HvirD1AH3wqIviZqlB36EXF4akptRpoLXJgZkhpjHccgZJV9w2RfEXIHG/a
	aUsCGqWI8PbZFMhlnAv2B2RYnnhgR2q4gl+gBlscDiLB9BpwcFdpCghoeVo/YgHk5j3WgyWYI7u
	RDALFOMHwMw+Y64WoyPnwIIJkrVfjm2Qp6SAI6BEYhDX2JSx86Ke0e2nmhyL237qe0WaXwv2OVX
	pWu7zfD9UKZnD2u9/CpQ6DtyIOwEdBTU2CdfDKaUNqlGN6NMWOUO3/VFXWBAJR0zwWRQvr9E6en
	ZYG1+C6UBtjOK1sP4OOxyta8BvumKzOrkIGhbggTsAmx55TB/K
X-Received: by 2002:a17:907:94cd:b0:c55:8652:d133 with SMTP id
 a640c23a62f3a-c558652d541mr21185166b.28.1796705893335; Mon, 07 Dec 2026
 20:58:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-libceph-pg-merge-retarget-v1-1-2427758cdd1c@clyso.com> <20261207141958.1560962-1-amarkuze@redhat.com>
In-Reply-To: <20261207141958.1560962-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 8 Dec 2026 05:58:01 +0100
X-Gm-Features: Aa3M54q31H08g1TylQd5FR66EDtW5-36QqOsmhdH2sYvghCJgtKC63ErscxNsPI
Message-ID: <CAOJNxRJa3ei9NwFWKtdhMM=7g_3GZuMLZ1pGcD4Ahv4ZWVXuJg@mail.gmail.com>
Subject: Re: [PATCH] libceph: re-target OSD requests on PG merges
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, 
	=?UTF-8?Q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Good catch, thanks.  Reproduced it with balanced reads on a cache tier
whose pending merge gets backed off: the reads on the replica hang
both with and without this patch.  The base-pool-only check predates
it, so v2 adds a separate patch in front that also checks the target
tier's force resend epoch; with it all reads complete.

Thanks,
Xiubo
