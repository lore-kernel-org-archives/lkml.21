Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984492;
	b=LaQzpcSXrKSO4JZoQwgTsPvLHxglnaVWSNOPmAqcJbt4VFx4/RfE9+O5sCHiOq7uQqYm
	 T/gh7lLCaHMDYEdJ0NU+sVVlYhyEboqoLvNt7MqhHVHU4XH/WIbK1rxfATKClxt9/yq1P
	 qUaGWEYdQ6oLIPOE2+MOOu6RZgx4wr91wWgQv96gIgccryMsobWDbDPKcyOteuiAiB+N2
	 zdF2GTOZtc7fSe1uNjknkybGhwQqE3dWxQj9qnvdTrZmWnvGgQHVONQkZ5FdH9sNI3A/R
	 yPdDy6A/lyvnCkEhj1Cq7zInsxZ1mc0RLMCIdAPttxmht+laayDZe14Knneu4NkPIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=brB3K+uL4itaRRyEm6Ur7whjOKocNgKvJ5gfgYFhCtE=;
	b=4wEGIAfpj09x6FM6bI3T8+cxIam1kMSlDYJktNIsjDRD21zDSqXK4uR2/PuwfW3mVSHc
	 EpZ9qnJy5sjBIiyVQOhZnbQkfJUnE4vQIzq1sAf6qcVNxcUbVhjmL9fdCPgQxfIqTqwNq
	 GG6HaXo5JcSqqHDA5AMAzM2BFoaSr2IbZ6JXQrvnI4Hxxl28CXtY1W2IgulWogfLHE7sX
	 3lwrDwa4jjMKCOn5GNz9zYcqfvIqToUj5XsOVijMM8xKPQhPzAMLI4qNoSgjIf8FT+uj/
	 TE0E43B3z1kD/knFrE+QldOiSBQR3uXK66S9gFI7nO8npnyhsT88McGXuBp5O2S9Smw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deRLU1vH;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C65F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C65F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deRLU1vH
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso3514755e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796984490; x=1797589290; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brB3K+uL4itaRRyEm6Ur7whjOKocNgKvJ5gfgYFhCtE=;
        b=deRLU1vHTWMgLyU2cdBaorls6M8KtN0EvKDwy+0G3jNd+GCXdcCAq3FWO3UuykPvvo
         wlw07YbLBo3VFhN7a/P5YvPyC42OGON9nsNmIG1XhAZMHkQqSSmk5/ORKnGlkngc22Sg
         zM2a6b7iBk+lC7wKnoFO8FBYPCmM6FGEcOTul9hD3ikV9A7i4JigMeuoKsh21VXuly+o
         kGKbblsMdWXkbOh0Ue9rCdyrwtjK6hh8fC84zxxsk1eFtqU2hU/T9S5Fmz6YU8JisBWQ
         zQki4tzTkvMXZ0224CDsBtZ3SNg3damgwE6tW6bnXBEKlD2Oc0ZaFTZEBtzSxxwfDd1A
         0lUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984490; x=1797589290;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brB3K+uL4itaRRyEm6Ur7whjOKocNgKvJ5gfgYFhCtE=;
        b=aXsuhEFLBKxxhWz2tcp283m8gef/87MHvC1y7Uts4lfo/qWcBCkbdNoDklRdyV0otw
         j5C1DKiY9diiKIYtgMeB9WiMXu5YWedmA+1DHvp1Pi2wO2Ji5yaw+NCouJOoWAl9vOp9
         knpYQIVSwODrAuog5gO7cUz4sOTOJj6mbHCruDf9O5CQc20JkMjh/8FzUpP6HuLHQyO9
         GnODHUTY6NMbVxb2krSJ2l3O6l4kbQ0o4FJwzoo2ccRhCexN/9BPQzq0PJ97H/+sxQUu
         p7qTIgynn9StHIyJe3l+2TN8St2NEuG7NhUtqITkN/R1Vg1xzEz/GrBK8EH/zM7nG0FC
         ks0g==
X-Forwarded-Encrypted: i=1; AL+hErEhSQaXgsXvdBg+tEpXFj8F4p75PmfwGiocyfKNFdnXgZOLQH05I6oxcpsMlDeHYVICXBBRuoLbYYmsahY=@vger.kernel.org
X-Gm-Message-State: APuU4Z//E7mBdsZUQcd6vg9PkDTYisCG0fflATIWZMP9t9WzMN4lVDGT
	TbEvhTu79RCennWxBc+6HBomWVVX7/NidBUg2ABF+25s3Sa1SOlhZpYk
X-Gm-Gg: AZFdTZd9DHI+13kC2KvI/PgXjZjF+rWv6MLLW3s4IwXcgNYbBLFly36SNp8m12tiPPD
	R/5CEw5pMzn5PTmcGgVmTc3CUbYy/65CJ5z8X1SlnvO9FvAUNrnZKBn+i0jDnrsnh7YCYWvP7ra
	YCnT2GVLK1pNkq7YJhWSpckjC54RrVoK6zR4pEiFaqL4cRuXeiCB80h54TAVJMoBu6kXsaDLTw9
	iThQQ75FeBlxOJiOj3w0TfYhMnn3yVrq1N1KbOKICseL2HxI+W9i3DKwSIb3/kUXhbfCoLoU2Lo
	5PaoOfBgjfCkH9VV+KZtmevD0YeisfE5dzGV8xPu6G7oY5NiFOAdkvh6HZV4KqgPJf6BTyiV7hE
	rgblkbvbCMidP2KYUKaRtJixuz8QeDfDuIfEWfpAZxyPpCFQOOw/vcxtMjOHQwoDvB+LyJK9rBe
	4EhLRif2bhkQkI+5Od1c4zd/P9h+A9hic1cCJAwA7VDHJ39CbN3hx6/DGuVqO0rIBP2Qiid9B0Y
	I3UhanjLzWzzDcZVh8ZUhcFWYVkD/VJJhPM9NVz6sSw4UfDvAmp7iNH9D8qZNkHooRB0ASkoeX2
	kHBCJKZzTmw0265DEtOwuaajv2/19TY+uZXbIoDkAP4yQQ11SI7al+Z6jOPc4XoVWGzg3iXVDp5
	6pBOKeHXQ4LKwsttO4hd7q8eh53bm1DAmgX3IkYE0xLwZrKjpm1ELDqTp80OBhyCE+hEQnLwD0m
	uq52hROW4Phf+HtT8GGprXfzhObf4T/PCaZXPjZzyVrX20b8XNiUc=
X-Received: by 2002:a05:600c:8b48:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc279f8ae9mr35148205e9.10.1796984490102;
        Fri, 11 Dec 2026 02:21:30 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-a836-1e01-34cb-171c-1459-9527.310.pool.telefonica.de. [2a02:3100:a836:1e01:34cb:171c:1459:9527])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm36594675e9.12.2026.12.11.02.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:21:29 -0800 (PST)
Date: Fri, 11 Dec 2026 11:21:28 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Clark Williams <clrkwllms@kernel.org>, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/rt: Fix lost RT group entity on ENQUEUE_RESTORE
Message-ID: <axvN9npmlPBKZJr1@gmail.com>
References: <20261211093540.14512-1-kmehltretter@gmail.com>
 <20261211095218.1hXv66a-@linutronix.de>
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
In-Reply-To: <20261211095218.1hXv66a-@linutronix.de>

On Fri, Dec 11, 2026 at 10:52:18AM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-11 10:35:40 [+0100], Karl Mehltretter wrote:
> > Found during locking analysis, not from a production report.
> 
> Staring at this I was curious how you triggered/ verified this. But then
> I noticed this line.
> 

I guess I should have mentioned this in the changelog, not the review
notes.

I'll now look for similar issues in the HCBS series.

Thanks,
Karl
