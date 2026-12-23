Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797997222;
	b=ufQhx4rsUyo2jSoDScLv9n7kDb1t1uKfhTwO3frKI7Mi8wpro8Uq1o23/v1iw542n8wi
	 GOisN9bB3FiOsR/GXKvfrqX87rhzu/TFZ27UY+Ukh8+8ynrxcQJqHVFrv6t13c/74LoCi
	 XlEoy+7jZEAII7yDdIli/+6Lg6+i2P9/LDg16TFKDDgRAtNMjJ2a5Y2JSULhW6otZmyzq
	 8+cY9iLkFOtGKWxOFFWCLPV21FVWmI0ZeM0Rur5RWVEJct/yIw+QneyKmosXI0A2dCXhx
	 IBMpVyBBgdpcpWT5oyN2b8fUpu4P+l1A1AGIReV3pJDfN23HNdgqlKjz5dlITV7UoQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
	b=2d+v9rksbzgQDbbFQ1nY02cABm9v0rypy3YbB9LL4RKR+OXZGiPJQBuIovDKu7HU8NRo
	 rehqntURrEIjpk8DeocN3qsLAJ+/hpb4AHemVx634jgoZ+Sa7U9kqCfNkjlcqUC9vJCt6
	 JvHHJ1U0FKZbKsp9v9/PfQ1SRGvgwRikGnGZ1G///5bEubs7P1bzTh1fZHD1I8/+3t0R8
	 AnZ0RfX4Gjlj/WKp6L4p5tKmhnp9RYHhEYfvs4i5KdXyHjNCE9XZQ/o0TRhqWk2WqyWbV
	 Ws669qyGA0ZLiTAXku76e/wB+B7p4YHU0n0rOxF5McE9LjWRFEq4/70+ksGtHcJdVIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrDdTZq8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DDF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrDdTZq8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55abbe80d3so226569766b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:40:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797997220; cv=none;
        d=google.com; s=arc-20260327;
        b=Srjg8aAJ+h1zaWZfKdfiiimq6/OA/TGnlVudRl5oXVHKObNkCtlxUjhWWWTzBLKMCP
         aJNj2YsN1o7Qoo6BJ6f39r9wFtBZpY8FQ2k6KgrrBEPMqURtVw1rh5VD48bURVzGg8Ko
         ovr+mQAf9c2qJTqf0yEaUEJV+GQU7MEfLAea2kimuTdwdXGyKNAwDnQj9nq9rzLwirEZ
         Ku1kzmlBtK4g2hATyjHue1gjJXgTsRs6+cssjED0NwGsdFhxPApRQK7+JGWKrxpyXj2d
         KwRY46sGwfOMx+HeRawWRsZBXRICncD6L0lKdYu4uSopwjVyJLGb/nYMaNUkg41S75RG
         tPxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        fh=j/ALksbVj5TZghU1DwwcSSILGT3iWcBX6J83EJfQZck=;
        b=G0bLVzBunNo0TJQXk44nhBFODaM6JvtlRurTtxNcyBuql3+XFAwTknyIuApDzkTADe
         OJasDDBqiZ6cZrjEArF6l8sfsFaHZOaKk/528V8hAl5Y/BuMZEqCW1DWVYsXOcdx8KMs
         eRHQcK1/fpVKJPrTavA7g2t+fHIY5IIkIb/Dedor/aE4Ji1BDu6qi8kIp4pwTZPESm6m
         AiTbHvML48B8PWZaGlng6wjyB4l/jyxY2bq1rObkZWCX8C/D9OPFp7JfiQ5QLvSso/Fx
         z0yg/np6wEzMTjYmQmO6wDgf47FI+eNwz4FNsCZfxCFNi9u0N1eMNFk9PLJBFyo7k8H7
         mlog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797997220; x=1798602020; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        b=FrDdTZq8DPmmmGd7KcEXnFxvX9zvdHFdn8CfzQCrX9RDFwK+d2LG+Xkq1c6c97FzrR
         X9nMUMF9u1JSqEZdDaLu4DsTNeegljolIxttPjMIBFlZxs4ZMPVbVhddw+xJ9xXVkq2h
         SSeHYRNN29HGPawt/q7Gg3Jb9WIK/DviDWGeuYm4hZ+JKGF5c8zA/ZqSY77SKvyDf9wf
         oaJjsFdWSCQcIrPs7k8aywLM8NVj4HWhp5F7odWNVeZ14p0gDbQrWnhhrm3706kr6RCm
         JkzdbBUaShuijC02JZbcc6jxeUF/fYPziDX5EgxoxB1zGci75Rsim+atx8ei+L+lQnQ/
         HwQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997220; x=1798602020;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6En277uV5XdrUQFH4gyvJV10ntPztXrnTz27HY/tCyc=;
        b=kq6OcL1jsdRkDghclYlxdNkRlZhQwKoNfCMjRNx3HtiyZokLrmoSZIFXusvAhrnA88
         nmGWonfVOUHUBO3gjAzgX/rq1kvhxQ6j4ePNkYETnK74iCWdM8eRXysd3Biebg61JSUu
         zdhQvHWuZsI1UT5kqK3bMun1KaIbfscuKSVkunc+5KWZ6g1KYSTdfTii7LmpZA6GSkI2
         vT4xYGcK+8w7lJySBBcPnqMo/JRS+Q9/NlbDOA/f8Z89wNjpsLHjVYqKLOU4vAhAbQYQ
         7LdjjrP9dKNGN85J6/fZjiL+lplYuXxTgPT/mDfMZNaSwEU15ZVB98dU3Vy8mX/RhVL8
         WU8w==
X-Forwarded-Encrypted: i=1; AL+hErGJ3dH78uWGKnQaPk+wGnfdpYZq9wNIp7/qF1JMHntsDYrgJSX5sr2CIDzwOWMGY+gscGVLVuRs1RUjXjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjjcFOHyi+OJG/7g3PuzcMcahmBCfSxFgpj8U69ShS8TtRY+X4
	aisbayuRzN8Sec2GoTvUJdYiYOuou6zVOOWML/Ql7SG9WuovyAvK5H5mSH1sDSI7OuV0/4W9gM4
	CQvCR0WpnQ73fALn31dLq6FucO7GyiuA=
X-Gm-Gg: AZFdTZft+26Do9LEOYWqFCphxwhLEDlnrmyeSv7kvmlzlp4ecBQWltAS97LzbBquPO4
	B4B9rPAFZibar0+/K3cEtYfotTKRNTCBfCLiC6FzjcHFpnSlsRGU+ul4gZAJgAbxZjFyigZgdAI
	5t0wqRIICFB4bhAP/pbRXBhkhoGVE85ritT9HPhaJgepPrKhvSAcUulU3u18v+9OHJHtn+X6tb/
	xX4PLcvr0A+Lys0z+x90Z+NR59YOqlHODHA9+bmrgPW01tdqWye3BCfibqOQIpigBk4NA6N2LP9
	kLPoGZDoTAKb7ByUa71JL0b7JcTOQaIwjliqfpbdsi7Ob5lP2cfSg+AINdi2XqwUyvX1fEjE4UR
	8WF7SG1nKw9ZxWEiumKQwOZnJCpBxbWXaE8zHKsuPmtJ6dPT0UFhjooj+Kg==
X-Received: by 2002:a17:907:9605:b0:c56:6835:d7ec with SMTP id
 a640c23a62f3a-c59ea4d2e75mr261569166b.0.1797997220403; Tue, 22 Dec 2026
 19:40:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
 <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
In-Reply-To: <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 22:40:07 -0500
X-Gm-Features: Aa3M54pTn1KbOMauEvk7mrQkEgdYvwR-Mc-IiFNdlnjtKhNnXKJjvnJFEaO7NX0
Message-ID: <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 04:38 PM Alexei Starovoitov wrote:
> That's bpf-next from Nov 12.
> Pls rerun the test on the current bpf-next.

Done on bpf-next 204d9a62039b. Both patches apply there unchanged.
Under QEMU, as before:

32-bit, ./test_progs -t jit_insns

  without: #204/33  jit_insns/movsx:FAIL
           Summary: 0/39 PASSED, 0 SKIPPED, 2/13 FAILED
  with:    #204/33  jit_insns/movsx:OK
           Summary: 0/40 PASSED, 0 SKIPPED, 2/12 FAILED

64-bit, ./test_progs -t jit_insns -d jit_insns/helper_calls

  without: #204/33  jit_insns/movsx:FAIL
           Summary: 1/45 PASSED, 0 SKIPPED, 1/6 FAILED
  with:    #204/33  jit_insns/movsx:OK
           Summary: 1/46 PASSED, 0 SKIPPED, 1/5 FAILED

movsx is the only subtest whose result changes, on both kernels.

Regards,
Nicholas
