Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761252;
	b=CKe0pNZ2gffmVFVMP4VYMv2Em23+9LVkh7aybvNjgEGMVWinq0Puhk4n76S6invo1YAb
	 H3n5wCdx6Zc8Roz/fvOmxel51G9uazBHiceAx3lmSTPwrAR2O7teiZ3bdMMzam3/UCP27
	 8IBvZYBKmq0O/mrLwoVyvxveznk+MU/Nv6CSn8sRcn6fxrbx8zmNrVJqzRtkas35xQSq2
	 och3rWWzi78nttIsJE0yKeIuTuwzjRGRKOx1E2wzkvc7+GUhZEufurdch7X9IxDAREz8o
	 QUiM/YZNXI1e1AOnCTSXlcRLQiOZGeJmJZJj6uYbML9YJd7nwcfmDPU0TTyJKuRaBeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FlKQz4yznardt3alapDlqDROdCL8lrJdg3iwE5sdDT4=;
	b=5jKb8JTrtZx1wSQ3sRma4t2uqZjJmbvT+RBvdEZp2pzZ/utlK7uigUc/0Qo+n63nIZD0
	 eVqsDVpsUPzc7b43jj1Z+IyDjMAWyHJE4qS8wUU5dtlIw/DvLvnI9DIZsbizcFW4kmIyf
	 uJaIDFcNwNjrK1msrh8s1fD/A0e7IvOe4n0UMyM460WCcgh09cgarJY2vzXZSlXdj/yll
	 QSrUps1QCcsvDdkNcu9z/PJ6z7o7/rgmBojoGqWIp9jEDSO0/Vx9h2qK3S5O6uBN3YEQA
	 74aADmZhuzSBN4gkwDs+svs76UgtkYIj4vS1secyi5P87mRc65+MU2wWmHOYQs3i4jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=exN0LriN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B258606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B258606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=exN0LriN
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67dabd38cdfso225668d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:20:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761250; cv=none;
        d=google.com; s=arc-20260327;
        b=g+Pnv3fDYwXlmI0OTrEZQdYIsznj2lxQ68IA9E1VduHYgMwzNMhD0SE/lDHgPThH5h
         GE4fqCYRFMkw01VjNgLwxIIew9HUAqGPuHxU68fwV8xN6oi4CfdQRsL0wUm5IobOPZNa
         IFZFiiSp4scHrtoPPXylF5ahQy56Oc1Z1xDOIbCWks6BT4ip3jb2RwDOaKrKNx9G6uXj
         PNPKomblej5wZCgcH0rjRWLcDBgShegtAMdcs3Ft+e3fjg1CVkURfkcCTYxHfJUl/DGR
         p/MqoV9A1qglonHxKRX5+r1cW2flLltxoDQ+RIPR2CpJanGHrwryapBc99AuQB/EBDAZ
         LAIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FlKQz4yznardt3alapDlqDROdCL8lrJdg3iwE5sdDT4=;
        fh=Lzmllbt8bYwQwtd2MRv8UV/AdtMD6lZALeKYrDneksg=;
        b=i5ij4igvm7V+2T3JavmZRCBapw8p2OkiHeRIvuUcXRH+6JUdV+Kz52wng2hGcbR3ZA
         DvGyQpXvZWP7rQQFrBDHAU6f6w4A7gGyombagWuJMbP/3tQ9TlfwwD7UCmDhmPGLesIs
         mG/EyTSM6ncAPS91+G66u7Tk2KnM3sB5dGuba+ro9t1ezJlS91ZbxONBul0PPizdktMM
         ufuMY4Y0B1ivmtV8hnqZqXz81esiJRFgIZyNLs/TfvL9LHVcgw351wGW6idKj0kP0B3r
         ObzdxKhyCp3uba/vD5b7T+gCC8obSbww2Jc5g7OdE67CTDhxOi9aXM3lswJqwkN+Vfo0
         FHoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796761250; x=1797366050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FlKQz4yznardt3alapDlqDROdCL8lrJdg3iwE5sdDT4=;
        b=exN0LriNbOPcFAxhFNUdxDIe140jiaHbSLCc+1FbeOh9x1s+Nb4plt0Fn3o4yUBIlU
         DDe5IJ6DwEkwovqt/QGABXfKWg0VEBK2tiqBwipQyOs/MiupwjlaDuCIZL0sAtfRX1Qn
         tQ69aHrXo3r//AnMtVlTYa/bjBFIZx10qakDE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761250; x=1797366050;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FlKQz4yznardt3alapDlqDROdCL8lrJdg3iwE5sdDT4=;
        b=uQxzuYnuyPMHPEDho49G7teuxnwZWPNGjJmYv6GnDbJdDpKQBqbeaHoyVTLSC1JxCV
         J4O9sUOo8/N8zqkQv5SZQUw9Ta8Y8lPcwe7PXraU5l3njcV40awwhsL2kQPFddr/ylj3
         OSZt6rGzfnpd4+0B+DPlczQ8WYzNxfNKPJO6I07lZlwYSqe9o0jbPav0h+EAAdUf588D
         nVUScbJtjqljgRNX08wcVIMOo95pxhSOGupQu6zIcFxKACri9ncjBGLJjd54B3GqeFDv
         4qMVznxh3EPMmDrB/2U5iCXSXRpd0ys7sAoaeMBbWKmKFhZ0E0BGRXonSd2XG6o1bBtB
         2YDw==
X-Forwarded-Encrypted: i=1; AL+hErHu4kfTks0dl5jq1lnUxf1N6IQyjfm7bEKMCEzJx0zLu9nmx6ocvAhy7XnUh7QyshcNXjqgZP2JdL56RP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIeV1NDu81k4uVq0jS2C305vcteFh/sBTy7nfXEkbFgIW9tQiP
	A4w8JeAxEiCnUHHJjVCPOYbkZRDWWK8B0DA45Fwwv3g9WgGq+EHa77rIYcqADk1CpLzePdSTm82
	Kl5bVHIbj7bRcGJnPv4iO4VYDWfp+YQVyOwJBVg7cMw==
X-Gm-Gg: AZFdTZe8hGDdXGJy/Yd2sEDmj/IkISKeA9JGhqUGvqsPdIK/1K5FfewqLUvgFMn9rJm
	5jCD4tHYE0PX2kr5SquELP12OMI+n3SCZlS7dSj1VMqPHhEwt6rKkdSkgBTwAS9oQiSRBuuyQ2D
	O6l6U9Mye0PBcFbMUb2QL8M9ygmVx7uz/DXXLUtrCCYZ3U4OEqtnt9ZSr7y9Fk5bFEqrKZggfvL
	vofLO4yheK+nVURbzTe3VgVMMxzb1u+zcsVsm98Jqcqhp626tcuSA2DLYBzF0bcDiEMR+Rjrj3R
	GIlX70YZ1VXFFypcWLDWTIT1qq5DqxHjPJior79T+hyG2pNEGwF3u7JQGNOxIodsa+Qw6pN9N4H
	Os7WKgDESjLeZUeEcF6JtqVOIsF/czBwrV0s9wHmeYwMAQWDfBvEmJorMf5NLRWU0ZkNPyg==
X-Received: by 2002:a05:690e:400e:b0:67d:c588:e563 with SMTP id
 956f58d0204a3-6802dad8779mr97236d50.23.1796761249954; Tue, 08 Dec 2026
 12:20:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org>
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 12:20:34 -0800
X-Gm-Features: Aa3M54rTzAXFWXC5nH-3Frz3sIBRvHdlLREzYIy6TJLPrTefdnGk_IZCcIY5r4Y
Message-ID: <CA+w=M=QMQBwoFN5KVEc8MmsNShi1hZZD1douVYKBxSF0xYkwkg@mail.gmail.com>
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Namhyung,

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> Previously, lazy symbol loading opened, pread(), and closed the symbol
> table file on every symbol name lookup to avoid interfering with
> dso__binary_type(dso) in the DSO data cache.

Thanks for the series. I tested it on perf-tools-next 114463420e8a
with gcc, clang, ASan (with leak detection) and NO_LIBELF=1. All tests
passed except  the "Lazy symbol loading tests" shell test. it fail 2 of 31 runs
with clang on the --children comparison. That's the [vdso] flake Ian
fixes in v12 03/12. That fix isn't in this base.

I also ran perf script on a production recording (338 MiB and 524 MiB
binaries), with and without --lazy-load-symbols, 3 rounds each:

                       base           series
  eager time           2.2-3.3 s      2.2-3.1 s
  eager max RSS        332 MiB        332 MiB
  lazy time            1.94-2.00 s    1.97-2.10 s
  lazy max RSS         182 MiB        182 MiB
  lazy openat          1,223          52
  lazy pread64         891,775        891,182

The output is identical in all four cases. The series gets rid of the
per-lookup reopen as intended. It didn't change time or RSS on this
workload. Almost all the pread64 calls left are from the load-time
alias pass. dso__load_alias_names() reads both names of each
.symtab/.dynsym pair through syms_ss->fd. The 338 MiB binary has 429k
.dynsym entries. This series doesn't touch that path.

My earlier cache prototype didn't help at sample time either.
Buffering the alias pass did. Based on my measurements, a short-lived
buffer on the loader's open fd took perf script from
2.65 s to 1.90 s for about 1.5 MiB more RSS. I can send that as a
follow-up on top of this series if you think it's worth it.

For the series:
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
