Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664940;
	b=upw7xd1uGVMsiUls6IaOxPaflltE3AiTjXFiYgx6uVfXEI6u78fZNnqmCm2OkLjeaTa3
	 Wfp8AsmzpYP5CWDh8IIn+XfF3eC6d4nfC8/whP5H0FPGhFAJGdnmFCqkhDOxnF8TCBI8Q
	 4EpsUAn2PwMeA4OGkC089+roOwjKndT0jd6rR1tEQhd5ArfkuOrlRyJN78mXzhzPDxJVs
	 E/DZ+vs1rjHUdVDeJhev524xCd/z6qf0SjfYwk1N8Vvp59e8StlXbgo93OU4w0NAhdCeG
	 VLB7YhMelHmSRIoTaBeTKazt27SSRWM6b8g3IQjK4ad3mmoWQyieuPEf6uzOzw75I0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WhXAxE2m/FBTN/Kq7MnTtt3bXWFl7WTGE0QZYEPKvis=;
	b=uaNBbm73YLXVFeUh8OIVqdEUW5k8GrgS3KWiCxVHv851yhlFMMzDGZbIxp7S5MDFPMig
	 aLYQFZMYTznG2S/kWNJqT6kekgfRardjXYbx3F0E5QtNJGQxCDeE6kR7K/xvV1670Yknn
	 sd47PV2qIgGCPsUJDuShBaw7RBaAksjjplfHECVQ/qLjqUu8tChmRlxjbJ43aCDJDps28
	 UQKnMhHbTZYqyWH4uAYijYPAUPZ3oqcxfUlQxq8u/ZQGSPj+b36ZEjqRXHGrcM19Hh7fb
	 zVXtv0my7Jlg5SRT/JY3aGP3Uosv9FnSrXWImX20LdVufvpdkH9ODnyKmdCH5neHHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SKlkSEMW;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB7D606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB7D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SKlkSEMW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so22319415e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796664938; x=1797269738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhXAxE2m/FBTN/Kq7MnTtt3bXWFl7WTGE0QZYEPKvis=;
        b=SKlkSEMW8n/gFAQ+l8nhDeSHP1AUK+pGVykwHTjKO+EDSeYRC8G6P/GNdwEENLaNyR
         b3DNGDF/gSttAlBPI6wKeoEZoH9XBybVAD2pK1fSthOW4zVSfOUA7XmW9l/hDZHotrON
         WMJvyphSPA/IOkzR7wjFfEmTzom2HZqvMiFlP+yJ8NuscUQ/9wf0eCCrOObgRSTOZCB4
         RROk3Gae9iEQE/HPR10Pl0iveggSXJYoql7LEtkL0F2f2Eh4535RZl1O5mzaUiNu3r9R
         KMt182JoHFH8ddjK5IuZ2Eezr/pniiejGeHi+3KFem2u88SFVh1qWkEvxINKnioYZwjT
         NIZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664938; x=1797269738;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhXAxE2m/FBTN/Kq7MnTtt3bXWFl7WTGE0QZYEPKvis=;
        b=p9Rgt7yjQHU610KnA8w9xXZe8S5GwrQ5ewTxbmd7YcnmIlzrZxNvcy8RCo/6+1rw4m
         /JF4G2FtSh995nH2acTrSz6bW3RkjWLrLdh6pIUtYyowr9Ov9TkLfQyqdkjxNMwMOfe+
         90z9/nTIyBloV2NoERfAEMdlSazu+KqT0LA0lD8CqTAvWeagTzH3biW23HuWL58s4qY2
         74cKzJuM48GF/8TKyQNqaYo19CxfEzs3MfkSoHm6BaoRAlV0DrYpAoO4WEdUg4wYz74a
         xqtatoCFo+gHo4ByDtCx/dwDxNSED5kZ2PJtpXW5gyZACeiyTfTuknKnjAkcSLfQ4nly
         CNjw==
X-Forwarded-Encrypted: i=1; AL+hErHXFN5vr0Fz+osoq4ODtfer/sPPAmU65W9EMaAc1lNIrmhH3Bk59r+Fdl17MyRNTW+QsQYXsR4xoKXIQ7Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cxqj4RjRCLcbRFH4FVRuWkshy2ZUhFyD2Pv3RKLOk94FCyd27
	wuO598QRdL+ma7T+nsbiUo73jpZUqmELELSrbn2+7NDB9fFRViMJLOGv//U4xC0K5no=
X-Gm-Gg: AZFdTZccvNcvOT77emdeQDWD9dS8KzJUtBZ3M0ugBfbzXGlYT/VIVwmwUxRGafxPXkQ
	L4ox3qNKJ4CoJXy91VA5wNMW7MNPhutjGGOy9iibne9frJ/W6x4jX8oH5KZGV32OgosnTLaUFNH
	H2KWU/m4BNIaMg6p9vY59gqd+J6Puq8WJvAuCgU2M0I2+ESEnhGvMlJ70winn5ZYk596/UlP27G
	GjPz56Cc72rgwZijKWDMSpVsQCsjujVwjoWtZes6XDhK6Nr69NklLwS6QWSFw2tzsefsSxqubtu
	GTp31RaWjE8MSN/W8SnjnqhhitDQ6bX8nwQnOJRl9E1ex4WIdbxuEdSmmgxEvaaNpNHSaJvK9kt
	bQnBqqs3MlAwF4Aw7UHhwb2AtPvxJ1Olr7Gj3qE2Afi6TIvTD623G86wjMQZvIdW1/D+QXz/8eh
	67SZYnbqDhz+/uhWTLv1ZWldj21JIPv7fylPX5roPQo/baOI9ya28vWnu8lc7mKpV7d9XMBtmn5
	CCoU2kvkcTvCT4UeYi9yIkk+DqMjKJV0/twCdQ2pGeWAIGkvWZQJMPaYLYag/A5Ozwy5Glh0NhY
	WTb+8soWYfu4DHf4FChCJpxe1BfJpgV4vNl/EvLdudXo9rv89G9B8AM=
X-Received: by 2002:a05:600c:6385:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bbeb91ec8emr212593105e9.35.1796664938187;
        Mon, 07 Dec 2026 09:35:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf5256sm4309805e9.12.2026.12.07.09.35.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:35:37 -0800 (PST)
Message-ID: <201c0369-4c49-4fab-b16c-01157ac81c4e@linaro.org>
Date: Mon, 7 Dec 2026 17:35:36 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/8] perf: Support thread maps larger than one record
To: Leo Yan <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 07/12/2026 11:46, Leo Yan wrote:
> PERF_RECORD_THREAD_MAP has a 16-bit size field and can hold at most
> 2,729 entries. Larger maps overflow the size field, producing records
> that readers reject.
> 
> This series splits large maps into records with a continuation flag and
> updates perf script and perf stat report to assemble the complete map
> before allocating per-thread counters. It also adds boundary tests and
> documents the format.

As the changes are they look ok. But I wonder how easy it would be to 
add a completely new record type or generic flag that allows for a 
larger header.size field? That way we don't have to repeat the 
complicated continuation stuff for every other record type that exceeds 
the size in the future. Instead we can just set PERF_RECORD_MISC_SIZE_V2 
when needed, and update all of the core code to increase the width of 
that field so it supports both small and large sized record types.

