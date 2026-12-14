Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231480;
	b=jIEu9Qu5zOIvTkodZGICkrlIPGsW8cCo3+YLMF1uNdSL99l7plyPgMsYobucQxmECV+Q
	 Q/LvVWN3dCvVgI4tz0B9S9rLrQvW+3/0SArAJMoJzpef9n2PeDKc27NWrCOmpiEpWFt7i
	 PQubkWjwg1u2X+QN1B5M7BR5wYpPXYyGphAmX7JIlZIXeRIA4tsW70pMfKwIgof+gVF4k
	 AFiTh+H5UAVCh6uwF6qohd8V/sFHNPuc2vNPLGv6181H+3l0nmMI/lfv/Mv63TqaA8RAq
	 UmD8gZUimB4j+EtLTRvi4hHEV2wSm4M13k89t4Ap2A/cju4F/1ubpeT9JvWdl7ajWMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=BRPrCBF96C2lP+Q3dHOYz8HvU3RuvGZJv0Pz+oN+BqI=;
	b=qnG+P4BKJPD6X7DrJB1CRnCF9AFqyGvICA+oVoAOG+Ok/2x+tDAjkDcv9+7RXPVt4udD
	 o6Ps3Wed6Ey3KclHii/Q3zSVJsUTo5f63tYboFZ12LuxWxTflGlGwTqKGE6ar1uH5uWIg
	 Ti5Bl0Yg6Yio74ON38JgsTBCa7Ayn6jZHm/kyI6/82N3TmB0iPrrZbRzNbj3UzPQM767+
	 On4udo2eXYrQZaVvOcLWmPoj0Rnm9LiKbjrbKOiJzb8vS7YQrceqXiMFmYYOVjNH3aZXE
	 Sl4UYAsNkzbzYi1wlRRIRWC07XTVYjPN7RmG/q6yHfsttB303xU3tIllztOsHNxzuSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHmFvZIQ;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19A2606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19A2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHmFvZIQ
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so608226a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231479; x=1797836279; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BRPrCBF96C2lP+Q3dHOYz8HvU3RuvGZJv0Pz+oN+BqI=;
        b=PHmFvZIQZC74En/MdmxPWI1wYQLwMt7n2hApYA2gtk9CndUwBFDtvdpLJH34DkfWNi
         7LG6e9Xvll/Pk/AtUrlVUAqVeT7NUyaG2sLldbOLZF4sEM2NzfDtfrEbmAjhlCxk46NT
         /Ax5BhbanyQHnOl/f6/gYhJpO0YhpizO+pJwL8Mxd6jdEUikqKCYyfi1KHGriaocvcht
         JJgRd0FBChCHFzeLbNPl90c9xEXMvijuswnYDvSj0hUXuMVGotJwNWER/FpRZyZYUWOP
         Nl+Li0qR2ro2G07arYWN/MHkqN/wLIa0pbxYMGukhOVLURQmcR3MggDOljwaWp5emo6e
         G3ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231479; x=1797836279;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BRPrCBF96C2lP+Q3dHOYz8HvU3RuvGZJv0Pz+oN+BqI=;
        b=pYUOhpw0pizjTf4Dk/wns5Da1pNBBL1gMBL898dutcW5fP7SExBA+Dyjsh2vKMlZyf
         U1OnyS+Vqm1MLuwswwHm3S+lPeluszDkPbjSOYeFSJjRRITAmyLRRIms5l0u7PyTLRu8
         nx8NDBeDsZZ0SrkkkWAeWzJgzVMd6picwvcETrAgoLXCMNhC31K1LNUwQlDDpGuiCRfs
         WbLci85DRAf2G/Zk13H+WkcRUilnNA2c/37h/2+0ZQi2oXSqAHFyhLBTasY62nDyMk8i
         mu0GAlXdd7ihfpg1KnVnsXPeU5/b2QUtT4HdhSuBQxFuZJ8J0QlMqMGNlUNvxrHc/tnw
         QXDQ==
X-Forwarded-Encrypted: i=1; AL+hErEOr8PuzfGlNsNhMS84sJqMoECfUbIIecj89NBEK2w9fcrY08qhau6OcooT/JkO/4VZAyyVh0hNH7r/P8Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d7ebeAsWzgclDoLaM81maqhVlO4aqXDuFOtyLb4sK/m6AH5ve
	j8TRPSnrtTBAexG75fedwRH3j/FG7uiUshV+6Fz0YoquHvSXvoiLs2Lr
X-Gm-Gg: AZFdTZfMkAMC155GzBTFejPva+XB0iF3gD7MeBF4vMy3Rsy+Yk6S97T5JLYQLvVBxTF
	GaZzm8ljdZ4SeDikev+Nv4uhX8g1m4vqyhiz/fJSPeVeb38Q0NuziUw1MjLuOfnRTtHvWJ80f9Y
	lBIai+bsemo169By3sqAHLGC/ePxQVCro2yWAuRBwTMA1xDBFXMnMpEo5pn8E2uAauwWw2npPhw
	nhDOzXNV5OhDzjX8NJx54q1FI+NpKL/69on/LHhtIe4UqdQqKFds/g66FUuOCjLGgzm6+kqC7US
	p9Bx4cobNn78LDsxCSGvvemWW0ihA5xVnLhp0lSP6LmO7P0cO0DVWCVm+8DdOl9W37fh+B5tzfB
	1fV3sHh2SCi7CL9hoJNjxiCK4Z0gwJAxi595+XzgzV9dTge2cXz/mWJscbu6XBMkzVtzgx68kDR
	ZVm1wB5JbQ1ck7LnxcEeplOBWo7motm5fMFKGBrhJXd63fffnEMEEVGDQBbkbqmYUp4Bq2IxJNc
	dIYU8KucVBfluFehJ2ZBIWiDJoJhMd/Bd925IfWd1bgSL9CEyjGzEhkmN8sBA+YlqQOwjoUqphh
	ov7gWZvZZrIASUDNh/1werNiOIS9M52xboIRrJ2UNo9AaYwgeX0B
X-Received: by 2002:a05:6a21:e08a:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-422f403d3bbmr4589023637.43.1797231479236;
        Sun, 13 Dec 2026 22:57:59 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf1b89sm2532853a12.24.2026.12.13.22.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:57:58 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: jpiecuch@google.com
Cc: tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] sched_ext: Don't lose kicks arriving during dispatch_one()
Date: Mon, 14 Dec 2026 14:57:54 +0800
Message-Id: <179723147462.531893.14847924743414551470@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261211190756.2674089-4-jpiecuch@google.com>
References: <20261211190756.2674089-1-jpiecuch@google.com> <20261211190756.2674089-4-jpiecuch@google.com>

> +				} else if (rq->scx.flags & SCX_RQ_IN_DISPATCH) {
> +					rq->scx.flags |= SCX_RQ_DISPATCH_PREEMPTED;

and:

> +		if (verdict == SCX_DSP_PREV &&
> +		    (rq->scx.flags & SCX_RQ_DISPATCH_PREEMPTED) &&
> +		    prev->scx.slice)
> +			scx_set_task_slice(prev, 0);

Hmm, the flag is per-rq, the preemption is per-task.

Under SCHED_CORE, dispatch_core_pick() bails out early when IN_DISPATCH is
set, so another CPU can take the same rq through A -> B -> A while the first
dispatch has the lock dropped. A kick on B sets PREEMPTED; when the first
dispatch resumes, prev_stale() only sees A == donor and zeroes A's slice.

It also needs A queued at that point, which I couldn't construct. What am I
missing?
