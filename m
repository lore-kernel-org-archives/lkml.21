Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264818;
	b=rmupDcPPvq24lzVyY3jEsPqZGYZX1PEAMUSr7dtwvS04Td1tkGxe1nwDZngCW6GcDzuU
	 arbWLdNtavkq8agI1q6RXMIKF24iLFbdIfW9q4MKht+0RbaqM46DtGDnbMhLbrEU1wMXW
	 0fDNSXi7OwC4xn2bufeF3Wt6qNfccNgEVVGSCMzS92hRP87Pm3okec9Yf2RAx+QF26Mve
	 24NP12BNDxZK+Cdi+p2aoIMokZkArknxlbvT8GHusjttWYxM9YvpfoKkMfa5ix3xrmTq6
	 Xdnj4Vvv1CecCGZ+G59sUMIDE1NBKeaabMKAVX/gI7TP5urxFrvQ8zuevAnN4S/1TDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=2TEBgWViJqHNQvrMaS79mSL6l0J2IS/LhEow9gcMtXa0bYzdcTpKHxGFHRWsM7yiva5t
	 IDT6RYfqnnC+X1yHdyvxKWdnL/kbfxZ7evJ0K9p596mMd3yFaN4CJR4TjxIR6UCyqbfOp
	 b4fU3RByzhMunYRnfps3OMtcf7ltIwdYqsHJ8Bw6ZIyZzaK3VFfIsurvaSI8vRKyv5raQ
	 fw6fh+aedX5lnntYiDCys3yPWae6EFXqH4pqOSSsMvYhMpO1ktTuHX+ZnWOuCBYCKcUsQ
	 8ndDNcuEo1FMPjGN4L+ivuwG1Erewprg76OyFE1dBAckmr4XiHHufKLqd6vhq0AqNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17209606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17209606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6645332b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WIlzO4tHKIUWC4bUQ3VSLTRzOy2sWBDPupyMKY/n+y4wuPoRs89MMbGqpSbP50BRSA
         DtSWLR8s3CGaKxSjRN4XoUg70o9sOnjiGqkayrUiEHfATPWjNFgaKjp+UifpQoeGkp93
         gDXL/6EE2K9VYbzKyTRoKLvgLNWL5i9vf3I2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WRv9rkCPO9NYx7jtZ703HLMNP8NHWSLdbN1GP2IBaLpl+pKetLyrQdeU69OA21icH4
         ahcqCUDvoSCpxEcaZ9GSili4RwonC9x0oWCQotsyjzjs6YRrVdwr4xxyqIkMSAbU3uTF
         MkNPI9CrD5+VCdnCBdl9AW2Q4zqTsexx0Kv+J+Xvd36+RWSTxROLtIg0FMsecfoAutKz
         dzGkMpWsCkPz68F8ZVFMZCZbfEEW+xc7L9ngQoXAIQP4EZRFFI3FBYTDlP1DUjJIOCbF
         +BIbXyYdTUY4FVrSEmzhAaWRv/PokYQb4Z7YG174ZwCGgx3eS0u2S2N7EvSN7sCxes35
         fDWQ==
X-Forwarded-Encrypted: i=1; AL+hErFZLGVth8Jr4jmB6aHMBeHhB4jjXSTncuct+yxbO1L4CeQwCT2Ia3jEAqUtaqDcB8FSfmqO8VTujuJzhYY=@vger.kernel.org
X-Gm-Message-State: APuU4Z955Rjt0+8a1+H8goZA3vLZcESFC/eTKKcHIsjrBsNwHOb0u5o7
	2mhW1mkjwdFbCOPP6ZxoX26gdSp9EMAiCdJJe3ihnyipyZSn+kbEJj/5VjfL1eDZM8m3YkzmK8N
	LYWw=
X-Gm-Gg: AZFdTZfZ+ux+J6/MNgD4Zp9mx19UcVBRqAqi3iewV5KWG7KPgixj8kwb15jJIDb/f0M
	8tFa040WIlscubn0ywxg7mX8zamC41OKEgOMCdXKW6Jrcm5xNwMlG3PG23f2IspR+PLoRqICqNv
	lPdQ5UV9LKOqLKuRROGYX7fO1QPNje+mdvjHoqswqGtyVnBueATVdvntSb2Vvl1uMjOjnz5dF9n
	116cePbAH+CvAnil3gylDk/NdzYIQOlgI/28SYhvTPgprJnZ1C1h7QuTl3lhi3bl+6/Vrq3VrWn
	HcauXwEXKIRRAFDX4vU7Cxq0Uw0R58ThRmVsmO2nCblN1qO+uPdgkvPYD9tFU3zNmIh+O8b2Ooy
	l5pRBe1kj1Z1SzPhEoaHPA/qL9Y2SnWe/NeDp/OUkXW8b177hfmoq9bMUuc6bXMe6tWDeMAWmk4
	YYms+uC5m8jyJ0Dz+9VGRNbTk4inlfoE3W05DACfngA84EUC2pf8oKE7mYbwEka8Kd7fh8tS8x2
	LDPuzTZE2VVopXzc1EYbQCNikVIDHCDy3IGF3+dyIuPbi/UJJcWSDVJ7wSod/q2uvhnYOpnwfs1
	p7WakRwkUGxUcZXRARIBg8FGKJbEMjd+oqhR5MJBb0JfGTphYWhhXKOUvoXFE9tZOQEobA==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
