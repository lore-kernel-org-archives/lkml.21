Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869407;
	b=ixI3AZ/gzWY2r5fEXNSnjrcIXaGvUNCeB49P9uRZAlZXDpHiwtY3LGeZfKM/Y/ExUbDo
	 T7LFy4Ivb8Q3o7HET5g+ty030Db4xJMklDa2+A8XL2JOvNj0CphrV5jcrAR/zJ/Ss5ore
	 dj21sOyuWNJI9DYXRlhJ/ti+bQA8RpMtLx0Id/MJcOmfMsbcfmPWz/HhYrbzQHy7jZ8QQ
	 Pf2/9DYgYUgS4uR3A4a7CplYk3yQzZko4R65wBU0IG/EPmWov6S421RmbgHZZM4GXkto9
	 C0ksdQCzL5EdcqmC9ZeLwzjfLgVNkAM8pSiOfTCJjbuuvhUmzCILqhxVUlFLkBijOcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
	b=JB7idjTDftL+XUCGp8keNh73X/h2dJImmc5esXOvgem3RKTgrp0tcRd87k/BD8/ESR2C
	 mD7TFmAHxwIH5Kyz/dYahYFnlQ6OoaXksEG0tCDVjYzDIm/PYrKTsDvh6AxNDK6PpCWGP
	 kkPSVi/sDFiT8/6NJwchd8ZyIl2bsczhnwK0fuZ7mvbX2kwpk63QgYPFg8u4DA8alA+MT
	 Vz0cKi92VWpQsU4ekxwweDk9YXoaWznULOFcXCiUgnSqWkiQMzb0TEm7VzywWDbeUfGmU
	 KIAnd4VnrRQo1Ibyaeme7/jeaVIgEEZuIk1MW6RjB1LzQCNIBntLWKHAzVnVPEeJa+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D934606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D934606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0414c1062so10896915ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869407; x=1797474207; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=CfXYx3UPW7jaUMua71x774VQTIRXDa4u4KhiEMtPOXXVCy+lBPo0nxzTdN+i/s5jo4
         IBcq4szqANYQ4ryuDpNM31FQTLLLCIAB+AbIwEfF2SQAPU6h2IpfE0n2bANhrM5RDtRx
         lFUkl0JOiVz0P+kZMY6vnr291sYt7W5vFtsfntqLCDSpgHNTC7bSygrmu8EkYTqJTZ9n
         SgUKKCb4uPeluvJ8lnzyPYGD+BRz4+tesykzlO2iN00Je5FVP2l1yn5TuVE3oRNflTjV
         +1IH8sWFGTCrWmIbh+fzrBetLNOT0SdsG/j9pta8ylvcAAoplo2NCfO+qqiu+YI8pBiA
         Hqaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869407; x=1797474207;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=P0fwLRXDDdMGc6NHNBWUFh4HedgpC5p3l4nhuB17CzomGWyIOVvcbdMkUyHjJtbtuz
         0wQB6GFA9rwjdV5YFng+ktmFaIYFqebZhOZhLLXe3Dq0ig6o3+BLaGB4eRNCSk7YwwDb
         mv+6rOP9DZi4TSjPM6WcCizaEX0enXg7ArrdHJGknJeQQFwr0Qm9S7x6LWq6fpJc5Omf
         +QYqf2GGv3TUMuai3aElIV4ayD1KTPqMMxkMJ57hnV+r1HxGaxmyCTuN2Dxk0V2zEQC3
         vuffBqvxsUitmBfbKY0J9+/dv3gN3aAoJAYM97L54xzLGvw9HlmnKLkgpLe7+TyMPM3l
         eD+w==
X-Forwarded-Encrypted: i=1; AL+hErEOmLbXgoJ20Q1KPyI2e3rePtBYkkPLS2sa+n6aDo3GRXo/HwZhewXHkAc28FPFca781FCTIet539jz5O0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcy15O6Cdy4W41uYRNF1XeyEYgMoxZ4fnXxgSOS54z9lMgiDQZ
	7Em28c5559lX7KIFcVmqGfBIOSVpA8zLwp06UgDarIw2smGCkZh+0dmS
X-Gm-Gg: AZFdTZcIfU4jjETQEkbrVSaIAzI5kewvB8uEh4g28bUT5mBhtmnPna3UrUxguoOAeWg
	UfgMlpVCDU19SB34NOpPDMYKA5lUbk/1eLWE2ZRn74C8QI35Vks+24SyccvidFFsKVNQwdXNPQr
	RyV4kE4aHXf+Q9WcFj2vPjrjq7XaAhZeXpyJg2V01MBmnm58AQ4xUeiguO/DctOn4SiRd58rivb
	oUF2Bf2KTF7+CQz2H61jducDM+X9NV1oidQ6ml6+yjd4JnV8bXXTIiUAnltstNfBqwkq6MiT4fR
	b6Xt4rsK7eSdTqa+uPXHSF/MvRXRKR9OJoh4fJ1iG8mi29/WWt7NmMqjzRitYn53kKdvOKtT5o6
	tnRmoJNljNyYV0xUsK/WV9qylBUEW7/iSLB6gAY/w/qEUIGtdgPKJZrGWFvhQe/tQnyQCYztnn3
	5Jd1kT0rnCuaQ2qsu4SmLmhMl/Bgcls/+bPrCtzUHLOEY7F8eAwO0GB6RJeBZ6schlKEayjY+B3
	M37A/9STarElhi/UGtwoqoMrh/jMagVAzDwmocJAs9aEsZQZNsrqXWD87J2HAamd+Ok4WPUAfdn
	ne+X6IUvc/Ch8k5iZe5hfDbEFGwCmqortyPfnd1nxSDd9moNQmyTx6uZu5ExhbDQaeUgQqWPgLE
	krL1FYBtgn6Obpq8HAN7jY4GWLXoyNZwnw94=
X-Received: by 2002:a17:902:cecd:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f42c43549bmr44803245ad.48.1796869406684;
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm27787805ad.63.2026.12.09.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:23:25 +0000
Message-Id: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

In my mind BTF for inline and for globals is for user space debuggers
or in case of inline for libbpf re: Jiri's series.

The kernel doesn't use them.
So I don't buy size concern of combining two together.
2Mbyte or 13Mbyte mmaped is the same thing for user space.

Also if we start forking such inline vs global now it won't scale.
resolve_btfid, sysfs, build system even packaing would need
to be aware of such things.
Then CI test matrix and kconfig multipliers
I'd rather rename vmlinux.inline to .extra of whatever name
and keep adding all future things to it.


>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

idead of encoding file/CU in BTF makes sense to me.

I mainly didn't like datasec because of dedup special cases.
If you feel dedup concerns are overblown, then sure.

but vmlinux.global, vmlinux.macros (I'd love if we could store
#defines into BTF somehow), and all other future BTF extensions
for debugging and for userspace should go into one.

