Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351487;
	b=p6Bfycm4MfKjSlZdPRgJMo4VnMfddGIxs6tbXI8KFioE0As6tPzuRvBKk85jTn7oS/zB
	 bq1HI/ouWjEpUBpNNQKpagtwG9IgjjM6y/wAI2mpDmoZgjcUITTKNdMqHiErvWSGyjn8A
	 ArFKSf8+wTE67BIpTbZv2OG/oyqfwoWwRzS+rf9dFl48oKZ7eKnnNJduc7UacE9p+cHoD
	 VbK4/xDkNPYGquX9ddfHKaeZK+v/IRNxh1ocFgd0h4bj1NiXwcpAtibR45EY/E4TUHHyw
	 I1drI2i8KtfVG6XRgaDO+IO6wihXL1QL9gqI1q8kpWJZr74rbFTZnuy3+IhIf01s77g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yqqvGM1fs9RgPyiugoCz8znPdjJv/t4EQENRQYsNl9U=;
	b=s7zlHvFDnlFwUSOZFhHoKz1egE29BHhjxabC8q+N8n9V8fL2UCcb9ox9UY6fUdenomkD
	 aUvPXA4eFxf6AnzsVE3ImjgoxlnG9CFpd3BmRuCXcMh8F0tO5s1LIibF8GGrXZu3R1CMv
	 EKas0OmQ0s0UHAYxbW4p8Y38+Mu0ffSBXqBxQeeyqXbgpYAW0Gr/L3ly6RgpUL2il371i
	 5vIZd5KX7mU1v1/CJUw1ZhLoSBKdmbBhTUt/WChe4+YkIguAYrh4hOVpYUpNSBsAfFaVD
	 Ytz2mUTHlSESyacMiQAtBC7HiJ9be0IvNvlMkjZzkS/AbSiXrDy3EsGuwEDhXakbh8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PriUh9ZG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EB5606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7EB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PriUh9ZG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so6714685e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351485; x=1797956285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yqqvGM1fs9RgPyiugoCz8znPdjJv/t4EQENRQYsNl9U=;
        b=PriUh9ZGGQQ+Xn/k5ztH0SaMnaJ4eHsyfwnEs+eZftfz4CLRhV2YhpyeQAVe2eIYTz
         ortOTeVznb/JVUZPPTThlxX769vU/0k2LJkFjLAUdCfxbU8e+gms7ukOLHAy/rkQo03w
         QSgl1IndWI2gmZ2dTV1qs+xsxKtLJNUYvogOcVfXI1mMBzZdw9LOhk7dwkPYklmoDLl/
         1WGOtachSr64lidcM8B3YwyrQLxYVV0U8tMmq/eYMZzlVIS8kR46ZHJp5+x12bFWWZZQ
         4qLZUhygaf/xwu958y+BltmbCkP0M24wzPtu4uT1PyoBNr7dmIv1dWWfXRUNmPtKb0ms
         1nAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351485; x=1797956285;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqqvGM1fs9RgPyiugoCz8znPdjJv/t4EQENRQYsNl9U=;
        b=env7S7FrI2wwb6eodLHHmWZek80HY8McWBRsO8MJ4x0lN5WIrFKdetFdYMr6gYCxpy
         PUmMD6bkD/I3W3fQ8RDPD5scCFI8H74TMj6hdmoG+m5ld/8HkQVgl/g1eTudO/5dHTEh
         4Br1svq78dJJQl1FunJ1W9pa+sTvC1EK2A0iJW/kPppfxT/6Ui8Erb+SiVni79SYMKKw
         ZfyrrmfRerj4opWYaXNqysP1s3StEuGmwWKUF92XPsuQeG6so5KYyElaeIPpvbQbCmIt
         /stIm4C7DCQC2sFeAt3kW1SNxcbgsbvo9PFcXm6F1eaH7/rH7WpUwMuHSaHk9OYU8X3e
         x5Rw==
X-Forwarded-Encrypted: i=1; AL+hErHmTWIK4lU0Dnku12DvjNpOsG5ymoFNOsaaYldwCJjUkGgjL1K5sTtw5O/7oVo7tndUH7R271tPBxht8L8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPheQ4iyuw3sww415NJUOETHPwVuD1EIwh72AuNvM/mKeMZbPp
	cfnaHRinxj8ZBvD0Fl9MFbKoiuSMDNWCvo2ha9zztswTZXDeWFss36XcMQM96xSM95E=
X-Gm-Gg: AZFdTZdqu7acXFTCvs4jtytYY08PhdRCt/9iXBIfiD0J2gXBM+ap8/rKQh0+6tNbovR
	dFsSPpmQLiALFP9p8e/zVRynS4VSYqIQxwVB8b9gzR+kMZIjX6vAiZA6IJU53OBi64Z9rpAq1I0
	NDoCVS2dqV3vKdDOQNI/soe28q+VkVcGefgsza/5LUJbOT9J00ysxAt9iR9YKZZmwCn46ke3u6u
	FAuNuINa2YfGP9fVpS2uLjJx/wz3sCrWne6yfi/61MyOugklLCusVQTHg0lBghWxxcixiR0wpLr
	WeBX36SKXUjCnZCp9MULL/Oa96Lk48zQTmCR+qFaJWrfrcdRsNRpMCgyiwx10dZkoqubUtVt0wJ
	CBVv3WciLkrEFPpuHO6yzVBpU/RG7Tg2nRv4k7HSy7ytJEbWXjz+OjErIq+/8nimj4mjKHjfwCE
	Rli8VORFVT6Ig7l2olWXeH/0JEg+rwFc6oNyu+2TgBb/9oyhrY0UyuE9LjOYo4CEJ1F65koRsja
	5juqn5BKn1n6onco390ZEZ/ZMW2HGGClQ8JnpoR0jhnM7HPyZjUzDcHaUNv2VSG5NEJY+Y8n1zr
	tN2VzxUsTjE0AR+iy09JUiYdX2rOUhS4aORz9u5hifwfiGNMajOWB/U=
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr203516065e9.24.1797351485064;
        Tue, 15 Dec 2026 08:18:05 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm90228235e9.8.2026.12.15.08.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:18:04 -0800 (PST)
Message-ID: <625a7f4c-69e6-4eb5-a24d-5ea8873e68d4@linaro.org>
Date: Tue, 15 Dec 2026 16:18:03 +0000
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
Subject: Re: [PATCH v4 00/16] perf: Per-env PMUs, cross-arch CPUID matching,
 and perf_pmu_event cleanup
To: Ian Rogers <irogers@google.com>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>
References: <20261214234747.2858617-1-irogers@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 23:47, Ian Rogers wrote:
> This series collects the shared foundational prerequisites for upcoming
> perf work -- including per-env PMU reconstruction for recorded perf.data
> metrics / 'perf sysinfo' and layered PMU event/metric support -- into a
> self-contained series that can be reviewed and applied independently.
> 
Other than the build failure reported:

Reviewed-by: James Clark <james.clark@linaro.org>

