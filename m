Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484679;
	b=MtNYkutTwoukuW5AgPSpOY7P2S44i0agSU/uLGjJFzi5PW/2Ma2RAfDaDBIXEVgC+X7h
	 xzpO/U3tbmWTE6qvNG1tuhBllzxkTj2D5sTUs0F7WtCq/rQNucZyV78NDqXux7lXAmITo
	 r3JtgrLKGBLUkJANhl88GyTAgbh1Sn+kTitiMFWn1voXO6EfZU21Rv8qUj/IQmrb8ytuX
	 Ik3mBckO7j5cpv/kjYVaKYFjSUwLLe0uaDPzXw1aeGyjYyr1/p4eKZlevDuZnq9XHJ5ge
	 0rQ49VvykRCRHMvtY7dvZkH1CIl/VEaIbS3VGcSLzCkJ7L+8gdGFIpfXOBstLp4aDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484679;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zFyoUiGX36HbWXdYnXYqhoffInbA62QUjWp+cM5t4E0=;
	b=TF/peG4rrT9X4AqNWJ6rqaQ3R2us3xN++NShzeN9jr1jR8SpK+vlPBVWWAyQNWvUnVWx
	 MkpfYLhfvklkb8D5ke4btoG9QQuAfXCZxANKYYQ9i02kU5c5eO9rsNbXhx2prYKeCCRI3
	 TY3yyYIV0FFJeyhYoEWWX7uXTHoS1VZR1/Kz65jMNXVyR2Gd8TrS21BuJNiR+w0NSFSv8
	 iNVY75Wb45UUaem+u/K8lWXuXBuK6TNm5JLuiljKt1KMdZRStqdGnkaSatnDUIna0O5np
	 j6n3NtM5R8GqkFovFBGsYTn0Kreqrl7BUgGhgsbHRK5nNkxKdzSskq1NDYBU7XbrTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="bHY/Ei3f";
	arc=none smtp.remote-ip=91.218.175.18
Received: from mta0.migadu.com (out-18.mta0.migadu.com [91.218.175.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF7E606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF7E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bHY/Ei3f
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zFyoUiGX36HbWXdYnXYqhoffInbA62QUjWp+cM5t4E0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796484676; v=1; x=1797089476;
 b=bHY/Ei3fdjU7kLbpo9xi81KZwzLmg3HqzhEyYJLZLfjOIcZIhDhbiv/q1HHPuJiPwqiHk79W
 KbdiujYq0M+KJyGtxqaRBXHesHk/8O83H2jSj8yjBxSWN8bY6NUxUlrn0qq8yYLvZfc6lGaUteW
 oW/8NkzLJmzyQ8/gbiWmZeJI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c39f81aac91fedda;
	Sat, 05 Dec 2026 15:31:16 +0000
X-Mizu-Trace-ID: c39f81aac91fedda
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Li kunyu <likunyu@open-hieco.net>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] sched/fair: Cut per-group work from sched domain rebuilds
Date: Sat,  5 Dec 2026 10:31:04 -0500
Message-ID: <20261205153105.3125276-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120-bug-sched-fair-offline-active-v3-0-325e9eefa56d@linux.dev>
References: <20261120-bug-sched-fair-offline-active-v3-0-325e9eefa56d@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Peter, Prateek,

Gentle ping on this series. It still applies to tip/sched/core
(74ce3843347b). Li kunyu has gone through all three patches; is there
anything you would like changed?

Thanks,
Qiliang
