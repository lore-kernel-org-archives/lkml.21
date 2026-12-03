Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289349;
	b=YAba/WrQgcmIp5loYMZ4BM0nfwPlkwBj16NAPMHO5fHmXclA2SMmLUZdVjRL1eERWzHW
	 jjL5QO8L2z9QWvhP/N1we0rwyk+3wgu7wMDnti8/P5IKkScuuKCryZ8gUdbqnhf50Kvfr
	 dKh1gEWBvQhUUL48fSApPMvvMzlbjgQDf1APNWKA8h2tiULzhKGjJ4u96hrUhm8xj6NpR
	 F6D2tvIGPs6PpllQwRFeZchqlqYEMx/UulGooxZMqu4W7K6czyvAwGXwNdYKfNTWuPLY/
	 hkuxw4REaF+7z4BD7H5C7uYmXZmBTkoBmXWeZq7DfWlxSgCQXO0EveYZCqb/OiFU7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=;
	b=QMNWjmVg3k0OJ4bmfkoIZuc39rNQQ61UXA7lJpqQnOaNCk0yPPimYw+hEl1CXne9z/gC
	 dQGPUbEP31qTh7Rk52yytW3zOeU9tdC2R3MtX7mnHIMH8lGVXxIFgUaL0mEhL6XA/amyM
	 a1MXq3TIN9B36LgTuUae+sn0BU06P1hQ6v2AC9F28zRc+N3N1FVkB/4vaoY2mnLbhL/v5
	 phlK5t05cZAdk50AoBugkQlKTPbuZ7i+0VMDHojvms3jPxK3HnC6CL/U/nEmsFglkzV8r
	 cYic13JXB5HLc77uMDcSdeW4xxwMAnDgKuMSdDZ5iGOdeHyQa1BmiO7obCmziEqHcsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAERzUTK;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C48606A69A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C48606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAERzUTK
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so112202755e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289347; x=1796894147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=;
        b=jAERzUTKeQRp5l0Igdiuf0Q8pChkgjC9DAa0qHuabSkJlh6/ugw5Ks04Iwz+N1txpJ
         UtSSfPsk3971OX8ASi9SIcGQPuRrczi3FFvX1MeDM3GMUudM26OxjA6R9yxJ4abfzEMf
         HGUJRatv11pkkOO30m4jn5/XsgF/4FBB18m8u3aewE68URGGVUa4Ylo9VFlIolvRHF9v
         p+qk2J+H84I3EpzJipvK7UonaO+nuYDtNkubUgrOG4HLaa9k0vYAudNu4qrpWlQwXGqh
         wa/hTGYdDC9E/Hc1YfqcCZT3sRo/NEP6AI5yunEjdJrismj4IKaoSYslEawmnIpTWEF0
         t8BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289347; x=1796894147;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=;
        b=0zt/pj+p/Gn4Lba133wJ8ZxBEvoUJa1jOep1XNFhVwvOJ9VhAk20EC0l8L44szWycL
         bXbitksqgiV4lnJ4pLC+kjbl8lJrpeknlOddZYST6zy1Z3hoZyycNzahmMUDUMgsakM2
         J45uVzTAaR3dAe/me8QAEfamghfjOWc1+K2NgEc9YsyLUv6aECVWJnZbMpyCyrmOo52z
         +qNg/JoGuRcMRx5LLvfLAc8cVKy22SnNNY1qldhkGp95vIXXfgMe4yPK7UsvUW2lnUy7
         GXtq7FsDRosVHD/UZmZVEp+wAycJkdfl4LyKzMtQnTZsYYNZlinVBJcL4VwgqnDSAT3j
         fa0A==
X-Forwarded-Encrypted: i=1; AL+hErH2MsyEW/gGW3qtUQmZccLhvunkwesFjANEsIFJsURwVNh1p+p4nshnTWPM7ZH2+9eEhwcIktByYNVq5j0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JOCdSzU5dXwY4AtWXfTsbos2Urte503vbjy3LR95mDO9XWmUY
	xK+sP1a0tHY78kja/A+ZT/rKKliWpceh2rRjPnlQuRqxiuLpj4vJVcm+
X-Gm-Gg: AZFdTZflvFDeYXthz+P5/mcxw0EzdG6dEO6C3FdO3blaaULJpM0fujALyWi8SvYkeGH
	DrmBO5cD+DifcMpv3CgEGsKelD6cHTvNt1/CnN3WFOLcnEFMEM+mGj0MshTKOF6b/CKkkQLPHHc
	Arrdp7BS8+KNtqTRUXT4MCqnds6hNk187bVUmh0VukzRox3AXl7O3vJIKEIh7RMYOu1MdG2LUwW
	h/IO7Qcon9kYIVoQr4laQbf0xWnZoy9SZ6Mvi2n4Q+TKgTrQ6kRxU+2+mrt3bqhnJ/YW5VISPca
	7YwjTa+ymxwrCdNZ8KRUx0XdxVS0j5UsrxfcLNS3OcqfoF+cotN+AR+VBocRiyNEuk38jUB6QBF
	WqbKt1IGk1ypM+OI3Vqfo+4VzP+vlLcgCxmVQpuTNGCL5Xs6KVSy+eou6qCQWW1BbZ9cS7Q7ECr
	QQkybnA1xXXRWZBeptUXACI/rLl5SvUo5ZMItNOknxkF6nuKhsPPz6hOPBdJORSuC0T8RwaIfiZ
	Sebj+ST+jzS464rihI/M2hflwqkmD9n2DZesQuNCJxlOuR2A1yyN5Rm7gRNQM1S9Vl/EPEHqqOa
	kTgl67A8oueQbYzQ0EK2yL9OBlSxXuxnNjjeqlYJBLfZg/PDbv2kxyZwhYMp1dPT
X-Received: by 2002:a05:600c:3b8a:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bb8892da25mr829517555e9.22.1796289347352;
        Thu, 03 Dec 2026 01:15:47 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm115688155e9.4.2026.12.03.01.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:47 -0800 (PST)
Date: Thu, 3 Dec 2026 09:15:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, Maxime Ripard <mripard@kernel.org>,
 Frank Oltmanns <frank@oltmanns.dev>, linux-clk@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate
 divisions
Message-ID: <20261203091546.00a01892@pumpkin>
In-Reply-To: <20261203073646.3099665-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
	<20261202224025.07df2dd1@pumpkin>
	<20261203073646.3099665-1-romain.tisserand@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu,  3 Dec 2026 08:36:45 +0100
Romain TISSERAND <romain.tisserand@gmail.com> wrote:

> Hi David,
> 
> On Wed, 2 Dec 2026 22:40:25 +0000, David Laight wrote:
> > Exactly when does the truncation happen?
> > That is what actual values cause a truncation?  
> 
> None. Every NKM clock in sunxi-ng has N <= 32, K <= 4 and M <= 16, so
> n * k <= 128 and m <= 16: the divisor always fits in 32 bits and
> do_div() gives the exact result today.
> 
> > And if there is one, why does it only happen on 64bit.  
> 
> Only in the sense that the divisor is an unsigned long: on 64-bit it is
> 64 bits wide and do_div() takes a u32, so the conversion could in
> theory drop high bits; on 32-bit unsigned long is already 32 bits, so
> there is nothing to drop. With the real factor ranges it never happens
> on either.
> 
> So "on 64-bit it would be truncated" overstates it, sorry for the
> misleading wording and for the Fixes: tag: there is no bug to fix. The
> patch only quiets the coccinelle do_div() check the robot reported,
> with no functional change. If the maintainers want it, I will send a v2
> whose commit message says just that, without the Fixes: tag; otherwise
> it can simply be dropped.

Coccinelle just needs ignoring (again).
Type based bound checking ends up requiring something that supports
indefinite length numbers.

David

> 
> Thanks,
> Romain

