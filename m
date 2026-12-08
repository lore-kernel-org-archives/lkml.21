Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765800;
	b=JuHZiWaB0ka3mg4S8h/S/23qeJ37zor+bdZLlkbxwtvp2XSHRiPZts2ME4xT/6m2qnjk
	 35MN3Q0OXMep+luCvUnej0lj7w7sCCxwv8NtZ/hbpSEeT+jT9FrrVf0oAGd7s6tHSGxAq
	 ljTXGHxWQ86fAExAqr100nu81eDYQ7HtNMCmap17ebFfWPq4BnRJBndEl9Xf0gl5+fiOx
	 Huagq2WzKoUIRM+kNkKzqgMFQdqjUYPYiVUKA2//h8JuhiK1lcme6XE0xr5XtpneGj4FE
	 luc5ip58DkJD8h9cbzaAJDkF5NGYK6RFbq1ikA5tn98xflOUbhoXm3fl5dSszp7yzAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gZyUAdVl/lXEvKiHbIa06xOqhh+QSObDFn6jcQUC5Sc=;
	b=4ovvibQHHb2ypnfrGx7HqYNab26jZcoMTbQc+yrCgmogRDTpR7XL+Kc1swkhKw7M7aDA
	 7QCZwDRmF+kMS3PzzPKYXN2j6yfbmRt+Toa/t9qMkTmCh7ABf6Al/C6+i8kVW/MgUcQyb
	 eoI9VwDCagPu23b726DFqAP+BvoZI3KR+WfRL07ZVH2SKDaMy2oQS7IEbqInMJwp3NUv3
	 Fk8gEROuZg3mmhgrllRj6nIisOgbsVsN/ujBdVUzYyBHFufg4/EK55djpjyhpfmlymmrz
	 tkxdnzwlXzGcmWMqQKeHZjvYlFA41JIr7wcv9vPY6nA4ryetjODIABw8VxYHa4Sx3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zgh2Qtvp;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FCE606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FCE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zgh2Qtvp
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so590140c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765800; x=1797370600; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZyUAdVl/lXEvKiHbIa06xOqhh+QSObDFn6jcQUC5Sc=;
        b=Zgh2QtvpLgfaY0AN/U03dAa+8WJpLeRl7tYC+dEjI+PcW+a5nGVYZUTkpC606IU25F
         F2Fw0fgonKuXyAWkFN24hmeEdK5S5JBuYSdnW656wf1kabmb3yDYyJZsRYNRYNiBJNwj
         yF/BV8BzwpQLZtRDxssahAIEG8dyeKfPSNAo3fRA7uc05WJ5aHYAaGEe9gsln7iRS2Vy
         7VG1KBJAUPi8r7DeoLQRTWYhgQCk05v7xp5l3fU+OkKvBioNxMRG+seTZim/zf5WeQHO
         0tQfvjdUWwkcgKEmZykSjniPq5D7TpJ/yuktE9c+ug1jiRppt5+f0MyIlMAYjV3yJJRy
         tOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765800; x=1797370600;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZyUAdVl/lXEvKiHbIa06xOqhh+QSObDFn6jcQUC5Sc=;
        b=QQzpHm2NQVMomIhdmV0RgKjMy+3iP8OIqImMs2Lf4Tx1nDyDD4gRRJCmzesSCbkNaT
         NEgzg5gUS3uLyGaEKL7+wPDIB3eP9a+ZmmWsFFqCTG9/fqtn08Z5c2HdJe42H4HA8SrH
         MtELIiELjrlsfe/DWLCpqidJkL2oRhuAQ69pH9F7PFIpiGsit5+qlPDdRvF8qD/iuga0
         yeLg07bBjh2uiFn1C7+/FvdTbswlOBiAa0mX6xlappXUM2gC1kEmAZhPxvKXMG9ivFW9
         HoZkZUh6ryXBYCIl4jDv+EX4hNHiYON9dEkqx9URZ+z3khZnodf141e32V8bMtHshUE0
         7QaA==
X-Forwarded-Encrypted: i=1; AL+hErE33KdIyVFdEASgzVUzHdCAh6cyZF6dn8a4WDAsIeP8OlwmN6Linq9bog+bow4LoOJRXgD4x5qF4241ljQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yuIzbURC7GUOl1+q0n/o3k5c4TAj1mw3LT4bQpW4Y9S1Yx0Mp
	ngZqh0Xwuq85VWJI1q/ILAywHtTGf+iAk23cgsaZXwf/LSgucxPxHWFgjx38GdTHbIGB0Kl91Er
	uRtbKNdTQ1g==
X-Received: from dlgn23-n1.prod.google.com ([2002:a05:7022:b197:10b0:1ac:91b6:8ddc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:205c:20b0:1b5:b713:5863
 with SMTP id a92af1059eb24-1b5fe84d2acmr409561c88.20.1796765799508; Tue, 08
 Dec 2026 13:36:39 -0800 (PST)
Date: Tue,  8 Dec 2026 13:36:27 -0800
In-Reply-To: <CA+w=M=RNyYQG3R=e4unJZJov3EszA1f2GDNJvk9D8zhXj3ifCQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-3-irogers@google.com>
 <CA+w=M=RNyYQG3R=e4unJZJov3EszA1f2GDNJvk9D8zhXj3ifCQ@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208213629.2271047-2-irogers@google.com>
Subject: Re: [PATCH v12 02/12] perf callchain: Use deterministic DSO
 comparison in match_chain_dso_addresses()
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 8, 2026 at 7:24 AM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> Thanks, this also makes the eager vs lazy --children comparison in
> lazy_load_symbols.sh deterministic. I haven't seen it fail there, but
> it could have.
>
> Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>

Thanks! Picked up your Reviewed-by for v13.

Thanks,
Ian
