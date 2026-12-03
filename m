Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262700;
	b=VPEHlH6vXOfgeWIvxSG/cdjxNRMwTqS34dFhWTb0SrCbFD8uRKF6NooqiVeNYVM7iz9u
	 7oCCI8fw4Aflo7nxlwTls09FcU7IVmowCzxfv/pAgnAsTgobzVOZVOY4m1nWQZhdw+yRd
	 9SXj51Z6LFdzfWabUm5PKCuKb8c7YF40h2x+QvGdZNX8q/nrivEBnjwFKRIPS3RASTfMe
	 pQDRWIMWuLkZS8DhUmZe3Cl118cPLoGDmAWWpFdvMtzO8SMgoF8vTxewMmsuvN4mj3rJS
	 Ft5eCrGlMFU0rxJEzu24ksYZKlsFUrrsBflE8JbaXKx1kf84STiyZeQjTb7Gyjo5iug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
	b=gzZrno6CfJetmdf58cGSQHxCKlZ09KLWnKHJMU2ge4vB6bfJygaSk2Kpgdc1JYrVJm6O
	 8/fhBvR9agEJBBmmOfRAXeKsotTWbB+E8xcznbFxNJDS5rSPk5hZxdIir9s3EQ6v2M3ra
	 iEMZyqEqIKTDJR61eWsaikCvH6G1jS8QC3WljwVMKk9N7BUaw7WBp1jGPlXU1E/QBRqZP
	 I83qP/dElPGmLczIqBsZoCXsm7Qgvo6yr/hRT5FjM0YKt+o3Hzk5rOKBULAWgtHCtwdRy
	 2J8psRg3b0uj1dcBE215+uYzCh6M3gqWPxgY+3Ox2VS/9dbI+HQKrI3jT9pU/vwE/Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmFlC5W1;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAB6606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAB6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmFlC5W1
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1186c9e40so18409a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262700; x=1796867500; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
        b=HmFlC5W1hAQ0qYKuQCS/76DjLDIXR1e7SX1kpur3M63/sK+EnFSyyNP/4FErJQkd40
         aIp8/J8wLPIVY9NhU88F0BdMqAGfCKVXnmxTpiY+4KAAp2H7KCiUA9+hIiiTUiptT4xo
         e7gr4mds97n78CkqwEw4m2SjYGIc+GkJ22z/mhO2B6wG+CDXtlGbyrJB/Djj+UHaUWKF
         4m9xoWWfqjwaUeEyA7GHXx+jrI/pJgCxqm/wIKkdfTpJSzFWdJMjPS/gxH6k37Dmavsa
         WHRYxUe0f0a880w9+XF84NK45oM+bp0IOb1y1qg1HhNoFO7ZXLPwYogUAKbidWe6D5C3
         jRnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262700; x=1796867500;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+nP12sS0Ts4PQtwceTs4z6fiBHnqVWW1JKiEjh8cAKA=;
        b=aSS74SB3bsGRU+LIc6gWm8s6feMhBYavVTThv8dNMAr/eqGetJhPAQBuJPMAEHHYq1
         EIh41pHSTsFmaAA2qyLrVMr0c4kmrLwSWwnZcMmofuIkjxiinzNg8lLHZVqiTyry5oE/
         2ClWIzM9+IZNYn6OmL7F31/8TWyETivYG+4GhSBKmNzOn7j9F21+FOGCxK/KERs1frm1
         TuM/xS8APwfRBalafKmGHEQtODYeAdpSQGCQa/yBwaFTbbHnwuQtKenXm+WMUs0L3tFl
         ZcZUNhGWRHMz6cKLiAG3lL+mP0ub8ygA5HDGPmi4S5zs3AiXV+w8p1LEW6nqhYe30EGM
         DFPg==
X-Forwarded-Encrypted: i=1; AL+hErEALttoynem9kcPnr23xjc+V7Aa74mpLds5+Go3nAnIphzJCheZRTlN6uW5Nsu1NlLybNAnaZYHVQUSO40=@vger.kernel.org
X-Gm-Message-State: APuU4Z/75S+xpK4UPIc3UJ1Hy/SlCuKHHc3y3ZAemesx3AqUN4PRjc4x
	Y1d7+FozjAzaC5maRyKPaFuyRiVUCOFc/8KSl4c8Z45kA2qlQOcRXL1MmqFMIA==
X-Gm-Gg: AZFdTZcmsbRn3A+uX9yMQ2KulrcdexOfFaiHxrrKT9k9vswjFLUVrWX9g3Pl2G1BeeB
	Gq3kMMnr9b9bbMrriXPP8jg2hG2Mj06FP5qnu+9G+3j749450VwyUeQ36MyBVOkCghdgHPuv39d
	z5kqqKZeR0NjdnjEXFUk56cult+Nq9XgiZlxKE6WSwtemxH7tHeoOLeZkpU3Ytf6bz+wLrD+55O
	0GoDpLJSYhSwqfMxYFjO7Oru/dugKHCQXQMmN9Ffzd5QMLV5ugCprUpNNXIrgvdaXkC+2GsM6dG
	DAi9BxpDFDwt7C/fcynpMAInqRukJ38XtcrkDPbDw0hVq9jGdzd2Fr/b1IUTgbz035Lj8D4Jpud
	SSad9Mp5/PITf2KXk9ELATTq45WQYYHOc7omlOvRHCOAqJSgEXUT8mxY9ZZuPuMgLViA6m/v3ki
	wr2cLCTtO3CdmOuteKi7N5ck7qoQ8NmiToHV/PBuPiXHasRTecEp/auiRtau0jHBhIpPnfKlViD
	9xWSSUT6Bg/XlhC6IOp9Rm791vFmM10iMJ/ISQWVler8QtIiNl4nYDZVP4YiowJ151pyADqni4T
	7d+R3Cg160EvapJRJNDK5XtEGU7ZvyciTV/JxvRXBh13w/2/XF7hAqyIEuPjEF2w4UVhk2h+4Lc
	8kSZQdIUH2AaeDfmenjTyLmBKENyZdukOh5c=
X-Received: by 2002:a17:90b:1a90:b0:3b0:e388:d9da with SMTP id 98e67ed59e1d1-3b41c92ce29mr40434175a91.29.1796262699370;
        Wed, 02 Dec 2026 17:51:39 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm1634574a91.4.2026.12.02.17.51.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:51:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:51:38 +0000
Message-Id: <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 07/31] bpf: Add support to attach inlined
 functions with kprobe multi link
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-8-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-8-jolsa@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> +	if (!kallsyms_lookup_size_offset(addr, &size, &offset))
> +		return false;
> +	addr -= offset;
> +	return ftrace_location_range(addr, addr + size - 1);

gcc moves unlikely paths of foo() into foo.cold, which has no fentry call.
An instance in foo.cold is skipped, though foo() is traceable.
With the strict flag from patch 14 it fails the attach.
within_notrace_func() handles this case since
commit c7411a1a126f ("tracing/kprobe: Check whether the non-suffixed
symbol is notrace").
can we reuse it ?

