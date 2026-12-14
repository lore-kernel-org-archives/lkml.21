Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281798;
	b=2E0aAtFS9RA6d21WS9LK/FjDGVi10PqaNwX9J+BdgM/9C8QbGUk8v/s9c3ArKgtruFRg
	 +UvYqTUrQ3BET23H+yR2lUlSaEjfcsd9nzfZNSEaxQtCFOn4zCPdDUGFJnC68xXsUZAUa
	 CJ21xu5mLQF1N22684bL1wYaSc6ItVD0lesZN/9oiBssXZRJfiJuA5ZI5v4hgasHwIzXV
	 4m+CWQS2NOVKAjrf40JvDjkHig4RksAnBtv/bpUsAqNSXWAK8Y5uZuKqxXx/nRJQ5uKro
	 PedVDVuNyIiayv0XsHBsx0BxT9rdFI3Wj9/fk7IW4ht/jHTOcOpPPjZ1Jn0AS8z0NyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=zItQE3EEDuXn6xrcnj+A8noa55NxT7esxIpULjgpsrw=;
	b=4wWCYtZ5LzT6zq8K9WSJYdc8d0yMBbIQUHVdT9+S8gq6e/RWCqYy8Ff8CdjwXQ2ugnPk
	 w1BrL4cvzF3TmQWqXElCnn/ujfKcnojaRCUEXzjS/5M9mQCSETGQHHAFonODcRuV57TkC
	 dbNk7mNGG/dPIERhO4aF9Ipy6cinKzxHLb97f7CxiVRnzW/83rAi8zZKg1FevvqBAZLhX
	 LIiBEBS43kMSypHQNgnh1MFouyFqKq4EW6Bpl+/9SsKzw+1QJC+GqFmPBy/bIyy4t4sw8
	 8LEo1tjd7D5WXs4BFPLN9vfL2t6iBgQu9OCv+KN2dcddiaURt5ouLbSVpRZ6nSJ4ZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eDWcOwYm;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEF5606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eDWcOwYm
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492f0a1b685so32136f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797281796; x=1797886596; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zItQE3EEDuXn6xrcnj+A8noa55NxT7esxIpULjgpsrw=;
        b=eDWcOwYmk6/e9FiPit2T2gx36bVjiZd+kgewEa4Nn24UwwF1ynFoLBWH3InckYcl01
         Rhn4Qpa3mqsGWjP0bIeCV6KWhq3hJ9xWg47j+/o08r/qLFaHBVwjsaVioeOBLazh1dNE
         1WqkNXpzjz68XpYz2xgmQ+oRVgFhFCaORue8w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281796; x=1797886596;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zItQE3EEDuXn6xrcnj+A8noa55NxT7esxIpULjgpsrw=;
        b=PhEUw44FKANYmEcQvlxr1YE+ZPmnkVFH4l8HlOZeY4KoUAoEPYDRGgTsq6b6IBtMeJ
         Vvkm/u5OZfLUyVFL5fwWpACIOM5uuC2Rh7aYTevZDZJf0tyJC7nxW8wWFP3UsFT4MzOG
         G7o+5DYC/qQTbVqAMzI6SE1gK+Q72voZ+dmpb1EuSrUqSrRXT3tHl6Snj2V5G4Jx4hD4
         478TAivoBlE8PgKFJcc04xGfN4MEEsQD7TquIG2HKGkpVJ58EMWb/zVPo/D8SzX3j6hK
         g93WRFpEYyeLRSi65I3GPNHbOXT5/A1F86Hz9e6SDcKnjOGUVzZiq08xcprgyra54kLI
         /tpQ==
X-Forwarded-Encrypted: i=1; AL+hErF1m2/UysFfVwhCjzQwvEjj+AOog7Azp5Id5dF559Ccv8niAHYygs1Ok3Y1aiAOTX6iV9Hw4yMZsYXL2SM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHPUJl7RMIZ4WTuIfqs4rxEqkI2XLDQG38/kuSMJPdZ7ZSM/Db
	2DW5fy4Cbki+Etw5udecDbPYgOvskaaPxsKTtGynpMIiVfB2u1o7NGrz0CQ6thzmyFw=
X-Gm-Gg: AZFdTZcocq68TqIpvEn4CE2w2b0kU3dRxstDIA/PEfPUWh+EXyMWxSsxZKJrk4//y+F
	dzTZIvfKP6aNN/DQWwZHbtJZJKrW8jETuQVHXBAN+heKaA+GA+aDMv1hrs0lapXveAxW0oVfv6C
	ex59npqninUwU8dsEnMYgpI8WUWb+Pqfndn+VeCRNA6a3W2xqBM8Hm0+aJuVRGDKfisyGkxXUSD
	iyzEST3USQrVwqapkKLQWiTPjXPYQm6e8fUVE9YhkDJzQeYVVPX5MSZidGp7Sul/61dfn5i5KCe
	diloiAmbzz4jpSZwb5Th1WYJJw1Tcb1Z5c7cshCSk+0vlqRzqqSzgyjk4ktxr4L0saoM8AnOfPu
	5UHNWf7GvjOWdkQWNOLrUSKObsMVbIWY5+LhU5wVJpJAUHNXzREYrv9RiRYyk2+LN2MTg9OKviH
	VcN6TlibBPDEUkspG+ZTFzhtTfojms0sAUk0intJ7nNaTVYul+dokkajborQ0OiKYIe7/ni52EC
	dXim87qp/JHTJwXpfK3j7AW7Fz3/JBLuM7L/zsu/yCY1VrG/6SRcMiDc52qM27vGNBuRvkCl2Yf
	/XERug8IC3heBfWEu3sG76Hyds1WSCLiEgalCX/b/dOjI+Znk8wowoGlbNQex3bwO9TXQL6m2Hy
	qd711kwGN/uuoIq4XkWmp/b/DzGXtQM9AJu0XvoQ2uieJUHwQvV0thghXAGJxrRBRK5e3Yqnl+M
	7a8J8fbekler1fdPriSY2C1EMAK3S4veT+j/6DWBzMZ1NhXxzE7Kmc6ke11SpbWTZGHqR+Kx04Q
	WU=
X-Received: by 2002:a5d:5850:0:b0:48d:ff06:c626 with SMTP id ffacd0b85a97d-4e4e65cdceemr14899249f8f.35.1797281796059;
        Mon, 14 Dec 2026 12:56:36 -0800 (PST)
Received: from localhost ([89.37.173.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9038255b6sm356844f8f.18.2026.12.14.12.56.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:56:35 -0800 (PST)
Date: Mon, 14 Dec 2026 20:56:33 +0000
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>, Ingo Molnar <mingo@kernel.org>,
 Chengming Zhou <chengming.zhou@linux.dev>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 John Stultz <jstultz@google.com>, stevensd@google.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH resend 2/2] sched: psi: use rq_clock() during task state
 changes
In-Reply-To: <aYIjpyQCkkxxJZ0s@cmpxchg.org>
References: <20260114154317.1815429-1-hannes@cmpxchg.org>
 <20260114154317.1815429-2-hannes@cmpxchg.org>
 <20260202204137.GK1395266@noisy.programming.kicks-ass.net>
 <aYIjpyQCkkxxJZ0s@cmpxchg.org>
Message-ID: <ayBYAWTEGclPxFtM@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Any plan to revive this one?

While working on the other series [0] it was pretty clear the clock reads
are the largest single item left in them. For example in my tests pipe
round trip took 2662 ns with rq_clock() in psi_task_change() and
psi_task_switch() against 2776 ns with cpu_clock().

[0]: https://lore.kernel.org/r/cover.1797236338.git.chris@chrisdown.name
