Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718680;
	b=TGWIuEl0H1l0SH0CzSjCUJuvxjOgYF9wi4cE9kdo9K1W2DL6cDNX5MCWimj5K9S3hcvA
	 0vCt8EMxog+SLmfJyXaU0qwm63Ad842I29B0R7kU6NbgyTBr4wHAtRHjM0hKhlNxAfv2D
	 WPi3b+8GxcbHJF283Agez80tt3n0n3vBikkEHbiPFdVSs7M+Swu88Gjwm7EgxKpTB5skc
	 YZ7eZ7OJSRL/JSLbnbBiRDg78oNS52TW1mZNKmfazmMkgNcfQWdPyM8guQIDOPfJ2CpGT
	 Gx74z9GKiQuDEBmsCY1e4/suK2no9qzGdkQ6zqmIpUybt3xYCpaUNyr3yqrwux5bBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718680;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9RtZLeydmEjSqThcrXCvMH9/7AHBJC993G7oKN4BGCA=;
	b=YPR352X5YdZHVLRXeXAtEiqRaMORtvuQkZslvnkd/IGbe00hIcj1iQN0OIHgJ4AJSfFU
	 PzzBU8cwLkQMF1Zezwll32LX7AeL2QLvt3PJVN9EoSZ/N7AJmhZKmJI/6ivSQBNKfKKJP
	 C+hBI+sRNOgh8/Lzb8rx6wCgNjkk2/KNnikg0ffnIRKdKnz5PG6UOUAtXXxThPgAaUb4o
	 3jogf7jH91FRJJZ5gn7L3Nj6okbitDwJ0fSicNSxXZMzv9veVnRr1/ZaPGmXz6NUuS4SZ
	 0Y1zfnWtTMcibYELvB/AuMY2+jOlUqT4WWTnIf4VHhpQSkRGk07dw4WYd7vBqT7nGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FiebUtIr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF5E606A692
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FiebUtIr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3905D1F00A04;
	Tue,  8 Dec 2026 08:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796718679;
	bh=9RtZLeydmEjSqThcrXCvMH9/7AHBJC993G7oKN4BGCA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FiebUtIr2D++2MaWXCZ4g2JK+iE7NE3JgdeWyug1V/iqTzvVnUHc7JVEXMvjjT/xB
	 I7CmQCAMEVdV5CW/i4hz3aQKHhg9bqJyK7kn9OVCgdvyXGytphjsAjV3HIduIZlRov
	 NAkI+EZpw8+voEKUxaIftTtlvKZv2gDUUQqY5VeM=
Date: Tue, 8 Dec 2026 00:31:18 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Egor Shalashnov <shalasheg@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, dennis@kernel.org,
 tj@kernel.org, cl@gentwo.org
Subject: Re: [PATCH] percpu_ref: replace the global switch waitqueue with
 hashed waitqueues
Message-Id: <20261208003118.2036bac57aa860b82be37db1@linux-foundation.org>
In-Reply-To: <df5c7ad4-c2e8-4c2d-9198-e3c9ff8a99dc@gmail.com>
References: <20261207001028.523644-1-shalasheg@gmail.com>
	<20261206201537.d41706c07d347236f1dc071b@linux-foundation.org>
	<df5c7ad4-c2e8-4c2d-9198-e3c9ff8a99dc@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 22:10:20 +0300 Egor Shalashnov <shalasheg@gmail.com> wrote:

> 
> 
> On 07/12/2026 07:15, Andrew Morton wrote:
> > Could you please try that with your discard test and tell us how it
> > compares with the Locks64+WQ64 numbers?
> I tested your suggestion with the same discard workload.
> Here are the results:
> 
> Volume (TB)    Locks64+WQ64    wait_var    Speedup
>           1          0.116       0.104      1.11x
>           2          0.207       0.212      0.98x
>           4          0.390       0.386      1.01x
>           8          0.668       0.682      0.98x
>          16          1.312       1.340      0.98x
>          32          2.354       2.456      0.96x
>          64          4.946       4.762      1.04x
>         128          9.532       9.405      1.01x
>         256         19.501      19.822      0.98x
> 
> My concern is sharing the table with other subsystems.

I can see that - wait_var_event() isn't future-safe.  But otoh you're
the first to ever have problems in here (to my knowledge) and making
it much more scalable than it used to be will continue to keep those
problem reports away.

otoh2, Sashiko makes good points.

If we stick with the private array it looks like we should avoid the
static initialization and add a percpu_ref_initialize() call into
start_kernel(), which is fine.  Pretty early - prior to cgroup_init(). 
Just to make lockdep more useful for this code.

And that wake_up_all() in there always takes the lock, so 

	if (wq_has_sleeper(wq))
		wake_up_all(wq); 

should be usable here.

> In this particular test, the two implementations perform
> similarly. However, the test does not measure the effect of
> concurrent activity from other users of the shared table.
> I would therefore still prefer keeping the waitqueue table
> dedicated to percpu_ref, to avoid potential contention with
> other subsystems in either direction.

ho hum, I guess so.  I expect the patch will be pretty simple-looking.

