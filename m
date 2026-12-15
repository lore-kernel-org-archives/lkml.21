Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797366254;
	b=PpUZJ/L0yiUM31IrYBE9pXsFLJhzqK1WLrqXEd8ve6nUfvlYmrL5D0elFd8AiS/MmMpx
	 M05GWoZDS/Q/KFhy+UMiaF8lbOT+6FRycqQ4hiBy57btUvr7GRFxQ74+4j/AgzbY6Vkbc
	 1I/K5gOsLYiEwbYmRy3y064BpKiokl6zVcvWGMyQhNPsdHINpjwmPGaH+YaYHFDzj8Xcj
	 BTo9ziz/822kq/QaGiay/2m0C4oLHoJfQ861ws9fupGZZg8X2JLroYHNL0kfAHDnsHokT
	 sLf+U48QgrJHeE8OgfNbqKrHolPP+EJorBDm4CkEP+RUwn9CLScwMeuaipHl7BD7MZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
	b=4C433XGGeNVHHpd7X0btcLN4n0Ako+30UUZYY3nfMJ/b9cHgDa2j9CYIkXQMwuUeA1Jv
	 PmC+/A+ifxsUTfj9zHNidBGntb0o9LawmntuPs6/YOnSqPDTrf7cFcZ5FFDC+7wbS4TuJ
	 jgdQdScwkLUTb9dKrDxSo+3gqQv1eEHEOl1vxREZTA23P3qHV1aOeI/KvOpt82T3rc3BH
	 0sTgpeXGbFhMx5wTRrvBRECho34s5fx4UwjVJ5yGPNVLDoob2Id5+ElcpUEIDpZkTpiA9
	 GFIml92jahgvHbrctR3OAml9DK3esRTNptMdJd6lWvQ+laNhyAS7WkleNSQLVVHwFPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jljSZvPx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D42C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D42C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jljSZvPx
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b049886bb1so8480811fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:24:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366252; cv=none;
        d=google.com; s=arc-20260327;
        b=cc6JpTtJoJzDbxYT73tYXFsxIJkzLtZgRD6WBJwRjPiHdzMEYMSvZYOgEjgOqm10q9
         vEm/nxoM/E1mMnf/lVyThZg+fLmYsNlP7VQWEuKZaAnbaw/WdVJ1spUFO04GrMK+eUfA
         JamuM7+E/VTAtNyflwnHCMnLsQ4Nk8zURtCjHVKdjg6S34+Pe28Tz6J2aAACedX7HroK
         wRsCiqQ3z0sj89wTm9XhX1cQrNBpdQ/n4J/u6G9LU88g/VMQzQ/jTZBwc3cg020lho4t
         ei/Py2Jw5MZ2eGhBGWV/Hv7M9zyxr3qPDRHfbVUba6wcY5M9/RoLVOmspqKy91OjAA3Y
         Rxlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        fh=wSr4XDanunN+0vtmuFvDhsstZcwQUGFDzRH7ausRaDo=;
        b=Ai7bGm2tnLr6m0rvMqWImdiw5iwGGKs8hU095l9F33JK62DssMaUET+2q6JWkWxFdj
         KgGpNS8AnK7Cbi/q2QuCKek/mryPsjdeUAbFahRWiS7ukDGi8FrLnR8t8rGmTw+jN1cU
         mttJavE5ukeMmsdGG6GJaquwpyA4UgjNsaPSqaM8/4isgWQ6aRHbZLnBDF5uie0j3azS
         ydrRMLDocX2opAG37AOXlmID0R9arWg6lK7hoWmkp7oCf2om6QjdkVqeJi6E2udKD2HJ
         4ZhHN6KQFK4ZiiU1E2QEq0DNkSGa2hmpSONAP6pRzHJRmV7btic03RGx69tBiHcS8P68
         x2TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366252; x=1797971052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        b=jljSZvPxfTXvQ+WJnC2ueitHMsDRSpn56zZRbxRrFW6a936M/ywkoH8Bco1QaR/F/S
         0Llw5HSUzwvZPyZ1aXyVg3vj6l6FM1ClPdqOhLOJ3KsZJxtgg474rnvN6vbSGPvfg/Cg
         aF1Qlmp6qBF128TEaMKPplcyAhd5uoifQvHeaR+ZeF3qDapPVMVEh2jqzL1OR/Zh7XlR
         9k4R4GcNyWihravirdMB+iStscx2GP3qdkZ1FCnHlZSpyQxahACudgsSX5WJkFPa00Yr
         x4mOavbjfUXqQPD26xDrF6NSPoBUbQM6mDDqAez23T+J9gCHvntKaH+UmeThxVpcgd/0
         rpsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366252; x=1797971052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGiFMgfxy3ZYdmHypwI6oda20NTkvEcRQTMO4sNrLzE=;
        b=naMP8RY0+dxOKjVHYxmDsRKFr0v8ZgeWYGPuSK1svsF/rx8ewCPQu0Z+C/Ri6VGgLF
         fRm5Y9Kb7j6Y9B3IZ9ttoqZYk7gL+OfOj4i3bORgw0Q168x+k5AzsvHqfbqhGDdcbkIa
         nwEfdLFHvpPXlUcsWFWTcVV5/iQ10XGhoETY5slfCrXh1URGkCPYYqXKABJ8aQ7zWaif
         94pTxpn8iSJJCvZ2P3a6oDbfEliCk9km9HYDWx/xgK6eHGUktDBxRKdDnDpVrggZVDTi
         kFCwMUQGgPGpKxT3j2MFKF8H8LPREinYz9cQR+G9ucwGY8Ug4cedyBhtPHXdz/muaaI6
         xqsQ==
X-Forwarded-Encrypted: i=1; AL+hErHABYY/L8NWp5P5nHTtyF8nlsXwRaykkBafK9VC6a9C7XlIbVGfpu3bgeqfhwgQeCAPKiysrMTLvu9n35g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5HsttHSei7AAfR8WkBhcAVthkgFNvmdvUR2K07ZVeU0HRL8xf
	PD5Shkng+yjq6rv7XUAMPUNzKujF9h7faH306+zc18yCB7ME/1SBrtDFLXXjFBBd8jq/Qz/rC4M
	r+vtoAqHg+xR7DnYKZbiejmzYEfVNPhM=
X-Gm-Gg: AZFdTZdUE9qF3tltWIJGpxmKlK/4xZwpwdfMsBQ5gDHPem3NJLy4Hdnw8ypXg9Y/H8Q
	b3m3asVkwZMHLo3CmgQuyno/0JMtO4n6BpIWj2NwV/jiKsRDVT5BaoMZR6MX4nwpy6esdDomMlp
	P1E6/GdwSpGZvt/O9QBay8VXHv9H9yntIVN47TZxMbQQBgTNvfgMjUuB4hBo3tAgaRmdDFofEJ3
	D7rHVV+U00n0Vf8wdC+gmP9Fip49ywtZ67Aumnzb3MrMBW6I+Qk6o4hXdIgZsR7tEXwH5dXDNbb
	A1BBru9vokkvuUBqA0ebD5q0G7shY+kXNg+a485irEHOeLVSjZF5WnZ5h+wnHzvrp0yuEs4Fmgb
	zJb/6KsQ12wTMqSw+162WG9eZVKDmKaYB+Yuh
X-Received: by 2002:a05:6512:1042:b0:5bf:dc95:3817 with SMTP id
 2adb3069b0e04-5c54c01beb6mr70819e87.15.1797366252109; Tue, 15 Dec 2026
 12:24:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com> <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
In-Reply-To: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 15 Dec 2026 12:23:59 -0800
X-Gm-Features: Aa3M54ooP-HferUYMg8Hsin9oten7UoLgRXQpgZZmU4UoMkw2wACmghifeGc6NU
Message-ID: <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> >
> > v7: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In case it wasn't clear, my NACK still stands, and will remain
> standing until the feedback I have given in previous versions is
> properly addressed. Sending a new version after a NACK without a
> response or any attempt to actually address it is.. a choice.

Hi Yosry,

I have addressed all your comments, and Sashiko's. Please see the
"Changes since v6" section of v7. I have posted incremental data on
patches 3, 4, and 10 to clearly quantify the gains with the Silesia
dataset, where there is no ambiguity wrt zsmalloc page locality
because Silesia is an industry standard compression dataset.

I realize you have objected to zswap_compress() batching that I have
included in the latter half of v7. However, I urge you to take a look
at incremental data on batch compression gains in zswap_store()
latency posted in patch 10 and reconsider.

I hope we can agree that the data should guide your decision on Ack/Nack.

Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
Based on Sashiko's suggestions, some of your other feedback was either
directly addressed, or covered/obviated by the v7 changes.

Benchmarking data:

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
    usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
                Average across 10 iterations
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
                    mm-unstable            p3           p4
p6          p10    Gain
                     12-12-2026
                  v7
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
 Workload metrics:
 -----------------
 Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
3,710.4901   3,698.1512   -1.07%
 CoV Sys time              0.85%        0.85%        0.63%
0.69%        0.67%
 Throughput (KB/s)        63,311       63,329       63,260
63,705       63,815   +0.80%
 CoV Throughput            0.99%        0.88%        0.71%
0.86%        0.80%
 zswap_store()        2,285.2471   2,271.4653   2,265.9400
**   2,262.5814   -0.99%
  aggregate latency
  (sec)
 CoV zswap_store()         0.04%        0.04%        0.03%
**        0.03%
  latency

 zswap_store() bpftrace latency distribution - PMD folios:
 ---------------------------------------------------------
 Average (us)         16,006.664   15,925.824   15,850.314
**   15,772.051   -1.47%
 p50 (us)             16,883.760   16,801.496   16,713.317
**   16,638.863   -1.45%
 p95 (us)             20,323.428   20,269.154   20,199.495
**   20,106.987   -1.06%
 p99 (us)             20,689.746   20,591.615   20,543.885
**   20,442.296   -1.20%
 Calls                   922,601      922,600      922,607
**      922,600

 zswap_store() bpftrace latency distribution - 4K folios:
 --------------------------------------------------------
 Average (us)            29.383        29.155       29.203
**       29.345   -0.13%
 p50 (us)                29.310        29.068       29.114
**       29.283   -0.09%
 p95 (us)                31.924        31.695       31.709
**       31.817   -0.34%
 p99 (us)                33.835        33.533       33.509
**       33.642   -0.57%
 Calls              275,147,524   275,130,861  275,170,246
**  275,162,578
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Thanks,
Kanchana
