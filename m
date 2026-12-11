Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982691;
	b=FEcGP4ZLIHYC+yUbWW6WN2gip0wwHUs9qQKsDKnvanD+vfzRe10G7Yj1Z8I51gr+WecK
	 38ocFTXaz9kZ7m/mUqgH+DTNo5ArLZp0caBLVodfNW4VT+d8ORIJ3vO1ZhTjmz1oV+uTW
	 norMNxs4MBp89AmCbM9cLxBUMfw/7f6WHhHMbf87fW3dJru/3++W5MTA38D9rRTK7Bp3z
	 SbcNRiqLaHlHweD/SjQgG/Wth1jcAOaob2fzMixwJ9hSPABgp6N1v9lfIDbKH8Z9MNtl9
	 miuAbrxWXuaPZPzuancogGDxcfmvqtHFVK2v1PUtwTPRyrFyngyPU9Sza3Pg1lecX2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
	b=RBFUtb8lgthD4M3hLiGp06XzBBeRfioqK9TH3gS/tpkA3i6rW5hK5WESYDt2vCq9HD6A
	 5moZtOoRXDKJykFi5Pshn5fHLb1NX9t7XBpVUid2hy5EjiZVkB2ZU0eJdUJ9s22VxyC4d
	 vyVPlodQ6KZE2Hd6Z/Mwa7Rts9VTTeBQsLFS5ZQWbIQSVKon3zmW4eaXZoAnOXAcKGbL6
	 +VYpQAnMvou0wXkkC1vxRqrU4NrckFqZ7fsvhutSRdJ3sv283oET5BkJZjtrUvOFLhXRK
	 CBVP3c8uQQjm5XYo3t/7TiFe0x8QSoZ2AB+GwtfBvKdRAjQoXFutNi9y9+2TOzzj5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196D8606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb549so308520f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796982679; x=1797587479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
        b=IV0+R1cWx/X6jm4G1WplaecrS/i4n1VCwigD9TfqhJTvQs15zlAWumd2IA8vMngBlh
         FZZs97jA4KZd8ec8WoIzDmHQzX+fNaXjl31mtQ2bHd6XIDT+Glpw/+Sfzb6uUvzdBaFA
         kTD/hzWrRqPUlRv3N7+2DHc31wMoJ8YhfcForOCJG/wr8APqmFZw0CjtyyM1V89C3M/Q
         0ZfCwMWfu+DRQB6daW4U9Dlo2lRJ7INk1ePwNWw4t2o/jLZS1dBUvlBC4nvzgq6J8R7U
         jwoNaJ4rXJhUPoBM6Phx5vlCPhlU4ddQSyTfcmnhQPLTYcFrGxq7r/l1+NFhqs08Z8+V
         BWRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982679; x=1797587479;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaKKsKg+YY0rRV4AV90TjVI49FkX40sUjMEPym1SAPc=;
        b=vAdTxd4J0aPEqDaFTdt5oXUVDDmqfBxsQW2bhUUDgVDnStI81zln59U73w1nRvDKLr
         L4s6dIlOt8hWhBopnTUIKlYT78HSXdy9MaaWKECN1u68ZVjWWNaWbul8hO5glMaPOeRq
         /hirW07e22zaDGmcqruNoIRjyRPMjo0IyG0Ym8yAWelWTrGt2dom8urAHVN67Ys2EX9v
         nWe1eO83x5+14kXp0zOn6A5RZLUZSivOjO3C4ce8/Js4EyheJD1z7YRzBPJXGATuhbQi
         prFIBPsBcGexjolNNg9TrUwM0kh+LZ8FlJtx5LK7xjva8oR/QYDQ6arLTqADcMK0YnoZ
         fPQw==
X-Forwarded-Encrypted: i=1; AL+hErEy4oAIIpRx90h657D0n7/TSplqC74zVtfy1OeYZyjDp3NE5Q+mmJXVQlGK6Mjbut1AU+AYVOiUL3xR7wM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaz1XW7NBQJfWkK8nHAXklV/5otUql6rJTKpWTIfpLsxzfNNWl
	x84ZWbGG42NSlxGf5NB3MiiOeNbgXE1j4KDyLOJMOPliFkv0skS+MZloc9lcugsC7sk=
X-Gm-Gg: AZFdTZfRm1HHw5mPxZESiFHiCCexgwm03yyRf+pC/2gdmV344LVoV3eYfV8xANkidEl
	mpNjExAptVybM04Vx5pDb/K9si2c0/cykdG1MVeXNu3+3NrEgVkFVB+wcwwVPrpEWnhk62vsMO8
	myP4FdtUewzm3U8d1BSDVg3aWE7TlYpmF16eCKIzuNAiI3jw5xqIFG9W5C2aTAQy3h+GrsikUri
	wTOmXvYFP6IZwkiFpCZT9AKX4qWTPwCYp0nn9d5NXiFZPwmqXsqVjdolzM4bAncmiQaFFLXDbkS
	2nnQDK4VHxHtjnHZwrrPsBXNkkPgPECsB/5IlazPcbI9m+RMiQJV9isSKJOmo7KsNPuvA9Lyxx7
	XV40sv8egAFdkqTULTv+CgLyncC8uJ4/LtekbScBTvsMvXNMY1/db6QaiCRUTLrUR3vzHvLGXb5
	1O3GHOB3uLX4uFHqKuc0Ei6YFRHCtvCH7b8AwwyHrSe4YLfzHbWi92vM3vqf2zuyh/nxvY1jeTM
	r8pZYzLIIPpKFKMFnCDkgO4VmHpFCHlCgvTCMm9Xiv3USE5BKVH0sWgEIgUwWcKLGvxP/CUFiiS
	NwWxdcaxxhX/LWcEGc9J0UEADUq2NLF3JwqZwz5mJU32fZeEH4yqwco=
X-Received: by 2002:a5d:6f15:0:b0:4a7:c7bb:5291 with SMTP id ffacd0b85a97d-4e33cc9cc47mr3228191f8f.19.1796982679508;
        Fri, 11 Dec 2026 01:51:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79946sm4197902f8f.24.2026.12.11.01.51.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:51:19 -0800 (PST)
Message-ID: <cf26a893-159d-4f4f-a4f8-4bf951ceaa90@linaro.org>
Date: Fri, 11 Dec 2026 09:51:18 +0000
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
Subject: Re: [PATCH 00/13] perf vendor events arm64: Update to latest json
 source
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, Leo Yan <leo.yan@arm.com>,
 John Garry <john.garry@linux.dev>, Mike Leach <mike.leach@arm.com>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
 <sashiko-outbox-261526@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-261526@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/12/2026 15:56, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 13-patch series:
> 
> - Patches 1, 2, 4, 5, 7, 8, and 13: no issues found.
> - Patch 3 ("perf vendor events arm64: Update N3 events and metrics"): 1
>    potential issue (1 Low)
> - Patch 6 ("perf vendor events arm64: Update N1 events and metrics"): 1
>    potential issue (1 Low)
> - Patch 9 ("perf vendor events arm64: Add C1-Nano events and met..."): 2
>    potential issues (1 Medium, 1 Low)
> - Patch 10 ("perf vendor events arm64: Add C1-Pro events and metrics"):
>    2 potential issues (1 Medium, 1 Low)
> - Patch 11 ("perf vendor events arm64: Add C1-Premium events and..."): 4
>    potential issues (4 Medium)
> - Patch 12 ("perf vendor events arm64: Add C1-Ultra events and me..."):
>    4 potential issues (4 Medium)
> 
> Detailed reviews have been sent as separate replies to patches 3, 6, and
> 9-12.
> 

Will try to get some of these fixed in the source data.

