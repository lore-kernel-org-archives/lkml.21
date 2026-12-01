Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165137;
	b=xIwPzQGaR7zzwqNzhXUb3qVK95nS5DOjTFfdBx8Q0XeEgSW/yFdsEQfZwfJUlHygJ6hX
	 bkbI56XSNHlD3+N5jcgBlkOKtY8rD1xyccYvHXROTVaeXNNdABRaAX0CwtIFtzP0CbrgI
	 ifwvcV+4x4TjcNRRxCTgBygUz1YYAtx/WZ/WeZdxKcL6CY4vYcPIQOSu76wsd7mr70Tth
	 tPUElgOQHjWVel/NCWc3SvzR9sl3IYPYtU8Kh0glRwzvguPDUSAee4XipfsQMxDx2orH+
	 EuC2hPs9+EEv8cFcqVfrvrvzEsV5tdqpDGDRohpskfft5tjFpouV8iQS5pijVEt6QAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AkZFYV5r5HmOLoOkVjiXDdjLHEYVu6j6aTXkB8Mozy0=;
	b=w5AoMXwxal0UUcLJNZ+orP7sJzWSdn4XQg+n5HZky/PNmI5posBUr9YS1kPZ7grOqtDd
	 nUOAGKqRR6tM+o9LUy3ZqTwXchIyZLyR7i9Rm+nYTD83OcqcWIm9E49cbaVgG4zJUsW2B
	 RaiQvqKB8BPF2y+baz3erOJnJezpfeEIY8eyy8GejfRVcVX+0vikE0nfIiXXjrzMiVsi8
	 X0nX5XAyy6thvaCa0dr7FG+9/WKp2TiVZrzPP0/pBb3DvUdxEOR28X4O7fzGZj6+dKruE
	 9GS+ZG0bgT8jIN5hFXXFvILRTcW0t2D10fJMm4fk2U78VosPGW2SKVh0Es5ebJshfVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a7fS/ri5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB02606A323
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB02606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7fS/ri5
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11076613f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:45:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165135; cv=none;
        d=google.com; s=arc-20260327;
        b=HN0qviHTZx/pTT3JwWMCTK3uAN9NUXjsRqBRgKUXrkN52s6AxQIpmxZZbasjLc+Eou
         AfPRhOuw+rdbnle5Y85D82wGD32WP4r9s9LwLZVOEwLWa463KhfEdrmquOBFBbPmkt5M
         OQbRhOXmcnDCemxAeCErNiNAveSSiN7VYMd1E5uQdMz8byHjbrJ9vn5ZdA1Z2zO27lNS
         pfOV8lYvQMBU7MGAJvFVfS6QKkAs5BpAXqG1TooHbt/2QHnfvHHOINB5Rd4dYO7HJ+OH
         pBS0QosGRMuq+WQMSdm7856fJZReEby3k29EqdjCmRLUylukdi2tMehV0dAhzVtn85jI
         NYWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AkZFYV5r5HmOLoOkVjiXDdjLHEYVu6j6aTXkB8Mozy0=;
        fh=VOupYZN+Cciz24xtcq+h1PEoPpmiR9B2R/jjDRaIa0I=;
        b=jHVu5iIEbF42a/GMHcBpyp4Q1UksqG1Qk8Jy20ubn2dCFdGfBN0MhyQlzJa1Z7mm1E
         Px07VuZd+neb8V+aLNNx6VJLxVBNfWtJKLKwo95lmMkpBCR3oVFUzOvQKU19dv/5V1Fl
         DqN6kQeHbxgAiDZQPDVkMuBd9DurGrHZWA+96d+NvkOARVJxe1dr/3japNCuvzOjd1WD
         mFwJqKNbJD/m8k3SCIIt+xhiNzNvrPI37EfYDyw2OG4sbgOd1dNtiN+8GNrTxcCD1/cs
         ZuVrkXYu6hv2pkH9LObJbnnwV2An4AwL2GdD6XibntO37e9Xr4sW3kISRTa/NSh/jlqo
         5pNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165135; x=1796769935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AkZFYV5r5HmOLoOkVjiXDdjLHEYVu6j6aTXkB8Mozy0=;
        b=a7fS/ri58qiNHDLfarEHsfeGOv4ucfTY8fbWSm2Hlsz7svnv/7hK5R+6F3J6GQGAgP
         IeFM2aLwkIdNEcPpNW5SsyC4LcH+Vm8oxsCT9QKOpI7MAg1aCqrF6bvM7MrG3lk9/LzM
         eo7gPE8jbzKspsih6PPgyO54JqKLhy1pgUm6CL4gBxWtRf0qJbe4J1hmuEmkF+Aihc/X
         xNEdhzuIQZ9zYaGcPowBRrZbMived8WCn2xgRKZBWmNRuFKiLOswiqAb1njXMyvRii4K
         hJ+wR78KXeZx50IxkumomzMSvHbY6Fe8HQNE6Flo+uTIIaUX8x0O9d1mAL9j9GO+6qiK
         2kiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165135; x=1796769935;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AkZFYV5r5HmOLoOkVjiXDdjLHEYVu6j6aTXkB8Mozy0=;
        b=gL+bUf3+xW67uYWXke5FHMpoVKDZCqP4FKK5bfHGgHx8nklXIHGKlQV1zjYJH8IKFO
         HPX/YMYFxrL3pwbDSucGWEWREwf4jiq8YibyJZS2j+PO3X5asx9V1nc7uhrc56y7y0JR
         my6enddJ5hECBk5JtNt5yKL2NS/lwR91v6iYmxai7SBr2jaoloeT3nsCFjVl9olE/fGU
         cyDUXx1FHZCMfz1nbNaiZ0GyuoimbkaVRp8iMhRYcJzZywGFlk07IOyhYTU/NN9vQ+Aw
         BH3SFyDkdavF8kIUY+4GNzxU5yrN0rP4OGHtq+igVs0Moihu4AX7XhlBMI39kHvcHb4N
         lipQ==
X-Forwarded-Encrypted: i=1; AL+hErHxg7KWT7Si70uSiNwt94NEU2/xOaB5TG3yuykI4udGIENtTTHIH4TSGb+O6F9MLNKU9OTlMxNxIlSTWD4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EaKfYG2mXpapM1N9zU6vPNxfV7TgGW1gzJlEjqzxLA+iiV61K
	IishvTTE4Z5+vXQVg68jKZxqZjsDUmO5Cfi4KsuFutFpRO4rU2+XJJXolqRFfesiz+Zhw/F5FMB
	OQ6ODIuQZ9ueeKh3Vaki2w9hbZmH7eFg=
X-Gm-Gg: AZFdTZdH0ByXDrtE4HcZcgrss4NrrLaqj2LKufJZ/zavY0/EXrRMYmHM9XtdUipW04v
	kYJPC8ryCi9dkRzEOXsaDYcVixe7t8KJ2ZFPmz2lNLQquzCXLzNgMDPMlM8mks4sQK2Qq+HUVtV
	3UjSqvsYFEjnr8xUyiRna89rHKjO9HULj9gbKp5IEOL0rbxzkQ5OjFzXmnuELYwgBfbkOFNLkh1
	pzqSAiFZ3orZMi0u4BdWkcA5OiSn0MJ8Bcdw4hyxP224ItAlS8KLVh4/orBZap9LY5RCzNJktKp
	NBHmuQtjvyWAe78VtoG4JkCMUviIK/1kzazmXijyXX+3DAUjX6ZYbmi9/iu6z5ft1TgZ2PsoNND
	7s8mxjzx1/x2oaSGV/bXeqMWW+77Pww4qgR/T18pzptDM2wN1m16+HyJodIyhx+D2j4b9R6gzCY
	FiJbcAJ861gnh/1LsGt5ouNiB2BHKPmkGcGw==
X-Received: by 2002:a05:6000:4b15:b0:48d:df08:307c with SMTP id
 ffacd0b85a97d-4abb8ac0d92mr65897029f8f.44.1796165135027; Tue, 01 Dec 2026
 14:45:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023124157.75524-1-puranjay@kernel.org> <0f97689d-fdec-4cf4-b6ca-4365aced16d6@amd.com>
 <CAEf4BzaPDnopvSoS=AwN-gNPdzD0Bs4PvVPP+qCrdBFQ8CyJsg@mail.gmail.com> <664ee2ad-d11b-42d6-bc9f-85f88b5e6f32@amd.com>
In-Reply-To: <664ee2ad-d11b-42d6-bc9f-85f88b5e6f32@amd.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 1 Dec 2026 15:45:21 -0700
X-Gm-Features: Aa3M54o22p9LGkuRgi1KRvDRvBOztHcXBLRzomKl6-BA2e4EO-TnJJaJxWLmHZk
Message-ID: <CAEf4BzaBfGVoPqZg6pFu7GAte5cGrVR=Xj1m4wB-VBOz2g0Hug@mail.gmail.com>
Subject: Re: [PATCH] perf/x86/amd/lbr: Freeze LBR on PMI only when kernel
 branches are recorded
To: Ravi Bangoria <ravi.bangoria@amd.com>
Cc: Puranjay Mohan <puranjay@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Andrii Nakryiko <andrii@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 9:42=E2=80=AFPM Ravi Bangoria <ravi.bangoria@amd.co=
m> wrote:
>
> On 19-Nov-26 5:35 AM, Andrii Nakryiko wrote:
> > On Fri, Nov 13, 2026 at 7:48=E2=80=AFPM Ravi Bangoria <ravi.bangoria@am=
d.com> wrote:
> >>
> >> On 23-Oct-26 6:11 PM, Puranjay Mohan wrote:
> >>> On CPUs with X86_FEATURE_AMD_LBR_PMC_FREEZE the LBR is always frozen =
on
> >>> PMI, so the branch stack ends before the IP and callchain, which are
> >>> taken when the NMI is delivered. IBS rejects branch-stack events, so
> >>> there is no precise alternative.
> >>>
> >>> The freeze only keeps the PMI handler's branches out of the stack, wh=
ich
> >>> matters only when branches into the kernel are recorded; without it t=
he
> >>> stack fills with the handler's own branches. A user-only filter does =
not
> >>> record them, and parts without the feature are never frozen (see comm=
it
> >>> 598c2fafc06f ("perf/x86/amd/lbr: Use freeze based on availability")).
> >>>
> >>> Freeze unless the value written to LBR_SELECT, which is shared by all
> >>> events on the CPU, suppresses branches into the kernel.
> >>>
> >>> With perf record -e ex_ret_brn_tkn:u -j any,u on a Zen 5 part running
> >>> CPython, the function of the sampled IP differs from the function of
> >>> LBR[0].to in 84.3% of samples with the freeze and in 0.1% without it.
> >>>
> >>> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> >>
> >> Reviewed-by: Ravi Bangoria <ravi.bangoria@amd.com>
> >>
> >
> > Thanks, Ravi!
> >
> > Do I understand correctly (from [0]) that we'll just stick to this
> > patch and there is nothing from Puranjay's side to follow up on?
> > Thanks!
> >
> >   [0] https://lore.kernel.org/all/5cf60aaf-2ee4-482f-9054-dff823710431@=
amd.com/
>
> That's right.
>

gentle ping, as far as I understand it hasn't been applied, is that
right? Before backporting internally it would be good to know that
this will go in in this form and shape. thanks!

> Ravi
