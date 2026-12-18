Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613358;
	b=1NqCn1YTwvakkkqcMvrnUdZdZ2aU9rsEmYcn7iVrCYdnKDtP5Z2Gk84HMMJ+wSGCTwtI
	 n3wn8eTL6MJM/LHO4nCOG9+qzHfeo0N6VAEmbqOyOu46cAaNDO8+uWVBI8oHSngDfehxj
	 wBvf+K+cuGOf/1nh5FvgMHCgLjDimn7uz4Gg/TiqR0/4+C6fwA9MDxvdMm8sCPNtA9RxP
	 L9o0g9m17V6UbllaJ91a7qtrHkSApu2lnzWjEnv/0e2SGfKevlAacn0WSjYsu9EKF+IF0
	 gqpV/uVo6RbjK9MHFl69EZW/80mYwxzx2xUE/X+8WR4eiVYGb6ihuCy3n3qz9EQBl5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mSKAFGIRJYpdxHSWb00GvJixhgvilQ/AdCd3sL0xsLM=;
	b=R+5+K+H7/t20svGhXC9bnxO1cnydUbrTBdA6U6pI6Eb/fHBy7dD3pYsbA8iHM3VSGuSA
	 fEA0TiWRVcvH2Cr956GlxHM31RjPkRvKtdhAxN/ZI64P2uA1+fNAgOqfH5IBxX6Z2udG1
	 t9VD7946IPk9Spwksuwf2Gd61gZYP2skixUI2IQXcndyLsiIog/D0rIfCuiVHzIWkmyD9
	 d3BZvBNkj8lvTYt2zhJNZZJf1eHf50ZHvJ764/XFDk7gxHycfNBFmMToFp6bZxNWVMZIh
	 kU959A9WX3aeORErScpur7TxGSf3nJoIaHsKfm9oB5V9v6rE5KIj0pEpx04G8epYChg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufdNEdEM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6709B606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6709B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufdNEdEM
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so341430b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:02:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613358; cv=none;
        d=google.com; s=arc-20260327;
        b=mJ4OKPfIsTO20LbqhdXFgd2D6w8yXli/F6lrzBrLxwbjj1Ez87fpeB1IeeOitsSMQc
         OXJB7TwMibApHa0QWktmdBRbAuW9x5b7EqZEBP3JZW1kzWL0Dg9vXIbAR+MMqLfUIBuU
         +EyosWPFX/f+UTJYlqbFfp6matXLnqxTqbNhGDWK3sxq7zrV4p8g5071LTHHWjZGtqur
         lnIlsU3bTt8/bhA62pu5ixnWYyUYMBdJoM8UXHKBcKTGWGgDiRljWxtV3M+zx0fOuqHn
         4FfbH9ldoyJJ4udclsscuWl6jonftQY7BkjeekImEWDc+cXWmnKTW+OiCmSO1y+VjEV1
         5VYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mSKAFGIRJYpdxHSWb00GvJixhgvilQ/AdCd3sL0xsLM=;
        fh=gusSmVw08qkHKicFAHPgrdJgQjjNmMAgk1429FYnYf4=;
        b=lFk6ssTMCHz/8i+BeYDW0A99EMKaZhLBrfc4g+LJ9G9S0lzj9bxpXu9ISwQqrgvvsL
         Z4AzGQQbhxaWR75btoa5SBV2GKdRaMgEVkXzRYs7R+ZisLeA1EHNhLnhnJqmq0tGvMVt
         BJMW90vYWGSVCCvCXJ6nRyQxTAn17afST3LA+xzC4LvjR8O3iihziXMoTdxA6HaO5r2V
         MXqtEeJlNFvkHs28w7mhLigY7w17NQ3vI77y3jle7G9KlL23eCAdz8mifski/vjfvWgd
         rnCjerTzv8aIMmj+w3+/mTzQb9BomAYUZkVRprXrAw2reiMVGHMZ4lwVyzYmxCzdJCFZ
         E+tg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613358; x=1798218158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mSKAFGIRJYpdxHSWb00GvJixhgvilQ/AdCd3sL0xsLM=;
        b=ufdNEdEMSvWNvQBjNi5MFBLpp3809lvfD7Gk2LsWstD437cAeo9JdIYYr9ZYpL/gee
         wBz82sz0cy4wl2DEQBPtQE6+6eDGNHhKdFkBA+pHYLWOhSwHaPNs7nbHOnBhbxgECQIc
         +agKCRYPgi7LsNzH97hKXWy9boV2NdQ8TkPU0sskRIGDFUbWjPR5Rkb3NFBdRxbnufkv
         RNTfbgT6HQQoxYJcrgAdlsNvWsr4gJ+5VI/dkJDB2UPFj7cbFob/jcM1yg5zbYde4c0S
         UgjA3MnM7Up7h1wIJh+0gDuZ6u6oeMLNnOejUmSyqhmUL7XRWqrYcRCPDqxjbQMdrXIp
         bbdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613358; x=1798218158;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSKAFGIRJYpdxHSWb00GvJixhgvilQ/AdCd3sL0xsLM=;
        b=m7XfF7f3tJFejBh6urDiJdr2MQ5ojqEz+ey3/yhVo9J+QL66FA8FZyOtBtqs8eoVFv
         FJUV4NXh08qxwwCRlI6066ijKfIMehkxcZSo3TmrFKQLNFG4f6f6UGnc5VtYnr9/6Nuw
         D4DHx3VhSddKhl7PR07Mkudr3Y3YbZtmYROv4qqTwBFe025px/wgUyq9VCDbsvEnZGMd
         500LBp8WuqZFI0gKtfCiBEKerodUwBFyx8QlXHjv5sIwoM5Cb54TmDzEJvF/wJvS4nD2
         GMEp68c1AwYbQ/UvGnrw8TGGkC6lvV7SulczzGogW2Fkih4AM6OTnrOqK+8Zf87LYm8T
         /eaA==
X-Forwarded-Encrypted: i=1; AL+hErGpbjxibFMTDtqQpocw1TgRi0/5B3ecfnQpaaintKEL9Q2+bNQGUXwRx2TSWXSWIQW3BZdpK0mhMG4e+hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXVtDLT9OUCMXbZYWNNiGCrLQGzCgIQCaKGqKiX/+gRiWT4+AC
	EsQq42mPdXq9+I6Nt+tt1MuTjGZLNh2oxTfWB7KNhcyovOLHj/aJ4h+byqZOLhEcbh9Ga+t4ppF
	yc/MpCZCYEN2tisR/Ufqoz4/upWncR+c=
X-Gm-Gg: AZFdTZdHfJp557JvGJRKF2zvkzY6bMmmWbgyQQwcW8Twy/edrFp0zA+/7U/1l0kBGLw
	pBObtygStCeC+2VRENi+ctZNKMQJfSUJys90U0WZWeEvbH9Rc0MFUE8x7AV2FyYX95aYwRw7ty+
	w7sLIkBQq8wEhX7/9qhXGky8+3PpM+9bew9g+beOnVaeYUtrk92vaCPEiCttukHS21luadcdgb8
	XY0wXnHCK1M0ry7mMIFcSYQn3P+eiGcCIGyhlfjoDhbjNA7kHsf8ewjxFlOxSmqo5yGLTQ6aztT
	51DydYnNFYsRGtDiDeSA4IA94gwdHaVE17UJSGsXut9Uytxpg5TPOeAWN8LL7Q+WIMmPrittDjJ
	6lHeCNoaQ4AxH0+rq9rkwpOBhmCHRZaLrNhg4vNhyi1P9ZscJpMm1fyAHYIr5Xox26PbC/C0e9L
	yCERXYJhiRdHA=
X-Received: by 2002:a17:90b:2744:b0:3b4:184c:c216 with SMTP id
 98e67ed59e1d1-3b98f6d45f0mr2555279a91.53.1797613357545; Fri, 18 Dec 2026
 09:02:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164744.59977-1-K.Prabhakarr84@gmail.com> <179761285843.382735.10575495041375842234@kernel.org>
In-Reply-To: <179761285843.382735.10575495041375842234@kernel.org>
From: Prabhakar Reddy <k.prabhakarr84@gmail.com>
Date: Fri, 18 Dec 2026 22:32:25 +0530
X-Gm-Features: Aa3M54qcIBux87ZQqdWW92fMMg7Is2BKgkzauXUUNa3min0QEJRY-MII9z4BjZI
Message-ID: <CAPrLsA6b3f2pcUTC4MwLKfXMvRgvDYSTOVP-YrPokjdUN2UM+Q@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: microchip_rds_ptp: fix skb leak and
 unbalanced skb_push() on RX
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Divya Koppera <divya.koppera@microchip.com>, Richard Cochran <richardcochran@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

This was spotted during manual code review of Junlin Li's recent
microchip_rds_ptp patch (with LLM assistance while cross-checking the
RX path), not hit in production.

Reachability was verified against skb_defer_rx_timestamp(),
ptp_classify_raw(), and ptp_parse_header(), and the leak and skb->data
shift were reproduced and verified A/B in virtme-ng using a mock
MDIO/PHY test module (not tested on physical Microchip PHY hardware).

Thanks,
Prabhakar

On Fri, Dec 18, 2026 at 10:24=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
