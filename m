Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307667;
	b=XMu+1hxNnrEGRn7NXHUL1NZwR9C4J+0SIdoEPXrkbVqIcdXxY/pMP83aWoptEsU/U/xt
	 36w1V4YayPpRQipl1+VywFzNMnd3JY0S6AMDLcJavfDf4vJS+fFZE/SzfD7grA/FQE4Pv
	 HxS8JFnl8MWogYIFxToUpE+2oWHNa4yFY9CvOPw8pzWmYDh+92Edq7/pCj2NeiZ3sOQ+Q
	 odUGeFPHJHTin+dvAE6icahVrAnLXwvb7mWj7cFuoxVZ8bz+CJ9d0kI4rWlT5eo18j2Ea
	 mUa9Ps3xI1UHrQVtMd7JC3Eq6K2SrgFWPZ3wU3nlrSVkTVs4werowL0q/BAndKnUddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
	b=DJRhZtiKPPWiPpau6EL7yBNZOuW1dKm1Hwl+jYgPqlNL7PKB5KHLuj35A3Kjph969JLh
	 UZu/xIrNg6RXRLrUSp3FbFR+72KWx4X1/abaoTrLIcmblo+XYDOsUOHh5gASDENW4VRFD
	 7nL9U+4VY2v+PD14b5uTRWTWD13DfX7LwisvE7b5HpQkuQELCaCXxKSLmXf+vWrXANjCI
	 SBivZlD3LJlJIrfHSqPQAi6HOE58F2n7mgfhMB/Hh3gsDPjYpQao3m0Orkvr7mK4+DtS/
	 D+nVvDaPIg14G8vxdDswBn1r5eotqxTpCDDWZrkbSxuJKTHNNkqQcEzemXxQQGup7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhHx+NIq;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D163C606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D163C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhHx+NIq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so8902603f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307665; x=1796912465; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
        b=NhHx+NIqJpgWKjSapIAaqNyQe+dkfTF8XF2Pfk0gKW8vgTcJyOTWTjZ73Pww2Iy74W
         1fb0f9Hr7L8j0Bh1SoZ7j8CrJl1O3xRktdRYS8zdqIHAtzhzCx3wwWexYnKbywJfx3RX
         ApPPZLbiRA4v0KSVo2C0+JcGfimtLfI0Da6EnG8hJ0YxIPf+cAq9iMH/UftUUJgHxGGH
         FvVM57Fj1qrLxsgF7piBRe90lsILKbNwam2sLt5b8iZBxKdnh/FWVbWxwf71ib08G3Kz
         expbG1lHc/9yX0oKiuhlwbgebgBO30HUfDsTkriyJx9lvBFDIaZG8ycz3Z72LslUa5oJ
         s4OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307665; x=1796912465;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
        b=NCOSYfYzX/gwKkfWzkSLDrK7cfwxSGVMG382eBsU3YzbXeYNjIu+PsRnxCx4Vw+QYb
         yYBSZOp4GzW8oizpIIs/VZnGnNzhz+3t7szED/7HjgeTMbAVbbdXBJAd32EhlFwWMb5o
         eluicehL01gNzaHxcQmtun2YqZKq3phVpqz8459rNTnztHE6X0+d1KpcSFSdpbeu7C6S
         Am68+YTlMqHCm89vfqNLwcXl2qDeuIZ0YgzLNGaDtmQfHXs3qyqd/0iPM0YeOu9AKBzD
         swWQdu3OXoyQwkfnPKyUcgI7QE8gBZ3gNIJmcLRC0U5pJcX3RcLpk8z1qcQILt1m8BYT
         E5gw==
X-Forwarded-Encrypted: i=1; AL+hErHB4mvy4CyTVKEJpC4F3ab2C/57zXRIuV1Rom/DqLhGDYA8sB1R8GoXh9/3zLJ9NOm0VxLIiP9qmK6QbBU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tGeUgfXnALQnmrTBJs9tCAOG5l9Sk5SmJWHB2FuMATjerv7ye
	a3Z5fSUe/MHcAajwaDrZ4CyujsWbcB9NfR0DkCZrQLIR6nx3CB2dbuGq
X-Gm-Gg: AZFdTZdFrY+lSGfPu/FQOh9R2eNzKNbd6E4xcWnsKxoaW5wSr847pwPwrKx2iJbbhjy
	HZ7EmNpXG/QT3DdmSSWfzg+VPWx1b4QKohiWDwLkWeh8LlE/bCPXQ6UIMOwJ6HrRm+0cgqpJlGj
	b92iyMUF2oeoUePQUVTOCmndfEbmJU3wtyOXcJmMKOIcZG93WM4e9W+yFfoxeIFQnRv0f+xXa2Y
	oB74LW4HwtyL+Z4ExQZIJMgQtgxxcRkzjZVveuF3+gEpHl+HjhzDLXt8pDxPb4EisNPFLYpRQ2V
	Iw2oag3yWrK4n6Nz3ukPuK/0IYDUfyiETv1ETs5KS4m/QRboFVi9k84Qjgj/QJGrTKB/RbYEAiA
	xffuXfGY5NtwUEgSZR3HBvUd64odZbEhZhj/tiSl7RJxJfmKFC+FSHDx+CTC6+tt5FUmZlj1b3O
	SnmFaNRZaY3yh9G8gWsSGLy0FgTabCA5B0dSVNdM4rBJwv4HluIiAR/uYReMnVVUw/2R7Z+cx0P
	hCCEHU9xOjLlHc55VgGVYHpnDG/B7kY/O0t7s+8N7gF5PCdc1Hkfs3mFpgJ0B29h1LzH/Urk2l7
X-Received: by 2002:a05:600c:4f4e:b0:4bb:6c71:b268 with SMTP id 5b1f17b1804b1-4bb8882672fmr894291285e9.6.1796307665267;
        Thu, 03 Dec 2026 06:21:05 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm6487136f8f.59.2026.12.03.06.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:21:04 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 3 Dec 2026 15:21:02 +0100
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 07/31] bpf: Add support to attach inlined
 functions with kprobe multi link
Message-ID: <axF6ziLLbpL3zG8d@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-8-jolsa@kernel.org>
 <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>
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
In-Reply-To: <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>

On Thu, Dec 03, 2026 at 01:51:38AM +0000, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> > +	if (!kallsyms_lookup_size_offset(addr, &size, &offset))
> > +		return false;
> > +	addr -= offset;
> > +	return ftrace_location_range(addr, addr + size - 1);
> 
> gcc moves unlikely paths of foo() into foo.cold, which has no fentry call.
> An instance in foo.cold is skipped, though foo() is traceable.
> With the strict flag from patch 14 it fails the attach.
> within_notrace_func() handles this case since
> commit c7411a1a126f ("tracing/kprobe: Check whether the non-suffixed
> symbol is notrace").
> can we reuse it ?
> 

yes, I think so, it's better

thanks,
jirak
