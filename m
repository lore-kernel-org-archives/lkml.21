Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795929819;
	b=e+D8DUMka37XMvHVElUy2lnekQAX2smH13+QK+N5LuVcj4SluOvf9RQg8x5V7u84mLP9
	 Zh7hd3YcWXMVsjIppD7QYtz5TGm0pF98WAY009sHnT5ZnWZAcVHPe4BMn0zPLskprz+fG
	 a2PhAigJrZFmfXHXhVdg5A6r2tO6f8nAkDNtcCNuOd/hxmw5dHs9GIxFtzQM/pJUAYewP
	 nJYIOBet0+zkVXQk0FO7TPZ4kHuqZpJzOzGxN2DZJV8eVfFXy2uRdYhJfAnZ8Ran+7KS9
	 uE2z00OzJfhqd0+6Wasv7iuxcU06n+uYLE7OQqYVb6chgRyE77c5f6aonZuDu70VjJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
	b=AuSASkXU7a81zlo9ep3c2zrILe393CruZHA4HXz9VKGtGzH7zcV2XZlA3Os+Ubjw71Ix
	 GTrqF21Y//6yzvjYWo97H10j/PkzfAoLsLKDiLRcaFK5q0wF1nPqFlHBaqJwMT4gs5l2C
	 zz5AKBenD1dvhFJ5/5gCkVtiG0VeMgUpbfL5JNZ9B4l9Qp1MVBhE5Y0SBoaE4gJqt4SxD
	 kpx8M3ElsBKlaOoctPYc5AbXD9kYQ7mLJu4/1z0n5v7Yv2HyEdPT9jF6AGfpa5RNxs+zg
	 rj9uWYAXi+YSYc360zezXG1TrKFp+opgWY/97DD+Ax2s/alF7N7Z6kYhBuVaEQRD7uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="gdfy/cPR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1002606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1002606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gdfy/cPR
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so5678119f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795929817; cv=none;
        d=google.com; s=arc-20260327;
        b=La+w8bcTGS9FhcMXHXbe9cRQjtZjp91nWArnc9QAgdubrEFCitWgrYsCDCo2VqmNmy
         eg3sQAS3T05l3cHC5KYtrMUPH22kRC0KktRhg+KqW2IcqlBVF1sR3zHE5mBH0b4XPDm3
         9SynPx9hGXxLH5DRtuPcWePqRr7q7gSKx7lNTojzs4wDxspU23Szf27h0DA3AnY2Vk7i
         ZMCnzMqhK4YsTAzL2H9T+o9scSbiNGMQO28XXVer9JN1bo0iNqn/BI62zqPD9MyjjhiX
         oqj8Pd60MWu0e91FTlhX/ExtRNm+vYFC1HgUtCViKzdjxkiSM57UXF4rXspSWFCSc2T4
         vqsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        fh=PNXSw8AwYzVZgkClzAvA+Li57rfReByKBaEbPhwVHEg=;
        b=bMWwOtUY9/CL+UHZkWTbiPpI9QBxwjf/xrvwDYJzwa0lhWLehzX/mU8XjGZl4xJ2Hq
         gmIBbmqfM3pZJXl69UShZYaxNZLC3yNFTSWyCSngLOR1XuBfHprFawLYfKGdf5j9GMUj
         kGm/jdEuQvCcP10ZVzDdnWWf48PCMf2asKQhZyzoJroB9ftdxpOR3RpmhfFaAK9ZtF4B
         qMwx7r22PAhA712POeAi4F/7sKC+DeAmRes6wAKwt3EsxcVkEG5ojvAgOGLQvtOlsmTb
         XaW5xujmH4cUrDAytCfnBmZ5HG63A0eYgQzQGSI+vpTvm+9AnGswfckUJvHkp5Imk3Md
         rmOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795929817; x=1796534617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        b=gdfy/cPRS1A47LFrPIeLIBqDCqox8QRrueTfZT+3YFb3egdBOpXZSVq7wN6TX4mgOq
         COaghRQ03oibwDwlee4N3UjuVlgVbldJqG69JN/lcNUhxodmIqlE3cpZQk4hV/fe99yg
         7mHxAG5gQu7I10uNnns93m0X082JVmW01oIwDdyUxJDmSyln+QSpax3uLghPwNsEPJtH
         xo+NNJ94SRwVrYLtIa3ZuetODGDMHOZ2QcCLwSXECH+pS2ZMfTpyCOMHlMimmSvZ391o
         P3oifbgRNuDuKoA6qQ2+/9wCUVNa10WBKbY7Fw71OuesDtMtIIWjtwusC90aJS3Bwa1J
         C2jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929817; x=1796534617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        b=biKPyXCH+/VissM4qJ96/33rwq8XTziyVtkDyimP48XHbxFXNP2jzIzD+3RWPt/0Dz
         gzV5ftFm8P9GLE1lwcbpj0joEQwCICltKVHZ+LV7Dcxm5h14ibnIOYqEhdxWIB+ovICw
         nDdIFXyHg/MK6V893OPNAb5zxNiDuGGsM1YAM/s8132iSE8QGTdDb15x7rcjrLTM/uYq
         JbJLOHIPEPV3LXI31JK53JbQNTCRpmihRYhDLa2Wt9AB+3IdjFJ1Cg2hLubdw9brhjja
         EZVAc0xsaFh2EalYlw0ofpWqZVubNIAJrUPZShUowUdELqLmhLviSgCNjQPHZ3imr8gv
         H2AQ==
X-Forwarded-Encrypted: i=1; AL+hErGymqThZOBfegEnaP6dr8hH4XtQPp0G/NrK60Emqw7PeAoZueOCPiqoo1SIXLWjlxSGA1eIoAR9JRGAmv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lREGqGlzdVGqwrKiCcsApVH95gjJxqJ503RHIp7S0TM7EdqUm
	pUmDTX4Ihy2ylBQl67Yu2i0/qKHDqpu7qsI/mH7XkU3fzSbemBMqA5pRJVq2xzTlE+7SjDxtlyC
	btCL53PNXaHj/I45DApnZH+0uh4C1Y6e7bgC49UhTeg==
X-Gm-Gg: AZFdTZcRKGv2GjHf1SCQzjBWkIQDuUlbeoyeNKqAOjyvF7JSyxr+FwWtPB5LhxGVCKU
	L8bNuNN1iBppQDXuHh2wFTy4wFcxq/H8dhZJVJjl7tHZPbYuMOeAUFA4/a0V0g17Ldiuw2JCHYN
	yfwP+AiSDbzbRBcDeMb9ht5Vi4aNolPivdnqqDn40VHewlh29t01Cbp+KxOpCvnlbbEi2eY2JtZ
	O5PLV0p1RHiTLX+NGRCK/NpFMS3e4OZfNg1U71COdkGQ+SQ50FOkaTSFa7EtSkFkWGBbPvKmcP9
	nNM7Y46W0la1AijRtoBJhBVTdU7kYAi3qm87r9n5hPGEnIdMhZribqzlpl82CyWMf5U4SKqLkhf
	oLsXLE6OvLqxXHeIQ8uitfAAh+/s01JX2PvN4krTlQ2OuUVL8glGqQgzKCUOMnYkekSy5ohma9A
	hJjKZg0ic3a6g2ZCjS2oJ9k59IeBCoFlu5QBrN9WoGeGxe+zXnHmcIQ4tV
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id
 ffacd0b85a97d-4abb83116bdmr65815745f8f.51.1795929817264; Sat, 28 Nov 2026
 21:23:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1793223506.git.paul.white.kernel@gmail.com> <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
In-Reply-To: <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:53:25 +0530
X-Gm-Features: Aa3M54p7Kchy2w0uyIAgx39jMCaEUyW7KiDvivsFQdzz5LJvWCEJJ_3uDfVXdUc
Message-ID: <CAAhSdy2FcT_gVM7EdTvgNsEQArOzdL0kffcJB0i48tpmrRDePQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] KVM: riscv: Unify and optimize FP register loops
To: Paul White <paul.white.kernel@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:51=E2=80=AFAM Anup Patel <anup@brainfault.org> w=
rote:
>
> On Thu, Oct 29, 2026 at 4:13=E2=80=AFAM Paul White <paul.white.kernel@gma=
il.com> wrote:
> >
> > The change to both patches in this series is a
> > structural/architectural one. Both functions set_reg and get_reg use
> > identical code to locate the register the application specified in the
> > token even though they do different things with that location
> > information: the set_reg function adds data the application requested
> > to send to that identified location  (in the copy_from_user function)
> > while the get_reg function retrieves what data is at that identified
> > location and sends it to the application (using the copy_to_user
> > function). Everything else is the same. That is the only difference
> > between the code.
> >
> > Therefore I was able to apply the same solution to both of the
> > function's finding-the-requested-register parts (which is everything
> > up until the final if statement) which were filled with redundancy.
> > The solution I came up with is to create local variables for the
> > entire function for all the variables of the original code that would
> > be different, depending on the floating point type. Then once I ask
> > whether it is a double floating point or single floating point mode, I
> > assign the aforementioned variables to the values they should have for
> > that mode so that when I go through the if statements that ask whether
> > the requested register number is a status control register or data
> > register, I only have to go through it once because the respective
> > floating point values/addresses would have been assigned to the
> > aforementioned local variables, so the whole code kind of changes or
> > is tailored to the floating point type.
> >
> > This architectural change/solution will make the cpu execute the code
> > faster (as the cpu will have less decisions to make and the bare-metal
> > math used to figure out the address of the register is executed faster
> > by the cpu than looking up object properties and array indexes), is
> > more maintainable, and is more readable.
> >
> > ---
> > v2:
> >   - Both patches had the same flawed line of code. The checking if the
> >     token's size was 32 or 64 bits line allowed token's with mismatched
> >     sizes & types to pass. I fixed this by checking it had the right
> >     size for its type by replacing the u32/u64 parts with a
> >     mode-dependent local variable, byte_offset.
> >
> > Paul White (2):
> >   KVM: riscv: Eliminate redundancy in get_reg function via pointers
> >   KVM: riscv: Eliminate redundancy in set_reg function via pointers
>
> No need to have separate patch for get_reg and set_reg function
> because the overall idea and approach is same which is also reflected
> in the commit description.
>
> Create a single patch with the following subject:
> "KVM: riscv: Eliminate redundancy in get/set_reg_fp functions"
>
> Please also address issue pointed by sashiko-bot in PATCH2

There is no issue in your v2 of PATCH2 so ignore this last comment.

Regards,
Anup
