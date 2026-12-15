Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340874;
	b=BmdumZGS1xl01nLcYuuxm9dadpvJgIpI2HHwd61WhAumDt7NV50ncdg3jVTPokChcS8i
	 0DyZaDYvI1lfDBaS7sGuLea3eGb42ST/btDeN70drM/ONI8kkP1mkHRKzePm1zz8KvxeM
	 Fq5w69nxO1xbGNTNwJbnnIEvMy6qslYAygbOFRCBJKhpB7CWKb9yi1p4D6Fu0Bqs+W9Dz
	 O5jcMWm6GKA8pSCssXTe4PRR0BABW7EBbN3RXFw21XWsp5mSnjMVjjmY9Y3iX8erIHjmP
	 b/KMQXG0x0t4lGMdgVZf5yB3SyphJREzU3xSbkx4MuB1LShY0qlOxo1qN1ZOUtomNZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
	b=Z2l2nDlJlI+ilc4xa/wDxWTh3G+DsTSqCbY50vQHPQCr90HwL0o0WQzr+nWa90Zn1mRF
	 ZdawX59+4KUm45b+dUQdv1Up2uqAMvfpYA74mw2CwZQfYsLE7Mj4jmdvZKwc/B7KEwH5V
	 fqX9l4Ub56ganYtmgpysEZ8ciXiC+bzoAKJzgL0cQgdr+69jKsRjCpVdlb37lTNS1Riuf
	 id59M5auWlJpk5ONGrcHk/1gCxynVYpFhDzMY7ZgdGED4U255erzU0TdITghupC+T6Vmh
	 EZzHNPGjCcr/aCY9dJgRfb0mDgdeBOQ3iDyr5DcdSGtomClyq6Mx2JPAgukNAi1LhJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d8aMAC6+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF526606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF526606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d8aMAC6+
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so929205a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:21:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340872; cv=none;
        d=google.com; s=arc-20260327;
        b=ru1JEmtA2/Aq8YqETUtNk4pZPbVcEpcRuFb+Sn17wqwXhcnBie41+8zFSkfNx/ynN/
         qf63S6ee6XNrcDGHrYCXeWVwYDuimCyx4IUl82udqnezwRqWMB0V3WUSA17G27xkH+Y/
         ceCaUuYV3sbW16+1WzjIRW5rhDH8QylS/v5rjCAEHG4XtvFhsWyJpRGS6EfOuYlJ+zpX
         ebvU0F6Anbc7s694y/52Tl7/hiGg2S5BvciJqh6PlzL+9OTlcAnQrMjobZsXtkngn5oG
         AcKEjO+lMbNkhSrhcsYDgNjEo8yAF7wJ6XJ6fVDSGEAXuN2dy5P3tmD7yjEVNZXnHffe
         RFvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        fh=NZLEH0fHnP2nxr7ilHXpCCEYwBwdedtLR5dQ5WssvPA=;
        b=ODmhi49eW3fHnOyLoH8GnMYlMKyFykdWVaycyYbxlqqDpvnB7jQqv1QIzf/SLMTI8Y
         nYtSBkgyQm7SDwkz1lLuuLQNyybxP0lEdMnYWvDY29dtkzD3uTK6QmADaOGEXqWhCkf6
         V+cYNnbRjxpp/to8J7AOZjzgPpCHofq2Q2CtOBchsiq59B0HOB90nVMTJ+U5LE9uAtsa
         z3aMnafsXkNIQD3bGYhUClra1Nj/pT5WSZdiDH1x5V+dnitDyxSMWgiP5uwdaTFeorp3
         wZmjQiabU1+ZY+FRkGrzzPWeu2nLgRIpU5ATX6atcCyx8FQdf38ri57U2H5K3/H0gGOF
         j8OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340872; x=1797945672; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        b=d8aMAC6+L6CZ2ndtzVo8LrC5EMv2DstJYHUO2JuA0ekluGYyCVhWu+dGS6eZFlinwp
         R7ayGsR5z3QZ3wwsYhMb6mSOnoa6f3hnjnFckLUULW5OrYcXrjwAYlmIBGb16UH/3BVh
         tQiXjRdwlPlA8lTm+RHNlYhXY01mdL1/L2xIoFMKQ2GCAMjnSKqZC5hPvcBo5Z+5bmBl
         n0tvBHVETZZKCz4CodVtXcTDEmAenrqwt/sX6+VH/ARHMhWABR73A+w+50G8xIv2QMKj
         Ip0ZWs2LIDs6edo4QtaZrL02FgFhoZIGsUp5UMR/b8j9gWtjI09TBcTt3a/s7lsm7zwP
         oQOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340872; x=1797945672;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UcelHYti4vEtVDIxbqmlMFFQTAuNd+Jut/BlocYEQb4=;
        b=h/maVuQfsjjaZ9qVsKDlqmSNSa0LrBoXSw/4zGDadZo/qUVweGLtoyWfrlViKUNPTr
         gpKsR1niZ7hsR0mrDxKTCiK56q5AUE+uAgUovWyEswG2AzP3uXYGX5FI3vWOR7gZ/9tF
         BDepoRjGpBED7y72U6hiBzj0iAoX64gjxmll4dyiLO0pkCDnkv6GltGG41YgBAz7SyV0
         SJHpoboJLgisY25sfWTocVXZ6UG7cI90uMMZeQmAoZU8C5sGN4YIhdvNbtgDcEoDsiln
         0pP5jCqhUca7cLYRObtnlCAGnX2StR8sSdbGuyCInTgMygkC7oQV9mFkRTUTGMBOexCf
         HuOw==
X-Forwarded-Encrypted: i=1; AL+hErGXAUy0fJCxmu13pAmHZdSdzYX453JNk2WLM1F2L5pwYUPbSxuuQ+GFZyZhl6+olf4nQeGqxwiobMwrNnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuVZOQKBY1Eac8GkmZCsGTQJwLlIPWXopFzquWFBqJnFkEebSj
	+OCO3Esg9QdpKTv26PJTRiHwNZsWVLE1Pyq3eb8ZpG8MJcg4sq/yFO2tRoyNzE0py+0Jj/AAcPM
	7QyXI3yQ3sXCqyC0a/KdRIQ+HS1lmrw07rVWSn4BK0A==
X-Gm-Gg: AZFdTZfmCW1kxBJttzZuYu/IVJrp7b928tDTV7f9//V92XODzmrxiqpqwXVOqD9qUdy
	T7GX35Z1K/1tYfOhbbsH1jkuNSKSK6GfPcPbk9ndy7E3nQiaQup7Dk8qbf9IC7RUTpt1uMIJ0oN
	0o5W8DZkiBhY2JgWuIWSnfaxYEJ+NkA1/5ZMN1dBgYyr3xI9JBUbIOrDJEkYp2y5y9SRVd9GYr7
	7Z9GZ4o3qR+9Ls4Qe3G5IDzm74T5sIAiqL6oYz/st91mZv+vbUxaN57qK8dGQ15+Pxfj/cUArQI
	9RRPZpEfNqh5cQDIUc/cMcNogOB8wJ3XlwoVYfrkF0YXCYVPcwQRcHivxAy04ERE+n3xeXkTKdY
	hukx10fjEzDKGvCrnUbSr/e9rke6LJHbTnoTgu6f8zm2zH04ZrDxH7qviSUqfgiBADw4RZG9cfI
	zi8InDwkdNhPktCw==
X-Received: by 2002:a05:6402:c4d1:20b0:6bd:2ed4:d0fd with SMTP id
 4fb4d7f45d1cf-6c7fa4b8d76mr1051832a12.26.1797340872190; Tue, 15 Dec 2026
 05:21:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-15-vincent.guittot@linaro.org> <20261215112830.GH1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112830.GH1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:20:59 +0100
X-Gm-Features: Aa3M54p2VHsKMtyu_Q9jgZwXfnq0GqFn2wVtxUJ3eYq7OkwyL-EU9MRZZ0e6JNU
Message-ID: <CAKfTPtDC36_di-dOsiK20KcRJG4cp=oCXkZVx+fWq9+Z1byFJg@mail.gmail.com>
Subject: Re: [PATCH 14/20 v4] sched/core: Add rq flag to tick parameters
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:28, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:12PM +0100, Vincent Guittot wrote:
> > In order to force migration in tick, we need to unlock the rq
> >
>
> This is a bit sparse :-) Why do we want to go do this?

When a task is alone on a CPU and misplaced, like a misfit task, it
will never get a chance to be pushed during the scheduler callback.
Instead of waiting for a periodic load balance, we push the task
immediately. The other advantage for EAS case is that you don't set
overutlized that disable the EAS mode
