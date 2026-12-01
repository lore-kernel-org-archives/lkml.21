Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090828;
	b=Dppvs8mBeBTwENfFEiwxX5mnibmUqT93yOcem70qHmPtzpwM0sMYMfp2E+Mppws8EltV
	 LwlkprPU6vMCbbZMjiKAi2e4TdA3SbOpiXLrBpXXTTRLV4zc86wC3RjipBVW+0etbJO07
	 XQMyE0nbDcU61tCQ9mhi4B4S98ZGTtu76yAlmHTqmF7wCxzQT2djEwYUu8/DFEsCdHEmQ
	 1g5ioqadmMWiVm/JsGlYT4p72dsHLeRpV/NylA/kUc54Hn4OxR+763Hggx7LK8SfzfHsw
	 SxNVmGjGdtvWMjd0swhiir/w9f4u6M6CHgxbyl8O6eaJxB54nL+vM7GyDV61fDYuMiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EKbkSWIxocp/9d6hX0Gxd661wQYJnRc4Iuaj7LYMZTg=;
	b=xIm+PImkrfERyqxl3yzIP6yKKW+vpD/p+IkXvfp3K6oagtjKqxAW1lnRXZUDjbgq3yT3
	 t/z7NXwmptgIoYZaevzF/uXnjk0E1/Qrt7kSTk4HJrbuYIaLCLhe6vmCSSdGh17B1E95c
	 DHujb4KACOZ12ff0zYgepW0BJZH1lFd9tVxTzYL2+w0QlRosDBod9DR+rIILQ1ZBk2DdA
	 McynhUJQNgWKmFpTIUrzV6WuRpe7kZPry+yjIiz8wFwHrDWU7aMZsjh74G0r+tO86ijmS
	 /QGeCgXv/Qe0yLbaavWBPPtMtRXvdSGBlLWbOf/DOUvknEUuIqtsOtLRs5+netR7ohw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KawCCXuY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.225.134
Received: from mail-wm2-f6.google.com (mail-wm2-f6.google.com [74.125.225.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8825D606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8825D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KawCCXuY
Received: by mail-wm2-f6.google.com with SMTP id 5b1f17b1804b1-4bbb6342717so4793805e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:07:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090827; cv=none;
        d=google.com; s=arc-20260327;
        b=N8+hdbmTeU0yVX3O97g/kpRmmfR5W/M94X9pO9DrNt6M4SXhF5Yl6jw/vUw3IML2K8
         7dFpsdyHBDCMMqwfqdQ/Vzxfdu+tfEJ9vwK4MwxYWONH+hSZeTKjowcitTv9QUwfl79a
         Bm1LfKua+nZTv7tNy6DZ4oWDhhHzqJEFOsL7sFelPXLZxrZMa7nkgwIss088lyl8Fd5R
         9ebC3p8QG2lBddle0JuSoJqGMBQQbZK12SWqxU7HrYzAJwtSyZOUMbNkuE8HfejPm5UR
         UQv6azSjHNMRd8VoBCdxmiaCT5V0tPKKXBgM3z6S5WIctNFSAyb4ocwIBp1e/OB+vJOQ
         S0JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EKbkSWIxocp/9d6hX0Gxd661wQYJnRc4Iuaj7LYMZTg=;
        fh=sRjTgEV6Es7m6TJPkSQolcD0LAk3bg8Pr60uKxE7474=;
        b=SDqWRHXvz45ECgAFCgPHJrYfIZsccQtp3mmf5VQGgQzXC64bdEg40EFR256yyo/w0h
         VILt70ZZQQ8rol27Sf3aOuSpL7rnByIJVLDwC7TZizVg+s1qxyiE+Es/PoQdAzW7Auwp
         e8vE6IY7fjYc3624Gtrxa/uT41bGr3h4CS1I8TWYaqsU45q/V6M/JNPHyABYA0MK2S4d
         bkxKrytKHP3ZQyVUHno6es5OfzdLCUZfwYUVwW27abNMfLjY2XYmUPc3PhqGtDuH0bkI
         06zcz0hUY/QUACQkMjmcyDzwzvAaUnIexCBYEwhYTQ5RUF0HBKVDZQyN1GK9CKudGJq2
         YhHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090827; x=1796695627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EKbkSWIxocp/9d6hX0Gxd661wQYJnRc4Iuaj7LYMZTg=;
        b=KawCCXuYW2OO3TRWcYm3Zz9wO1JY0UZyEXSJRx3zx+SW8ISxTEvScf4z2Ivi9WjrAl
         cmqt1vEHq8zj/yt+7U8BJYhPuoqSHY+ut4tqJwpYEswjLP7uwQNblruR0fHiMxPMjqyz
         ZlxiH7zMXKFATlVG0hp/R7WRaKv51ytHiykwEb9S4Z/tv3GwzJNsJPmXTT7dNVX+fHhc
         LsUULyWiUtsqK2bFEB+DrtbeVV48KoP574uB+IZtT8ogNOmfC+ATH3ckpSmmfchSWkUf
         nOD0I7dy3+o0BguNMUWWNEO+CJTGMaLWMiYcjRYM+I6Y5zvDtPkXFJZPuqmQxyoWlmnv
         Dx3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090827; x=1796695627;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EKbkSWIxocp/9d6hX0Gxd661wQYJnRc4Iuaj7LYMZTg=;
        b=XcJ3gkPbp4pi4R2p4CHoJXhAfhSG7o8CleDUdORlcy5IDIqU4UipgDajHk4dJjdenU
         N4RMS0QNUYKDOW4NZOb5Xg3mCPTxtwFB0BGOIKjGNBeF0XgKUjEHHO9mRxVqbpuQSHmZ
         VLNx3bWG9nYCT7FtlHYtxsVLlLX12E5kqDYuSntnpw9ivfRFMsq0k3pNsJbkVHMRe4qo
         4DWLP6+Wz3q34wPnMr72w8xql2e6mKImlu0gem9W6+Z7qz1Yq0JrKajIx5f3Mqt+/fxm
         rPta4FUY1ljALLz62qyT1NK9RN9Jv1Uho5zS1MYDKAPiCLeaYbs9I45FVUyltr2W2iGI
         xl0Q==
X-Forwarded-Encrypted: i=1; AL+hErEiJB78591o6/qY3Hr+dGNx8grl1Vu1IRpBfi6EkeOVGFvwntdd5GHgZ5e0jcepQuuUQU7XBF7QQ9kZ6ek=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GCbomgnqE4lHSSjNRT0gTU4jQgsTOEWXmCRKc1QbmnoXUikjC
	IiB6y7zTTjTEJKp5fT5ZJFz43rsZcPjWlilumf9dggFIjri1AWR2VpSTkCEOA0GZt5wIE+o28Id
	LIXXHVOhVtJ4Jdd8knYPR7GAVWZYE0No=
X-Gm-Gg: AZFdTZduEQ3dR/lL0FPMSvgBAFj11O+C4ghr9zuTC9JJ2tsw47gnTrYemHxUUtYcrJ4
	tQ94RMW6bXi0L1yWH5JNmq9DXEtiZJfLRVkaENp5euvWiPciVaYs557vWxWxf8pSjQSpygyH+uc
	F2lD4fru4Y1wdwyl1zc+3LXRmlhunWMsW8XcmVKBhe7NR/eOY06NClEQs1KoXhYIGg+ZNVLZg8I
	CnTRVtMtMiglsvy6zxl5dP5dyQ/79EpDuBDLoi0QnLphdejCXMNvxYo9G92hePOMipeoEph8GJL
	l3G0aA0E1bX7RhPc2dK5gctIBcOSgVsn2hdn5UmfX5IBSJ/iP1tEbnqpTJAXDbOjVCE/JdKZtGD
	/aZwoXFrjv87z3o2ACj4yQm2xu7VLD7YpujCgEqHfMkXFUtSsbYMfsSMWaS9f9+BL8kL+dj/N4M
	Hwa6YJTQ3pK6sNsyjqktbT1FSfxsrthoGYzANNp6KqeXlYgeCJBKEM62OL
X-Received: by 2002:a05:6000:4304:b0:4b7:6d41:f12d with SMTP id
 ffacd0b85a97d-4b76d608a13mr45687596f8f.27.1796090826657; Mon, 30 Nov 2026
 18:07:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009024925.3169077-1-memxor@gmail.com> <20261009024925.3169077-2-memxor@gmail.com>
 <df69ab5d-bc97-4651-8668-a2b3e4bb272a@app.fastmail.com> <DN437OYZ5FGP.20VLV7ZEXQ5YY@gmail.com>
 <5f46d1c1-fdce-4f3b-9d56-675a822b2d65@app.fastmail.com> <DN4X9KVYMONH.VHKD1QED1BUQ@gmail.com>
 <03275761-8de2-41be-92fd-8e3012a87eeb@app.fastmail.com> <DN5K8Y9824AE.3GPOE0WP9ELFN@gmail.com>
 <DN6GS9V7A3HS.1COD0JUQQDHQ@gmail.com> <DN6GXEDDDMGG.16VXQP61BMM2P@gmail.com> <1ba7d551-32e1-4020-b898-502cd9ab8fb7@app.fastmail.com>
In-Reply-To: <1ba7d551-32e1-4020-b898-502cd9ab8fb7@app.fastmail.com>
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Date: Tue, 1 Dec 2026 03:06:29 +0100
X-Gm-Features: Aa3M54rYlSHdyV49MHWY3xqG-yXHjEFTe9XHdJSA7OFnlojq_vYxExo8M1EXyS0
Message-ID: <CAP01T74XuUQ7+SNJYAQGxhekcXDxXjPguMzj3tn3dTCrRS=0mQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/3] x86/mm: Resolve BPF exception fixups for
 user address faults under SMAP
To: Andy Lutomirski <luto@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	Puranjay Mohan <puranjay@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman <eddyz87@gmail.com>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Dave Hansen <dave.hansen@linux.intel.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, kkd@meta.com, kernel-team@meta.com, 
	"the arch/x86 maintainers" <x86@kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 02:49, Andy Lutomirski <luto@kernel.org> wrote:
>
>
>
> On Fri, Nov 27, 2026, at 5:55 PM, Alexei Starovoitov wrote:
> > On Sat Nov 28, 2026 at 1:48 AM UTC, Kumar Kartikeya Dwivedi wrote:
> >> On Fri Nov 27, 2026 at 1:18 AM CET, Alexei Starovoitov wrote:
> >>> On Thu, Nov 26, 2026 at 09:30 AM Andy Lutomirski <luto@kernel.org> wr=
ote:
> >>>> Okay.  So maybe there should be a nice patch set to *fix* it.
> >>>
> >>> [[...]
> >>>
> >>> The main point that it's orgonal to this patchset.
> >>>
> >>
> >> I was wondering whether one concrete improvement could be to emit BTF =
type tags
> >> for __iomem annotations in the kernel, then reject accesses on BTF poi=
nters
> >> formed using such walks in the verifier, so such programs would fail t=
o load.
> >>
> >> I think in practice, at least for BPF users, this will close the issue=
.
> >
> > That's a great idea. Much better than Andy's 1-3 options.
>
> Alexei, I've genuinely tried to engage with this patchset in good faith.
>
> If you believe that the BPF verifier can statically verify that a BPF pro=
gram doing a PROBE_MEM access is referencing a valid (or maybe only mildly =
stale) kernel address, then I encourage you and Kumar to drop all of the x8=
6 patches you keep sending, remove all the code that BPF emits to avoid tri=
pping over SMAP, and be completely confident that the kernel will never OOP=
S or otherwise malfunction as a result.
>
> If you don't believe that, for example if you think a program might do x =
=3D a->b->c where the *a cannot be proven to still be alive and intact at t=
he time that a->b is read, then I don't think that __iomem will save you, a=
nd maybe you should not believe anything in the previous paragraph, and may=
be you should rethink this.

Hi Andy,

I think that part is clear to me, __iomem based rejections are useful
but not sufficient to prevent the problem you mentioned. I should have
been clearer in my earlier reply.

That said, some of the options you outlined would be too expensive
(like walking a table at each access) and would just make tracing
programs prohibitively slow due to potential overhead. If you look at
the cover letter, some programs consist largely of probe reads, and
are often used in performance critical paths for observability and
statistics collection.

Taking a step back, we agree that ioremap() pages are also a problem
for every user of copy_from_kernel_nofault(). My impression is that
exploring a region based approach, so we can isolate ioremap() regions
in a range and using a range check to cheaply work around those
addresses would be the best fit. I haven't spent time exploring this
option, but I'm happy to follow up separately.

However, it seems like a bigger change that will require more discussion.

At the same time, getting rid of the user space address check which is
feasible when SMAP is enabled, and closing the case where __iomem
tagged pointers are rejected from the verifier, both seem useful
additions to me. They do not fix everything we discussed but are
orthogonal improvements to the status quo, reducing overhead and
preventing potential mistakes.

Even if we have to keep instrumentation for the ioremap() range (since
we don't have potential ways to cheaply activate hardware protection
on such accesses), that will still be much cheaper (perhaps a single
branch) than emitting a longer sequence for each load instruction, as
we do today.

Does this seem reasonable to you?

>
> --Andy
