Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894296;
	b=FCRiSEvU2/M1t3V8HPc/LuRZFr9CYgePj1fifxldftANKGDLdOq3XEEMdZZc4+WdT2jI
	 kM/qRRJa2wS0BAzKA/irNqTOlcFVYB04iDD1Hv1JFE8m9C9CPG7dOdylQP7w2AIb/JUzn
	 2IAHGYi1sljNq1uOMxRDp3nnopL9rnS8vwVUyl3yNqrXFD3DoVGzWeeTj1QeKy82bveTa
	 hKwzIhDv4fuwXJNdFIuZQvF7HKgwFmXN6NNOiYSltWbWlptNgUatu8vgHiYNh5nRpELLi
	 UyD3j0obry7Vpq3ZvOZ0iiSbY1UGKglI8XzxtVYYKDwTaaNZcSwqiD0nZvLsWzXUEBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
	b=UjP47OfYZRC6hE2SkepsiPasjqh2aI/DsXK+r13UaoS2Pp1a/D1gnhh5T5n0YzyczgGC
	 JY4TrFQvEBk5pR2UE6GB4guQLIxyfheioxQd/raHVYxDOL4JP8GwDjxQMsgy0p+BJDsdQ
	 pwGC+IhDQedf6Tjde52vkujbXtUj5LWuHjE0uKLihpuNEmaOZh2SsRfElKHsE47rCakWt
	 a6ZErIBtvJjhaYT/FDdJF5U4035mQnxruIDTFAnMsyL+DHjQq7yHvFT0CXCJblRVb7p0/
	 uA4iYdDCeUaB6eICxv7AnlCStV3cbD2NLQpSGtZwsqTjSiSL3KQXHauinoTmpVjMeHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3Q61XY4;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A7B606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A7B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3Q61XY4
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so12853015e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894294; x=1797499094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=N3Q61XY4bvZRFM2ZI4n+ywa0CPbu5UuJ7KXdQvGacP9od/qu4hUXRbMkuSDtWBDyNX
         YS8W2WfFoysnG0NGcF1metOsbbuvuv8SqxBgMABzqqSWpcLvqJn36xZR9p37plSv1t9f
         qnMxrlrlgoEyIXb9VzQ7PUT93trfgnpDie1ADYdXdOwVsoWySgndHGQzye3nr1OfJmKI
         l9dwXehxUtgEG2oR4gc1/Zj3Ug6L0Uz+HAprxHN+kRCql0nX+Ec9DYU6RnCNHpPRiix9
         jsYDDAksvVmUxooz/iRxdQdG/MotLcGVuj19vAh/GhQJvTgyZktVt/wGR0UPYES+pQA3
         UI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894294; x=1797499094;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=cBlnnn+UUZq902yjupmqc185spKcuf4WPe4+/aI1ZOnhGX+UiUGesSeIUXSNGOVuC0
         +lLGX4eYoyFXsQybfOdYm+/pWdsLSFFGNLc5VrEeqoUrOGhNSvrz0D1DmGWyEKoNkD9/
         XflHpapR4dHO2+LmHHxacx/m8n/s5FuUqrGoW3Wxj+4SeEWkjfwy4WaXOb92gxfaL/Q0
         mvTX+f9IuN8Anp5WSdfprSMNF6syqSdSx0xH9N+Aygb3l1ZHk+ck9A9FT+I5NZf7FRcU
         5v6b1RnUJPK5c+Q+YB0SIhyOFSkqssvxuVQpexWjOzSG3i8NpU1JbMRIkFsAlnENUnGr
         kqrQ==
X-Forwarded-Encrypted: i=1; AL+hErFrbDYc1t2PWYn701SO7O7TRKHSp81mAu/NgN5Vd8y7EZhulcN4vOtsKIjFgJu9fvJi8BvVMb83uAO/pAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Iomf9UfLMT06HilZDzfCgExwZuQJmdWH36C6C2T/obpALnrBJ
	3sfOUyGrmaI1c+jHE+hAXFhlR7bp2z2BWKOAL0jrPlP5bm6Qg3fLpl6x
X-Gm-Gg: AZFdTZdtFDl8cijXWUx8g9/gGP83/n4W1YGQYnscSJfu/yuQP1q3Nw9EiS29IhmWmsY
	Ofruq6JCHOKukfjaypWSv5EFi5rg29cvQAjH8myObE7CSt2DgodsdDthDFBcBuZGklSotEzYU1m
	u6XcUHOUOiL0NyCfL1GzZN1STA6LpBcex5wu+sBWsYolI3Wr6vmexROGUNZUqozOyiOkwolM0gM
	8PR7UfQNu+MCE9hzKCvaXyVCTHX2r62x2jnzw7QhL+jFpKhHx47OOkOUleMtyTPdAFWA6Mt7I8e
	Q9IHnlXZJLB1eFzFlZi49T+bT7iPlXiQXu5trWKaa44MNyOwV4LLV3HZZoD3MfLgsyYB4pzpO1F
	tg9Pul/lJ/z+lMABlpyEbMvpmB6P7IINixAn0ElIK2KLLWLheTQM5wADT7VPuK1ASzCNrtXiMxl
	Fy6f8NjXL+/G0nQvKXjgRpmz6u25x60ReIL1da2IUKaDMEwLlkAv9eKcz43mMRGfuWFRRIsWpK3
	vamr19BqWQWEbnLmUGwsrKhfT/fI/5Up4ogNX8gOg/fQ2DMszZDlDO8opFbVUsdxzowVjbCDjLY
	cRmUKW6eTguoUDPZz2PRqDMxwF3tCqHNsAKC+ZrpD1K1TateftLYmaWXU59jh2LADQ==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bc0ed2ed9bmr108066385e9.21.1796894294165;
        Thu, 10 Dec 2026 01:18:14 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm19173215e9.3.2026.12.10.01.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:18:13 -0800 (PST)
Date: Thu, 10 Dec 2026 09:18:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <20261210091812.3323044b@pumpkin>
In-Reply-To: <20261208222408.67218-4-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-4-usama.arif@linux.dev>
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

On Tue,  8 Dec 2026 14:23:34 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> init_on_alloc, all of it gets zeroed.

The sysfs code may well zero it as well.

>  Most seq files are far smaller:
> on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> status and cgroup files, yet nearly all of them had a 64K buffer.
> 
> Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> A record that doesn't fit grows the buffer by doubling, running ->show()
> again for each step, and a read() of a multi-record file returns about
> 4K at a time.  Both already happen with 4K pages, where nothing changes.

I don't think you can change that copy of PAGE_SIZE unless you also change
all of the other places that PAGE_SIZE is used in association with the
sysfs_code.
ISTR that sysfs_emit() relies on the same allocated buffer.
So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
can be changed.

Even after changing all the snprintf() to sysfs_emit() there are a small
number of files in drivers that need extra changes.

David

> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index f4acbb8f9f2d35..d3fd283fc43043 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -18,6 +18,7 @@
>  #include <linux/cred.h>
>  #include <linux/mm.h>
>  #include <linux/printk.h>
> +#include <linux/sizes.h>
>  #include <linux/string_helpers.h>
>  #include <linux/uio.h>
>  
> @@ -42,7 +43,7 @@ static void *seq_buf_alloc(unsigned long size)
>  static char *seq_alloc_first_buf(struct seq_file *m)
>  {
>  	if (!m->size)
> -		m->size = PAGE_SIZE;
> +		m->size = SZ_4K;
>  	m->buf = seq_buf_alloc(m->size);
>  	return m->buf;
>  }

