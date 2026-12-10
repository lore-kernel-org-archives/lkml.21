Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871343;
	b=yh21Bk5N5/t91+sLeMymWDnVKLcRXojIXRtsk90N3oEt9XUUIJMZcEhyFpRUPpwfk2H2
	 9Nd41XlLzBm/E1DOoRplQcJeTg47GrPTprmZbXZDh9Urcew6IVLm61EmxGTIu6MLrueCz
	 QRXYcHuT/5/ZY5rcg/uHGztRbNWlMaIteM0gyxf2pWZNLG1crhnV28z62F7r6IhNh0b/2
	 6sl0EBofPiKHFYoJqzHMnrVCJ6E0+mPMFalEm8l7baaSUpORFubdnmzj9kSVD+6UwCcvm
	 JK1OdxZ7DnPa0fXJOVCpBHCu0A/6N9+V1S0ikkTzgwFJkWWisaTvheGSHtZ0K3+jAMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=42qxi4UDniHZ+TR5OsZCy4YVhUSQeNsJqN5e2jTZsIs=;
	b=LbBRcNBwePi+AhsFNKkJMNUIcgGTR/iukf8T/d2MTs0Eoa0mzinPmw/3EZ51LLxO7CUp
	 mjdSXDl5TOxOHo5CU541vJKLKx3SPmz/PLwVv1W5J0tFC+LaUhIPjNTULC1zxRwG60HYX
	 rVUgJ2j21FsfHqGDbIF1PBqLinHtBcQyclz29BplNxGvXrZacXnhlgEInzuycKMvEobP+
	 w6FIywBGsVb8KRJKGsJRdUS0JArPPTHiaws+DsKTlKb6WUQVFiu6jdDLxvNa/+sUQ+rW+
	 /zjxjDQTlLPAcBVak0/NEomYp58NqnHVVEHQz1yM6dS5LdH9bturpJ51iQqDry0zguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCm+HTil;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBD5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCm+HTil
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f045b921caso1030825ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871343; x=1797476143; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=42qxi4UDniHZ+TR5OsZCy4YVhUSQeNsJqN5e2jTZsIs=;
        b=xCm+HTilb2uQch/5TLEgaEXAyXiue9yRZw7bK1/gGKeybHtLWRL18NGRMFCfGGP+vl
         kMSK3Lbm20U2j8U3IKXtFk/0jcWx1mhZLyJEFIgoZD6FsBkibGv0N0IBholX8lpkpqno
         Iwiybo8X0R073PKb78GXIcsxBDNp3Qq1UWKvUPIxiJt/T32pJBelshl36994TzR2cPOV
         jvBgQUX/QdTHE7J+YJlBjKtXO6eQuUrrR2hmB+IvolgOfF4Y0K1SY3m/i2xGQH23opRc
         76CQpDCWFSQED8wn4U8kjN6r5B2WX86JZrm1nkfso8yzArStIrcO+rWGWmsH6uYw8Czu
         esUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871343; x=1797476143;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42qxi4UDniHZ+TR5OsZCy4YVhUSQeNsJqN5e2jTZsIs=;
        b=IURb/grzK4PMPKjPYKFjn7i+kcrxLsGj0hsPHO1dE4JhGW9xumu9HFdx1kWjADo0Zu
         vade1/qRdaGIBhLSzvZHjCsgEpkRwv+dqQcOH9624qY9zl4C4DGxMXLgRLGfuk3wZ4BD
         jGoJ6D1nD/8GOxjXOKOY6NMOluP4J8FsOp0r8dydT2PjxAoEtQNF8byb1NxGfvpyaoHF
         /igDqKZ4mrmBRaCdg4EQV9li5qQiiNcIqoqqsmrB3xgeOB2BzxxW0rG78ZLc/f7CYkR9
         Y/3LaGcwFxn919oD4KQ0lO7GW0gkmJw+HvJjrZ5+99olRKqUkUzrrgKvUmaqvfVZlt1z
         7q7Q==
X-Forwarded-Encrypted: i=1; AL+hErFweOhubR+rG30fVOdpyov6rNCsL1qaB+B5sxQBuNG1vFEZGcqTp+uNJUCsX4NToI9GfLMTe/1afIQC6Yk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJxOdmgKTHw9StVPbbWLIKWjBceVqUUQ9mabW2Qjps1cE63xo8
	9pizwqoFl1om5249iTZw6M3X0ykKtxbfWcMIXOmqUEaqmokBUrF67YD7
X-Gm-Gg: AZFdTZf0sri33QpmP9qcAbjvwV9vrc9RM0XOJ0hjnH+u07X5KwCxk2X4wUcrAwjLwOz
	F1hIGyN4zq0Ri6DQykzWDqgPCizg9W1tsjx28WNlFNcRbew52v62Gujf1bJfe1HG9TkJE1LAF14
	2kkoFS5uPSN/wIZ4LcpALdckZZrmmNFx8ElZ88Qavx1DpKjcEZNhn8axixbvkJv52qMshaNZaZw
	us/dSmij+ZeEBYPMsCAtb3nHnjgOzfM504Iao46gyhMZGNdwwTGVUsKNpTzq/eDWe5FWIy3Am4K
	VNt63Yr5a8ZhnXW00hVaLI3VvkGTQwx8QPYWcOPlpT+wZPO9fmdhiBKEnUJHEbhY6cEBsT4AKot
	vY2K1aeaCWggRpbGm/Tze5Ttlkifha0mg/rwsLs6NnyzlHTOwnwZT+FxKCUEO9lZAWYCnRcYi/y
	l4s+/bcLaZACej9rlOtfjgS3nEmIery+MmJc7mOl/44R7sKUIQ/AEeOH/TLYlpAZk8Vb/V0RtFT
	cMJrq8N4VyN0t9JJUwUUcGaaMknYMfThm+pPrc8RQsBn50Kh9XeiKnUY5SGG/EkGbVwPmDWszdi
	Dt3VBO6X1QTbaUQx/kGcrKmuDVLGf1EL9MWGTDJ/mFM+p5NSMDFin90sTaGj1Du91y0o5dVPqOi
	H76SlG65zgrmudl6p8NsAcCp4F/rE6OqfAr04Q2dvvmHo/Zvfwrgz63w=
X-Received: by 2002:a17:903:1a0d:b0:2ef:e465:5049 with SMTP id d9443c01a7336-2f42c559992mr50198235ad.10.1796871342476;
        Wed, 09 Dec 2026 18:55:42 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f66a0sm27624105ad.65.2026.12.09.18.55.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:55:42 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:55:41 +0000
Message-Id: <DNGPQAKDJAXG.2A5A5HFW61J2Z@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf v3] bpf, btf: allow pointer-sized ctx loads for
 bpf_iter on 32-bit kernels
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Wei-chung Hsu" <weihsu@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <20261209234851.4015095-1-weihsu@google.com>
References: <20261209234851.4015095-1-weihsu@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 03:48 PM Wei-chung Hsu <weihsu@google.com> wrote:
> Fixes: 659b9ba7cb2d ("bpf: Check size for BTF-based ctx access of pointer members")

The tag invites a backport. Old kernels don't zero extend this load.
Before
commit 7ce090afbf72 ("bpf: Infer zext_dst based on static register liveness analysis")
check_mem_access() sets subreg_def = DEF_NOT_SUBREG when a ctx load
returns a pointer. So the verifier adds no zext. The arm32 JIT adds none
either, because verifier_zext is set.
iter/bpf_map on such a kernel with the JIT:

  r6 = *(u32 *)(r1 + 8)      ctx->map. The upper word of r6 is stale
  if r6 == 0 goto out        compares both words
  r2 = *(u32 *)(r6 + off)    map->id. map is NULL in the last call

That's an oops. Today the prog fails to load there.
Pls drop the tag and target bpf-next.

> +	/*
> +	 * On 32-bit kernels, BPF iter context structs wrap pointers with
> +	 * __bpf_md_ptr() (8-byte aligned union with the native pointer at
> +	 * offset 0). CO-RE relocates loads of those fields from 8 bytes to
> +	 * sizeof(void *), which zero-extends cleanly into the 64-bit BPF
> +	 * register as long as it is not a sign-extending load.
> +	 */

The comment repeats the commit log. Two lines are enough.

Also that's three versions in 71 minutes. The code is the same as in v2.
Pls don't respin only because a bot said something.

pw-bot: cr
