Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373505;
	b=zmWtIbxDDj5ujppu4BR3nY/he17zSoVNJniu5B+FUX5j0FKfaNrRLR6MxUws8mjWFxLX
	 1UlDa43woMWVfVCDQwGAflPjfmLuBnDVcBgwlb65i0fXUOtB8u5HizJr4achBcN1QHgPF
	 W5BPRtTuC97ZCICfiHV47ocSVkXEV/gsWZ5I0pXaKRc7yppiR4QLDC/ekgC+zXvNJG2r4
	 I0CPJQ4jAgNUKo/1Y27REMQyV9m3n+lKsHhZkLDBSHLwo2nFBWAINQ0HSILtCg4lTzlzA
	 1MrBAt+MKIs0mkka9IVI/fbwZI9wwOOzQ/xSZgxsDzSCd9bF8VaYpwWzFBF0FRuTE5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
	b=ffjjRrFRktmNGFGKV1ulRzP738RdjrM7rjRfgoqKwifZsSidX31O1qMSBhFCAol2FvRY
	 z68+dMH0syN+Ba15c2grTRu+BL0CLSJ1u0zRKEhPUPDkqBo++RpyyQjolsfbhCdYOzVVv
	 znxV8SBrOgdnT5Lqp1RLIxKxVzDUTpgBv3/bXP6pXhgGMc2rEBBYy3/wZK0Qz6+thwWol
	 6tXRIMqiCmuTa5s5PIWFntZO6p1qUuj4b3fYHId2bH+wIhVmS8aohFzixSw7DObxNx++T
	 cXLwYVYUSogk+IyXC0eYe9cyK+yq69ZK2d5nKbcS3yYWZljZoqGCwJHJOhh9agdCiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENSU07lF;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D3D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENSU07lF
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1277452c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373504; x=1797978304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
        b=ENSU07lFYKWXMdFpdpGintl+nMXxtCyUwLUoBadvYHLTBH4cR4u+q2ga1WHC8ir99I
         29Fps6Cw/tOurCO8B1piUB5CNQCRUGXwfdhloXp50CjDB/QNR6Bmm8MJz/t8R+vYQlYh
         JERNXzh0p5ZY5jzmpAGe5+04bw5cbDkzLZrzJOiQ4v2xg3TBzGyV5BlvdPtlT65cWZUe
         yIQTPdwtIfxv+N/F6rdLtmKBtL/29KGJhBV+2O+iaYPkqfv9t0STqRzwzLB/1BiYZxID
         1twN9Rpb01xWyQkBfwt0x8F6jhXrsn+wTib/955KH1TuPelW6luh1RcSaIiAQjRkFeFs
         E14w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373504; x=1797978304;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
        b=OkONmNIcfenxgTxPkySb142UUndTmnfzJ0uepD3gScYJ8AW29qo0j+wYhr9Os/ftGJ
         DZLa3ECC/tQ8A3GSu3zMc0c92hjshLW0IWSp01Mx83uBS2E/1SQo19a1eScExBUoWRFK
         xVniBLRE4KJuL5U3X1qsuVgM0aNXxvwvhxnyiPU7g2KvGw8XezLOcEMRzgME5uLN0bYO
         2vefju1Z7LTmlPSjA6+ec3Dfi19jMAB0RcGUEdEjrY11Asao9WzswW2CbMn8F/WSPj8K
         QDCE4t/6CR3NHdJby75xDDqxZupAn+nCviB3XRmRIxk5wDvhwYe4l9grKNLG0bpUia8z
         EFtg==
X-Forwarded-Encrypted: i=1; AL+hErGz7Da5F8olu+Hute0TAKNJNxZH1tx65SKgsFAY+zfKC+Z3+s2A1k0j6AxhQy6KKZlVqGMVPYTaB5DyeJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm7rR39EJz10Z1BCb42j1PfcXVjNFpLwWVCafwm75gDQn5unU5
	JdCZ0MtI8+iE0pQIiGHEQ19ayUOglpJB+5FpOk0Zj971gb7fBUuOLr7I
X-Gm-Gg: AZFdTZdbLwZAMty2e6Fb/vzO+32B+7TTF59nrfQD26PKYay4TM17SU8KJirwSSUn5QH
	RxMvKmjGEsyyY31pV8aHBGXpOw92ZuC4OtgOLhp6oDi2JiuH7e0QcbZOCtVx9VMxu4EIGVMjYkB
	YMwpo5mWJKpZ9QoqNx+GlWr/lsWeimV0TChpLOexuyi2xCd+zwh9hODSjkkCDKql4NMIH3sUD1S
	LKizARd05U7Y0L5iWaWQjVG0/hGjlxDA6N/YY0t9+IrW4Mss7b6TMAGL/GBZBvcufZ2lVczZnjf
	E4NpHVhz0oE92q96sWK37CB4z3+/jswkVEBpi/vf3hvuO0PZu8oHVW0Z/7XIKrvT9LMmMSSb8CX
	1+N1of/DttNVykTNNJmho73iLkc9erulB3mFQEvkhmvgFC/oeJmlFEckB76gllIltZcmmoaUBKA
	+fhqW9rNOXtjznFsz+APcDG8rfPgvmhmfnQorc81bgR/ZwvEypgE3m+r44ZnvAWBxyxbGGLu7dg
	6PqR32lxYYtQTepMioq79oDyZ/w5lM3fTdrZjsNmqxfLL4iYUQki0BV6x2ipXk8EDPq0bUIQK7/
	0w8jqXWKua35cpdsnzERUI8wkWtMTTXlCBg+3N3/zh/JKBrQx0v/X/ZIIFDCtbjZ
X-Received: by 2002:a05:701a:cc01:10b0:185:b157:f271 with SMTP id a92af1059eb24-1b8eddf572bmr162967c88.23.1797373503626;
        Tue, 15 Dec 2026 14:25:03 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:cb5b:a9d:ad2b:101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm6374937c88.3.2026.12.15.14.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 14:25:03 -0800 (PST)
Date: Tue, 15 Dec 2026 19:24:57 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>, Sasha Levin <sashal@kernel.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>
CC: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] perf build: Do not use the mypy cache
User-Agent: Thunderbird for Android
In-Reply-To: <ayFx70vmWfAxqcQJ@google.com>
References: <20261204164752.853673-1-sashal@kernel.org> <179654151587.3099664.17751006330912880418.b4-ty@b4> <20261214203934.2469454-1-sashal@kernel.org> <ayCrpX097Kxubzhy@google.com> <ayFx70vmWfAxqcQJ@google.com>
Message-ID: <73011CEC-A367-49AD-BFB2-3C926A184EB4@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On December 15, 2026 1:59:27 PM GMT-03:00, Namhyung Kim <namhyung@kernel=
=2Eorg> wrote:
>On Mon, Dec 14, 2026 at 06:53:25PM -0800, Namhyung Kim wrote:
>> On Mon, Dec 14, 2026 at 03:39:34PM -0500, Sasha Levin wrote:
>> > On Sat, Dec 05, 2026 at 11:18:35PM -0800, Namhyung Kim wrote:
>> > > Applied to perf-tools-next, thanks!
>> >=20
>> > Thanks! Could it go in through perf-tools for 7=2E4 instead?
>> >=20
>> > b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=3D1)=
")
>> > is new in 7=2E4-rc1, so without this 7=2E4 ships with a perf build th=
at
>> > fails at random where a recent mypy is installed (2=2E4=2E1 in Kernel=
CI)=2E
>> > Their arm64 perf build of mainline has failed this way in 21 of 29
>> > builds since December 5, the last one on Sunday:
>> >=20
>> > https://files=2Ekernelci=2Eorg/kbuild-gcc-14-arm64-perf-6b1ed5201849c=
4b8720d6d9e/build=2Elog=2Egz
>>=20
>> Arnaldo, can you pick it up to perf-tools and send a PR this week?

Sure, I merged it locally, synced a one line CPU features=2Eh patch and th=
en got distracted with that python bug [1], that I'll not workaround in per=
f as the options I considered may be a trap in the future, as we discussed =
it's a matter of distros updating their python packages=2E

I'll publish it today so that it soak for a day or so in linux-next, then =
send it tomorrow afternoon or the day after=2E

- Arnaldo

[1] https://github=2Ecom/python/cpython/issues/160719


>> I think we can keep the duplicated patch in perf-tools-next rather
>> than updating the branch at this point=2E
>
>In case you need it,
>
>Acked-by: Namhyung Kim <namhyung@kernel=2Eorg>
>
>Thanks,
>Namhyung
>

- Arnaldo 
