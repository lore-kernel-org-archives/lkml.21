Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135579;
	b=yWG62iwHHWu+2L+NyTuZScYnuU861mYincRAKT79NI1A+NbCKJSzJXvSaw6Fg6+Dlk7i
	 7OnTMGWg25/VB/3fHio4qtkmCGcEwbeB7/fNy+BPNruHn/Uzu2kjSR7Ub1kMT53ugIiin
	 LzMe5qFTlCzjROb4huVlIszaaQZrHAmi9jLP6bqmxRld59NTUQdzVY9GGC1cyi3Eezxph
	 EEO1XtEnQy2dZCC7RVu3pP8lLVJl9aEmLhcgKFXAcT56grrQr7414alkSHlzlctqnnMae
	 FmlozAs0s9PiB811/Ck/Wm8+dLaMGN6XzxTlFjKX+AWBwICabQrwW9bzZvINVPqBCVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135579;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CL+Y39o63mn3vHFqVpV2R4GssuL1hZX9bZQLfh4cOMo=;
	b=Z+OiIOAfW+U7JcxiLggHgOlfusMrneCis+InOa7IhJD6uddrwEw764fNkRYg45OQXgLL
	 RIHjLgbvsqCCAutrKunxxci42KArZxL2fVBT+eUX3Y6YxwBxwSW1lCdKOeq56eUQLbFXY
	 JruazncoH67TUB0Wayj0+O9vVzH1B3p4LBtG0v82PDgUTyCEPsw+HSEHYXntgj/1MSZ5o
	 K6f57tzsexAWamKp3vbT5Q8p2NPi1r5524OnUiaCGXF1QMCBsFxwFVFmuV1w1mgn740k7
	 VREB6+ukZx9XFIuJHU6mujG3uaGelmQY4VKfh/jUdl9Yf1v/5AKO96ehdEHjpM+KJbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/Mdfyuw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A21606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/Mdfyuw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7996D1F000C1;
	Tue,  1 Dec 2026 14:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135579;
	bh=CL+Y39o63mn3vHFqVpV2R4GssuL1hZX9bZQLfh4cOMo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f/Mdfyuwt31QVK/3kz8HbkKTTcBkPbTqTQEfr4guz1lag8PoqtszDxAvnhsNmhvc8
	 OmWjHEPthEq+enRNSZoLdJxuK4mydPwxGhL590hcXe/p9leIu6hnXhYerDFmiUmxCX
	 F1/mYSi/KOAJNv1xKVDZKjfjjwegVN/jVRKWCznFTtfMrtqBBgak2B7qE7u+lD5jTX
	 dXXjCaAi/qEwJmBn088rtrpP9ZSBGew5kjvkfND/x7y+gF+AhyRpe64qK7SJAcQOLM
	 gNxb+eLjnLUJZv4Hu3rO//840jRL82CDHPrvPi/TnZlrGxwpf6dc6ujP5rP8O3Ro0w
	 P3VVAEgH4KmiQ==
Date: Tue, 1 Dec 2026 14:32:54 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH] locking/rwsem: don't let a read lock steal from a queued
 writer
Message-ID: <aw7aWUMKwh6NGJpJ@gremlin>
References: <20261105-rwsem-dont-steal-from-queued-writer-v1-1-275e070f426f@kernel.org>
 <20261119155659.GB1779021@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261119155659.GB1779021@noisy.programming.kicks-ass.net>

On Thu, Nov 19, 2026 at 04:56:59PM +0100, Peter Zijlstra wrote:
> It would however be good if we can get this ran through some CIs to see
> if there's some obvious regressions and whatnot.

See
https://lore.kernel.org/all/20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org/

I ran it through a TON of testing locally on a chunky threadripper (and also
tweaked as a result).

Hopefully that covers off any concerns!

Thanks!

--
Cheers, Lorenzo
