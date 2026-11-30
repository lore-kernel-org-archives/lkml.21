Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054570;
	b=lKHmRIjTwDm3YYRqeWeH2JRWLscAt13WjLqOp4pSjNzrakFzSHWhEvSjJJ7erLXcH+VX
	 Gi8qFQexc1GXuKveUNKrb3uTg9LF3dxmiu56WVEgg8vPbmqrJtRrlECTAn7zUvRgbKBVo
	 Gya1OwGSt8coXtPP2TsZYx9eDVyfh1uD91bUsQicrWmgzI1mZ3aJtopucw775KJj7ve2u
	 Pu9TtAcynBxORCciUtqCCdbKsvJ67bnV/RInTlt7mFq+H6NRFEjBvRWgOh/rmfBvWbFAj
	 EtQ4hEyu67v5Mlqn2kHAtCsFsNmJ7xSoQug6odKId7mBbtXUKSSkU6Fa7iBhl6uY6vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
	b=WHxbeb0U1VYF357noMPS19DmbYe1GaOC5FjnnTx5nWGcht5/qF4JFOL2X8uQOKcf9FlA
	 TNCkk6LyDLhlzhP8BxtAgu88dEYdOTPeVUmcj/E85auq3F/luwJoDqiQbygUvZG1QgxRT
	 qmOLF2Iam6bUTFpY1KXYpHntWOPoI7RXX0cbvsr8JCRWsevZli3ExOtqiHi/49ZEYNk8F
	 xt4CKkByQ3T0isp95WfPojfc3L0Wt94RTDiAPfT2Kb/Xcgi5DVHYKvW/Ff5P7vs54kQ/+
	 QU3MVeW1l29/e1vZF4i5c0NxB7vTmGzHW1Tb/Shei44Iz6duqRBJoX//0o7U7lHHjfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1ymNvtz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0927F606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0927F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1ymNvtz
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92123f02faeso113913656d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:02:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054569; cv=none;
        d=google.com; s=arc-20260327;
        b=WpdXHR9Gxs/i7Gd0SNHa34fe0/ILNL2Jodr168bIKcVubKNbTXCMfzq6NRSut1wK3s
         5w9FrvhVfA55Pn+YMjb1YOrfIfpA/sLLil1iKiH5K+oCZRg+0sO564TT52bjfQ4JQGj+
         w+UQdAkGMFvJs0z61EgY0v76Za2cl5Dh5sjhnxx17noDp1tjFWMjUAUHyITsriA/WU4b
         aWovL6XrLDZYNneegLw5kfiGQxrBzilKXDMS8iTtjmWxmg2Oo2yYDVYiD9J17dtVdfvz
         GP3KpfuGroqWB1Bs66YSCh5I1tuS2XIY7AH+bjCS5XOEuQzp2DT/AAzXM4/SxehKYHbZ
         AwCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        fh=XqDpI3Lg4LvNi+0tbFV0AEBJ02cg+Ig1ndGUOsk+2aE=;
        b=OBcLaTVctkHLwbzWT3JXoPF6CLTfR+REo0bU3oYeEb6Nq7geXTQJy9qXQ+w4F8fVm0
         sNDG2H1WZsLRnHsTEqBrvHN0bPfLIm52/pdHulpD3kWsDndt+cDH5yjQB3+2b5SBLWAa
         Lu2hzKn5WFlTEhQLW2nKjf0cS15EteDfq/rUjpbOleUcQkgAviGD/amswwAB/gnW/ykr
         iBemH7+o57VcyRUM5JCamsegrBfiSKMcRZdEGxg4JLO/Vj4tslpIfS2PWj45SbdpIiNS
         /IzdXZiqptIuPoqp5c18rI3JN0RvvmkSnDhcy5J83es6dNNYW+1LLlCqV1asA6AJRZbl
         2w4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054569; x=1796659369; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        b=E1ymNvtzBhem4sTQABmJZxe5PcRUdUCfwLXUaVdd3/M4g9GV2P+H9btqqyItoivZ2w
         fwEBj7Q/4XtLqgoBKV8EAnHX0dAG/gF22scrKgK1H6Y6n6ATdbbD8JaKZw/RRyDScOaO
         tOjCIm0RDI7686qsfrGM+IWE7JN4pvPBPYmY5TEx3hBkw3sIr19LvY1wYTW6ecdTiEmy
         uP1ndPLnuzlTAqNNBVQDPmkx8GE8HYHgkdxC9VWI0UuISU5Mrwwk1rDZ7j86NApvN6Cj
         H7sC7oXGCog1r7doZJs30zwDgDaRZ1YSUT4PyWUljJNuVO9vmQ3ds3S+Hh/HD8z59vdA
         gJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054569; x=1796659369;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        b=HE2/1OA/1PO1fCMShPaTLVOlM6RVhODnYyP6HQMdfzWx1iOtnjBD1SlAQaXY1YfZR+
         1BkIZN7qXJoi3Wx4aBJ5xuMr1Qc36htx8mXps0SBcAmZle6rKez7Uybpqc29qpI0EFBc
         jHf0Tb2w+yEzMmrzwLfnuHg3/hj3fqWB5S7AnCjSEhwB1bUkCVBrRs7dcGJ3gPo9w0LQ
         oPV/EHYC9Y0bVPiP/s6UVt+p8hqemTgbt05ilGyGqrTPLMCFWpuu2raps80TSYY7+xJ0
         i4blM35/lmxo3sjnEEVlWISG+9UyLjzvy2ZVOgAurcAtK1ryp6jVmaYrhPqxXoUJOQUo
         v3dQ==
X-Forwarded-Encrypted: i=1; AL+hErGnEDPBn+dhdhUtlI/iWX8rx6N25JisLangGhi/v2fbu5RkICxTMezEvssTODEXYehRdNSzOnNmBzXNFJ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3tO8u5eNW6mljnFTLVEY8F3fNJktk4YQga6wyaJcUYxb3Xrhg
	IvM0ahsP9srpvEWSiQiF70XZauxsgc36g5zcnvYgN3qRzPZJkpSYAtLDLfo/6IpdoPqtrzUywxb
	upg50Y6+NgZy3WYqCPounERTy9b1+c2w=
X-Gm-Gg: AZFdTZdCw4yKQTMbJ6sFsH9a15OKVE/ky0D4OQzvgfh5b+iZ4xDUzz1OB4GNmLFqxHM
	yOQQXCm5v2PKVv6GF2Ae18ZgdjDwQPsdW1xfQyOJQ8Ustg1U4q7XM/6xBth9aqJF3MpmrkWZzfI
	iGwdZysSz2AJoN+BsAxWQ7g4owk7pNbfPvARBHXko9xmfaK/6CxE+YV6H+dXv4FeqIgUJ7rPmGT
	498BMXG+wQ4MdEXc0QZe4TYZQX2y0/bejfaLcCHpQHvK4KC0/Vy1i3FBzq9YjADnmqmaKHENPIs
	5j0G68PjF4SIeT6kElm0HEZfUJR84EZ5g2mjueKyDhIloG0SaikbKh6O5NgSVh1QRrXYUWMUxvt
	alwl6Yzw805uFRin1V7kt9+9pZdyysdrT79qbf0JUDHkBu0HAN1oFgYpU/pcjOGmmfMcCNHQaz9
	UR53BGpD1Pa2gYLHXazMwALN4JjtgFH4v+j5qhFkjsNVDtJCNymbkV13AcQ0GtCmA1U73WcoC4k
	ojWiqNoqRmPX/0Eeap/+2RKlBFB/SBPcw==
X-Received: by 2002:a05:6214:1d01:b0:91e:f8bb:bfff with SMTP id
 6a1803df08f44-92134a695bemr652232136d6.10.1796054568687; Mon, 30 Nov 2026
 08:02:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127154157.3541-1-kaynak.oguzhan0@gmail.com> <aw1hCuLuy095Js8m@z790sl>
In-Reply-To: <aw1hCuLuy095Js8m@z790sl>
From: =?UTF-8?Q?O=C4=9Fuzhan_Kaynak?= <kaynak.oguzhan0@gmail.com>
Date: Mon, 30 Nov 2026 19:02:37 +0300
X-Gm-Features: Aa3M54oWbpDLGV3vUAHcABRWwH6rg_tViVGgpqPiFORa-nj37VFCC-tqVAlaE18
Message-ID: <CAAKAQ7LG8hws9tFJpyvxqhC06VOWvfMES+Vp+mDPV=uBkLWEfA@mail.gmail.com>
Subject: Re: [PATCH v2] ntb: ntb_tool: accept hexadecimal addresses in
 peer_mw_trans again
To: Koichiro Den <den@valinux.co.jp>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
	Allen Hubbe <allenbh@gmail.com>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, yangqixiao <yangqixiao@inspur.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 30, 2026, Koichiro Den wrote:
> With v2, "0x1000:0x1000" now just clears the MW and returns success.
> Shouldn't that only happen when the whole size field really represents zero
> (e.g. "0x1000:0")?

Yes, the size is still parsed with %zu there, which stops at the 'x'.

> My first thought was to use kstrtou64(.., 0, ..) for both fields. But should
> "010" mean 8 or 10? Looking into it, it seems that "010:010" was (8, 8) before
> 21fbdc4d0b1e, is (10, 10) on mainline, and would be (8, 10) with v2.. :(
>
> I think the choice of base is the maintainer's call, but AFAIC it would be nice
> to document whichever rule we settle on.

Thanks, good catch. Unless Jon prefers otherwise, I'd use base 0 for both
fields in v3 (kstrtou64() for the address, kstrtoul() for the size): that
is what "%lli:%zi" did before 21fbdc4d0b1e, so "010:010" would be (8, 8)
again, and it matches every other number ntb_tool parses (kstrto*() with
base 0, or %lli). Trailing garbage would be rejected in both fields, so
"0x1000:0x1000" maps 0x1000 bytes and only a real zero unmaps, and I'd
document the rule next to the usage example at the top of ntb_tool.c.

I'll send v3 in a couple of days if there are no objections.

Best regards,
Oguzhan
