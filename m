Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797118782;
	b=Ptu6mgSoBoiomMJGrlRSn5E+Y2vvbI5izwSV9EXcs98PauY2lYSWMCbm+gK1hmf8Z1WW
	 QzNFy93GqolYn96AGJN6qDaTCa/XRfVOiQg7i5T5aHWTOtejAnDsK3PGnPFUvGAu2tkw2
	 avOeSFfqfTNOhZmAdaB7QJinoOsryWFSJfRgMVuSb+aiKHsRxQ0zFjBcWt25cFPijl6GO
	 IkB2cOflj+mcAB51hlSZck5LfrKmR0gWh2vYuW+Z0ES3n6dd0JXKszffkwjBTwG01DRZX
	 QdjnMb6agA58LiZUxr3ZwSGJrUo/G1swRgNTLVk0PmS8V2eyP/zBq45Kvv9TmPRp0Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4PxbuIRq/FJfKtbe/HdP3UN7eH6kAAJ9XzanAMUpdNw=;
	b=edVlmbaCRahHqmP3EYAiYFP4Plpa+QvGZJUFMY6NVkV5ByZlTYrUkWEtlLnkTCD6O5GO
	 8kXdmxoRGbXtKXb+Fh+EVHG5ZZASJVyOw+0N0s3subJu8ajr0wR4uEkugAd5N+6F3bygl
	 JJD47A3ALx+bbPy7vMIAtJ+X47UzESPWvUBTxX/R8lg9Uv7rzC7ZlJ0oMlO5YYyoWAHoy
	 rfqV6AQZW1Y52OCdW67XfiW3xfvTwYvWfLOxgDCh2eupjPvnTD6c7rP7FV/HQm8gqQ59w
	 8VLOf+UV/JdsrnPDw39K6cJqpnavrgNO4GINBvJQoAqZrhwIqYmyeoyEirVAiuI+c5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yTv3W7+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C621B606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C621B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yTv3W7+
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f2f2edb19so176483585a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797118781; cv=none;
        d=google.com; s=arc-20260327;
        b=P7E69gqe+tSL/EdY48V8FSo4lzJzNr3uAtESpxM/ZdwfPelYpmApACesg0njlHgojf
         SN+skmz8/YwdLabJpXMqSqVMeydNttLKi89HCN9H4PPo8slFueg8865Rn/ctMZmneF9n
         5dmcBgxxUmvG980n0H9L2ou8RtuM7Me1H7bfvyc6HU2BFnVidypSzTlP2gw+XeZYVFC3
         0oulSZId9rVaRzRJnnfrb/wm3coZNGjNO39iwYqgeXhVEbpx6lL7Ivs+kdMCsnB8Fl1S
         92MtuOGDjw5puYem/nwyBu+aPjDObedDBr1wO7SCds7EMYJyuQ2rs6oG/jHgTKLG/kc1
         uxZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4PxbuIRq/FJfKtbe/HdP3UN7eH6kAAJ9XzanAMUpdNw=;
        fh=TangUv8A/YSzM4KNe22hv0VU2iDrG1VVc5ZXcegyr8M=;
        b=qtYKfbkIfIDFSjb6wqwfnjV4vh8iQa8FCLEB71JnuCIY1xQ3BjyHPeufMzhAlVSTo6
         sCldkwkeDS8WzDIzVrwfA8ikE3nprP4jkf18v3EMN7u6BGG0tNFUDu2Lext1dS9ivc8/
         Ehtj2bOjgBl1WH2LN0Igw+0wjXjAM1AsP7wryGrJZm6DUtN+IQH423pOjzCjEa6wpw3M
         P18ouBk2P6AyC8W5SIMOE0kvQjjfub2AD6g6fjswxZNP4vWBocORqkHzEiD4eoX17Egb
         misC/kO7UxvZYVpPKh2NcDpgiJtzMt9tTx52GrFIuoLU9z1RtF050mJaZiobmuds/qg6
         skYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118781; x=1797723581; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4PxbuIRq/FJfKtbe/HdP3UN7eH6kAAJ9XzanAMUpdNw=;
        b=0yTv3W7+P/b8f1gxSO65PR4EUFY3gnwN3U1IR8J+1oCbCdhmlFNSBi/e/0UgwmNyc3
         YKfLjk3u2l5a/PD/oJn2TNffYbujuR3jUeFcllJuzGkDxs3k08Ib0imGTqfJBnnseJsZ
         hEHEWALcKwquCY7HpAb3HY7p0k9e9/X392/2M+1qeOu7nyWccxDT51PLSvtOQubnRzbp
         s4S8A4E0cAb6Rn/2Zkdb67UeT3b/cHE0NJpDXXAI03a0gPnNWpj8PMNPrixrscvwor/f
         G/sWnda/FxSjdgFcpbMREoMPY3Jb9KjqvXOmleAmqpmjCWj3n1jCTr+S8sLK4UPbVIJK
         CLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118781; x=1797723581;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PxbuIRq/FJfKtbe/HdP3UN7eH6kAAJ9XzanAMUpdNw=;
        b=tTNvPJw3SKBiST6azN3Yr48iKS0g547thXKje2JaFf+0BMLLZjGLchHNsSGKkCQIHT
         4aEpeHGdzdEqafjqwF9Y/73RIEimtLK+Pw6krukNyZvDrxR63LsxRGT3xHBgFblBHBVm
         AyOThQD/E8rWgWXhq4NXIAe5kMcd3Krv7FHktwl64puy2acBrZsvSBJY2OUnxo0JdU8j
         GcwfgS7K5R/52McQCUYECASBXTUifyE9paWYBWI2vACKqZkiD8AghIyqnkqwdjHFsUmI
         zoKWPRvUIkdSU3eE6RJZq3WMnT3meY4FUBGZPtfQ7UvZan/UUHljXvRJ94d011zG3Qs4
         ixNg==
X-Forwarded-Encrypted: i=1; AL+hErGYk9+w3vNjI7INUoFvwIZG1wp7NvYOoV5SpZg2ph8EIP6grLlEsVbdKIa801gbjONToShMciZVGwJl/R4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+uAYugs9RYk3x5/DcIpdCWE1nIVjZWQayGRw0NJtCfI/SJu+A
	9SxoEZ0GCHyv0fVLF4rz0lFqNvrOL9Y1+ql6AeNOZ6vBFnW1nS0RQgxKXWiXUwOF3eZn8Uty8yy
	hB2HY03+zDJif4XjiVAC9BaOxQuTi8x6qPg==
X-Gm-Gg: AZFdTZfrMy9eDBhEMlMWltkRtFDjirECE+tSoV+T9a0W+0AkX+IUm2OOzM8EtMYngSB
	MVAqGOD4Tdw+f0zikUKbdjYMshl5hDde1TQJ6Vbb8WT6u7OQ3xmGHbw3VxD1gn+Nr5xjB3ERxGv
	jaeFH7JKfiFbTgRnDDMxTFngsu0wI+3dDNzwiB9K1ObpUkJG4ztYCIKbOcGkR/Iv6UyOaeDVFc9
	mBqHViUrUFCckNcjEvrMqieQjFcENTfLu7hLFTjojJ/Gik/BVR08OCmK2DVyEq1yA7AoFm50A81
	Cj0DFzG6/HhelICxpyC8E9RbaI8PwPtO9tRPeWynh38LkokBV7JW9tQzxC+ZBN3bRkyAUXhA1B2
	s5sr5qD8nBHgpoDDAN5LBfjrJLh420Y7qYAY+hGL3eqNp0AmqDjEVwqr+Ferro7+4uk1FDp4DNM
	jL3WZ3/HnGs3AnMjhUihbZApqZPvV6DhYv5SALd+UdgFwcWwWyFe27DFxFdOscgvLdPEujQPYNN
	IHn
X-Received: by 2002:a05:620a:298c:b0:93f:2eaf:64cd with SMTP id
 af79cd13be357-94afdef8712mr468540685a.50.1797118780737; Sat, 12 Dec 2026
 15:39:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201142253.1986402-1-shingekinocore@gmail.com>
In-Reply-To: <20261201142253.1986402-1-shingekinocore@gmail.com>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Sat, 12 Dec 2026 15:39:28 -0800
X-Gm-Features: Aa3M54pzKTbyRbKnruJKtFxxbodhVnOKMKvsODfjC4K4fHlE6EGRp98PXax7BE4
Message-ID: <CAMo8Bf+EU9G6For20ekOX+qYMAU_3R_m06UAsm0BhaeOV1W+fg@mail.gmail.com>
Subject: Re: [PATCH] xtensa: bitops: use the builtins for __ffs(), ffs(),
 ffz() and __fls()
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Chris Zankel <chris@zankel.net>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:23=E2=80=AFAM Tzu-Ching Yang <shingekinocore@gmail=
.com> wrote:
> The builtins need a GCC built for a core with NSA, as the rest of
> such a kernel already does (entry.S uses nsau);

This statement is not correct, currently the kernel builds
successfully for cores
without nsa/nsau. All uses of nsa/nsau in assembly code are under the
#if XCHAL_HAVE_NSA.

> with a GCC built
> without NSA, this patch fails to link (undefined __ffssi2).

This would be a regression. Implementation of __ffssi2 can be ported
from libgcc.

--=20
Thanks.
-- Max
