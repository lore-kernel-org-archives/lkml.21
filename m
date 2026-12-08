Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761950;
	b=sBdgzJEVXTdwtpWJE+i+tlCHKRIvargsoOf33fhb9UK1UwnsdAZsXQLGTM2ugXQTUXKk
	 buJiPyUhatd9e2P00UHLteE30lN9NLZWoK+T+Gz1z4Dliq3x2yCtkzEeaWI5glP94TBeL
	 YZNFzHbNpGYH754YjJilQLQgrwZhqBSFEPQpIH2tJbXfHXdlD9x1Wipr+YPV8Xr2g7Rsu
	 q98PR5/7fO/kF32TTh5J6reQ08Lml1CgV59BHrPAV29JbOVpc/yjaT72Eno9+MgIG1RXw
	 iOSwT1JW/YvBzJgDDHmnLhqixq+whrIAitZLbmXEeBZqpyddEqUvLI8mo/JWweWMLaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=y+FrMOsdsY+dl5IWv8fuD9zlQTRq0tX6IhctwuaZ0Ys=;
	b=c8OjEVJY1zOHlpjDMdW7npJOI+RdeAl6sUqCjfodC7vw1F9xa64ki1xwPQHbN8oX+14G
	 ysbgcWuFa4T7vGgsCq8Dc/n2gpcn7d2IcRccBuYQnkNISfpIPwwcItz7OkWmOVpOTvRQi
	 LS+Z4rZG0ezp3cE+3jyEDQonxAMJHZ2DrHyh6XPSOXvTOvqebDfl9gLOF3nJGvhF2+sqE
	 LRF2VwXTIL0vQ1pFrmAG3A3bo/+4cR5h24bBfAmWobbePDQ70tAUcibPunnq2b9sMWNNS
	 lRtMtPdZ/5NdjjpGWYjeNx0SrJutdcKQv5duYcyxfOC399dWpoX3B0BuHZpBCfusjGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=Cm47mo4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA36606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=Cm47mo4O
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67bee1f693bso223912d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:32:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761949; cv=none;
        d=google.com; s=arc-20260327;
        b=eFLF2axNG6ols2urlt6eeF/K9F27p5TKnq+88haYhhB3o8MWfBuwgarCkfBrtBgqYy
         5ZxWIjkce5yYVuj2COThuPRfRVJoA1S59to9JXp+9V1iXqDinICXstGFpWBRqFoqkPqH
         99kSzy97npZ1oQv0m9PLvAv4Ya2dnRb+t73qLda6nN+IVoW7eo44iWlFrEkIU1GktiBV
         UaQOc00wBBfQvKjMZw3X8XjbxiOH8t22ahhCliQrFKEVWiHvRL/Sy6GJJqhbIJGvDCNq
         Bhs/z77/DERc3HAWpK9ipaWLasCpfYtZ7iEpzNeCxpj1Ok8HIiJy3A7Mg4BAN05vLuXa
         PX0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y+FrMOsdsY+dl5IWv8fuD9zlQTRq0tX6IhctwuaZ0Ys=;
        fh=9UbwdFRB7hFhDjDDhmzT7IjLCi2RUgQIANbJb/Mu85I=;
        b=XveKRc6tDHfDAVR+10iYHQNSg5C6P50NjSL/hNJfGqxg0JGuo8d8ja1eiN7SV7XH4M
         7Uz2gIhaqd8hSt4nFHGXT3HzkEtbsOMXjozB/aYYGbV6F7RHpzbvlRClGaTDinb+/PFo
         pr5sTCNhogZqPM3ESDfiInfyDhihoj8V8djehh7+OYithQ19WuK/9N9ePU9joadKw3Eo
         6ACAUDH7vdAG/DKUjzWrOegsWetJgOYvvHF3Jnx1jVI2OxbGO/SZv+OXOrjsRWx5+HwV
         DRPw7y9ShHtdjxIAY7WLKl+1BHtbJAprS3iIsDszmD9fFlR0zF1fBF0GfxLrrlhPGEN6
         2x4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796761949; x=1797366749; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+FrMOsdsY+dl5IWv8fuD9zlQTRq0tX6IhctwuaZ0Ys=;
        b=Cm47mo4OyaQwoXIsgBCYD+VgVYk6woVpKVgUSD2KsNcSHAAFFkbRqjxMtCa4zGoi0i
         D66tlpjiaq7quZNHSBG8cWnC0KDET85HPjpqta3PZ0/UzQp1LoC5D9IQXBFhsrNyD+7E
         9h+Ph5WvjQ/rD7/XJv/8voHHGhI+DR1FrJS0A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761949; x=1797366749;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y+FrMOsdsY+dl5IWv8fuD9zlQTRq0tX6IhctwuaZ0Ys=;
        b=VbMpsxd8al3RBe2LY4j+HTe1fXocPph/5YrgEc8K4bI0cFVxQxfdrJD8r+cJbTGfxt
         RHHXiwfqw9INlzVqYEkTrVIS2F8z2Nu53nRY+Qj45UJ6CTunIHXHu3mznpxFBYNhnCzl
         VDlWuXr7SMbBuTu7AkUOPN3+2AEm3JbZB22AKFHDADw7ZFGItbFKDN+MtqA6FACt1Yty
         z86ZhqQu/pyOsKAL2g1NrUgjEYzISRSumawGPN+VPCwWyljiaeSW9AznuqtK/3Tyo/TK
         D+YsC4cMlYlQQNMhiozbHjp2Z08AQvRbvglPfynzK2SSXqSTAKL+XpbZ5JMQWtuV/P99
         xooA==
X-Forwarded-Encrypted: i=1; AL+hErGI62KUf287bTFsgGdWeocxzEajKD3cF/Zsuxuz5m4xw1OfgZj7FXIS8P4j+/yzCNWfcX3vhRzdilIDh0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDzzPfapWtsAZHwwb763mcRrgXQQpX2RUdNFxJuHW4YmB/cztS
	DQ88ohyzYZjeOukdRU/K4XTuedLZVCE+pjPOsdbIJc/TAZj8BbKL/ZitNdpstVVF38v2qLx934T
	Mx5TjRxxZxMpSoLwmznMqvy02KTHK0DOZ1mV7fPTKgA==
X-Gm-Gg: AZFdTZd/Ls32lBt3VjoZIFZMHil1FsnApKyLC5fq2M03iYZ5rywuxDuLaY7c+LPPbCC
	fwTtKGs4y+Lsh1ZT81qX8St/jDCsKrqAhnIVyBNOcqVOW1E6AguUcwNbswfbsz7ZiKPTXsRC7/c
	DqSGJTurGpSDuz9GGQQ1JxdxmpAP45QvgzSI090gC8TUdqtbajnZevdrf4A2mXilbomAJWb/Gw5
	KByEjnWPUqUV6xpOg1WhVD3iWj3UB9PYyEQjb8wG2/ZJJMEpmEdD5McvDtTz4hucJNMU8Q+KGz+
	M+gZA8QI+EMczvd9oIF8fMd0TVOwzodyX5las/GBBCbS04DtM4jEZJiCCh0FeZ+yIw5pRZkeAuC
	RL7E5L/2qvfA3DDXMFxI9g6B+btNyWvVeka9KAfuqnmtxKATz6QVMFBrCObBxU8SxNW3oVA==
X-Received: by 2002:a05:690e:150e:b0:67e:d3bd:d2a3 with SMTP id
 956f58d0204a3-6802db58a16mr100611d50.84.1796761948382; Tue, 08 Dec 2026
 12:32:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org> <20261206224731.3306351-22-namhyung@kernel.org>
In-Reply-To: <20261206224731.3306351-22-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 12:32:11 -0800
X-Gm-Features: Aa3M54qAjANTRXIEkgNrk-xiCBd-MB_kol6vOzsl7gQoAJ_JZDJq6l6fsDAbrTs
Message-ID: <CA+w=M=Tu6TSqvQfGWqNGoDPVBY-xbet8r0Pc2AJcc+QHKKxhdQ@mail.gmail.com>
Subject: Re: [PATCH v1 21/21] perf test: Add lazy symbol DSO data cache test
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> + /* Name 2 is in the same cached page and resolves even after unlink. */
> + unlink(f.path);

The fd stays open after unlink(), so an uncached pread() would still
read name 2. That doesn't tell us whether the read came from the cache.
I'd use truncate(f.path, 0). The open fd sees the truncation, so name 2
can only come from the cached page. Closing the fd first won't work:
close_entry_fd() resets file_size and the next lookup reopens.

If you go with direct pread() as I suggested on 20/21, this check
changes anyway.

Thanks
Alireza
