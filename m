Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797780952;
	b=vloB3g29ymQ25na3sPq+V0IUK/Tk3pLbGsakHOH7PeZY5e5tcvB2bWm75B5RRl/3L4KI
	 Pb9+yXUbcmRtB33LDlSWnMBtSS1ZtrzSDb8MBUMxUAklBp6YAssYuUs+QgD9X7pEwu3wx
	 Q2qCRPekjcKodLC74OtfLcvzw3RBl+R9l+mWS80noizd/n3rX6shaq4894rz0u9ReHuzI
	 44Oyu8W4GFvsgDjKsp/h6wGRQzISDNGxJWpExuOL5N0E8Q+DFIyfaewmy0SMZItnc28FO
	 j+9HauLL46buwoMMt4OhW6fTkbgN4XTAtjg+E8IGgYuJ1C4b8kvZtCgG3yFdTLhY0jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3ltNOCJwWpF6CAozGiMftd1sM+LpXevCrSqrNjF65/U=;
	b=o3Rg2OvgT/M2cIBfIryXZuEiqg4l59OrXogp5XCRKuYxtGv5123h2nkkxAJKAKUeen2V
	 NYacgnTXsxqMlQMyEzeqaM2ImXt7DhqB0T4RzVuD6A9FlMrlHK4ssoWariqI4bNSpVM5m
	 iWu4wJFzZlM4znrgf7yHSvz1CGlZjp2p5Fn1iFIYteCJLGF461VrEFnqbDOYfkBFjGz4+
	 R3DJ6XB5p5JGECrBFLS47HsSSYNMWMLDE4J8/f9V6fMWbeSBSap0iC3GDtekW5twPdhRm
	 xfsxt1A6dNdunW9NtT+xzIxY7FZLsz9wYKsRmKIf9tv//hQKI38I8rY8sFXBDtV2l/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b="m/Kpwlgx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8C7606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8C7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=m/Kpwlgx
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68081eb31cfso2569486d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:35:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797780946; cv=none;
        d=google.com; s=arc-20260327;
        b=p7PCUHOlyDSMGWMGlx+CkPp9PY/IZV1VXXtAV4jv2m31oRd6K5Jcu2dYZKbV1am4+y
         4dHRUqcCW15FLztDoVxGAyDZVZumccOo+Sib8uq8AK+2UdYOVqN4n/CA4eC57VXy1b4w
         0308cO39SGQMYiZBvDaeWHXZKmfb3p8B2zNnXtr4z/63mMNmfGRfsoJ22/0tQqnmIeys
         r1Q1H2ErshPmQM67XN4pYUoPgOsY/Nl6fTQ1vJkCwGu1qyE+H7f7a19fkgzA2hh7y1ci
         BguL7WzAPyzuvBk9g6W/g13C35qjrSph/re3tEU2dy+KQ1N746H5xByLR7Y3AnY6fx8K
         CFuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3ltNOCJwWpF6CAozGiMftd1sM+LpXevCrSqrNjF65/U=;
        fh=A1qpm08Z1f1R3Qbg9CKTQJrf+UDc+vVMVOOIat3qdyo=;
        b=FMQsUZYHAyYpPPcVH/YKM0xmRF73XyFKVFIgV9OcJqiHYlkD6tlBl1etQIYH8oOJvS
         7iqHeyk2SEknh1AHslLp7c8JhvvufqgOFioMY51oj2zK/EtogaDDJw2j81x8oDVWP+0e
         vL1VwZscbxnz+W5BtCgpafqiyZW8tKIaieOI5kChRvNNPFtt29yx8miq0EfEiCFMxKRX
         rC8p457LrcScWzqRcGEWiQqU7tlirjc6gVJ70xkfaCsB0p3QlzR487q6O1uOn00sNahc
         7mAsR7Cuusaap0adWGpiYrHqOGZdBG9HzSQB1waMVrO1SA8LiDak1/o0sIEJc9EuN2cF
         k8Nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1797780946; x=1798385746; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ltNOCJwWpF6CAozGiMftd1sM+LpXevCrSqrNjF65/U=;
        b=m/KpwlgxG4nYiBxMXtLPYxlJTKnj+PLhpgLp0VjuJpOe66WUeUruN9Rgb82dJtY0jz
         kt0MICw43PWaYoUsgQI1hrLjvyzSS/yvKuFRCzRh5cY9vNMgKRiEHrdkgsFdUY/zTct7
         kpuxGnSFJRCIim4pPTc9bim16QknHixzBljkM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780946; x=1798385746;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3ltNOCJwWpF6CAozGiMftd1sM+LpXevCrSqrNjF65/U=;
        b=s1SbTfnC5RpsDfNsxLnq7kTcOyTdKt2qnOTuRUnkTOska/xVimiAJb3sUR4Gfh8Lx1
         DFd5CYEjsRAwmCUT93hy1s9kdvVnQ1scmjbJF9onGM2elFIQIuZspd+g7SBTba+o9qKN
         ydXMf1FF4SIdf2RL8Hu+Hcl+ezWYIkDe4xaoiC7ePQp2jK7+idO+xmSPB5eg0amJqMiQ
         HFrpajHWCGQeeBhkBjQ7g57mIFrsujSJZ2hoghA21uyEq7XWfAh1B6aXShBwmDXJ3IZJ
         oHYoEYt827GmwtQr58mobug9ONtN8JqnTjvAxgqmoFEIiqE36OQYDHOmUJ/rTqd/eFfu
         cDTA==
X-Forwarded-Encrypted: i=1; AL+hErEI31iATm8TNmr3pDTSLNb9VJQsZhBZpycw8hfPGvw60aFaBxf62uq/DWWVSEcllEMJQ+uOuBykAW6H094=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeMY5qHWGzn4tfGNujNptkO6Rh0M3AvXkYopqo1MIHOyYmje5H
	lxSjwbaAvF0PTdVkeA9NBHl864Nv/m4N8zCXOUiDTQUqAOLsr1AMsLByy0DRclLj9Xt6RfF6jBq
	GmgIvWg15sMt4uMKYh3m5iIBiNtOlEnU8n/PEN4Qh+Q==
X-Gm-Gg: AZFdTZczBBzDScZ2+2i2+/ZGXuWqktYxazXMXfV6UIbt3KE6sZb7FjmVAm7+rTX22Oo
	Ml8hCOaHY8ZhA6bUoDWPYZ4QjifFIjQCC3ZWJkYvhG3m0ksK9nyBusOw9tk+bm5CW2ibA5daAyK
	3wskNhNAsCBR710Lf7iVqTof3+yHsM5jrBpc3aappk3mflt0v0Tv6diXPcEhDJpha8+FOhbG4PV
	5rNly4FU+ihC+a9/fzDqnr90KS4gjIVuqkaoWGp5P0PUQn/5Oqhx4IN9itzNkEiC6qacKCcgz+o
	DFyXNy1ZdJsfC7ll1nlcek672/X6Ouupkb4KyNTsPOdhe/vbRWbidx+A9Gec3B7kitqyfAdAaZ9
	C4SrmIZ5HdYweCA5ONI614xjXdFdJe+1W9bpfGUvw7A99NrDr9OQJOKOFG3YLE6IsedHGnAdX8I
	UsG5Qx/DNLbuxw71Y=
X-Received: by 2002:a05:690e:1508:b0:680:9546:b41 with SMTP id
 956f58d0204a3-681d9969cd7mr1001817d50.3.1797780945555; Sun, 20 Dec 2026
 07:35:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com> <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com>
In-Reply-To: <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Sun, 20 Dec 2026 07:35:28 -0800
X-Gm-Features: Aa3M54r9lXQTbWQpSLt352JdS-qnsgEYmYh-sgMS1xm-HI_9H6uTwwvuBSiwyOI
Message-ID: <CA+w=M=SatRQMcV9vD_wtc0vbBWF5uyZwhRe-4rSYX6NpS1BZCA@mail.gmail.com>
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
To: Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Namhyung, Ian,

Before I roll a v2 to address the valid points from Sashiko's review,
I wanted to check in on the overall direction:

  1. Does adding --to-pprof to `perf data convert` make sense for perf?
  2. Are you okay with the small self-contained protobuf3 wire writer
     in util/pprof-proto.{h,c} or you prefer a different approach?

Thanks,
Alireza
