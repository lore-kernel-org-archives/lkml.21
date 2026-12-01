Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155203;
	b=vjKXO1ooHovWOVABtK5Ux4GCalwe1uAax1w8cDbBqT1NXHRj3mWAOhP7yTOAmPJmlJhG
	 pQyTw7SpjnMpRX71bKPp+2QcO5JpU4a2f1SFfzBjT9cwhMNSR3zlk6kcvy2Kt4bUh+2an
	 ObLiuMtSQB5ry2KtJ1gws6OKTFjpl4u5KhBtopJCiIt/AUjyfYucx63inQiYiGDdTc4gz
	 z1a7WcsFThwLFObDi7a2LUXTk+MwnGvS2NMniAAIZJTEsHSoH+yFcpWoUiZHbYGnli6Fb
	 /MvVVMAU6j3c23mP01adgcsG8Q7qsgeSZyvOntkQ43HnAP9KM1yi0QSdXOiL3TcT7HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155203;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=BVu6WuYHmXWqFG6rmJrh5qNjygWvWFc6aRHpzYRzMrA=;
	b=OhqXfXYlAhugeJUr+a+Mmt9Ul5MRjSl4XXIZfqbzzlrtMhGe9UKu3dIH7csoc1PM7cGv
	 aCxEq047UzZ8L2cz1LRRAwf2tdIjiPgvI72MrZhazTS9F5PJmMzcqiMdDJQId/qWd4eMw
	 3reesAgYq7tsHv0ApdDCsBne9z4nYiM8z8oYLVfMy02xgL8wJv6qNu7UWS6Q9lbUgONnr
	 +Tq+3PPP+5y4m4HkNnNuMcDZpTZNNh1NtKq8j2s7wICY1Yzwh6xREVYTJs5x53P0R6OXX
	 j5bbDz6W/dmkJzRBDmbGfmNSigSbZwgfgYNaVrmDpDalDkUlbcu9Qn8bjZj47JLuOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=sMPEt1+Q;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474DF606A322;
	Tue,  1 Dec 2026 20:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=sMPEt1+Q
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 2E9C240E6C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796155202; bh=BVu6WuYHmXWqFG6rmJrh5qNjygWvWFc6aRHpzYRzMrA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=sMPEt1+QvHDmhd6B57NpT9fXZ2tYtV3YkktirPthj145g+FM2tRfjq6Z6zarOpG4d
	 h6dU4fMM8aJblj+hVcy6i9TViumxNBmZ1NceL+y4Wc+6Aty7eaIKX+BVa4lGqXmbVt
	 ZvTj09kmW6oHbPKTm8AQkHyRwviIm+8WCknU+kuStFhnx2UFpxcMrPkl7DOZ9ohEpJ
	 dD/r4YmDDiEeC4NvIJkB+OwMJP49TqzbIRPsh14JItiSNPN+7MD1TUNMME8EwwXSYt
	 O0vtQug+4/JEPL3o5/VAaEX9LGVVZ2UDID6nqo7+GcnNSCp2CX7EK6GLh2K4azjwhZ
	 ZH2368/jXxt0Q==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id 2E9C240E6C;
	Tue,  1 Dec 2026 20:00:02 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Kayra Cizmeci <kayracizmeci@gmail.com>, peterz@infradead.org,
 mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org, Shuah
 Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/docs: Rewrite sched-eevdf.rst
In-Reply-To: <aw8gKE2wbs2GD1cu@scheduler.schedules>
References: <20261114183618.56111-1-kayracizmeci@gmail.com>
 <aw8gKE2wbs2GD1cu@scheduler.schedules>
Date: Tue, 01 Dec 2026 13:00:01 -0700
Message-ID: <878q28g4am.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Kayra Cizmeci <kayracizmeci@gmail.com> writes:

> Gentle ping. Peter / Corbet or anyone that is willing to answer.
> Ugh, even pinging makes me feel bad. If I did something wrong on the
> patch please let me know :-).

I'm happy to apply the patch, but really would like an ack from somebody
in schedulerland first...  They are probably as busy as everybody else
right now, so patience is warranted.

Thanks,

jon
