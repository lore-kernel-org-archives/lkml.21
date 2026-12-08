Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765807;
	b=oZrpmSZzLRmzD1ZYqgqYe0GVbm6i6F7YvlzRF0znTvGoSxcOtRO5ZaC4oDUmq8BrAvtq
	 nyo+rIKFikMgdSykX81BQauGe1BMXXUp0Fl7D3iCmj72RczWQNysZOv75xDI3ndIkM73Y
	 oblorS8Mwc96eYDx+ZLti2yS91VGmSCUJexbJ5pBs4lhDAKil5N1xL86CYM3KYSZtU0tN
	 lF9kAzdxc9yvXGqKD5sZoSQId3alEtCyRvyspFikXBLCYXA6ygbJCpFY4EXP4IFnvVHh4
	 af5pFRHwdlhSGTKbnvrerX9+tHXe0cXiAH28aPWynm+41Fh3AFAk/Y6MyuWF6RXcU+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SOu07kI5D/1mZLcfWk5lydpGNpV85fMvyKhhymrW7MQ=;
	b=QpxS92gi51W2lff6buWn9RIS8IX4iMXbSZUFj0KQZqy0E5+BnoQd44DPIOcmsAreUyLQ
	 Jr+B0awTRl3bn2Y7OIXC7qkhY78ySSlybZW5+snfn73s0KKFHPAKXY4XjdCEf/CHvdiF+
	 OnwBtjMvjtQBpn8s1yQ2e0ruPyvizoxX9sP4I3gEFDxl8w9KCXzA7FRd62t69DIp9qKYR
	 Pnd1itIdWahVfTsVOVKfq1APOS6EOfxtocfPLnz+m3oUCcHmFDWO8sBMXC/w/K1idFJvu
	 pB8lVySquPOKD5qXiHlguQ1mrj4fmqOE2Hh1mMuZPhQnt2IqHNjsGvnKs3K6aSMyQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZQepPvBF;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B72606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B72606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZQepPvBF
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4f8281066c4so190890b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765806; x=1797370606; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SOu07kI5D/1mZLcfWk5lydpGNpV85fMvyKhhymrW7MQ=;
        b=ZQepPvBF1/jMLmvzjbje+y2P7zln1VivBsunewAnNG7I1tCONFEhdzss5TSSD5zUYC
         d9d3sdtXWquLCy+holKLFKNYp83uwerCcq+jlmLIG2RkuP+An3I04qBOvcupAGRax+F+
         NSa86G3kziVUR3sZa8sagh3eerYEb2KwvqD4eM8oR1nP0aTsaJCIoFFoLLhmbDLF0lgx
         OIAIVScFasqLe6/73XU6/n7vJc+pQ/Q7CJeLrqWEIlEl7pY+fxI5oTfl6pwewZ/mruGH
         vR4HFfA5aAHmc0K62woQcdrQdMG1JpsbdUcGIbtZoE7Z4iYPzFB0FlSJIoUac8EmZMbV
         +4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765806; x=1797370606;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOu07kI5D/1mZLcfWk5lydpGNpV85fMvyKhhymrW7MQ=;
        b=rn1FUWc7mLiqZloSuQsGOmLRVoqlGlq7b/IsB5XoPgHnPwGUfp6sJvfreNPZF3P8r5
         5yWaacgRyasIqk5RDdDmo52xaGeots6PNu6iqLl7lV2XKRawsMRKGyYd4BKDw43zXWRV
         8Bui+P15ziZOMwTGgq6xG8wTuHkQmzBeBGs6S2uM9xnuaSib5ujlZbIOdHTozJ1VBh0l
         5R49cSVazmkehnSLxmKQ4BMPvBThEsQvv3LlCuYT64Z9PjNS4co7SYTOQxduVNffffL7
         wUTqVlu5y4lXX7g98zQV6ubtQCb3mLKJI+pgXqwujAdcfrvU1juLigmV8v/6aBQtoDBM
         4+8Q==
X-Forwarded-Encrypted: i=1; AL+hErGsOTIL3rIPsiS0rM1xBWgjDnrjijgPphSprg6Q2nKwcks7GTd7V8zJO4TiiuE/b6kIvt1ITCkFxwD2DUE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+daN9m2ylSPNSddis7HZhzjl8dtgPTvJdeAgfxV5Hf2mjOHy9i
	qNug/8f7/38ad0b8JEvZlZSSR55VAnOt19nBnhzexTDoiRl/HYln9aKfCKqZJ8LRCGN62qVt4a+
	/qCZiks6W7w==
X-Received: from oicuy1-n2.prod.google.com ([2002:a05:6809:20c1:20b0:57e:8e99:8f09])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:179e:b0:4e4:627a:e0a5
 with SMTP id 5614622812f47-57f93efebf4mr532338b6e.40.1796765806302; Tue, 08
 Dec 2026 13:36:46 -0800 (PST)
Date: Tue,  8 Dec 2026 13:36:29 -0800
In-Reply-To: <CA+w=M=QRdN6N89c0KxLrwPe-L4E9HXjtK5ayiG=hf0Qt0VQVuA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-13-irogers@google.com>
 <CA+w=M=QRdN6N89c0KxLrwPe-L4E9HXjtK5ayiG=hf0Qt0VQVuA@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208213629.2271047-4-irogers@google.com>
Subject: Re: [PATCH v12 12/12] perf symbol: Enable lazy symbol loading by default
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 2:19 PM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> Thanks for pushing this forward. I agree lazy loading should become the
> default eventually, but I'd recommend keeping eager as the default for
> a while and leaving this patch out for now.
>
> My main worry is use cases we don't know about. symbol_conf is shared,
> so this changes every tool that loads userspace ELF symbols, not only
> report, script and top. Only those three (and perf bench symbols) have
> --no-lazy-load-symbols, and there is no perfconfig option for the
> others. Many of these uses are not memory sensitive, so they would take
> the risk for no gain.
>
> One example: perf probe -x <perf binary> --funcs
> --filter '*' (about 59k symbols) gives the same output, but makes
> 57,152 pread() calls instead of 2 and takes 0.18 s instead of 0.11 s.
> Each name is read with its own pread(), so the cost grows with the
> number of symbols.
>
> Users who need the memory savings in report, script and top can already
> pass --lazy-load-symbols. Once we at Uber have results from wider use,
> I'm happy to send the patch that flips the default, or to review yours.

Sounds good -- I'll drop the default-on patch for v13 so eager stays the
default for now while we land the rest of the work.

In v13 I'll also include fixes for the two gaps you pointed out:
- Bulk sequential pread() (32 KiB buffer sorted by name_off) in
  dso__load_symbol_names() and in-memory Elf_Data alias/IFUNC handling,
  so bulk name walks like perf probe --funcs make ~O(strtab_size / 32 KiB)
  pread() calls instead of one per symbol (for example, on 56k-symbol
  libLLVM.so.21.1, perf probe --funcs --filter '*' drops from 56,105
  pread64() calls / 129.5 ms to 127 pread64() calls / 101.5 ms, vs
  105.5 ms eager).
- A core.lazy-load-symbols perfconfig option plus --[no-]lazy-load-symbols
  across annotate, c2c, diff, probe, trace, and bench symbols.

When we do revisit enabling lazy loading by default later, defaulting
perf probe to eager (since it always walks all symbols by name) and
possibly promoting a DSO from lazy to eager once a high fraction of its
symbols have been resolved are also worth considering.

Thanks,
Ian
