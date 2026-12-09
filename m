Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817441;
	b=E7LHSs/3NC8IDaN8IZ2wPLiG+9WQrksH4hCRQ7ySf6FIQgGZpQNz/rPPQylMcMO8lddW
	 JzCt1Vj5Vr+YbmgYK6Pwi9BkF0qmhp+ykER26Nuzin2k6DO4bm6MRHY6PHp+B6SHx2o8x
	 TnrB6EQ4dVJtqZiwLx2A5lFVvr4cEZDRQymGWmze2e/FOsVfGWJR1c0UyWwAKWGG1HzYx
	 oGgAfiX0eQrBIyEdHOPWG366pR1E2rR5Pv79X3S6R6O761enXQNct2PkKdLGxg3u7lZLm
	 8uzJXt4vMe+qpXFClNzh8HxPTL+cdN1Q9JQVrxR9TjXjzXLQp4RfV8fSKG6RNlDPx8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
	b=i5Y+TUiH5wW/deBeckwLFQFEg9zI52Cw5/MW1ajgFzggz1BobBtOD1z+W7YN69VCHkHG
	 bATw3M6/ZZeqipl/f0hsFNTEiOL14CVWb9lFuGPtjEj7H1HB8D+t3dDDd1vlEnJIQWLYY
	 GKqxT5vuRSvscyNschBFlDCTPr3LymYInw5iKG7AMvxQmhLE3DjBl7xlPMX4cqDf0uD5p
	 86Z7Ec0tec/hZGduWUtgA+wDZH3HeJjAnXO+9I9Le31Bj3jZJWuMGQWfM0VHfyCLjIKKq
	 IGI7hKRxxxJ7xeBxOMriUTFP0bKqjdRhdxGM2Mz2M3OtjRoW8CvAIjL8yR6NKonb5SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H3aEZwaW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C119606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C119606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H3aEZwaW
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ad5f20016so481820eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817439; cv=none;
        d=google.com; s=arc-20260327;
        b=dO4PPyYcxmnbBCqcvTiBamBjdmPTTAv9Pguf+bV2U+XeV8rNEvYiyCQnnyycJ+pcNQ
         iuGMYD4wmGpU3BHVE5PQM4LJXKgdbGpCtHVJxyDZ/+AMTjHi7EZtZ5KyQQiPwiLrJMxt
         kZEncGL+cut+pfZSvKht3VAocg+hDMZHm6V3/x87ePRvzKIczLttGQboRtKrmIZpt9oF
         rnwURAH0uWLP9CmasOJ4Pd8Khli82rxszHTeGe8XtGqB0igAiQEpuyYwhBYDXLedPk/O
         0HNM0zVIcJYpby/nhaxEXGPHacfYZBBLIW9DKD5AjcyhK72KEM3pMm1Uq4rpQrQm+/p1
         n2WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        fh=z8L8gLqQZAktaMijSNw46ZZHA5qJE6eQM3bCzMLCciY=;
        b=m6eUp4Dznnkq8AxbLUYX+igWyWEeq5v4sUT3weiCquDqtCaIoHJXuezQpqr5Zp7f4S
         tWKr0giGz27QEHFVIblKm1AYcbWnAgwfeg74VYvUvBY4x8gwL0mo73pzaLdKeZcwBTZC
         ZwzPf9fyaC0JdRTmNdAhAXCbqAKf4IPb7SP5meKqbfXQ+Ezc16QnVzprVVsFFsvgkJ57
         vNn3Ls1NS3vES3KBigrzBrLv8wG28LkPkNuJrni57dM8n0CJK0UCZyTKf6VJA6xr0tNO
         Ydp4aK878MGA5AhjMBBbJ9U9yF0zfoHs7zs1SKsAEzBoIO+mxb8DGmHL6CGU+fsRud/5
         8Yqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796817439; x=1797422239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=H3aEZwaWUKbJa7yJmqGCYG/4oZFyJWnTjzZG7lHZkMd+esAA5g8LmsohBshOpgzkZE
         M/I8Pl7WP3OoBZ+z5+9pdOlP3gvoikTe7YpWBE+c+rM0fh6OgqRAYvCDgvJkNviIxDj2
         uWTrHAODAhCpHj08zsDrc7JTrfdXeoBDvgn6NKViVEww1AoSWaJDKD3ypWwRuABV0/gD
         x6bGhuLHNMnW/Pi4MOf8fn8LgJMpR85R4iWCsJWSYeHIYJsamH/LhZqAh/+EGHAd5d14
         BiB2PYG3EmeVwMrbUkF3i2aryp5p6tFlsT+v3buRWDIQRkcF8sfdyrqaAyY6n4Td+qpQ
         b8nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817439; x=1797422239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIF2lwIwghGbzuFX5TUgN70pXuev5Fg4j74Z3iBccKM=;
        b=JChTetrFlt/w5Lf6IwdYSjLyYydMOpQoel3I1dsIdVsDk0YveQ4Z79zfn/tBcTsCv/
         YtVkMyJgY27v/FUq7GfV4anGOK8onhux843SsZWN9n7/+BXgWgmSG4sbVBMdYJftlCU/
         pumcMN3uliNi6G9DdUI42mnUrUFx/drUIYYWS386Ct7nDZtT3eDBuwMq4W+qaKdgyC8d
         uJMhGo1gf8zafDBAnXWnu0lMvCSVGUUZok1sy9I0Uc3gCSvb1pWKjMEQY67vhgvQNzDQ
         P/4rFoklMkBmv0ZyvF4jMRJ2RbsSHcwuTgA4IVSpQOX/emO61EGGB+NxxTaY5uluOU1N
         8KWw==
X-Forwarded-Encrypted: i=1; AL+hErGwZ9LZzmXrfvAjCiApxWgOMF77gHl2AGsGfTIx6iB9CQGTKaJrDS+N+Qx/BZRSRCmhc8rPFiSjv51k7WI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lFRG2bKfZ1He/NL5GEcr/fr0IU9BMR311/yfKE/a+4npzZXuP
	j0+FBxXcQzYA/KWxcBC+acYcR+VIFXa4i6qu3T3gbIApQ6Je0BEkIed5yn+MTjPA91ZUhEdz5ld
	W5IHFYGkNukNC50qP8rvaVVZ9pyDJWvE56MQh1PE+7A==
X-Gm-Gg: AZFdTZc0CWvoKutHKuoScRXW0jkpHt7stHmyBrx8/Oe+d4pZAEsBDU3wZg46M1eoh7A
	tJAYk9BztRMr4VuzKW2AN/lQN3sK7IAQvCP/vMIZyw6PP9rjPWpjwH0U27OBAdCni6Mxe0623e9
	kenLWSF/6bfVW8mpwWKJiHYMk2MSVBEz6vDnj++UOY0Frb0xv5aSgao57bvs+9gt1lDoziRalLy
	G4q7znAify935L79H8K3fFhlZAVA7NpOhkjq+XUkbtUyPgS059txThnvZEV49G5IyMu/olaHGA6
	Qo0NsrBzIf8QpZ6epDaFwQGIPFoXwbnkpUZg5uvT16E/zaprFq8lq8kYjIBSjmm4Xy7kCaTnrlD
	0D37s0vP2N1fRgLXhrSp348QOwy3IzJgQlG2wVsdmZXU5SqIgdnv9EP1U9IjT
X-Received: by 2002:a05:6820:61e:b0:71a:f900:5348 with SMTP id
 006d021491bc7-71c299e08c8mr1724891eaf.32.1796817439250; Wed, 09 Dec 2026
 03:57:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <20260807-counter_delegation-v9-14-58658104e487@meta.com> <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
In-Reply-To: <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 9 Dec 2026 19:57:07 +0800
X-Gm-Features: Aa3M54ql2QF5YK8pEuQSQgGpE-MHkRCmDJbsMaX-RCltfi2gVtSn3wbr5PFkGMs
Message-ID: <CAEEQ3wm7LxfJMXkeGfuLc5u1Ni5a__2wOUV4kJZxCAJ2JGCxHA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v9 14/20] RISC-V: perf: Implement
 supervisor counter delegation support
To: Paul Walmsley <pjw@kernel.org>
Cc: Atish Patra <atish.patra@linux.dev>, Will Deacon <will@kernel.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
	Rob Herring <robh@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, James Clark <james.clark@linaro.org>, 
	Namhyung Kim <namhyung@kernel.org>, linux-riscv@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Conor Dooley <conor@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Wed, Dec 9, 2026 at 4:19=E2=80=AFPM Paul Walmsley <pjw@kernel.org> wrote=
:
>
> On Fri, 7 Aug 2026, Atish Patra wrote:
>
> > From: Atish Patra <atishp@rivosinc.com>
> >
> > There are few new RISC-V ISA exensions (ssccfg, sscsrind, smcntrpmf) wh=
ich
> > allows the hpmcounter/hpmevents to be programmed directly from S-mode. =
The
> > implementation detects the ISA extension at runtime and uses them if
> > available instead of SBI PMU extension. SBI PMU extension will still be
> > used for firmware counters if the user requests it.
> >
> > The current linux driver relies on event encoding defined by SBI PMU
> > specification for standard perf events. However, there are no standard
> > event encoding available in the ISA. In the future, we may want to
> > decouple the counter delegation and SBI PMU completely. In that case,
> > counter delegation supported platforms must rely on the event encoding
> > defined in the perf json file or in the pmu driver.
> >
> > For firmware events, it will continue to use the SBI PMU encoding as
> > one can not support firmware event without SBI PMU.
> >
> > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> > Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> > Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
>
> Thanks, queued for v7.5.  As with some of the previous patches, I had to
> make some changes in order to apply it, so I'd appreciate it if you could
> take a look at what was applied.

In the applied d03059d268, cinfo is a local union that is never
initialized, yet cinfo.type is read directly:

union sbi_pmu_ctr_info cinfo;
...
if (ret.error)
        continue;

if (cinfo.type =3D=3D SBI_PMU_CTR_TYPE_FW) {

The v9 patch had "cinfo.value =3D ret.value;" before the type check; it
was dropped when the masks were switched to DECLARE_BITMAP. The
surrounding code still reads cinfo, so the applied version uses an
uninitialized local.

Thanks,
Yunhui

>
>
> - Paul
>
