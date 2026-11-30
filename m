Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060473;
	b=KKFNjbWZyjPLNMJZCXdGpkKvtY26VzUonKcgWX7SFIdlJEEIOHvHPtTW84V3QCwqhnRF
	 KMZQN0/MNK0WqN5ERjA4q8vl0Lrkx5/18TTpzPI/Krn/czu8v1l7hbiG+6GlIvaumtV+u
	 QOIyPU5tLx7rlGdMa8DE0bqM4mGJ0tSDWmL8LooeR6N/nrNoUwRZuafSwcnTFKpXs86np
	 OD+hX28Xxww7Q63ZlsMYkfvUX35VbxtsRa4SpIIQ//n9h3dLWgU31ixDv33Z6Fz+370SY
	 36z5ySZlGw9rKOoA+qWY+Bz1nTD6uoj19dxwyLyrlOsJbUfsbq+RWhvXa5oz8gTWBxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
	b=dQgq4ho0r0AxMA5hbwsVfCdFoj6ruVGea4VMgRwXfWvcS7L/sHXqpP6ppnt73PmoaSJ2
	 GA8nNXyOn952q0ahCsGKqKZkgMB01Psyq29ivjH+9Ur2tr4+xYmFmYUgV6Y8DfP7lyC8F
	 8jK0exNMAFkpdS+KvJZifA8VnL42qN4Npa1C3xG6Rs0flgkUZrBOgaWeodORtTZG3Kd35
	 CEwUFME934iWndRCFkX+mUNMHTGeLdqXR5A3ka1OJTm5qrblq0gZDbQEhBOxnqC4KPsFO
	 9OGRj5u4lM38mXKJ3hK/UVxO9FeN9PoMNb7h0O0j6MFeqj/3cRRRqMaLrNqVKkfrf3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWIMdw4Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E79606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E79606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWIMdw4Q
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so3970527b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:41:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060472; cv=none;
        d=google.com; s=arc-20260327;
        b=NleYERVXrJ9WMrE/GV3IRqJCsecKovjG+gwXJtQ/R0wyYM/76NVStFA+tbckF3iVLw
         ZE7gTHSOvEOhNInrYWW2A7K7gsFcLEBXD9HJIbDGOCV8IqNDLgkv4N0GQ8deah2HLqyM
         mSTcrlPhWJmOrwvJVlvoYrRCj0oA32wiR8JB4kxn+FU9fYKyCNVeXKXLlqXyHR3rrH3R
         qPa4DYG4cS9cy5f+XDUtWoFwqTLzsEn5B9+rhHMiqFFcZBmxm+lswAa1IA7CbmieGMR+
         QgPh/LgbhFV4zSXvkYzX1rqdBRORsqfMLeQK3yTVmQ2F7w08NOzeJvadNt1rOrgksqMH
         2z7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        fh=NlDdM7DDzem4ekS8+ue0EqRmwFXVBlJwScEjoBkapHI=;
        b=UTyzcDFd6RJgXBdRSThdNkZh6B3RLuz7I+tRjW/hAz9IrUxEAQOigO3Enb77Bo+mMg
         K5P9msaEjKcTCL0XG3QQYab1aOB/vS3tHh/szvmaE9QWwI1hmr4UepWhvz/hU0SeYOgF
         8Lhz4I06m6NxtWx8LhMY9NjddTkr56igSPXRalVSsFQGIj0v1IlOD4dulJpvYiPOblCb
         PllyoO/IFYWi0usgDADqqhibdXqn7Fbo12j5vH/4bCyNyNtomv1xcTDs+RwepjaVpmBg
         edUBYs4UY3JyhK17YPBMt8wttcyEQzcGrQ1vP8PXIwUUHwOo86CG1Ldvdy+lP+vS1HoL
         D6XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060472; x=1796665272; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        b=kWIMdw4QTiKW7m0ixBqZq386uhZ4Eexn6EfuT9SxM6eS7CUEfTOYJkZWewCHZnvqaM
         Z7ftwKTue+YfMzaRooYb40qVLId6H4awcuskptgY97vHowxqsqDWuYh3NnGFrGXdtyiS
         RxueGJLN9Mz89wgQw4pYCKD6OR/DD/qDLkTi5CTykaGxk2qOqeqQQh2WT8yd1AlukQI6
         oLMG4APlwoebwvZ9K2jQqDE5I+CqILy9CTLG0FP20rIAa7T6xDm0R/YSfJFpj8Jip/BO
         CK8CXFoq4lu00OOOIsyBKoC/FE6qT6BGCQ55gYoH5klpK8tf20hFFaVAMKHC8whpgSjL
         +J1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060472; x=1796665272;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+yuHUVKKb9tNYwkJViVKqfI8fytHJdIE/NtHzSc2KCI=;
        b=BOWn8JDmx0WyOL7Il4DEO6D3di+VpdBUKUBmQ3lvaV1/z91r5tA/ZhlTWkWm8uzGy5
         NuqTMNzstKn83XO7Dw63bziBQu36aV65T+cwPq7u/N7y20VRaF7r6mjfPw1rmCmyJynG
         AZdx1glN0GHgODO3nPQ7loKayIQbHovrRz9lm58CgbR6M79BODCKqFJ64ut2jIRM0O7D
         SGzzJz60t4v5tHB/a11KTXjk8cD/X/I0+t2K8l49soOboVSTdf9zrz3vTYVmnzeOFixo
         OcNWjqi5sdRDCWFymhZMIKCymvf+9jyakhAiqL11IWzuLgjAoiGGGPaKmTCf6bbezwSe
         eWpg==
X-Forwarded-Encrypted: i=1; AL+hErERU5bSdG/rNIHC8M1kcZ9qi27OZ8yhfq+x5TdQroInv3bOktIZPUF4PtXMoglclZ4IhDVkmjoQ9V0En6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z95Y9lvt0wQkW1Ho9p+psiGV0fXBwNAp7Mc68uiYqYdJiPsQOCj
	M7VFUsm65oXJBkP3vPm35+L6hn8HRqMPIFJpF11OHPjma/LdYGqAKdyBdrFag7j8ao3Ry+7rFSh
	RtztFsWZxvCpohCM25YmfaxhUPGdZERU=
X-Gm-Gg: AZFdTZf6DlAQm8X08D5Zu8tXWVjhJiO7w+TIhMz0a9iai1ndwrUrXh4wB3jhjsFRhWM
	rcWaOU9hnQZL5NjTnrN73wKIMH0hNR3p/nKtjthbVoT4UIY+t14Slr43hT7spD5UHhuyay3eG4C
	nml0umB22LrgRVNY7ivlXKF6JzKUSwxUsLZszTU3gX/l3xvf7ei/9aXMfAxOWSvQypIDEUWsabp
	BwlD9w+lTL5YJkRU5AFf1GIwQAXNtvw0KWHRqm3Cj47WVelfFnbSFS7ub8HG3H7upz2w5kksPDK
	gEChSKvoZ8u1vcyoLXY2HOEJckFzwsyUkOdcTbE+1MHglpdIXDe//xRPsKTLpBZCpOTkpiqwQ8u
	5Xitn0Ra+ok1V7Oc2dMx62VzEPqRgZPiFfMcDZVJRYpz+a9pGnc/0Xes97Jfc2mele5Ubo0uNT2
	/Ti2kRoa2paHIA1ytTWpEAXHu6k8FWfg==
X-Received: by 2002:a05:6808:250d:b0:572:f24f:c443 with SMTP id
 5614622812f47-57a056c81d6mr33652997b6e.8.1796060471992; Mon, 30 Nov 2026
 09:41:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-damon-preserve-region-age-v1-1-8701093ad356@gmail.com> <20261130155346.90801-1-sj@kernel.org>
In-Reply-To: <20261130155346.90801-1-sj@kernel.org>
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 1 Dec 2026 04:41:01 +1100
X-Gm-Features: Aa3M54rY3N_klmZwHdTeU7BE6rW59gqu2t1od9y2bXUlC6In0QGvBU24v0VeWcE
Message-ID: <CANOyQmFV+1XDcQhkXuSynXbmqUcnrBNvtRxheVLA_g=nXwUU+g@mail.gmail.com>
Subject: Re: [PATCH RFC] mm/damon/core: preserve region age differences during merging
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi SJ,
Thanks for your reply

On Tue, Dec 1, 2026 at 2:53 AM SJ Park <sj@kernel.org> wrote:
>
> On Mon, 30 Nov 2026 23:25:42 +1100 Aveline Noir <jm5905938@gmail.com> wrote:
>
> > DAMOS can split a region to fit the remaining quota and reset the age of
> > the part it acts on. If the two parts still have similar access
> > frequencies, a merge can bring the size-weighted age below the scheme's
> > minimum age and delay work on the untouched part.
>
> But it will eventually be processed.  In real time workload that runs for
> long time, I don't feel like this could be a real problem.
> >
> > On the first merge pass, keep adjacent regions separate if either has no
> > accesses and their ages differ by more than both ten aggregation
> > intervals and the younger region's age.
>
> To me, this feels like an arbitrary heuristic that made without clear
> reasoning.  I'm concerned about the complexity.

Hmm. I think you're right.

> > I'm not sure how this change would behave in production. I ran an
> > eight-range SQLite workload for 900 seconds per run with PADDR, a
> > 120-second minimum age, and THP=never.
>
> Do you mean you ran DAMOS_PAGEOUT?

Yep

> With only given information, I understand this patch can make DAMOS more
> aggressive.  Correct me if I'm wrong.  This result concerns me, since users
> might show more memory saving but also performance regression.
>
> >
> > So I then tried lower limits.
>
> What is the lower limits?  Lower minimum age?
It's the maximum number of regions.  The minimum age stayed at 120 seconds.
> I'm not sure from where "300" regions came out.

I tried a few limits in this particular setup, and 300 seemed to strike
a good balance here.

> I'm not clearly understanding what this means.  I understand you are saying
> the impact of this patch can be tuned, though.  I don't feel like it is a
> good justification for the complexity of this patch.
>
...
>
> To me, unfortunately, this looks like adding too much complecity for unclear
> benefit.

Thanks for your advice SJ :)
Your opinions are helpful. Looks like blocking merges based on age isn't a
good approach after all, and tuning doesn't seem to help much either...
Maybe I'll try something else then.

Thanks~
Aveline
