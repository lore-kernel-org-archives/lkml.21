Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494608;
	b=P+kpqZbbVKG2iq1u4lFPs+lS/chJ3enssBfniaO7XCOok2KU1WyqLeLBjTk9hOjlTS3b
	 ZRUxLTW85y2mVLkentBnYRX+M8w+665m548kQhoQNFDHsnB1YH7bj6eb94tmEY+pUeFCd
	 93q5Wjeytmsb09fWgYKa9nOu95OHunTFbOGomUHpVUbrYttliR+Tr6Q2QARFHEykBbFMO
	 cQoMdeoEYfqbrD8rrznvUd5V9JBUH5hyxDzyNJM3nxqxk2byNfCeLVyXtqeDg/ONHc/TZ
	 2mAxD4va/k5orYqO3GCoTKp8WXALLpzM97yVZ3vMsWWoBrv+rFa2F9Asj3E8wWjX0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y5nVJtzlzx+Ej33DQGaL/sqhLPXUu309UfGmPzVAn0k=;
	b=E5sS2rp9uwl8kA4zC8HkJ5RDy9YAIDhYvGQ1iEjwakl/FIZj0Wz2vIB6unQjfvMxabA0
	 JpyIqNzcVYo/+qMqZdADYlu87klRmHzTl/psDRFbLh1SVdcGACatLkSuv2warzyMCscmc
	 EFo2iHrSuT/4lfkBgER7KXiqaQN8/JA/08frebAiCrVdvSdQUkUYx/ZYNN+tiUfsKByYl
	 jyHyJXNQ5PZcpk8PLuDxvkoaHFYT4uXF2KEC1rX6ZqUFeu0ktye3mY/GYrDLSMN88r75i
	 9kOJdiyhmTqwoAJsVolbfvKJF20Pm2w4X9ZZdt5dZLvBNtYNyqyjGMGRH8yCYPt/P8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wW1gYLN8;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CE6606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wW1gYLN8
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1d854b2c2bbso602680c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798494607; x=1799099407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=y5nVJtzlzx+Ej33DQGaL/sqhLPXUu309UfGmPzVAn0k=;
        b=wW1gYLN8SgG7DoZxxGp6+0BWVJRgGN8wYeMTDzJxtnpA6KQHJIqBKFlK3dhd1mV4j8
         OU4CXjdl8VeUjuj8F791caWfRAHz+aNGjbaZKVeGyneqSF7mDFY+ZBzwuN1Vu2wTiEQS
         1fccr1mIi/UN4eNdrlAkTDwkmr+DBuap9cMCI+8BwO5h676Y/W3B8mpLZnbdk9elCHJ9
         PR1Uuo9/ilZyVN7LBz8dBmHqJD50sdNa52gPxahGZbQBOgkdnzfJIqxX2wrRl+eiYk49
         GSMJN6XJFlYtaju89BV42ftbeHXE1y1iKOwgcgCqI0ZVzau3F1+i3fT547k3yXQhRH7Q
         HGZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798494607; x=1799099407;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5nVJtzlzx+Ej33DQGaL/sqhLPXUu309UfGmPzVAn0k=;
        b=Zvww368Qspszy/xdt37ZX/gkYG0R7I7TOp9dNFAwg40dnq7par/i4JmojmbuBQQKMH
         oSwc1i5iiWGhnXbiVKxguhcLLEecyvyYbL8bJAAA40JISrnUUn7yTtz7py9PCFGFzoxL
         WCicCeOBw9u/G2GuRqiWysQBoBYMaQwtwvNtzWI9O23+ZFBLeKiwb9h3NqDcpm9NdbB6
         9Ls4dC0QAH9a/a2OxU/zlHDwjPm62lhFhqWpucmr++ht/OhN3rj86l/IIKN6wcamDv9f
         TJbCpg9nWO01VOlnt8xBo57ymLT0RGZeSPNaaUcT4Z2ZW/ihcEfcjGuOspqf2o/xiIit
         fQ7g==
X-Forwarded-Encrypted: i=1; AL+hErFjCKd170b6nsYc4cMhigloXQUQ/cCuFwR1F6qyrLlxO3HL+JNSNAKRebAe6Iu1I0LiCRHQQjPtcqQn7EA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLp9I/3Mb8UDJKVBREblVidyBAOHDT/z7qK2fVv5bsDHKYdQyU
	4DGD6nelVXmt/bhZQKhWVQgJL3MsXNDLHuk3D7FI1xbB++jB67YH6UoX
X-Gm-Gg: AZFdTZeaSLjMr1wdldRbodihnpkfy7Ruzv57OhmFGrxc+fNaik034ldn1qKenUkgSxA
	Ku4g76Wz+hB3+zGNTHLx8rv37PqOTJ9E5s7v9emHRYWGiSin83CiBKFgPClf9aRqME6r+cVoGJL
	QJjCPwwUtx31TmFtdDGWEOnLGJCj5qxAdJxCNBU3kX2oPorWBx6d+E60z7edXnNGIdlMs5TNJZ+
	dVcF/xA1qT3v4lv92HX5NDITSROtL8ORyCdnl5g8JIdjwZKOaOSRWR0VVzJyz5Zf0AqmqSlBMOJ
	A+wtJNuraGb4tj0UGAnq+39ofqgBqAX8Fv3QJ6aH4R8o4zQXJbhZHFOsz840RJDM7AvQ033wWYh
	8R99x6fY0yc1qzg/FRG3ERD0sNifQKv2shXXUW6nDOWEdCyIh2J1dxdNdn1VjgAYxPt43J7f17S
	szMH8RYgu8XQzJLSc7MPk66rjtlHY/Fv4MPx+LZiPEZwL0APmo58E9jIYhDZtqy+yVzDRS6HApr
	sr11sL/IRm/+MC0SdS/XtufBgGNWY7m/OgFT48YppjqzqPZ2/25UJbTtQdN6O6o/mVeZPzuaBPj
	5361yJbE6s74Y/3glrw+Yw5MQnLl6UaI5c7XvERy3r6Yr6v3iQx4iur5JFmNS93r0/4=
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr20403310c88.0.1798494607086;
        Mon, 28 Dec 2026 13:50:07 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:a2e1:5a83:d061:b3f9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm83051352c88.3.2026.12.28.13.50.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 13:50:06 -0800 (PST)
Date: Mon, 28 Dec 2026 18:50:02 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>, Alireza Haghdoost <haghdoost@uber.com>,
 Lalit Maganti <lalitmaganti@gmail.com>
CC: Ian Rogers <irogers@google.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
User-Agent: Thunderbird for Android
In-Reply-To: <azLQBVTpLCpk7qaW@google.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com> <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com> <CA+w=M=SatRQMcV9vD_wtc0vbBWF5uyZwhRe-4rSYX6NpS1BZCA@mail.gmail.com> <azLQBVTpLCpk7qaW@google.com>
Message-ID: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com>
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



On December 28, 2026 6:09:25 PM GMT-03:00, Namhyung Kim <namhyung@kernel=
=2Eorg> wrote:
>Hello,
>
>On Sun, Dec 20, 2026 at 07:35:28AM -0800, Alireza Haghdoost wrote:
>> Hi Namhyung, Ian,
>>=20
>> Before I roll a v2 to address the valid points from Sashiko's review,
>> I wanted to check in on the overall direction:
>>=20
>>   1=2E Does adding --to-pprof to `perf data convert` make sense for per=
f?
>>   2=2E Are you okay with the small self-contained protobuf3 wire writer
>>      in util/pprof-proto=2E{h,c} or you prefer a different approach?
>
>Lalit is working on perfetto support [1] using perf script and there's a
>similar concern about the protobuf=2E  I think it's better to sync=2E
>
>[1] https://lore=2Ekernel=2Eorg/r/20261219030250=2E741496-1-lalitmaganti@=
gmail=2Ecom


I'll post a series for generating Firefox profiler  from perf data as well=
, planning to then move to perfetto output from perf data as well, not usin=
g perf script=2E

- Arnaldo

>
>Thanks,
>Namhyung
>

- Arnaldo 
