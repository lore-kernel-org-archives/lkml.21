Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.0.186.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953711;
	b=yELzuWhwSEdQ5Gvf9K+nyOppGBeJRZQgaRJ3BF5AnD89Q5QYK6a5zxZTx0uLdT742VF9
	 jqsmntkcljUZwJ0Ger2eCmAgD5raYvjELKQbluAkvUaIsarlC1EWQIhDf1BLXGHE3q86L
	 chRV9h7DXbEE3SzOttjFjkQPKXh2f5hEfxtZ2pG4X+4b73YUp/fxJ9b7vFjRE5R19iF2z
	 H3LIrbp3cSXAtQuFddgwot4QOlnqUNCy6/hR8YcHtCIpaARF31dJQt3L7KxYfkP5UDKlj
	 rqSy00b7xKBfKGQxfUUFe2T0GZKYpdFoKik0vCp4hFO0XdTKNz0XpN3R7pQOeoYoZXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953711;
	h=DMARC-Filter:DKIM-Signature:X-Thread-Info:x-xsSpam:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=juHH06reciELabSs/7EUbmaa5mD8qryQoc7m2Q8FyWU=;
	b=mGvPEI1WSaRkPW/YZgIhLhyvCHioJg5Rr1LCb7dsS0D36XJwz2/JgF7awqXy6mbBiw1+
	 iT/MgSS/3klxd8UFcJmSkb/Ph7IS0K7NncNl3UYt+UxMCffahEFZXPtUtQKNtpglHAoNT
	 t7I7qqzt/OwU+rU8i+r7x+uzSGO0Pvfyzgz4W/KF2SXuJzyj718sXH61k3muqiTFUN3B7
	 NIo3NpjMkVo5urnEdXhx7aqtX9CZPGlKrllDsfHBlHdDKwLfPu+XtDvPbzbq+hyCF9y2D
	 t80To24ds4ex+vNoGNnWB0yM6kVVIEkO2aYAxUUDbWUHft1mEoRjyHptjNxuCMyJs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nalramli.com;
	spf=pass smtp.mailfrom=email-od.com;
	dkim=pass header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=taHyYeIQ;
	arc=none smtp.remote-ip=142.0.186.134
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F11606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F11606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nalramli.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email-od.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=taHyYeIQ
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796953711; x=1799545711;
	h=content-transfer-encoding:content-type:in-reply-to:from:content-language:references:cc:to:subject:mime-version:date:message-id:x-thread-info:subject:to:from:cc:reply-to;
	bh=juHH06reciELabSs/7EUbmaa5mD8qryQoc7m2Q8FyWU=;
	b=taHyYeIQK3ixsup7/Pr8FMFUXJxgtbVwT9gsd67n1YcBYDAuKBk3Ih7qt/pVRpiRqYS3VOCktF3KqzWGX9gkBBXW/stToKT/AeVTRDZPALteTQl5fo+Y1w6ADPeywbnTmc0MTX0Qt9PX1NtlCT9/k+ubFfyXPw+fMYaOtDky91o=
X-Thread-Info: NDUwNC4xMi4zNWNhMzAwMDAyNzk4NzMubGludXgta2VybmVsPXZnZXIua2VybmVsLm9yZw==
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6IltdIn0=
Received: from [192.168.0.216] (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 2EF102CE04A4;
	Thu, 10 Dec 2026 20:48:20 -0500 (EST)
Message-ID: <e2b7d945-8325-4248-8c94-88a2f0ac8a05@nalramli.com>
Date: Thu, 10 Dec 2026 20:48:19 -0500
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
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, kees@kernel.org,
 acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org, shuah@kernel.org,
 oleg@redhat.com, elver@google.com, brauner@kernel.org, tglx@kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207025825.1253994-1-dev@nalramli.com>
 <20261207222109.2c2f9510f835a9840f11d3b6@linux-foundation.org>
Content-Language: en-US
From: "Nabil S. Alramli" <dev@nalramli.com>
In-Reply-To: <20261207222109.2c2f9510f835a9840f11d3b6@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 01:21, Andrew Morton wrote:

Thank you for your comments.

> There are obvious DoS issues with permitting unprivileged userspace to
> do this, presumably solvable by observing RLIMIT_MEMLOCK.

Good point, I can put some safeguards into this system.

> But isn't the simple answer to mmap the pagecache, mlock it then go to
> sleep?
>
> Turns out, there's an app for that ;)
>
> 	apt install -y vmtouch
> 	vmtouch -h

But this patch provides a way for a userspace application to make the
request directly from the kernel, without having to install a separate
tool to manage the pagecache. The application already knows the file
offset and size that it wants to pin, so wouldn't it be trivial to just
call fadvise with the new hint?

