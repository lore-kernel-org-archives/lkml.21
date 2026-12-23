Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056079;
	b=T7e+PX8L2MQAgLNaounrrSjHYP64dDOpqbARoVUqAaN9KBKNlArmzcZCPYhXDqTr0NBA
	 SoP8bXSrl/pM0NkVpNHU+DWmwOAgw9Ik7LlIwRasVsyUbSXl/DUKCMmYA4H9Ym/Jxt0FV
	 Xt1K47beU4AOiO1I5afRGoT02bSEbJKsUJTo4i6oB876TQnX83OjXEhIpwqpVPQlgTdBf
	 mKmZoZG+mi+dLvHCk/sV9KEeL3AU1dqLAaYIvYgLO2ZUjhc3FXTa5sIBVtrlX2WnjAi7m
	 8dpqf0vtIJov2u+ZmBPwt6b1gjBFofOEyOBL0qehvb0QZkiY4R7ggnXbVbfvcMUQHng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=vOWi7+Qm9jNXxox9IqMSHpr0GpqqEC8r/Yj0nfCCSTNia5nuEn/EeOSKQo/SaonaJi5+
	 YKDXjGDVtq8lJ6WKA5jlHVMpzypvzNc8NWBrL6LoZMIecvjwdT9ZNeLtRoHnkb2KIj4IA
	 HCz0Bw17fZC1SBE4U8yrK5gr7AqnrwTijYyYHDUjuQcYop+x/fOrMuXlZi6m3JvzLvQLL
	 F7PsnUSQYumDvNNTARGbaLqqyFZ1/d4HE3NN6sEY2ELmYfL1EOtBnCTKxmX8oubkDoO6E
	 Q+kxKMWqr4G/+/U1ThNMpg/pAxk++QQc+a0sGcAXEGVCu5/6krTYiospVXb2d+CIETg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KtT60O4j;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79009606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79009606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KtT60O4j
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef23c94113so1719175f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798056078; x=1798660878; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=KtT60O4j8CgBjt8aeqFKJ44HD93zk4xnymrgi/OmS30BD3lKIHgEeIpPfvMJ4yicyD
         2cHF99Hx0HEh/FzkJ1K22dLFsV/ZKT2wk1gi/Ce0GkNeM28x+QGcvpdCF1oNA3Mdx9iW
         oVMsYRzShtkEqLOYLsOBgwNHOTdCiGepnADHQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056078; x=1798660878;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=rbJVYkvzfREhvMnZHjlAU5WGeczgk6AGIVcM2OsHxA6tss7un91NybzqFSH7zgtoif
         LY5cYmkztx0AZWVIPbu71ZsshprUbjZK351veSs8WfnJeicEBNcLz7lBTijqo9OTUJH/
         V9wzdWxgCj15uYIe4rVxtAo0+uR+7aJOg22ctpeU730Sc4mfsm1MkxI8Mv29w9S2u8UU
         1nGTEZZzOwd1s1ZsqBGITMz3FBhJK3AZRkzjdxmQmMm13Vj3Zr4Q1U2896Ko9wL5l6kL
         Pzy/P/oPQ0JfmjoH9kE9edSsVApHsCyPlVIjKzhSsBGMG/V86d5MDs+G1L6ZDwsjPuEP
         EJlQ==
X-Forwarded-Encrypted: i=1; AL+hErHhhz0SFaLuW+JeeJE2xXVTtJs62V40v+Gh5pEZqVojiZ2/fYcrOlm9mrApS/DjXloggpZTzG+xoeiM8jI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRcGq6LBQZaBw7bIkYCZf4bvI30ThxPKtejBUjO/bnQm1V004x
	W8gEVyyFcobONHRX0teDFjCp+V/Ut35K4qTpdanEC/51U65ljlRDIRrJCeceoIj6r/8=
X-Gm-Gg: AZFdTZcgiOjx56TlOAmZF8cLp/HhnRYilsIc341MGsfDW9JdDdBXuvmra9rEHE4k3fa
	mBSWrAIxvyVtNhZXgGXliDPMKboInyHrh8cQAXoBSEh05SElWfnZyMH4cpmgX+GmUW8wpFZ6+E2
	CCmjL6VO4jZxpTLFPseZ7A5Etd4kCg4Ypa1WMwYuyUZFH4fk8oJCtjLLQYAMSM3bAfPQ88KKXnk
	Ne3JgO4vl6WMHzfgO+aKXiEsWE1eB5PqAQQAKrCyjexqdD1pyy6oGnH8J0Y3RaIiFXE6oZKbT46
	bjCh4LvbiZuuVWAeUMh8nkri4HJazmImXD3ZzPqA+eH56EMIIJrBuAnhTiXqLqVB3bTSvo4D0XY
	6lfPnEOMLpNaMiKAppgQB1oMdgIQLq1s3uNGm4tcXZrjxwIrAFKg5LOuxmnqt4a9z9lj8E65yc1
	7vEMrfBpRYqfx4ka1/Xet36y4ljME4iKe86wqMznROzyWQXq4KiwQdByQiNE/rnW6rywwTzwZZn
	tl9RefPXY95Qj+WWjiJWQ3LyV9fDzH4cD9/17rgZMHQlF7g3pDATd7+5Fwdb0/gMGjYalLiY79e
	quUxMRuY4ju17KgpELjwgsdxwHWAopd2YD2/Avn81ovIKNY3ahLYaSeHHdsbHLfr/jdaHm5NhIk
	24+FESJ9aTM4hCrbIxvSVyLNg8SCz0Z+mK63pYoqe/kTK+tTbQNgwxAoFJt/Yu3A0ACSghsh/2u
	NxfXAvJ8F+tignNT28SBrPtUB3/VQAACuI86fwV8sayuf4rrkUkUYwCqLrJKL09jYlFLK6qr2Za
	luF2IuR
X-Received: by 2002:a05:6000:4702:b0:4ef:495a:396e with SMTP id ffacd0b85a97d-4eff7a21c2amr15958662f8f.5.1798056076970;
        Wed, 23 Dec 2026 12:01:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm11293861f8f.18.2026.12.23.12.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:01:16 -0800 (PST)
Date: Wed, 23 Dec 2026 20:01:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: corbet@lwn.net, linux-kernel@vger.kernel.org,
	liveupdate@lists.linux.dev, pratyush@kernel.org, rppt@kernel.org,
	linux-doc@vger.kernel.org, rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: Re: [PATCH] docs: ioctl: update the liveupdate ioctl range and
 contact
Message-ID: <aywoibSI999X6QCB@chrisdown.name>
References: <20261223154857.2321076-1-tatashin@kernel.org>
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
In-Reply-To: <20261223154857.2321076-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Reviewed-by: Chris Down <chris@chrisdown.name>
