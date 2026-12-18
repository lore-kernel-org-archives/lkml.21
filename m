Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597227;
	b=TEh5oBdU3Sp4znlBuaQB1ENwkY6T6kvGOl/7SnTQRcMUQExGRA9tmgoxnUeCZxdICVCM
	 qnLUY245ZiWwbelf6X1E4HnGXJTnrQyU7RaQMhn70RAkfyrSzcWANyEtlUToZJ/qPBliN
	 VbOAzIzTQs+gWRFMLrDEOg0tXVNfuKvbO50TJbXcEEhCDeaDf2lV8UN8Wm/AU1yjffcOs
	 a4NJwAPKYY1s4Q0yylmOyjc6xJqdQuDYu7Zb0TkA2b+wEBw/8yFdNuY6/4lLPWTLiS8F0
	 L36Ds4iyODy41mljMDtjr/+dRmMudfTEWbG63WEN2Mfw4ObxQwrw9o35yIrMEqZTA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Comparison:X-Evidence-File:Content-Transfer-Encoding;
	bh=bmN3fUXAuI2N0UbYAgU9UwLRj34jyabkMY1nbEhBJqg=;
	b=j0CYOucgYMW9VVn/yHwAwEKTXoGtHRTnpw7yXhWa9n3eTsTy6zaAdYi30VU1fruJ0qzx
	 n5hXXTA++dtcoJeVbe8KA9DRN7t3Kr9Y67knn2E19hQSCKLH064c3i8F5Dnk5c2zBiJLY
	 J1rBYifp/pHWE7kkbYaTbD1c1sdKiQp37I0keLz5AQAHyyjUY++phd15/oBE0sEEbCnUf
	 zdeQqNde7SXV9iD3XbrWNe73qGZHnLySuQs85Y14HThaWi7psAutwXBGWOshKs+hlTaUc
	 EZTbAJxvDRvyFKPJyt5NIjzsYzrJWGzozUg2P/n3WY/hSiF49YYGd6ul/OU4R1wBC7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRCJPI+W;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E76606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E76606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRCJPI+W
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so829161a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797597226; x=1798202026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bmN3fUXAuI2N0UbYAgU9UwLRj34jyabkMY1nbEhBJqg=;
        b=uRCJPI+W1l80dG+QJQ3I88RihrZvJifURMmICrRihxYhgqeWs03CZGYRzX4sAdkLdJ
         fv5+O+vE8cOBNc1cYP56M4zwj/VOE6oGWADQmsmHD2i0XcGoo6B4G9fqQEIny6y0LF0L
         yr1RUSW+JLBTj8DpB7jL8Fip9COcBydbdRbc/TTiBhDB9jVuYEjs2Ht/TSDkGFA4n/9O
         L6rGzAdOziWTS9Nhg3yzsfJW9rw0EkQOLhmpZnSBpSOszJ+Bt/RO2OkzJqIND7RMwdDB
         NLOppJPpLlS3fgoOKAAV/+0fXkMppuuLYxznCJLksTl3OMja+rN0GLBb9MQf7h62qS+u
         DBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597226; x=1798202026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bmN3fUXAuI2N0UbYAgU9UwLRj34jyabkMY1nbEhBJqg=;
        b=UxJnCCyflvaMnVZT8db+b7qW5uVXF7KQYMJgdDehWaJ/QEdZnyxwE1HmSF+60wR5as
         1GNn1I9GjwpSFgttRKmTw0hJHFqXM1NDtKBYqiUS0X0PgzKax2VcYHwKWIfvSXNWyauv
         H/F3gY+jTEkfDXxemKgO9nkzK7+EWU5vvNWTP9wXcKZGipsboKJddlK12Hm7WZmNhfHd
         1joMcWDuL/Qu1Z3ZWsxteHX1JfhcRIin9qkw8QQySXk2du4faSmxA8JD3Bf2wZhBoIxi
         h7FptuZCcaErg11MFARmlnGPT0eEI72OHj8qlB1WlfVzMf3Ajjcxu08s/KhJb66QXe83
         bbzA==
X-Forwarded-Encrypted: i=1; AL+hErE1R4zlqDaM2BOV5krY6mGE02A3eonnevqbcn72ffMANZM5aVokQVJlIVZbZcMGuvnGP/njskIjgOPIx+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTpQZjRjiQxKnCj2Mi+XkAmrbsAvDMt3zc+OEc/7B96TTO1N8L
	9EImhvZSq4IabDFH+ruOVb33EFFuJ+0JsBOaYoqCeq0kDL5XwqYH2dCQ
X-Gm-Gg: AZFdTZcgNrRexoslfbKJkdJ2oq//ZOVtlrF4BlSoe9gIEGtqJaKHiApYKANZCqUGhyD
	tJX8/lenXVGAJfBVIx+GZJcz7a9Ejqb4Azqu6CiV5UYYKMViaSxwzgeqZjCsCTHMLHWhEM31yha
	IYFX+HRIQoFMJ5rn2SvmUWuw+lzXo61uacrEA5U5qm76UQp4ZJWbO0XuquO4UhmpJX4GdF93qfR
	OtbVK48PxaL+VqbBGiD6J+Dg8T2gCJX2Tpefc3oJLbYhEY+IEVJwmOZ/2LbfkWHNin6n7zLiCvv
	2WF7VdIYmT2Ymco64LI9m1GuAtv9YKif5UyAc1An/esSnbZQjrwWK9djvzV1ofREBNqq+LvIDz9
	hXyE0BwvIbDhq8z41O2jLup+2ut/QQN8+wcDRm9QVdX1UQkPivGoLvhccJTcR/+Q70iMK4gRZLB
	3k+m0FYd3ov/NHjSEebYnKHYQdrs0B7a6mJK22o29sHDSMPyIr9Q/8EttFSVCjjM2WopsgUvGW7
	AS2vUhNuKEmsLuq0wIrH9h4CN5R4ngq2hsMM+uJKbxkVd/5cOfSlxR1+P2qJvJtZLl5gESa8hsg
	FIg5TdobYprOIXEarEwLbzXEuJM0kbTUfY7J6cwVZCHJvTUQx0mr7gp+aqiwQ552NwHX4/Mh+T4
	Pkb1f0DIHyZC0KWdFTPEZOhqlaWrO
X-Received: by 2002:a17:90a:51e2:b0:3b9:8f72:7f03 with SMTP id 98e67ed59e1d1-3b98f727f41mr1089140a91.56.1797597226565;
        Fri, 18 Dec 2026 04:33:46 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm22184791a91.11.2026.12.18.04.33.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:33:46 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: zhidao su <soolaugust@gmail.com>,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
Date: Fri, 18 Dec 2026 20:33:38 +0800
Message-ID: <20261218123337.1812695-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAKfTPtDTTvTr7Z=mesXO8fSYG1O-DHbEPTBNGw1o8qRCqT-ddg@mail.gmail.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-8-vincent.guittot@linaro.org> <20261217153818.762639-2-soolaugust@gmail.com> <CAKfTPtDTTvTr7Z=mesXO8fSYG1O-DHbEPTBNGw1o8qRCqT-ddg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Comparison: comment claim ("idle core always > partially-busy core") vs enum ordering (ASYM_BUSY_FITS -6 < ASYM_IDLE_UCLAMP_MISFIT -5)
X-Evidence-File: /home/mi/ssd/codes/claude-workspace/analysis/patch07-comment-vs-enum-20261218.md
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 12:14:07PM +0100, Vincent Guittot wrote:
> For the core case, we have the following ordering:
> 1- Fully idle core that fully fits
> 2- Busy CPU that fully fits with other CPUs of the core idle, i. e.
> single CPU mode and no reduced compute capacity because of other CPUs
> runnig on the core
> 3- Fully idle core that doesn't fit uclamp
> 4- Fully idle core that doesn't fit at all

Agreed. Matches the enum: ASYM_BUSY_FITS is -6, ASYM_IDLE_UCLAMP_MISFIT
is -5, ASYM_IDLE_COMPLETE_MISFIT is -4.

> All idle thread cases come after all idle core cases including misfit
> cores which come after Busy CPUs with other CPUs of the core idle.

The comment in select_idle_capacity() still says the opposite:

	/* "This ensures that an idle core is always given priority over (partially) busy core." */

is_core_idle() only checks siblings, so a busy CPU with an idle
sibling gets preferred_core true: ASYM_BUSY_THREAD_FITS (-2) becomes -6
and outranks the misfit idle-core ranks at -5 and -4. Maybe the
comment should be updated to match?
