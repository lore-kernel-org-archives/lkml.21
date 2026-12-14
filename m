Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273680;
	b=G0nPvFGYV/BBaCqKxZ+1LxK7mYn2XZP8jKHDHbTgIybLDat9qEiQ+u9TzaxZDj9vpkKK
	 c4gLDzVYBp0rW8Lit1WLquSF6hKazRcHdY8mCJX8tkPGzRZTGPM4sVqwmroPblLZfWE36
	 TRNSG0+SY/dnbmtfMIsEVRrehEtZZ2Dnoye+4v4LyG4P3ua4eeTfvKxizIJTzaEihveCA
	 j2PpcDY7tiAZ6E9/4tk4UKf1Nyc6/J/LXkYJpS1ivQ2AvzzaZVeBqaPITZjeCkzh4MPPT
	 WeeJYx2ZmzBLyJ98QKgDq0Oi7kCcbTT6Pu07LyKmedAs0THs9w5gxiw3mr/c6yiQkNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
	b=aUqcRiRp1pEcMmvqwFGETp9WjCjGNKMAFgDYqrILh4JDVLy+efimt0kOq1BzuZ7AQuzE
	 pdktncBA7Xh59IH+987zlgSj0WmihaDCO0lfzkGDHUaJ5BDeDnjzSgxTDgPNpvS4c+3lh
	 y8nRbfQwp9wiUkflGm5UwggvLNV3bgfSOJO9hJWzEy+uPHiIBRJRSh7kSS7icOz3AhFnj
	 3RGfJHtejBWT+R/ome/CtqlkHBe4PQD4XZBy8b0bGblUui58lrIcfQc4IOUAuGEPgwNS9
	 wYyQ9GIC1KChcF1Zv43Nsn14N7KtU+tTaGMT53kbkaXil+SltOHtjolTD5/Ax7Tp0dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dwss/iiY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CCE606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CCE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwss/iiY
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so2772913e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273679; cv=none;
        d=google.com; s=arc-20260327;
        b=mKzxpGhT1UbJmrOjMZ6ZnJRaHMyEb+bt+gpnuT7KA+dAvxVfyaxCXRbjH5qNUGXp2a
         zzw9y5x2328WJfMwje255aWxLFoxEPlqdT+ydBAbzLSCkgDyB8AdjgPsi49xnZW18nFM
         DwOcQGfU0j5c9+qpeoHKOkPIlW7zr5Ci2LiqZUOBOCMyYunWkd1dbfbJN+Cg6LjMGNSd
         eV2jy12BFZL4U098kn+xDVm06S6H75onhOYOtj7raDvE6TkJhylvjEvDelmd+PPfPLxA
         DHdVdM9/aqLx0oB48z27CYNNGbjTQlcMwEwCtIHXVwkxLapKDiha85bNQsPeHqrHt55J
         qX5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        fh=RWYC1ItMMOHdxSN0SWgt8vPs7CEgijBCDn7kd2q3H84=;
        b=CbsjkI3TaqhV17GtjKH4fW/4AUzxg5VB5UHrRuYe45Ba6EpvOzMRtnliNSBRDCah/f
         anizgbbZlkUVRlOzQceFbOLcq7qqVucIYKvNgFuXmuFAILz/1xxMo+F4f1vXFNlo6zCk
         NcKKb++O0eP7pyGnuUO7fjpnoKCyXiOuLM0kguoYJN0dHH0PuNXzbDhcSqAUKiPenOKC
         xi/Nu+Io04duoi24I2Jc676vkYP0kWEh+BLsHeD74bTuftiFU3ADxPe9dSgSNExRuJ+n
         tjPaBfi818koyJP3qwasJe2vYCCZnm0aIXAosa3Tas0mG63JBGefqGefS9FY3n72SsZF
         RH9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273679; x=1797878479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        b=Dwss/iiY7HOlIozB8EX/s/EE1mo4zeoM8niBC+q4kA20CpQVO/c4fs25nLAyPq4HhE
         J16RrrpY3YLOLfVxnZbsxI7za9YmwmcCQoT+5KlbdJMTqlodj12zmSGewCPIRSVJDX/u
         pswCMJWUzBl3jCa5VgCigAtdROUL2N4400BwXOzsKSBj6ME2phNQJ+4Z+AsX/FljAHH5
         5RAZ7j0+uxAsJb+wi8lmBuRoxg4dLEwbo/3VA2aMA//m9QuSoo1z3CiO7EL04/QHWj2U
         ESTxJKfYxOhMVFH+/92UkoYCZ0pBmCluXXtKi0zcY//TL6GQ19zQvnNZa7PuB/ZTWnCZ
         7q+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273679; x=1797878479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        b=V+gkCiEq+BkbRbQN0OBnUwf0fq+8Eieq11QCDKF9vNG16fGANPF5Ig3PzeRpqnTrR7
         7UcSJqu1Y5dho8ETvhwj9Nju2NgisFjKrtMrqtOZNQQRyHRxILyS/hWFMyZsUm1XwkU3
         fdjkuOwAvESLQMg7MsJ8p+T+bgJLPrlE84O+dbhtvu22agzFumrEVfX7CEche1Z0352M
         jSnK8cNtyB4VGERVQgYl4jKcoNBIRW71DwLN9koihAl7aBlIbF/ch0aNOOp0X2fYjxS2
         TGKRC19ADbCHtxyfULfIViZaAT9SQmpZ4Lfei6g0SZ2qflVxxBd4CQ4biAiMPTBXgQwG
         PiEw==
X-Gm-Message-State: AB4q+uGBRCz4PrZHr+qt9ucfBBzKb6kfJrxtOCr8NPz1asxISW6+MsXB
	ONgMHTMABbudCLLTJvIWErqE/3ja/4KqgYPD6at0YJmejzK6cMRFGrUqU2pMeiyUcU9IDBehCvx
	LlgKr8HvyhVIJ3Vyl9UvLcR9OjHxu3rA=
X-Gm-Gg: AZFdTZetvAdKHjEUjML4RfpM1dvoKeoHif8slhs1dHk39qBqGEA/05CB2WgNMqxL2Xd
	ZZeegz16yJMrq4qVD5QAk2DVy4mjxBAY0sI4e8Lkj38TKcnS13GaTmImfmakTWGl4miI/lwy+Bx
	c+IX2ZRTRccwzBr5dwjbAg6AQ7Mg+iwRdGOyX3LJebWISpKOjAbjF5MI0tWecxoOkbN0nI29dyq
	XyQGKzTt/m66uR/WAw2eoA2/t5YTBjU2w+hm908LwJiiIIUSzXw73sDPCysFE2/P77YMjNlCwuC
	L4ESSqD1U32ZxpzEWyKZ+AtxWOiXpOxgoFfJ79BD2+b7A5MYdDEqWa0E+damktzrZXHw0o6MhTg
	PGwLUteR9OOtW9rESNAY4zaDtn2IzCqjo4DF5psnGXhYaM9cOsqDYdoAWJrKfA8GgAW2c+KApKj
	/31WSmws/3LZ7g04LD5wSgQiNc4187m0HBhtw/xnMb0uZn6VyLbK6NYm1ecqafVYBwzbt5eiXwK
	VX1Og/BRADf
X-Received: by 2002:a05:6512:6c3:b0:5bf:d2c5:a585 with SMTP id
 2adb3069b0e04-5c5189e7a06mr1968297e87.66.1797273678500; Mon, 14 Dec 2026
 10:41:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
In-Reply-To: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 13:41:06 -0500
X-Gm-Features: Aa3M54r4BFFJRdnvjI9WdeiLKlnTz8x6DN_ORBteKkxC_Z4yK5h1YPOrdLW17_w
Message-ID: <CAEdQ38FE-+FPt1xW_eStpiQT+W0f89Hzp7G7oSSyo+1HqaFtWw@mail.gmail.com>
Subject: Re: [PATCH v2] perf regs: Add alpha support
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	Magnus Lindholm <linmag7@gmail.com>, Richard Henderson <richard.henderson@linaro.org>, 
	linux-alpha@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 16, 2026 at 10:02=E2=80=AFPM Matt Turner <mattst88@gmail.com> w=
rote:
>
> Add the alpha perf register tables so that -I/--user-regs and
> --call-graph dwarf work.
>
> r9-r15 cannot be sampled and are left out of the mask. Perf register
> numbers 0-30 are the DWARF numbers. The pc is DWARF 64, the column GCC
> uses as the alternate return address column on alpha, so libdw's
> frame_nregs is 65.
>
> Assisted-by: Claude:claude-opus-5-5
> Tested-by: Magnus Lindholm <linmag7@gmail.com>
> Reviewed-by: Ian Rogers <irogers@google.com>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> This depends on the kernel side, "alpha: add HAVE_PERF_REGS and
> HAVE_PERF_USER_STACK_DUMP support", posted as part of:
>
> https://lore.kernel.org/r/20261016-alpha-perf-regs-v3-v2-0-17654742226a@g=
mail.com
>
> --call-graph dwarf also needs libdw alpha unwinding support (abi_cfi
> and frame_nregs), which I sent to elfutils-devel:
>
> https://inbox.sourceware.org/elfutils-devel/20261012-alpha-v1-0-46760216d=
fb7@gmail.com/
>
> Without it, libdw rejects the thread and perf reports the error;
> -I/--user-regs work regardless.
> ---
> Changes in v2:
> - No code changes.
> - Fix the link to the kernel series, now pointing at its v2 (Ian).
> - Link the elfutils posting.
> - Collect trailers.
> - Link to v1: https://lore.kernel.org/r/20261011-alpha-perf-tools-regs-v1=
-1-2a5940e22548@gmail.com
> ---

Arnaldo, Namhyung: do you want to take this through the perf tools
tree? Or should we take it through the Alpha tree? I would like to
make sure it's in v7.5.

Thanks,
Matt
