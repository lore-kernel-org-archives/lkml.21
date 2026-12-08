Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765802;
	b=X7uyG4uQxXH+31ZOP9HQaz2xiX3wX1Q5GCmXQZ4nakVFHDGhbZk7cR/vHEVDIDj/0s30
	 sC8fvoX6XHOZxP2TK3RrCcX08sHhFUr9Y/BIIQUx9QJuhu2WBCKO2+EgqcjTEh5jAcFCy
	 zPsT+SgTQIPEa6DWGtIF2WZ0k32e5IbUIsOz98BpQDHW56vSHmwiRKJy+7liYTgcSGyhE
	 DyG5DoJtLoDQxVsfejioKR1t9LDOWABrw92qb8lk9JMKRafCZaSs/44bOsTP7ixmeca0+
	 bf6z6c80eBwQ7ZAEaCPmZh4dsqufZxLYSgEgN5uiSZxCDxSHGwvAX7FlGP5h/Oam/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DrIHBQ8yr6KwUvrB4IYeEO3erWA5I46/7Xu4YZDS4Bk=;
	b=o5Rkz+qG5vvrBzJYpr8sSiDoBRuVd+d1yi6EtSq5qe2GIhC6cmyTN/9fRTO23JeXH8mU
	 JIMI0nUG4knznTG2UPG2ejsO4RY4hdTQ/VgxotHXzo6kCQazGVPuUXoDKLlHN94Wo6wSb
	 bmYKTuEbauOQwIsFsmUOTVk65oFMwhjx/ESEXVsl6/xf7Rymtj7kNofYTH3bmfUB3nNDm
	 YOyHPk8Yn1dRKm+Gz7JwGeNMMQmGQ5EZ46EbVHXqzqftZcdBqwmHanNVcWCyYDjUSLfoV
	 Hh0o9Z0jSdXOGA2IVRTEu4bdjtIyuOdL+2jzS4jQzMSsGzUTnwCVxsOdI2N9oEnNsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FG5xverR;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AD2606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AD2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FG5xverR
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so429375eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765801; x=1797370601; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrIHBQ8yr6KwUvrB4IYeEO3erWA5I46/7Xu4YZDS4Bk=;
        b=FG5xverRP7X0jFap3eIYbhn9owdJRBpARnWonS7li3aoBCoeRaGg1ChmmuYQtNKlr2
         LwI9tvdxU98uN9yBIp26f4kEOhMXU7FNjBgOMq5KVRynczeVMqoWJKUdPkCvB0Z2COrX
         b/97/6wH89cX61VeHuogox3LNdr0KFjwy0P6LwkvAQvXzYVK4jVrfTpO7lCmxXVw4eqA
         +U1jpOYkl59HKX7RkXodkK2766efZWzX9tsC9UWBmzPi6mzva7eQ2HfJR4YT5p12rbnm
         +4chqMIqQi7WgZBKmHdOAm0qPFVOI5BKoM5R91pmD8PTO0hdqxY/0Axq3EO0I8Vfrb3k
         OLGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765801; x=1797370601;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrIHBQ8yr6KwUvrB4IYeEO3erWA5I46/7Xu4YZDS4Bk=;
        b=vt6lSQ/vdly4ZqaTfUznhjDxbFpCDgpIeX2KmjHkB0TJZAy6qYI2xwVEnRJsMFo0NC
         gGAvIQDfYgD0meUuVuo863s8oKRIwZKJ1+qHraLMMIKCrXfcSS3CnoH+MXV2rHCUsIPm
         pSL5k4j2BOb5KOu1PAgNFsdf/3mzbaHJ9AKIRMMgeNfxPJspJHnRwishiODuyjJOpd0q
         TuacFDdqzS5FuMB5QQewUpMiBajp0IIl7szWq1QJVmcRkWHXZ0r1I/AhDLMgjitB8/p/
         dK+9IGN801Nxianzpuw2xh30p5J89zNA2A0Vk8+z3oOFUNKSV//3FPssOLjXwc6dn/HS
         hicw==
X-Forwarded-Encrypted: i=1; AL+hErGQpL4jriZeUHgK7f9YWi+3NR8HSJVq01f1ZLMPG5YkS869SGmEKva8Iqqo0RqZ0g08ii5YuJILUvxOVsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYXMgEgDtZd0aw0VKKfgK0LhgA95Hic0+PkXsWh6csXJLV+O3F
	v91M6fje3PvH0r69eX2rXDk0atF7AL17UwnDoREKpHhr2uid5VaLyJJOoh0wPtn8q4QVUGJ0CIe
	TC9vcL5I0zg==
X-Received: from dybuz23.prod.google.com ([2002:a05:7301:5097:b0:351:4a2a:1ece])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e910:b0:386:b99:8ff9
 with SMTP id 5a478bee46e88-389bc40a53fmr621574eec.40.1796765801114; Tue, 08
 Dec 2026 13:36:41 -0800 (PST)
Date: Tue,  8 Dec 2026 13:36:28 -0800
In-Reply-To: <CA+w=M=ROmGZGp=xphJx-sb2zbEQdBsjL2au_LgGXDJAPj9ck2g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-4-irogers@google.com>
 <CA+w=M=ROmGZGp=xphJx-sb2zbEQdBsjL2au_LgGXDJAPj9ck2g@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208213629.2271047-3-irogers@google.com>
Subject: Re: [PATCH v12 03/12] perf test lazy_load_symbols: Normalize vDSO
 temp path in report diff
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 9:15 AM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> Thanks for catching this. I could reproduce it without the patch: in 1
> of 20 recordings of perf test -w thloop, a single sample landed in
> __vdso_time and the eager and lazy reports differed only in the
> /tmp/perf-vdso.so-XXXXXX name.
>
> One small thing if you respin: I think the function here is
> machine__findnew_vdso(), not vdso__find_or_create_dso().
>
> Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>

Thanks for reproducing it and catching the function name! I've updated the
commit message to reference machine__findnew_vdso() (via get_file() and
__machine__addnew_vdso()) and picked up your Reviewed-by for v13.

Thanks,
Ian
