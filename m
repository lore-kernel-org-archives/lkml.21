Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131005;
	b=jdIh8e13b8qXqaYYAkZi/+jvVvl1ELCRjK9xY0Quu205tJhN8nworX2UVYqM7QrIDz8v
	 G2frObZWU+BkoJWWoONjiu0NPMx1Jbiu5wXbG76B6AmxCPwwFl41nxMEefdyE9y/0Ik/4
	 og8qZp1kj1EkHF+luIkwboDHDnjcPZU1WNTL7nhE2NW5E+dH7Rf5xTt/LSPC2OdZZ9K1M
	 u6/FZvqZGwmXqSHWKAV8EFTKSbpuEhkRA3vdchjQl6d9TVhT9pWGAzWODQx6SJLjx/9mh
	 Bvjqe+SxnaHQzAuZnyO7c7mppxH7dSPAihYTfTEMwDoKlyqj0rbxnXqJO42fK2yNg0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
	b=AZlAJxIbgMxLtGyQKCvr6aaEr9doEoCr77/kLOabkZP+Q3pY7K9GdGfJmEtPjKlrioLr
	 OjiST6tm12Bo2e2feqw6i+qZLlWYRq/WZd0RYakAuf23txAwdG9HHmSKooqiVqlb2WXYe
	 A0ZJFJsel3dqdKpYdkokkKkT7clwjbSP6oj2QvygLpgcwuJi+z1uQvLpQI2JCC/wzOTCJ
	 XhmLWGRGslGMHE4kvybrsf/Jbq7khzxprrkl640CkxnITfjz4idJS/jC8abD9gh1V8rP+
	 B5V9q4McDPoLcAVsmtfbtibOVO8nsQDQmiqLXZQoa4vyaLSH7IF8wIH8p8FWeo1kSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="gBx/laSN";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0C1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gBx/laSN
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso21251725e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798131003; x=1798735803; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=gBx/laSNGImS/l0JMLm2V1qWxuFHnS+42qChXXjNw0FmLNM3ULH3BnxAAZUZCg8LNW
         NGYzUm2d6mRvpluuNkp6y43TVaHQY8xyLmOAdEsGytWlHxKgN9wcD4RhtyJpbNX4rCw7
         ZqJ9gJSIK7d+GBQXN8RdgizCiVXtEUWE9fzfY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131003; x=1798735803;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=GMOJaEPBH4DpZdn5HEy7T3HWUnI/kttpDzHJlTHbKLlKy+azbj/+WSlDRx6nZeRCOE
         ylAVe3dYaJ6OBl08+40QY55G3KT+hAENite2geyD1ZeIf/vts9XZ7lTIKzUU1yYHl9zD
         sllozU/QWhOGrFhb/RBrJarfQyIMgxyjZkKwZCeAjRdB9QWQDxf4oy51X9OfoKIWOEHm
         p56P4JiRriC9iDCvcu2BgT0kBOp+Ck+PIMfV+DhTQatrh6xkzP21jgzWWjY6RRLzYe79
         HZBxgyL4s+9qWNYS00B/zur1jy2uM9+Nq36VDrMamBG8xWGi6ySme/qWAvcvErYZ3xFR
         CJDQ==
X-Forwarded-Encrypted: i=1; AL+hErHNT42ubc+Wfrd3VyKAu8feHRDYdq2pSrGzdn1uaW9PQS3BKS7bwlp3IPzto7bGlp6e514AmY6ufo8TAfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/RubsBcB2iDodyB6pmD/n3WU/jbe8E7dvjss2eHKHLHnVjgxY
	fEdOcYpkME5egAmLWt5WYrphJEQqUjOliZ1h4MsQdw6b7b5irXvrEOy2b+w+4jVwd2g=
X-Gm-Gg: AZFdTZcka+J5rvKwSU9kAoIdOQ+AG+fQ28vXRehs0XrZH8bOC/5OsWtRcbUCk8rivDZ
	6LEk2vJjDAfEvdVTsXystVmV2ZZU+hYrmmPmIkldcOUKLpCAKMlf6Ohf62fU06TlIFHGU5pO6St
	HQFOvEhyKh/ZtbqezUUQGLrRZv8GNwuzZUkojHrSuFuw4lZuV8hrFTJBtbOPrGaTy1NSBBcKgRk
	SMIEKyfff03W0HF1DL6dKOa/zaG4chHHJXgKAGC/MVwW5m5Zf5Sejny7pobYv2n/OBFk788o4II
	I9hUCpt12Rrd0X8KWtQEjeopohJqpRe3TyP20oCuA89MX635no53w+mqaJpd9HdNQ8X75PtJPgX
	XOAvi+oWhXMg61kiCyFmYeTsbO16nIrkgjBmTmPySbWciY0AAzUBwfkfaR0VVZr/itDU5L0uDpC
	whh9YsxYHjAkNzFijlQ59s896Y3REfTvNoOCEhLpoooZBGtyXX/qbVn4vakXBh89Whw1s1tPMsz
	du7vyAz1tQbPkkcnZWItjbhchRMdEyN5TYDGydhINi57K7ZBLFGK6MiXkEMiovUjc1AJuk5/ABm
	+anxfKVnf0IhanFg3URvSyJw4FoW22KqmH4tlPmowQbearbdesh8NiAZ0UhHSEiMFJaGfun7Unu
	VLUyRPTA3l1ydGTyKscoNE/zg5C/IRFEmrpp/eS1eky+7C1KXSpNq35ZcXpw9QgQ0dgKShPP8hz
	1nyzr92s2WLscCYokhywj3D7CQMPt1DjoQhKBhnSxAF6qMY3khVFiTPglC82AuGgATftn9jlRY+
	UDE3iJOfToR
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr167994205e9.34.1798131002176;
        Thu, 24 Dec 2026 08:50:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a06::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm289294025e9.10.2026.12.24.08.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:50:01 -0800 (PST)
Date: Thu, 24 Dec 2026 16:49:58 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ay1NNuagU6l4kpw3@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <ay0M5s-LZdaBjXSP@kernel.org>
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
In-Reply-To: <ay0M5s-LZdaBjXSP@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>Nit: in this patch the struct name reads a bit off :)
>And even after the next patch actually adds stats, it's still somewhat
>misleading because it mixes state and stats.

Fair point :-) I'll rename it to struct luo_incoming in v4, so the users
become luo_incoming.state, luo_incoming.files.failed and so on.

Happy holidays!

Chris
