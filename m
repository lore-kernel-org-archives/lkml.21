Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682005;
	b=y0+Eg4pk4EN7RLD1NIZYjtjBJF7Ob+c66cPBO++jbICn+q/bg/orw8WSvKQBechpRfzA
	 FYrXxfpXi5NNhpKmKcO3rj3XncV+MV6+yVywXpGpLpjCBmOwE09rFbL2KMTH9PmsSJz9f
	 9VYMWurSwqHcej0iq+2Zb0P8jrjcRd5i6WlC4wyLZd7pfXlcpFFA2QL6WRFYbzklm0RAB
	 n14MT43PhiDLuxfYC1JFEjUUuYJlJFYwRXbunUc0Y8IjwCRy9PEFW5YJDfDUhdTcTuf8j
	 o8tgJB31Qh1z8dK7hYigfyCXbvJHcySLolNSuzgmCsTX+pT1G3EXdAp5tuWMQ02pbrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hZma6DOxolq+aP1v29qSysMUM0D1vQMiO61BFuVAnGk=;
	b=KyJxw9JoborfaI1OQLaQCMpQc6QOXUSgeg0nvl4sllMIrkctKU3A3dJMjTo6PyYBJoTp
	 pm9tqjLZBQycxyBki8HiE901MO22Sr8RNyoKBsS3AYH5w0sJ0VnP7NXQCdtdCLVAvdR95
	 Xc+0BbuSIWZ078+dAFMgcY3mhmtBpRblylwZRMfYKO7GRuwPUmJdJ/HS+7onZRnnAinJa
	 7GDLNNUIi2Gl+HYBHIgheBoxyzw1Ztw+YFa/kCnykEJ70qv1tmaCo7eKV6KVz082fX4Rk
	 HzhENc1u/Ezfx83U9fylgIt6UurQwWIsDOEHkXr1NBxYReb6zizoJH+vRFuaonAD+4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=WWDDfisT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD01E606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD01E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=WWDDfisT
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-679aeeddc6bso3499885d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:20:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796682004; cv=none;
        d=google.com; s=arc-20260327;
        b=c1zAyRKJmJ+z9kXPtvWSdUecZT30/j6bD3fgA5Q+NaG0k78+SpVxmMRdKBMiuOTYA5
         DyVmJzUP1vw8bJX7/LDJLXd5nBzfONkqqqmId6hqLdPwIF16itktKVaYy6jVqO/frtu8
         JWVSR9ZGZYL9IhGBOKovNx9WnKttatlgQP2bhvGAlEbwlAn4tE0L80dlaPo+L4nwlslz
         3c9fon8gJz3zVQE4YDeY7dmXP77A8BVu/jKoFYcfh2A9OU+hs5gZn4L1ETjjW61qOdUv
         6KwdsiGkKBfynoU92reT+F5hT5HgEp7I1HqVMEIE+pZaN+7XGZHIHzXMMIw7tR15bndG
         FYaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hZma6DOxolq+aP1v29qSysMUM0D1vQMiO61BFuVAnGk=;
        fh=nkHyk6DMw+H/3ZcXyGrDzSmg2xrxcMkdOZ8a6xW60cQ=;
        b=VW77mUOyAebpXiG3Z6qoUXg4vaBzfhPet1BvBIRCsqFlAO36sknmAXkT6k1+fooyeR
         27UhVp5zvO5jyFraX4tdJBGDB97jAt3jaec2/A3XkYNDeTN3LX1DFOfoaubxnhFHO6tD
         cNKz51RVCoY6MOdxk9JCb9kvE5oL9CJc96Y4oLr0YLqQOVq61kXy2Rl4cPREU7noPT9z
         WqpwQD14lvkjCusC73ToOFTv4JelujJTPbU0s/U4mfp+O2YXr+kEEZp62X4fMGHKb/G8
         Hs0k9slndC1jvAQ3fVvaEEeKHZr1zhBh5+RCfutMU1iMRg86ugx4Cf7yuG2wb+zLn8A/
         UfHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796682004; x=1797286804; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZma6DOxolq+aP1v29qSysMUM0D1vQMiO61BFuVAnGk=;
        b=WWDDfisT+ZYNF/qWZzTNXmzkPflsUQRZsHlZVOguijnimKO8RxN6iqdvdADWmUh5qI
         TB8XBibam5ryt2T7PpgJqor0JK8rjeSRC22ZG8C0vBd1rTZhUPELJA2ebzOEc2WLWJZy
         HfEoI1SVr8yVVEzz5WpbTsRptKD1ZSG6RL42Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682004; x=1797286804;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hZma6DOxolq+aP1v29qSysMUM0D1vQMiO61BFuVAnGk=;
        b=gNS2hp94F6uiJSzL1pUkOKQwDOJXfJwx9WSDg8ugTCTcqJ7Gi4i7rZfmDbOExynamZ
         0rXMoTu6/sCvC9DaD4LAgYqU29PGqIVZZYrlzif9YNuUhl8BUPBEaNdovhGkeFMkteVO
         +rtcBlqzyuMEBG/nqznHb7/Pg78gqUXMLffp5PqVLu+8c68WIizhakQA4fyyk3BxtSZO
         jEVJRaV0MJ0TjZTYOLC5fdV/camKfrEfmGV2C0GgPTLeWi22YggV1QGp0GT1xeUrydF9
         pjf1L4Zj5U2ZV7RMB/JS2LhG2nP47msvHDW49gdzcXq+cbOV3PUt4i0noeuFEKzrtcaF
         PiFA==
X-Forwarded-Encrypted: i=1; AL+hErHW183xCLNVgR/Jw9DawInLJ5c3kuYwonf2TsTUSP3ct0u6iYusGh3IhMGI1M/HF8L7IO2YmjFPbyxV/dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH87AE3Znwn+nbvcbrQ0gq20Rr7lcYFJaMFjOpUFC7hB5icqFCG
	YYisfz9r8TbqAF5f3N5nsdseVvV9mu7295bV6ZVpzOjfK4I67JaJG7MY4kN8mrbm8ViH++Uh2OO
	/M1m5Oty5hToxU3Er0TO3Hev8qhlVxl//bRdVrpS4hfPE7w0MGUajyDYEXA==
X-Gm-Gg: AZFdTZcBaRxS+1+BMh/FCv7UV1HGriNvD+Aj06JAF1o1khGZrZANH5ChsBrq6A7TGzt
	eFBHj7pqX7yYViYQAEJp86Iu+gVmyxEVkta3Kjmt8bUGuJbWXtap0fKfoSUPhSgIvbs6tzwLZP8
	2VipnBibGBbfnqnYAPRRmn6AZ4Eax646XBf7LqCtHQyBUewtKQwJmIFyotge+KgkVZirIDoJ+x2
	+9SxQE+cbfRlPNcQ+mGbqo6kqvUYlPHCQ0gLPD4Jp/QyEQxEPl6s1ZiDr9I+Nl7pOGQXzlTeYz6
	+h9trUeOTvu2Auna/54L/zrU1gN4WrNgU5amPPLeXAlCvA6XNpPeuqwzm12OsexVfIgi4Bb7oWD
	q9oQDVUIYBAgjLrCLdN8Nym+uH5Xoz/HIdDxzYJDlZ3N02NKZHw+hHUFzTkQ1ndBaLJmUUvE=
X-Received: by 2002:a05:690e:441c:b0:67d:c14c:9f9a with SMTP id
 956f58d0204a3-67f6ec9fc00mr2437966d50.48.1796682003393; Mon, 07 Dec 2026
 14:20:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-13-irogers@google.com>
In-Reply-To: <20261206190053.3584-13-irogers@google.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 7 Dec 2026 14:19:46 -0800
X-Gm-Features: Aa3M54p_sF_7f13KXoe-gS_UwHp09gBpFfKPhnhuGIjeHqR6Xal_SqoK6t2Uc-s
Message-ID: <CA+w=M=QRdN6N89c0KxLrwPe-L4E9HXjtK5ayiG=hf0Qt0VQVuA@mail.gmail.com>
Subject: Re: [PATCH v12 12/12] perf symbol: Enable lazy symbol loading by default
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ian

On Sun, Dec 6, 2026 at 11:00 AM Ian Rogers wrote:
> Default symbol_conf.lazy_load_symbols to true so perf avoids eagerly
> reading and demangling every userspace ELF symbol name when samples only
> reference a fraction of a binary's symbols. Users can restore eager
> loading with --no-lazy-load-symbols.

Thanks for pushing this forward. I agree lazy loading should become the
default eventually, but I'd recommend keeping eager as the default for
a while and leaving this patch out for now.

My main worry is use cases we don't know about. symbol_conf is shared,
so this changes every tool that loads userspace ELF symbols, not only
report, script and top. Only those three (and perf bench symbols) have
--no-lazy-load-symbols, and there is no perfconfig option for the
others. Many of these uses are not memory sensitive, so they would take
the risk for no gain.

One example: perf probe -x <perf binary> --funcs
--filter '*' (about 59k symbols) gives the same output, but makes
57,152 pread() calls instead of 2 and takes 0.18 s instead of 0.11 s.
Each name is read with its own pread(), so the cost grows with the
number of symbols.

Users who need the memory savings in report, script and top can already
pass --lazy-load-symbols. Once we at Uber have results from wider use,
I'm happy to send the patch that flips the default, or to review yours.

Thanks,
Alireza
