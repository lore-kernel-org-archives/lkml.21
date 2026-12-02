Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796230463;
	b=JngZOl8+cjghigEa0bzy44qzZHun+WSrLe+pC6SiVC3yrGV9tndpb6drbmYnpktkmc9O
	 alqD7yGPrhowBWpjf8YoFL804Vaj9uoKOXsbgFpcB7cG8jsCmClPG8CVclk+WX9sXXomi
	 LqNt5xrJ75gOCaPMmI7uP+PNaV1YNkQ3NpYOvfwUveGy6WaDoIbSYKurWIuWANeeXX/NV
	 qkJX96x4s4fYQ0JS+nve27i3Iekp1wDQXDli3V1MbM2alhVEke+PTTYd+odAzkEIVFOn6
	 +lCjQVAi7qKY1Fda9YUjt1vx24Y/JjhTEcPc6HsCt8PTzLNAA7rKnBTS7eNLgBl43EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=B8lhxHuQ+iGwA5AV/XUOJ5RmqzDlKXZQyjz5fnEvHO3pRMQu6tQX9+GPaxPIqgiQRjhX
	 Ahiq5rgY2m7Z3WHPn7cHTpZCuvAxSELDaA3gKKeuh8yKa6RaONeibHDrUjfOJsMXfjxlS
	 bD5JL99JGBGhamODpznM6e7p919EX2DA3O+2pTRzVj0NiCCBVIDz1w5aCmFnwMMKLsOnm
	 gK8DOeI2180xXJh/9hFtOBgG0gKl7rGEnYN75TU4PfZBUUWovOunklvsqLO56IM6jBeCY
	 n8gMlH7DRhQ2s+qFte6VYdPikSBmWRjGQphKVgSIWipoZX4QC5Uvk2TtFPptHfqwWyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=fail smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF565606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF565606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2125358566b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=ffNs3KYGU5j6aIHn1iyFe82lKIQ5kktjRQqWaPeZMeJVc+gU+wVtGyRKrOZijm9XYM
         azb0odKyRYU1u8MigWH57sRexvt29xsIu6sLCHPoRKFULpUss1eY+hZGM6tXxpXKqIoX
         nl8WxHfHKy19kzHrS1B41sJmhg6DHboqHIz8QRQi7Z0oh4P/b3oSP9DUpyaHu22Xn24D
         CTrpwtZB7BnkjJ7Vc5TXiFSiLy5p3ZGAkwM2EyiZuq6cGpfWxzcGSa3cmTqJhsDRd5H0
         BEphgL+oDWxvxa3Oq9aGakQehL/ygrvT2IA/qPHn+IcojG5014gPqJdqgltXs7fkLtmr
         0j7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=LHA57oov6Wjm/RNHG5tsaesUKxEhuHnquhxsnLno2uw=;
        b=rR72lHV0NvCqxRwKUa7keozUJDTriMPaZNF9EWrRlhuhQlwIS8Tvo6gjKeNEO0XbNB
         0hmAaD9mzNkIg9zZgjpYfOuXs7pexikZ0lJkSUKqI5HbkQqLxVhr7tUE4y7e3l+WUpiB
         wuXLv04QWOlGgoTDRbf000RzsD+cjiqRjP+Fv4SBUB43rmdSNDlrLoFXu6n8ljhhyCTk
         OszWHxxFsQ5H0naJWJ0G2xJMAXMlsSXiFTCzPpk9rDOo57hNpPwmC8aS4D4zHowSAK8i
         z75lmPpy3vmTMDer2/xYg+l/SVg4CiLVoIH4RXYqMl238B3u5u384sltDiZJ2Lf36yoY
         +QPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=ooLdJo+Z/wOAJQKENQXMPC9Hn3FIALtp0q4kiZtwXbFf3z23dWQXjoCQrq2jzaRNG1
         lTomizMwRESw7nfepi9htL/o9T7WrXPnYYOLvehojpD4h4rF2UkCHAMuzsDIvNGNRvGe
         fJQseMLpK7mnJKxTpNNN3gtut32bUoBXab4sTmzfZuuEdTZvV/KGUIziXycW011NujOm
         xYGUKpEHCGmrsVh1ysdYzvOCMBUuuNGSsKZMNB6inAZI4eNspKn4FcNslEyN7JFehVyN
         oQjndM8eydrtRoGxeFACk3OoJEgnUllhGgWac5bYZjjSwQjGpKD/ZjM+qlO4QvFI5JhC
         uz3g==
X-Forwarded-Encrypted: i=1; AL+hErFN+sGnMxOQkMtmgPp7Ms1oXIexqSPkcslhD+x7k8bv9rLPx1cbC2oLJVOUHOlAgL3/XOjX5LAtCeL2wpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fHAnZRMCoBiBSYWAp9/WverkBmX39zkgP0hRSAicLwhLYdsqK
	sChde2PI272nR7jsvkGJ8Zml5rV4v5L4WJVvQ9jxd6TJDsw6eXzccAi2s0YLV35BEgva5uutA0c
	antZ7ZdJX9Q+9J9SIkdk84tSthDj6F1ZLkaWxEO84
X-Gm-Gg: AZFdTZerBcP+gEGkJftJLfVxS1d/7KckJdf/Bv7lxM6kaX1UAaeaTJIUWGfFNT8BHCj
	2/HTIO1ZM4Tl9i9dARUA5fa2M35M3ilv5e47n36H7/15kl+rFofE9pANDIBTY8KYCvFwhiepnP+
	oifwjaTzn2aryKanh9GWB2P19nZ97MFcrgj5nhjjQv1Q7fAxTaHgdb6K+c9w9hfDC4ojvZq/SwP
	bZ1AsczwhytUF+cmzSZqJZv/7hu3yO7Mzidk1RVGork85vlktbni3Kxp982DYgXjbjQm7GiJC1w
	2jTF/ToRNncUJatHi6PTg2g3TZagkxmBVp45S46qF2WICTKCujpt2eyK5kN48wHirqS2fv/CVDJ
	rq4pYXaVRgPvszs7kk890xoIeXHIUp3et0+7vCwQ2jNP302ZlkFaJ1jYwIQf0+QrtgUlf7ORSOk
	foo9xx03PtrMrtzXCcRgbWXa67IvEgbKeOnX6Wa0VKCi7H21nDojtwPMDPND2Ov5Eb4IiBjWnsN
	1X8vEwT
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
