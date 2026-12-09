Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811460;
	b=lDCXz9udDpqWn1JWXFqua2CcxaTG/eKXgAgSCCsWzxVjvfOhmEqLFUYKzwAG/Kgh+KGc
	 6F69YCOStvnN0YBVrzxdedY1Q4Rjdqg2clzC6pET3fjYj8SDQSbcWSoX5D7sLzT7s/LRM
	 HhMUMpCNtqrDMz3BWjfAaz7RckVpYQ0bJhH87LAnkO91BHuZAmpgj6utXzOyqxqmruONl
	 n9Uh2OBHxT8TxvOhDWfG1NZtaRM1j6KF7EYP9uA7Yl4ik9pZDa86+gP4JlxhZSImFQzGY
	 p7DDacVW1Ap659J1r/4bXu0vmzWRRNSFLSC8kcoPZoq4+mIjS4oCv6X3uZyUNBlf9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qMZHpsGi/4saFwDjoLztlTSsf2fF3QGe/11DPYcqKJw=;
	b=OSuKJhJaPMMr4XMK7eqcBv/HL8AsLY/gMPTg0hFHnEXZmPTg+VdTW13gRf9w95GLnPLc
	 DWSuZNWsUNO0uTz39Wtv5OQFr+I3GQNLvALT0TFV/oTSeTpfdZ3xNVgFe69JgYnxeH7YS
	 6NV1wVnf0y379vxoVA5t6TgQ4yorLM0TS0y0t+iPvt6UxYNNtQHEKnhGotzLARvZ1tfBv
	 qmXAYifR1YdtU/+zjv/HJ27FofEXjUsDtUVwTUETmRdtaP6uxs//SM9DWOjgt6gm2WR2q
	 C/5o0SETjo1zD9XmLCx0jNZlB7uFjIvK3XeJwaYj3wzpnmcNJPNeLeKGGZ7CdGhS2JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVF2KwNb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9037A606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9037A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVF2KwNb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so626197f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811459; x=1797416259; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qMZHpsGi/4saFwDjoLztlTSsf2fF3QGe/11DPYcqKJw=;
        b=IVF2KwNbLLBeMw3CaOmk7DLfz2csrwbdCssl+qcMfwJbJGvInsgHUo+Xv/J0T+gtqy
         TvbmJBO7F4XJ/JrsLBd8VhBhnrjN865vkDPkLz4bqfMdssc8z5cIl/83vfgUepnucQKC
         Dn5XvXjhbsmGeVz4dJ3ZmqLA7DuuAnvZmS+7Tk1NJO7QhJDtUHMnV+qEpkd7DgmxSO94
         mkpbM2MlhPobqUdHLetLF3O+KC9gZhBOE9HqiZb/19X/Y9EyhfsS3GrPM9Dj1TerZ8QM
         2vh6xqqZMwZxmxkLNDVu1p/RGVKzcdtU8+6d4JXCLouJjl+eijKcNz25GwMGJdrKDa1B
         WBLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811459; x=1797416259;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMZHpsGi/4saFwDjoLztlTSsf2fF3QGe/11DPYcqKJw=;
        b=oQrATt6sEq0g7JZBTL1Jof//DMpbUH9OKawx/XUhg7E3/HjNE/lHtAtow7EY/O866f
         sJ6ZPoOrBQpQJgnAVbFha2k+cqfrFJPk065CRwR6vtk+zN3r8ijg6yCxz2QzylyCqDab
         I0GPgNbmPoor0Aey+Vaeo/om2yDH0w0a+OvZG52zcRi7MgBGE6o8WQCCJL0RwC4uT5by
         WlKNckF5GNlDNDC82EAXewj7C1DQrOtVdfvJ70a1RZkqOX0KsxRaenbkP48C0G63flzf
         tV7BNH97NMRjxwyzUBMiwI346Wsr8o5UKQaV5CCeTgJkb4uprmGHYiQDZTf0TciCZyTz
         P78g==
X-Forwarded-Encrypted: i=1; AL+hErHaMKuS7BAzGAl/E1WjRGkZXMWqdCTqGEoNGDDbzm8xlmrA40F8MCNP3Bh2CvB7j4cTGbD0jtLn/xe7low=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqt31ob4oDqHDigU3JnAWXOecxXCKt2Esk+BG9kw6s4oSDVz8a
	ufp02/iqzNwsoqXFNDMTEKkhnuAT1Y3zNpJCuPi+Q+6eMckpeHQ57zAD+ctRU0w7
X-Gm-Gg: AZFdTZc2xE7VjROiQFY5koxqwUkkEUu1fI7rQINynak7787Kn5jNZSQsRPu5OLTfeMV
	apn0YV/s6rXDYsod9EYvJdAcSHmiGAvjgdZ/ZcIaidFOSrryqwmUIg28BeDNVaufQ0tBUnfwg2h
	N8seMnobfStW5m/Jr5R3KMKgQp3NMvx2BPTLiCFvj77kSC04/SGXXkrS+gj5xqr307vfNxaNdGv
	ooANiJ3wzW2m0zV1KTBoyI3+VZ7RRlE/ySqtE7tXhJwZIAW/sz3Mk59PcoEcSvFk2CiI67jCGqW
	/3Ar/NgrYbD7MnD7T9xzfM/4M89oKZbRRos9VqKL9YxUj8OKZwAvHveF7vyG4Q/rY0Q2lXW/AHF
	vkprl3Z9qrFvnkd9Bo6jH51L2xXCl77G/K5BK7LZ5S5uzA+9IpVagUV00dISA0dRcPB2xOL4oxC
	Tb+RGxtyoRejWCX4/D/anZGRIkmnMrkgr0xhIYt1vA/+YfSB8itCAMPwHrKNl8MjRExPSfIuUgM
	Xs9BNcrje8YeOIAP8GaW3gJr2kP4rhlnG7rs/Z9fQqtwKG+idRrIKJiqp+zYbfXhJWhALaCgYCS
	qczPI0XtFea9IiQ5BHndYY+Jd1+6ilnhRIErVEGstWoHNRy0nveRssWINKbgh0JK
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id ffacd0b85a97d-4e04a82cc13mr3431908f8f.54.1796811458754;
        Wed, 09 Dec 2026 02:17:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm5767040f8f.6.2026.12.09.02.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:17:38 -0800 (PST)
Date: Wed, 9 Dec 2026 10:17:37 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Daniel Palmer <daniel@0x0f.com>, gerg@linux-m68k.org,
 linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] m68k: Add and use wrapper for FPU inline asm
Message-ID: <20261209101737.50b3a76a@pumpkin>
In-Reply-To: <CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
References: <20261119123558.2108296-1-daniel@0x0f.com>
	<20261119123558.2108296-2-daniel@0x0f.com>
	<CAMuHMdUA2qqbEbxQ7M7MvL6ZO=D4iocn+QhCpfSBNiAWiRnRWw@mail.gmail.com>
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

On Sun, 6 Dec 2026 20:57:03 +0100
Geert Uytterhoeven <geert@linux-m68k.org> wrote:

> Hi Daniel,
> 
> On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> > The assembler will refuse to assemble instructions that aren't
> > supported on the current "chip". This includes the FPU instructions.
> >
> > For inline asm blocks that need to use chip specific instructions
> > we manually set chip to the one needed to get the assembler to take
> > the instructions and since chip propagates to all of the following
> > inline asm blocks in the same source file we set it to generic "68k"
> > after the instructions.
> >
> > The problem with this is that in a kernel built for only the 68040 or
> > 68060 "68k" doesn't allow for the FPU instructions. Currently if the
> > above pattern happens earlier in the same file (maybe via an include)
> > chip will be set to 68k and FPU instructions will fail to assemble.
> >
> > FPU instructions are a bit of pain because we also need to consider
> > coldfire. Coldfire doesn't want the same chip as classic m68k.
> >
> > Add FPU_ASM() to wrap FPU instruction inline asm and do the right
> > chip dance for classic m68k and coldfire, and use it in signal.c
> > where the fsave/frestore were duplicated for coldfire.
> >
> > Signed-off-by: Daniel Palmer <daniel@0x0f.com>  
> 
> Thanks for your patch!
> 
> > --- a/arch/m68k/include/asm/fpu.h
> > +++ b/arch/m68k/include/asm/fpu.h
> > @@ -21,4 +21,10 @@
> >  #define FPSTATESIZE (0)
> >  #endif
> >
> > +#ifdef CONFIG_COLDFIRE
> > +#define FPU_ASM(insns) insns
> > +#else
> > +#define FPU_ASM(insns) ".chip 68k/68881\n\t" insns "\n\t.chip 68k"
> > +#endif  
> 
> Yeah, an alternative would be to provide static inline functions.
> Easy for fsave() and frestore(), but much harder for fmovem*...

And more of a pain for anyone reading the code.
You'd still have duplicated asm blocks...

David

> 
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Greg: are you happy with this?
> 
> Gr{oetje,eeting}s,
> 
>                         Geert
> 

