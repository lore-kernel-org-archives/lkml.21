Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276659;
	b=M+OVbUE6PIC+QIVkLz+zmknrh8AMnoZ4zWQi3W7s/bq3ny6dgmnTyEimKrbWg0+fTeXD
	 PhPfyDY1eb0O0EfemzTYv2fRSfWYu7AB5Iq/IF2DPOUobDdXVq0FA582+YMywQwlPJXhK
	 ZLOWa0jSyfbI8OGM466D9Dt9J9Xb/1i7pryoWVQdLT85jKjb+/dUbPRJSZs0H2LHqA47+
	 8/AyEFAUj7hERiOKzwt2VYWGY68aKXu1TpdiLTwFesHhDV9BrA0XjvddaJF5XaZvBQDNu
	 zyq3XLDnVMDATZiLL8A5E4iy6tQrQQpczvqUfeFs/H/JRyO775PdfyK34nbROn9Vh1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
	b=J9m9RBjimt/9Cy8sUEvpCjtw2IgVjjpZh8aTTHPJO2cgBWxpIhxTDiQEN2pVPdrAJSgS
	 BTZV+5ki3ec3J2pc0KS4TY3qc+KqPrSOGAUuXAhSQ0L4miJBz7+io6K2y+/NtcQksjZpO
	 vYT2fFGiUbVJVGl5bHeik/LmK49b9YY7hPehdgw3XDPfiO01rtQY/2A0qTDBJoUWBsrTQ
	 uSpNdFZjyqu6U7IJE2zcV8WVY+dp7Ep88Cz6gMu1NSwKlDN5y/4lctmnZIoNFaEraLTuh
	 1HTn2RAe5jK35HA5090l9NW6Fw3XpXIZhLPJdZtMQr0sRU+p6OLLRBle3j79jwerQhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ct2lzxWN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0E0606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ct2lzxWN
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b00573377eso91fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:30:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276657; cv=none;
        d=google.com; s=arc-20260327;
        b=Ag7/dbOYO3GJfP+F+wNhwnsBHKx8zhuPyvRo1qWR5izgYk9tFV4efct/KXy7KOHhAM
         u9TMgbBJU/4HmL6Lllv8/K859KmxzYizC5YMFS5MjASDcpgZSGQmZjbkcZEsjEi+1eGD
         zCYXGjjR6NqK9eUAegCFaX3VvMAbBjYzSfnovinnaDjP3YyAsNeifYvJqpGhoNczGX+R
         jMPBNQO1c+T1ZuaA+LVS3dWhKOxP3OyZR5kXCb/U2AKzXVj1IdtQ2nJX1ULRNQNKTlER
         Hbwn7efbpiYrOSTIMbYx+L1km3esvArApBnUSN7znbyXs+qKmf2loUZ968NqGWjDDF34
         qR0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        fh=/11BCcZOmY2Bl2qvb4QgU94ALD8e1npEnZ3hvK+Nzss=;
        b=qQ1VmfqtI4gVyxynLUeb8/m7cY5Uyg/zN/NYAiXtomhUZYQtDQRq14mnHaXoIUubWY
         OZHkyz7kYQl3sGQMgISfgE40Mrru38+4esbDT/9BJCxwql6ZBsdx4htlZPKQropDod81
         WVhiDjujx587PQnfW03H5G1DErl5C2mqSKcWH5iJ/v7Tc7EmCgNhmb9GxLVvSrLK3BA3
         OzYVzQhAAnjNY0TEaJ3t7bIo1jCncHK/Mp8LDpK+U5vPHkp8LS5tKsP6RtqClnmQQM1k
         w8nr0fbVqHqvwDTlz4tBwlKOGo2+J9ncPQE2PzsWrRrt2bSOGbW1PiLuZ/ia9mSUE05f
         km8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276657; x=1797881457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        b=Ct2lzxWN21OFCgqv0HTOG4hFAf+SXxqzHxqYI3dLDBk2FghRB80k2JdIQGQ9mhVCaN
         zr+dalAvtmjFNpz8qj32qrepgXAPFppg1aOwGWr/emgkQ7QesQAxmMbwsGPESyD5hMRa
         U4pG4G+10gKjwvnZOa7zdlS/JBX9x0vBgE60xa78af0X39ee2SJvlRvsSDuMv5OlHOIS
         LYyVM+J3K+chUJfiFihyYkni0ZpyVbmPF6J4OXJUm5GBUFgjCWGnMR2m2hdk+3qttjLS
         xV44hN3pgpkvvz/Cda4byZgMWs7DSvDXXi95pKbolHN7OqDWL10VDd0HzdE89u4pBiBU
         XIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276657; x=1797881457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        b=snJnX8Z/fdpPm4luig1LFbrdil4nUMb/X53utbttwkjZHN7FJcNKAQ/2vztrnEAYCd
         Wyzr6zpdIuz4rOsHxZqJs6JFuTUyqmRgNFl6xzAttwyJh+Tgp5Q9PPc1jd2dIV0KkC1O
         xEzIHwd+s5VG705J8s8MkOFYePLNIK3sOu9KFKR2/gE4ylyOAnIM/kVnIUX6TMIZ+Akn
         sxXLdDZ9h9VvWTaBLn+1OCG1soImVzQIFb2r1jjHEI+b+htkcBFT1WaR4XnjMM1x5sjM
         +iHTQ7XWdbMrCdBWfo3x8QUUo80g+4GSu81rlopdATOAoeC/lkZKZ17wTw4KJ9iJXWJv
         dXAQ==
X-Forwarded-Encrypted: i=1; AL+hErEOjXDrOk0usPt3pmgp/nIpGDAaPjlrQK9WL+v4gZVZR/bw7zdBY4hFfo9fzSesEhByJYuShMQMANq3HRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcKm4Dgpwg18uTakDMYGqYBn7JMDN/QM2JDhdYH6fJSxX+BEyE
	OlaVrTAY4MeJhJb3RSDcBLP8LbP0gpSsttntFn5ZG9Oe9l0i3OT41DVwiT7slB2+Gid9MytAsgz
	DN2s84wUVjTiHhsfYLHspSc3iVqXMFJM=
X-Gm-Gg: AZFdTZcZ/eG9cEB8FITcYqbzrHPF2hoh/KnBh/syQ3xuKEzZnI2D+HGI3rLkELssD3X
	uHCWiVNALiJfDV0KDj8uJo0+r54xL232CQJPMKVwKWMifYPf8TclTGFKPl+y3MIwH+xKzTcPfJX
	XLvQ0KPiwEvuYuLOQelCgP4yX4ARNXM++U8RrdeTpmJVDQdaSrEhJ0CtihkQ1WrPHGrOPsVvWKX
	bumMV5gOT19Jl+TyVKSKhU58acLH0DqEUebyHhpHPRQuscPVnMarupgaD8TbsJqyOyMa3BbknkC
	Sm1VKbDN5DdDaid6I4S+2DwtJTTmQcycKOH9W5zH4i4Bsr9s5ZfwifcnuMpBvVAcfIi58w2xUa6
	u78FCn5t1cza7Tm5AkiP8Ch3QNqIeZNiqiZ/cGVUZHXK+V3YWIIIerekaFYe2DIM3bHVx9P9sFb
	hu6LprG+FsY7oa7eCDdWDc7kqjcfBlGGmRaGWGop2eOaxx/5I=
X-Received: by 2002:a05:6512:2382:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c53e7a6231mr20026e87.42.1797276657031; Mon, 14 Dec 2026
 11:30:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-3-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-3-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:30:44 -0500
X-Gm-Features: Aa3M54qmcf5P_Kk0ProGuvZyNZ5_WXzPvSD8-rovcP00u5d0UCH9lUNshQEN5Fg
Message-ID: <CAEdQ38EOsjpYDx_fKtiCgX28FWtEkLiBYN0+gEFoRYSHDw9-Og@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] cacheinfo: Support unified caches described by
 d-cache properties
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> +     if (!of_property_present(np, "cache-size") &&
> +         of_property_present(np, "d-cache-size"))
> +             return CACHE_TYPE_DATA;

The powerpc code this replaces checks in the opposite order:
cache_is_unified_d() uses the d-cache-* properties whenever
d-cache-size is present, and uses cache-* only when it isn't. For a
node with both sets of properties, the old and new code read different
ones. I don't know of a device tree that has both, so this may not
matter, but it is worth a sentence in the commit message.
