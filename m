Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865404;
	b=1d/zG2MK+mTxPYJQ1lKikNA/3/cgFOfRaLQ+kkncGLxlelCRtL1ZosgFALU9JsOE9W50
	 NTAD4xkXxqPeFIow0SD+E9+Mve2K10ESljkq6wgVY9Clc1bnaSUx131wDzMb65SkNFEGs
	 3KJ5fZoYtOje35l8dicnK/Ix1a3rKH6xHSc8d8qQK7v0oiQKMX8ndZuiAecwBqHVhxj3i
	 BoZEoyWmcrhHvGZGu3j7HL1m0MpYgnqhuVPmZRQmb5lAI5MN3d078BcpaY3U7Y+zqSa4E
	 ctUsxWec1TBpzEbmrkvxnseoUbmXADqv/WyTwBHzGTFDFYaG0OqFuL5IH2qVutDLAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=;
	b=Sb/Tzbrd6s8eKlSDERVOz4AYGQTROK68teBwQh00DqAHkwTgsb35/Fe0brjRzGgBPQpW
	 gLQpUnou22G+I40bTKvdpftjjhzxiGbX6PsjsPy/AOZsPQoSFQDlDuLidaZDuKj4k2Zoi
	 J2bChAsun1Tap2/+uTDkPVVIWb7cWXUv0kyFAGv5XNhIJji5HLqPlYxQBATis7giIEt2W
	 k99a0GkCfoQcWu3auKA0xlVCXUA9m+Vgxrhn+E9WUtYq7oKXNR7RH8ZktMS8E92VDzUdc
	 lYia3bdsiOC5/Y76/fB/70ATScZn6N2QhLC+hoNZxY52RB/KQdeIOgTC8VNgUVEcBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dYEfc2uP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDD9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dYEfc2uP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so6277375e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865402; x=1798470202; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=;
        b=dYEfc2uPhAPs+4egsbvHfFJITpVE5DC8ZUDDEjE8HC/83JG4RY1IiA3jcuPfd1xouN
         Puj6mTD25Z71wEfVDPxUUyagV4z+2rMKgmtmzzymAa2WN3QxqD37flJWTYwO6lumMdx8
         lxuOKruJq9N9BTlDZIvAI9pftCksfjOidPllA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865402; x=1798470202;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=958HmutWpf4bNZgwy/w3nuSW1miWrAGq3wpnIQJaw8M=;
        b=xi/GT6oA792POp15nDwUYkng2w7iSroGUAHqGDhVUScHb7VKXXQGztvvOYniN4R+un
         lpzQOnN+e4O2q52KRzlQZdRqcYxeZ/1fBCQuLwybDNwpUq1Xuzll4kdMQPOyNU7clwhZ
         mHX090DgSRjMGFxawDWaTnIPh/b88XeqhwmOEmnPHOJQMXlLZT0iESLYs89hXqI/qmUH
         CoX8Rl/aMxbUJTgF6Q3meMujNbGq4IXw3aat8dJrGkhdOEg6zOupRoOGuMF/vqJhTGU3
         yfgJzEW5WPeNePW/Q/C0/tLpxdWcd/xi+6zLInTZ5iO+aZJFuIbhO+hmywLEptnr0+8X
         Vfdw==
X-Forwarded-Encrypted: i=1; AL+hErHlLkqFm9v/foaK1mpGwo96S4kzojXLOyg8MolsGBasKZKqC0VedmKwk+He2AwdWEWZAObaCqUfNoEMxt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWDyDo1LbniGLBq+F+3qDfCaEK3izE4jQg+xqvlPvll+VcjuiH
	1JIR9peEqSrHJGsRhv8lKsDt6qdNa48f9VX/EVTlFYm8zdNqJja4ehI1R185wc8FiWVP/iMd02Q
	+8xu0L8M=
X-Gm-Gg: AZFdTZe45ZC7KpE59E2ilmsdFQDceokhLupS8/uyLcyTeQS+tp8SUnS1VtCpdwkbteR
	bI+F8BujdnkPGAOzuRxf1h1+4/lfq4Mg0nJDujfYub38T+ukbBA3yBwHQVG038VTwpO5yj/SZBl
	kkXkzjln6j6b0BgvQLm2dLNhja+SPLTTvd9dEbbJj6vDXFS7nGS7wQRqG0YFksa1mx1VKUHXbiT
	JhEv608od2K/w254SUl9vafHwAvVIKvmrhUSCUP3lTQKAQU5AK+JMAQYau+WjauUH8SxWrQZkdw
	DdsaSPhxf7jbpnjK0ouAeYGMtrMfzqkkLB77GWG1yNNnKsHnE1Pl8M4vcod27lRQQZNwq2W+USC
	rpZ7W3HwqH88BpjhBV8FOOf573SdI16QhDJr55WZ9zHLmSu22mdl/ZO7ZvT0ClPSmniieLaa/jZ
	E7GUH/CwszGyWCiq3TBRDzBEMYkCKLnrKPfhN0VWjsP7UGKJ2o7AREKJO67Dv2UtiZ7SPWSwHDl
	yqtCd5FsoT/EPw1wwH3yiPyYSxH3M4YW2vkM/iXoDhHQlsGRKd8iWkzjDp7R9e3a1pBUv/CJaOT
	DHgRj6L4vLuyCSvIlFYSMJfHjExLOUHkVJM8zaqA6sJLEPxm2tvDCRW8FUAHRzTLwOvqXfV5LO+
	tlM3QYj6Px272ONlN7iieZT8finxC/CFWacal7ITpEd8+GU1+R6M6QySVypUbUMpaghVnBCJ5Cy
	CzfnCMfEMmRloV8BvGynElLp4Ce7Map7NaqzVtL0P3kJ5I1TF+fM6ZxQo2exGMzobT/nyJ8L/4T
	lcT2tdvYA==
X-Received: by 2002:a05:600c:3acb:b0:4bd:c1f8:d00 with SMTP id 5b1f17b1804b1-4bdc1f80e5dmr58386755e9.26.1797865402518;
        Mon, 21 Dec 2026 07:03:22 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm63618125e9.13.2026.12.21.07.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:03:21 -0800 (PST)
Date: Mon, 21 Dec 2026 15:03:19 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Mukesh Pilaniya <mpilaniy@redhat.com>, kexec@lists.infradead.org,
	kernel-team@meta.com
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
Message-ID: <ayk_t3nJwXeXdOU1@chrisdown.name>
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
 <ayPp0TtJqktNFyEa@kernel.org>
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
In-Reply-To: <ayPp0TtJqktNFyEa@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Thanks for the review!

Mike Rapoport writes:
>I don't like this.
>I really hope we can hide these details inside memblock.c.

Fair enough :-) I'll keep all of it inside memblock.c for v2.

>As I said in another thread, I'm not sure calc_nr_kernel_pages() should
>rely on for_each_free_mem_range() at all.

Makes sense. That hunk is only there so that the hash tables don't come
out smaller on a KHO boot, so if your cleanup gets rid of the memblock
scan then it can just be dropped.

I'll send v2 after the merge window.

Thanks!

Chris
