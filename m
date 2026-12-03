Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265679;
	b=pJSF9oseBwiNkfTRrdwjeNe6BCZRgymv+HTqxaWa5BFvIDj3+Ibx26ORCOwWbqWL8rjX
	 4WnspeKx10ZKQXywvbE6PVMVkGmNsgT3JaBYF5HEkN/YifuTKkUzlylqOvflKX3LsJgiZ
	 8Q+hF0uoxamDXoq3EHX6oFoAg5aKGtfUhnviGNKqefEDdaWy4M4ozn7WIv53dsc/t9rjt
	 b56tvpLYAob3GAHyLac7o05ffdbH8X0XejYk4jvfE7nvb895tP/jH5xMZ4Jxf6eNun7IU
	 D+WovuNYfEj2mG8/JE6eMQGiCzrbykbJswv9S1biHsnSVVJvGOjB/IAY10GPYT/49Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
	b=3TPWgVtKMOGSbY9/rIH27/NDZVjFRx8meZOGFpVQoUZYt1TWD3FT3MrzWzDy+OgfbSac
	 PQDIPglj1+08FYGzI30Ya+J+3xGR9koz+Pja6H5r/C8fnmuVV3HtOyXtJqDkp0omRcW3J
	 vD6kSSumUYkPp+ZldLqQg45PszsdIKI7AGwgO1TEnhXpD3TfknZLesnb8wa/nQ3E4jsUG
	 g5qGGE2lBPAbl7orst5NagD9KbvTI75HOyg8/y8H0v6at8q6I5ZbmJ9yhCr5VH2zLQr5b
	 T8p9rRgGUlDSu3RegnXGVtCiD1Aq1FhyaGdQkzHddz8uM1MyvSudkOZA2XLQ8ic5whg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2E6606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2E6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=CheIBSiY
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so18783525eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796265678; x=1796870478; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=CheIBSiYEzGHXgAklL1J2Lh1hd9EwOZ3lKXDO7xlBVfQu3r4e79EzTkPAfLc1Jywpx
         wPQKbsd1l3bY6l9OMxNdq+Pcqzya5155KYmeuhqxYkcE7/hx+QsgO+vu67vEJ6xH/2ET
         imjdxp/ZPktaXMwp6j2bd6CBYLKE3hTG4IWQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265678; x=1796870478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKnFhyi7GPMH4mmXGTANUAn79RXi1xOwPgvVMU5OEDY=;
        b=BI4MynWi+DaFYmVzXAbOHYv9OJfR3f/IprfxYJd3Y3OXn5rMHMfwX5w2wJdHTL9Xyn
         UCCOe/Xnf2wu7/7S7HR/xjVUsRl3TP22dWs15NCQi57TJarqgdcAspuG83RL87R6BL1u
         rUn5j8XJhcsPWXVPmPxRWybd4jXbW+U64xkk5gbdARyC5yISI8vqi9SBOHiiiNfeBZoP
         zpo9uFP9Cjrer14vVgf+buFkFNXYHY/TizupeQCFS2CNBCoPAZ32dq6Ajep4YHe7Grp8
         JWtlEIzuOKRxUq+1RQ60lmg0bQKtT2oJEUEk+4kmlt6ULusSARx1ad6w9JpMBsK/g96C
         zoNw==
X-Forwarded-Encrypted: i=1; AL+hErHzj6j2hCR3sgzFnL6o/Xd+WkVHVTsFUhORC1GRxhVKq+KPJLhbADUumoJS4s5NboQUTbPMRV8NFMlvY0M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gXsND22eS7b0970Ufmk1pi9+XQjIaPzY9uKjwnIW/dZx8objO
	65bmJoTi4x6aBx+nJrf4ObdjbiVfeYkjXOPYXp+LU7n1UZ+aW75f4LwxllENaLyJlg==
X-Gm-Gg: AZFdTZdIELhE28WONZWWfmSwBHo4DQmABmMP5fgL6G1WvUCCTA6uJVX/kN8+pCBgJct
	WtecnOLY/nvf5HXpkHVA+iTULkm3rE/ONLeZwjBJKMle+jIAfFqe3ig5uNVw7M2Sa5MX7KO+1Pi
	J7gGutVU3YCC/5WthBmOVq7g6/0k/qhCyKrTN9rNCoFGxmTyw96Lc5ToG1OErk3gBZ7VqfCntFy
	9C2gKv96Lau/gBlMWYmeFfGI0Lf2sIScehSkaHPzVMBb+iQGFnM70LsWz5kPdot82NvLfwRw4+b
	1n8HnsKqpAK+iaSovlZptLJnCGMatcD7QOjE1zr5QM7WcIF6lQjMq/a1IGoIaLHQEhxnj/3G9al
	R7eYlP4Q3b6FtvcuEq9jtNgLfYCF1hOkTIKX5xMUh9Hv9jgRD0W7rN6srSBqu5rC4wAOKoRDtAR
	pE8MPE9w0nsjCR7xW7wAuMvrxBgBwTo6mDd6/TemJeUXpzPS5ZkFgmg77W++sDjkhagNrKXNNma
	PnKkroiyU0w7ymsneItGeeNxog79TdLm2dyXJq6OO9qxKAOVS7riUct+p+PejX1soEcvyjENGla
	rR3XxDsHq1o7V50sHYvDzsM99vrnH0umDlFbQiAQTsFm6MU7CCRvtN2V4WVZ2x1Q+P+M8YHxru1
	otTY64YUgyYiw6Q==
X-Received: by 2002:a05:693c:65c5:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-386b5ce496bmr29584568eec.30.1796265677994;
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm89953363eec.9.2026.12.02.18.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:41:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:41:08 +0900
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
Subject: Re: [PATCH v3 04/18] zram: lz4/lz4hc: size the streams by the
 library's constants
Message-ID: <axDWqh9eKrEwPl26@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173352eucas1p2d976742de8a458d459de6650e3771c89@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-4-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
> <linux/lz4.h> gives the size of a compression stream as
> LZ4_MEM_COMPRESS and LZ4HC_MEM_COMPRESS, and lz4_create() and
> lz4hc_create() allocate by them. The dictionary streams and the per-page
> memcpy() use sizeof() instead, and BUILD_BUG_ON()s tie the two together.
> 
> Use the constants throughout. The vendored library that replaces the
> fork later in this series declares LZ4_stream_t and LZ4_streamHC_t as
> incomplete types, as upstream does, so sizeof() stops compiling; the
> library asserts the constants against upstream's layout at build time
> instead.
> 
> lz4hc allocates its streams by lz4hc_mem_compress(params->level): with
> the vendored library, levels 10 and up need a workspace after the state.
> The per-page memcpy() keeps copying LZ4HC_MEM_COMPRESS bytes, the state
> alone, since the workspace holds nothing between calls.
> 
> Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
