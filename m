Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369689;
	b=JSo6g1+ERaOCatadHv7wP12jZkd3nz1u263iVv0gmF/+H0TVRoEzoa9ZZXm3tRGfPdZD
	 lGrnyBa22L0zqBJWcFVRtbc9i4gepRR74uey/QABSGVXuNChDndN8FcAxrfGt0racAX/l
	 +mWhh+UFk47v95pMtvlri3sUX8QIHJDvrsKs+L6ed8Fz2w7Uo+bn3NIblpWwUsO5z6DTQ
	 ycHHHE2l9X61fSbsh+9HiuxtyEpvWtDCZxMhV6WXfsYbh8/uGgUPkdsVqMGjNWd6pLF5p
	 wob4l4p2QxWqcWhHK0g877f/I43LnGSAtL2niIEeMdeKVTp4wB/fm8bupBYQ1nAockQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
	b=pfwZaviZsu5ls+qBZ1J552LWviVME8H6NDkHLJqDXV6r0aJRE19FwqG+sNZlkG/15JJr
	 Ln2U11K1NxEuu3dIN4eKMtYZn77F+v0AZMggILfTDmQ4nXfDEsExALsjJ0t2fR1lmx07M
	 yfAdo7zBioCIz0hFhv+P+sRMUznSjJ90XhECcmX2OOxoz6tGTj6L8WKLKMvALyLD2Zj3g
	 32beCihs4S17SCy9Mf2rsoDemHtiWUD6WZvZJKzWMiCTkduZMaEXEMd4sQYbc3TN8HSvX
	 WhudglDtOnKbDjEMPw4DPmTeNBvkw+34RtudaLweyXVNwbtlWKG6X4X7f4Gxo6sv8sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=evGbWYfg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDA1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=evGbWYfg
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db8985419so1414538d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:21:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369688; cv=none;
        d=google.com; s=arc-20260327;
        b=fymqsM9icioCTJ0SoXuRsjfLCM0OsLvwIZ6lCTYd9JwHSGPvtX1zVeFY1TvG0w+u0J
         aAo8L2v5ggVsMbBwwq+NEvW8myIvfHlwsR55buKsPRMvhtqWj+3VDynE1KhXjjdQ7c1S
         nHid1jGjp3CU/xTR+eLhR16rN75kxLHii99h9bbSmDBlZQd0+QaVJ8/4NiTR39R395og
         3/dKEV4FB+OBRpVUA5gfJrWVgkEORjMdqAmtJ7YF62I0uUapciidTpCGfhlKvkIJIikJ
         qQjZdnOezT5mz9MnaJVo7H18C6Ovmx3hvQAcMiF9/Yqg3QXOQKwmqijLK5HIpN2hm6GJ
         3Uyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        fh=Ml2SYzpL+ghPu0WfrWX/viah9iszi5uFxJn4DefJgYc=;
        b=VyraVe6hGiyHw5gfOzHMhqe5oZa7l4PpyKLNieWYB5pNNEGMtnEZF+1suLKvALKMjy
         AMK5mVFJ4qX3oQbVZ918UADWQsPKnLkZLbE8U2U+GXCQqziv0SRaueAhscvXmREImK3l
         XdnGFFCJJILrCD1hWWazKJzPTFjBVKKOEFGilBchnjwLc8ytkwYwhBASdMsHq08ubfGW
         NHnI/5ZchAQcmTrk7y5TZoSLTlItmwzq4XWi+OmNG86XDfkDqk9qvrit6Kz+RmHX+YY8
         E52dBAGRU2V2d8f+rR3uqTU6Jh4B+pHh+ibSILoYUlLumQ6NeTI8UpcoDWz+g/lBUYk6
         XEqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797369688; x=1797974488; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        b=evGbWYfg9hbi5jkwizaK/GBZOewWmG4fl+TpHD7Dhvh4bwzaw4lfo4S37oGS1Op5kQ
         drVuFLUGmu8g6u4ts/vgjsy2eCVD7JrbhAZkkz1YmCjE+TkLpvLjkz66E0IugobKhEr6
         IasPT86OWHPwPf95VswHr1R6Ew+Vju9WPm2yM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369688; x=1797974488;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        b=zaasQG8vTOIyT0UhlNm0zHJIpT+KZRSg8MVl3HVarv5PPRdq8lMXvgu+ae/ZXpvQwc
         w+wB122DyBSNPixPqOeUDXMDu/XNabcsjqYVQWdmN9WEFVcYokRr/V7S7XXQ8UGZ+tBF
         4u+PPrNFNQAF7uUvtmooe+A1XSbxjSNYCjVTDGfFnCML256gbwgLFkZ9XU2ctREpH21b
         Xh3QpLJ60roR7eLbmrLSQNhRRlXZ22wd69f37su5qFa1B4lNmJZrc8DZJyzOF930D8CV
         bQX5ODnLErE6/uq4dB0n1mTExXAmBo/9IKPI5XE3lZab2WAiMEYcpLJ4wzOGzS7sHDi/
         R/Ag==
X-Forwarded-Encrypted: i=1; AL+hErF4F0BfpbdyvbXfaIHqPNRTlJXdnYGyKtVGYLIcbP4o85tboAm9aCq9k/+tVXk//wvrw6jXGWbyezXkj0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE22mH4XxpFkmtUffc7KJ7N5YSLRy02C0MD+0Y551h928v7+8Rf
	R06xBT4LfDMypeSGjnVDsnLTdQWPDv8iTj6Uae8nQGPng3KqVr2OCie8uk3CqQhcqztd6Ag/I8N
	pC28c4lsR+qKtMZFSVHoABjmKRVKvKmafItKK0FhaXw==
X-Gm-Gg: AZFdTZcDHZj5QSMfedHTIZLWM+nMzYUQN6LlmmXvjao65Hv3M7qpPqmb7Phet2SSUnQ
	rVMi5SrG/Bc2uSI33IDvVz8iHRyu4lA7BGe5E8Ok8LK8ktxgMku6Ege4mkaQuT8xcFJyALXrW67
	z/PTyEzt7oUBEW/+dz/vrUCDU9is7zfWo6zhJzzKYnRiw0cFC2N+CI3Y/9xtVNpU1GptszcfA+J
	e6Wtq6L/JxCAzJ50NblwBfDs8y19U8giflOfy9t5WvtNUsoPjKSQVL5vAJJ6C8u6IrzzzOQ9/GZ
	NUpb/mVPhkVwPkOtRBEbJxq91oCr6bsRrybx4ZBvPsdKBL8X9a+AQMaaYIE27l1GrwLJQZUUivu
	7jVXOEmXU431W++l1p0PY1rJN4wF0gLUHmkuvR+FqxzfQejYJ7SAS0ylqN9dBKC0m1i0+vLNSRR
	fjCfaXJW8k8MZ5Rux/W6V6S25EaWd7WNaFCE7Hd63DflaFBPvfqXlI5UjDerZNn+FOhiSqKw1NX
	MBxYzinCmfEgQYi/abQKN6I3YOGVsCV3Sp2t+NnWU4Ef20X/FweXFGIUQ==
X-Received: by 2002:a05:690e:4085:b0:67d:c638:4a0e with SMTP id
 956f58d0204a3-680a3e3212emr183354d50.2.1797369688497; Tue, 15 Dec 2026
 13:21:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 13:21:28 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 13:21:21 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 13:20:58 -0800
In-Reply-To: <179735520752.3136.7988930761694782830@kernel.org>
References: <20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff@certik.com> <179735520752.3136.7988930761694782830@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 15 Dec 2026 13:21:28 -0800
X-Gm-Features: Aa3M54o9pCF81QovAcrrfQQPRFpxxcwPFTKObgAk_3waYxDVWaLnIzckvnjsTKI
Message-ID: <CAFaZ9eresdPmsQR9GvQ8s1_-HwjAq1E-0x2jhZx3rhcoWu_PiQ@mail.gmail.com>
Subject: Re: [PATCH net v4] ipv6: bound routing header recursion
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be, 
	alex.aring@gmail.com, andrea.mayer@uniroma2.it, rostedt@goodmis.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 17:20:07 +0000, Sashiko AI review wrote:
> - [Medium] ipv6_rthdr_dst_input() in net/ipv6/exthdrs.c uses the shared
>   transmit recursion counter as an input-side budget.

Agreed on all three. v5 keeps a task-local routing header depth instead
of raising the transmit counter, checks the combined depth in
lwtunnel_input() too, and rewords the drop reason:

https://lore.kernel.org/r/20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com

pw-bot: cr

Best,
Dickson
