Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066436;
	b=re//ivtZ1DDOr8Rs1pjfo813i3ecVj7tdsG0Tsmsc8fyOz9z38WkArg9pV9dEd/HOuQW
	 bbpZn5lQ1e8bIxoVlOrN8hbZN8J+/wQah4cJS5B2lhGA1cp2UeyGXeR+/J82vpynK36T0
	 pvQRNptnx92IC4GSd+2Q4NLBu+uHAjZOlZLFhjGt7KzeLxL1rv4ScdmMfvtiZ4JdLd5T+
	 cSNse3p+vQrEBhYLhEQGqG/XjIseElsMZlqWQGm+ne1ALy29l/F8DPZqDstZD+qW4XTOW
	 SDX/fQ1vT45dmKVcX9utF8tlxpqC8WIOzNjlezvC/6UeCsA/hSeMAANUUd6PqxUHeEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
	b=Kj4ZaY+4gutY0LZuhpbAuj9AuiVEwu1aag/UGmI76F0K8otIguvTqbWUVBi5T7aaUh1u
	 Frni6kc/F8AhiS8mfY/Fe3sxAYryjJu04Z2N1Do5poP54+/GENQ139/TG/A/Y/AKzifdz
	 +jtDjbwzIt2pvrYlncdAlfQfYOylbbxyhNI5lKJ3xBts1kYilw9uH7bf4R2XEnoP4wFdd
	 i8OwuPJ4EiZfp8k7wq0YqAGiUtoaPN264/R8VOqeYhrl4shFrXGxMqCwAbzIYcqu0/AgJ
	 2307Jb6NKOTj9fZC18TUfd62v3PlDMOxmJsD8jRYSBAZHbZOakFB6wVBJfHAudGBhSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MlpB9APd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D46606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D46606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MlpB9APd
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so1929584966b.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:20:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066434; cv=none;
        d=google.com; s=arc-20260327;
        b=VQwWZBezMZzE1NJrYl4q9boTwfVrb2wVl7av0R9WcRyLiDfMDijgZaO2HRLEXGW/bF
         p9xpAEQi6WAKlLpIDlAfPWYo2/N6CnVyEDmorQBHLOvObHaPAhWqWeobK826qcWMsraF
         jpsGhaZd0q5n/Tri2SKegR0NRTKYdv7ey9GUdJ9y/iBRyL6YloEDBvRt7aesalUKrtAq
         iUBynylgN4eT8XENFq40vJQkNDgkWiAi2B5rIKog+MxKnPWJZ45J8m4rVKmJDQDg2Xsk
         YNk/eiL8YDVRlD50Gb24WDwzoM1DtaIti4SZukAHKjiCf5f2SXLzKftzb97oR5OJjtLt
         TZSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        fh=X3kpAacJJVlxxPy94nPtea4LVvKShJDciBxu2MD5Z3I=;
        b=YSQe022/sMBYr+SkeQGzlx8Sl9x/St7Vu2Yo3YqXblOqFpOkaSglZtKa6XCsNhLwRP
         0dSoR9WqRsohmkmX3VacPhigKR/mlKfa8c+MyHht7hCMWBR5foQSvzDFTsvm4fgtmo5k
         GjqKQoRbMFOkQVdJ/mKFLyyAef+tF4X3LSukDMbSrPn34LBWQHjbSYZBRkHLRWVJHOxn
         q523JR91H6LpXpo+npyJfVDcoGrU3L+vA7YS1Q103gBI7xsEA2yv5E+x+udNPUPn2e55
         7BaYuN/CBGYxQwZqXPngY1x6a9UcNwIardzAimDM5wBImhaJn+iwRLfcPyPWWF03Qpfk
         /2KA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796066434; x=1796671234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        b=MlpB9APdnN0GpK+4NNfOGJtcsEZE55HzqteBB4tUWX0550e2maQLQ+v2gOSVjdHXTt
         t9l9adyhx5YbD4Z+LTnsBVNiA814NCQXR8wtUQ2prVpmhnIROwJQ7oMRSUiYDbspGkn9
         VeE9snu+Otx437Y5HuRlLYZ23k3GqE6swPHX8QXlJDWZde6OmdGn3JWeZxOfOhZcdDzi
         Kpuj0GODe6d9jg99Owt1Jp+2h/4jTVMzZ7LhOw+45b8lcaeQr5bYoqtU8g2Kq6As5yXH
         wosm12nqC3XMpCSWS+1HwYzSA0ijx4+9cgIY/0tvc90esNi+/w3sg3MFnWLGSMnCAjyZ
         4Clg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066434; x=1796671234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        b=clkX0qLPU00qKlJx54FGTvax59B2m7RMD6Efm7eikMorGcVTkv5uAT2vE9YeI8ApCz
         JEuBCPf+12BbYspBNhAGTsDfd0bdqdzk/sBHMg3x22TK2Rfg0jyJNsfF8cNnwNjSlPIK
         V1oAYMREyfEPMMo+j178WXMFQyy85mnUtEhqlH50NBg+zsC+D0vhQ+V9oHv3cfp/DTbw
         a5lqtFvZOTwd3zDFqlo5Fpks8/qHuLqjmL+TyL+bgMjeLEsHT2uojQ6A9N0AHopoHIf+
         6gpsZSUiq2pu/vQUeE+2hUnyAe0nvu84QW5vZBWM0sccXJiev0Ej4sEq9j5h5me5DNaX
         DABQ==
X-Forwarded-Encrypted: i=1; AL+hErHtW7OuYT97DH8Qv7BeJ0nmNcLTfrV0s4vBzmLXGOlo9bhnlRgKil5rwAbAGeOWNpvj+0KoWCbIn23viRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UwNElLm6/EVDmyzjf2JgXtLTXgE3KqINxR1T2RrpC0j3SZlTW
	+N/pwaVGy49spFdKdv2qvEBZBbbQyO90DiK7zwrwR9oZs7kyHt4Rv0FN2lRBzNjsJ7g00D3FtSG
	oqkWepYc0PIlvGbO79pmRcEeAssXxiuUVot1Odm/a
X-Gm-Gg: AZFdTZdGO4B0RoSdmyrXxzG82YgvfWvmvHds3J47LiH7piqxXTb5ZbxAX0PGTChVuyX
	4CCKrwzHE3e5aoTpawtX8azq2WJHA9sVHR5oDzPORoCzES0NaAynWUMJc1+0+1+xWiBlFZhH+ug
	j0vhslsYdzLM96B4qTbTOE+roQhx2qUsc9bcq420h6JqKnSZI+S/jI+JUq1AnR46OUJ2vCFdpHx
	kfaLADZy1M+H9LiWOG7hC2WMn6THO9JEjt4B24AVfuzPiNDu5d7VxcuWlpreUBqFQi18knNZYnZ
	nN/XSyMg9/IWP9G8fC9uuQzXwDPaTb+xDs4BWyoN+pxn5YAKFwcruqQHIfr2NR8C6D17yb1cMU2
	maXlbxLMjiKad3yPu9qoZH7l/hsVJzy6nkO8bjioNw2I2OpfxMynHWlLoWro=
X-Received: by 2002:a17:906:240e:b0:c4c:eb17:3da with SMTP id
 a640c23a62f3a-c513ab09d39mr1811032566b.22.1796066433327; Mon, 30 Nov 2026
 11:20:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-lskel-struct-ops-v1-0-a4486ffc79cb@google.com>
 <f5a22a46-0fd8-4739-bf11-a20e0b3a443b@linux.dev> <DMR088J2OR6L.9TOD4IDBHTZ8@gmail.com>
 <CAGn_ityW5Z+JEcTL9wKnQOgLXhjXxC357Q=h95AgR9xP+pcmjA@mail.gmail.com>
 <CA+OvW8ZADPDZJYURT+a2kwvWcsgdJvzP5Q9sJuvXnnL2kgZ2dQ@mail.gmail.com>
 <aw29CkSnTXrly6az@gmail.com> <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
In-Reply-To: <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
From: Sid Nayyar <sidnayyar@google.com>
Date: Mon, 30 Nov 2026 19:20:21 +0000
X-Gm-Features: Aa3M54qmPh_FZVcLziBFkIXlNvDSnWkj90ms-X4HyXuPnc58ZhrwpImeSiZtfEw
Message-ID: <CA+OvW8YZ5pHx9Q0sQEskjDVO6M7ArGyVtj4NmHarJpteC69=Jg@mail.gmail.com>
Subject: Re: [PATCH RFC bpf-next 0/7] bpf: Support struct_ops in light skeletons
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Mahe Tardy <mahe.tardy@gmail.com>, Anton Protopopov <aspsk2@gmail.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Quentin Monnet <qmo@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Giuliano Procida <gprocida@google.com>, 
	Neill Kapron <nkapron@google.com>, =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Maxime Ripard <mripard@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:21=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon Nov 30, 2026 at 6:14 PM UTC, Mahe Tardy wrote:
> >
> > Hey Sid, I'm working with Anton and we are interested into merging this
> > to have this for 7.5 eventually. We've been following this and since
> > it's been something like 20 days, would that help if we re-send this
> > patch set with Alexei's proposal. Thanks!
>
> Pls send it asap, since I was about to do it myself as well.
>

Apologies for keeping everyone waiting, I will send out the updated
patch series in the next few hours. I was held up with other work, so
I couldn't finish testing the patch series earlier.

Regards,
Sid
