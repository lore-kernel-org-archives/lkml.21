Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636742;
	b=yiC0fCnRmX66fKJuO7xBCjvNvjb+Va1ZrphryJ1odd2OaOlJ92TEhzfgeiCc6NW4IRcH
	 c9Usso2x/E9+O3WAXQNfH072poAUq2xQ/JxGI8SrM/RWavjZX2fqj/4uaHHfugGj1JxrZ
	 TRTuJrECJcnT3dtNJ7rd1LG7/QRHNFyvjCdm08k4nGX9zF5d5YgAyCcoIZ9W9ox0htHGX
	 GcDWkbBNQx5ZmsTCGWmK9E4io3KzI17WUZVeizcvg8yDas7c/tXtE+iyB1bJLdVBC72Ok
	 O7ZW/jdaWqkXpYvGYmOZs/voEzsUjdtTFgqldyFUSek2f/Z/2c//kOF+pIGitm+WspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
	b=3xgApMjgclMReG0y+xWAgDlXg5z7l1ia9IYK6AHahU302QXJSUFBTPotGeXi37AMZDQ3
	 BHedtDZTmbzkdAvyCLK/YdMsfODuvt8VFEnzGE9hOQJaIg/4gY1LsGHAkILZUgJHeSF1i
	 twpL6qNkh8YXe2opM9NbvnrdrrfiVVb9VxObsTvkgUXFG0HOb0VVwFGt6LMjQfdWF/9Vo
	 6+xsY21Ckkz1ak/TfwxSU6uZt7l7ZDtGJb6EzdAC0xYVmCLNe7UOiEO3DfHNe1M2kF23L
	 ebDZ53IcmLsj3xIPAUwHgSth9UMcct7dY7U+jwx1RX8h6U+SCWiTFn4Tj5Jk2drMvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Iz07Z7IN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6CB606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Iz07Z7IN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so48522095e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798636741; x=1799241541; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
        b=Iz07Z7INFmfyLSvC7WTnuwl2p7Sko0b+DqmNbYWRXJp1j7701EVjmh4/amanR3Rame
         wLzbDsDb7EFdTzivqq3A6mB2VfrcoDb8hHxPKBRcCwiBar9sxZNhYkJQOC/ob/a2BTFq
         0zkA/TFOuuhBkBeZ8PmoLIIwmIBKnPtgvM75emGDmvCYlojWHKa+rIghaCFLEHEL3FXY
         UBYYwSTvig+gF6ueEgzTRLsWx7OrFpR9FXp3rqe8ZziqQm/KZtmWKow96aBCjRmzQPPd
         0+hlHs8Nf5k+bdKOKC85U8n5AbtOvAonO7j7AmXnJzh6kYOKQJCw4oo/xqqkwbcCJ0w0
         OJyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636741; x=1799241541;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+555gAHwE4ANPG4T7MjGkY+eH9yB1s+m7lIoM1NYRkE=;
        b=r463vhTBrbBap0seiBUU3poBWFzpRjSyjzftbJXBLXs1W+mxg6LdvwRQXvbgMYTNtg
         t5uY46EgiDGTjhPqnOzRKF0DLwpPe2ydlQPR3MDZ7m6V6byG4cLCqpIElF7DxPe+6TUR
         KGE11Mq6F18WeF61ZcbEHdxS6ESZplkyJa0lYm6iR4zyyoqiFIwsaE6LU49OaAJDabrv
         veFxgu/xb7z6hwdOXwBgChuEhAugbFi/sp9Z1DZyHCmxv0eluKuhiXJgSJk0zktbEaJK
         ZBkSv6lBl03KicTZfL29ED37NPL4UzvfD/0xerkz1vQHXsmpGKTwR4g6MQ2vgly4NTJT
         5Zaw==
X-Forwarded-Encrypted: i=1; AL+hErFy4EhZrJBHQCbh8APg5qh4sl4cdyTRrghyPZfD0oX1igIQhEKF14NxX6aa/iLr7vPnponjO3lEPam3ibk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYEwYja2731liIb3wSwTyleFAGRwbZLBQXWntnfFj6EE93SyoO
	bRDwamdIwELk6FtVtFQqE9ma3rOI/+qIoxeGJGKaGoQvwnIk6hdKyxb4po+nhckuDf4=
X-Gm-Gg: AZFdTZcZ58RnaBgKJNiwTW5yJSmzsOCOxq0h88VKzClqAdxk96T0hBlwO0gmYH7nlBX
	z5wiMMo8oelO1FAlGHfBuuPgUERBxnrR+FnjJ36wK93JMBF2ROykGSUjUPSfDHHhHEnkcxRRswR
	InBkcdYAWb9WzAGwUWRs1qhCvjtG/cT4aiMEgWeZRLCfT7eUgyu3IEhsjUtZ8fxReQsNwpNZ1Zm
	GZbGjd/59dFa6HJ6M3OOfaLWmHw58+2AlY6tOIH3X5rP+/YDgJBbeeVM25OAVbq1XvPnbZyaYs/
	90OFfas+7ScNcwhemdOyi450Tk8Qsbp9SSsmRrDk0HhjS16F/D1le7ru9Hhcx4/dflMHuhw5Fti
	bmnwnnOez7l+76eLLx4mrZ5/tKHsl/iG9EcZLTZZruSlL+yasOZo6a0xLjBnPhvE6Rj/YSoZ953
	xQ5vD7NBTqWup1GOstIybQp2t0nykVvQEwJo+1T/6yBp5l9/toiBzaQPYFK9gPx5FAVbcVP31rC
	eJawSiPXXRpEjGOm5bF7YVZsuZ9KxYfkoxIcj9ubPwfPAm0Tg5Ypt0YesfH5ebZ7ZSJ4zGldsFH
	cAZ8bU0fqhGckWzIL5Sl7mdKxvxf/9blYfGubLBxBKpgBKK1RxSQloqCV9Qz5A==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr432898125e9.19.1798636740858;
        Wed, 30 Dec 2026 05:19:00 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm838260235e9.3.2026.12.30.05.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:00 -0800 (PST)
Date: Wed, 30 Dec 2026 14:18:59 +0100
From: Michal Hocko <mhocko@suse.com>
To: Alassane Ndoye <aloutndoye.an@gmail.com>
Cc: akpm@linux-foundation.org, rientjes@google.com, shakeel.butt@linux.dev,
	hannes@cmpxchg.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed
 charge
Message-ID: <azUEw5NZhLbVx9t8@tiehlicka>
References: <azTn6LM9GN9YkXrs@tiehlicka>
 <20261230113115.90043-1-aloutndoye.an@gmail.com>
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
In-Reply-To: <20261230113115.90043-1-aloutndoye.an@gmail.com>

On Wed 30-12-26 11:31:15, Alassane Ndoye wrote:
> On Wed 30-12-26 12:15:52, Michal Hocko wrote:
> > There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
> > currently waiting to be merged later this release cycle.
> 
> Thanks, I missed that one.
> 
> > The real question is whether this represents any
> > sensible workload and thus whether this is really worth fixing.
> 
> Not that I know of. The Launchpad report is a manual setup. The closest
> I found is an old OpenShift bug [1], with conmon and runc both
> unkillable in a tiny pod. It was closed as NOTABUG.

OK, this is a useful information and leans towards wontfix here as well.

> The spinning does hurt other cgroups though. Time for a killable task in
> a different memcg to hit its 10M limit and get killed (median of 25,
> 2 CPU arm64 VM):
> 
>   no stuck tasks             7.5 ms
>   8 stuck tasks             52.2 ms
>   8 stuck tasks, patched    10.4 ms
> 
> Probably oom_lock contention, I haven't profiled it.
> 
> > All that being said I would rather move the sleep to out_of_memory to
> > catch all callers.
> 
> That would sleep under oom_lock. I gave it a try and the test above goes
> to 1107 ms, because OOM handling in every other memcg waits behind the
> sleeper. 9bfe5ded054b ("mm, oom: remove sleep from under oom_lock")
> removed something similar.
> 
> Sleeping in mem_cgroup_out_of_memory() after the unlock avoids that
> (8.3 ms), but the caller can still hold other locks, e.g. the inode lock
> for a shmem write.

You are right. That would have been a better option.

> I am also not sure the other callers need it. A tmpfs write() gets
> ENOMEM and a read() into an unpopulated buffer gets EFAULT, one oom event
> each, and that's it. Only the user #PF keeps retrying. So I would keep
> it in pagefault_out_of_memory(), unless I am missing a caller.

Valid point.

> > The warning is not particularly useful here. I think we should drop it
> 
> I can send a patch for that. It probably makes sense with or without the
> sleep?

Yes it does. Let's go with removal.

> > As already said I would leave this alone unless this is
> > a practical problem to solve.
> 
> Fair enough. If the impact on other cgroups doesn't justify it, I'll drop
> the throttling and only send the warning removal.
> 
> [1] https://bugzilla.redhat.com/show_bug.cgi?id=2002873
> 
> Thanks!
> Alassane

Thanks!

-- 
Michal Hocko
SUSE Labs
