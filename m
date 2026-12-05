Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484689;
	b=agWEeT6TLpCQcUNBJENNfKWvxG79788wSYsOpsEcs93BwjWZE77njJNCihOJ5TK6Yln6
	 wtuf3bmvTUIQFX2W/0t33+uX4PbE9tuvizPE+php6BYlY3W2okCTeUvIR07/HBkgpzn4K
	 xoHObMZKhN8uT+4FvLRktekWDXaPhkUNnVgFMwbVXZA5Cbw9RqIMtUfxFnzMVt7imd1lP
	 rdKvxjD00ZcTRtmhC9CB8E21y5fHeImDoqocuk/6P/5df79VofUQekoVR7WLKy0iWaTLK
	 fGvKWMUDXj1W1TUd9aRJJjEBpbnCSk7vzOxb18fGS3A7LXrR7NMvzxx4NNPGDta4o7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484689;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLhnrxydd7FfgTxhwVKg/TeNPAckszlGDm7HEWMH/cw=;
	b=SbAHXPBvJs6+W3ElntFYw837lBBSuXKhLnqGi/LuLejiJpvcgtuYLt1kV8WHVHw37+A5
	 g8AbpbJu1GdFmoACXx8UgDgUP+t4moTRTD8+dHJSo0G31Tx16600sx17a8WheaCXMLZUk
	 fEK4HYXbcOVAGqRrM3LPgzJhtGEkXzVdDVXSimbmHW03Qae3jkurY+x9fxDUthM+IziTG
	 CGRUHouTe6mU+oFv2Wco69dEmb1uExm6eiref3uNUUz0ZbyP41Wlr0Quqj8U9Bhq0Qgzn
	 d0xq+Tv2Zs1WYv6bq9+fe19kwyRRZ3LbfIYy701VnTdrPdT+yhn3pwTyibITL322QTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DjtsLEcq;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECA1606A332
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECA1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DjtsLEcq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sLhnrxydd7FfgTxhwVKg/TeNPAckszlGDm7HEWMH/cw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796484686; v=1; x=1797089486;
 b=DjtsLEcqtftGb3rguQ6j4KcjcruAdMnhxYp4bLMEPUyPH15cn5FEgVHxPxNgPsITUadtzKHK
 2ibbH72ju97m5NqZffRDmWEFPokTL9dzLR/28ivDdn4wm8ODjbiAlRYR+HYd1mEEKH1rQPYBjdB
 cruBm4brP8J0oOfC4dm3NsmM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id efd073cd7e9ffcb6;
	Sat, 05 Dec 2026 15:31:26 +0000
X-Mizu-Trace-ID: efd073cd7e9ffcb6
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf/core: Skip cgroup attach IPIs while perf_sched_events is disabled
Date: Sat,  5 Dec 2026 10:31:17 -0500
Message-ID: <20261205153117.3127363-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261121-feat-perf-cgroup-attach-ipi-v1-1-a0e6d3cce8d1@linux.dev>
References: <20261121-feat-perf-cgroup-attach-ipi-v1-1-a0e6d3cce8d1@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Peter, Namhyung,

Gentle ping on this one. It still applies to tip/perf/core
(f038e449d984). Any comments?

Thanks,
Qiliang
