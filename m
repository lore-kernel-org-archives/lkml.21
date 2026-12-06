Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571607;
	b=GasT64fJlvQs9/XyuvK1o57dgdOl1R7Q5vjCm0ELFwAtT1YWr+iIuA8xShnT/07HJOCA
	 UIFxWDdH0eHKb+0RST0hqhEjzrS5V6CcoTtSPO4g1ZjxyZradXNvNtuTJLPDEd53yUmGI
	 CpNyklYCXrqo36p8pEMAW1AZRkzEmMOBZq4+mrLUvgZC5KAYaV0prXidX1wo09vsZBV7f
	 Czd8WLyMmgKIgX/6Mir14zTq17HSNdAma6lKUOampGuGemlo9uigRQsGC5B1xXMMq/iba
	 ZUdmgZbV/eeSk9q20T10ktIuLEec4a0tupLDEF+j73KOl6SfN0W4e9Z5/rL2DfRG9gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
	b=4vO7qC4QJZft9zGJ2LoVaHb+ZSkpXw6PwDegcjk8TptQkgBQI+IbF9jkPtUBmxcx4vpu
	 exAOcef11zVS82tCx0YejiRPcWednWtBlrHnHvYmIlOZkl7Xc1l4/qncmgj7KoV1jaOBn
	 VvEVc7zkjWTl3sy0o0bj2kSLZVadInQYRD9ZUXpZf78soT3EUsa0+VN12UJstdprydmk0
	 R1Fcr2mgTFwuxrjhAY8BD7wnrG+w4fp2cl1NgJPNYvQPWXy8Aa2daqQUMXAcrOyanDuyN
	 6ByDg1Yh0MQwlxcrgo9e/xAfpHDCksq9AIi0HiYMdq3LJhjBj1x1s6k4hqmeGzTGZ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=j603QwZH;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF61606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF61606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=j603QwZH
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db23d8892so2328897d50.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796571605; x=1797176405; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
        b=j603QwZH4lPxh/ugFgXKAJufgYNyyTtHxYvnN9Bm3TMu928nL5WynL1tQRoY5uB4nX
         f6jccU7Q8dkdcdJ8zInXpnE6He8857C3dgECJ3tWPUdQmfby61xW66uoUK0eg97dpUo8
         t+xMXxlhBzf7Bmz1RNf8MeY3hTZRrAEwp5bY2tX/3R65F0y2xvzzlUFDZ4W5/w1HIfdt
         h1/4qi+YqkCWVXevlYgyP/TTNzDs59ylwh+Bslp+Q8Xu+NqPtupBG4boBSb7PSSUwws0
         kUpX2alHkT9vnsRX+1tdtPWW4CJCApCq8LbNYUZ23qC0TDl1DGZhU6vnSfXjU4MuqFwW
         ev7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571605; x=1797176405;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
        b=A+s+acVOMhluO7AfQ02LpSr1ZZbo5JVzZjTKyL52QymVQvaaOiqIpaieG0rQKUEVYI
         0XZp7k/xajWzXJ0VBs1JpAuHjGYCUSc/xxzmB005AAyaWn4lF6+YHMaxfay96tViBNlH
         x75ifZ+7P4kYADVHEuULQ3zbVILnqMu3jj3GCi2fX3nTPVDL2x/xqLE3WgHkm+FDPPyr
         PYIYOhbYsqXoPLDCReZ9kGPvwnJglYIrQa0Gn5FPhErmzeIXiLm84LDc0mszyUugZxA1
         AGCvtVGfrOvLTlktARXqDqHtoccfY0K70NRrxfbEkb8EYumxIy+SxqCGVgZ89BdJScBE
         /tDg==
X-Forwarded-Encrypted: i=1; AL+hErEWFP2YvpW39ZkqQXAD+uoH13tpWz3LGiB7H9WyhVvlRcHgc6SXtnoBT/3GLoIfc1DQ1dCbajM4uwSV8LY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoaWrGcWJ1yA1MwhrT5UeV62ELYCAwg1bW406qVRMEEvznmLMD
	y7dEXMKoytvv8pkNcBCo131IOXYdiDIYGPRW2XtHieXVUHBXZbpw9cCYKsB9px6QqXw=
X-Gm-Gg: AZFdTZeUtTVb/oKhX1uISLrQxEWnIH6RB8ZmDzLvyTLqaJ8T2tSls0jN0m+ObuWdllm
	apH9VgJabx4L/ZbaTRLPPoS2SQ6P1amogT3V7w3Ezh1RbFpvLjImuqk7OGkL3al8i3Dk2sg+E4j
	S/JaceE+XXCr9/ecNd2f7o7eTV/K65XXX4M0jITL3DC84G68gxUiTYkqwTm8/2nqEk1WttLtafY
	u7da350qFJ7abLF+ugCNv5uQPF1YzQOBJnMqQ7Z6pvrjEXDgoYneah3Ncime7EO6ElHkaqRBy2k
	+wiXg8pmFgIL5z1bAMxrU926ucwD30z6pKPe9ucieQE9lHtfakkznl7W9sAqFrRgNKxviC9+XlE
	+Qnc1Ts8g8HGL6G+RUpfGZIlUWKK6TnQCPMAO6iCQ8aovnxlbx2B4lfSaqpzE/dDGUWyTp+2Fbu
	42HUoXxSnnVQcOlDY+7runRUjJKi5Y/NITx9pgM1lItZ4sATsaPq5Qc0epqcg4tffmvrIaagVe5
	qldd+6qFKeZGavs7sfogs9HMP2lD+vGBdcuf6Ko9d4UVrcSccmj4v79lm1K/ssx5o0IhuBbIS/V
	ulwqEVHyD94LWPRGc9Ygs8z4cg==
X-Received: by 2002:a05:690e:144c:b0:67d:c1b2:3e3b with SMTP id 956f58d0204a3-67f6a3c2ebbmr5609876d50.1.1796571604805;
        Sun, 06 Dec 2026 07:40:04 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm3584794d50.8.2026.12.06.07.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:40:04 -0800 (PST)
Date: Sun, 6 Dec 2026 10:40:03 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 1/2] MAINTAINERS: add myself as reviewer for the page
 allocator
Message-ID: <axWB03jppnIXlr1F@cmpxchg.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>

On Tue, Dec 01, 2026 at 04:04:18PM +0000, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

\o/

Acked-by: Johannes Weiner <hannes@cmpxchg.org>
