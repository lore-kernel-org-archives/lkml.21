Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352909;
	b=zjdF5u18x2T3InhP8VJnumnIt5GIGDPslPNNe2A5doH0LrskUHnc2z11ud6gdD9+4Y4Z
	 GnbQZ6P+EBl6oenHur7OkpxTsgk3Hq93ywwgRcFC+0l5fvT1ZnAfMMGkEvujClaYUWQ4n
	 Q9T2INVfde4sJ9TnX8xUHW1AJEDQyEvh2iGaspsiektxL8d/VYAHfSQnxaMsIa/HoNLVC
	 cFSMSg7nkJYc+fGadzCSvWntqhaV9cZjB6wXZJhe/CG/VtZrc2iYSPKWdchm4ISX9A12x
	 ibmgLFlQdvKoRO9QuoeFUhKaVMgL8y8XuXG+0nFQJrWGJuGjhjepICSKoCZbYYIvPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352909;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+Z11WCGYfeTZlA59fTNVTCc7l92JEe6tnQjJ6bWlE+I=;
	b=a84fanOZxKYVUyR55r5E3Rb4qsE+aagu3dHSuYbHTlLcpJEkGzRII/QsUqLHNbtpuYax
	 J3OI3JZGOB5QAjxKP7dhfk/ShzwcGRW1rsOmkYze8IqU2M4RfEi/64l2qxDdRqlJqs4jb
	 uvIxNqyL9crwDDstNUK+xXOVhgoTMz5muAKoFD9LAGX351AQkEPw4CoTd7TsRvTm7rl74
	 1IhvE4SOJDNi/SjRFzGKceg1Gb94tb3a+TXZLSByNPXBshGzCi65MJuS3gJY/+4gvzKi3
	 oBUwpp0GJv83r8j0YNQ3mzIVTIN2eUa097Iwi1npq0xsGtMp7eOcaO8k3qbO6dIqEOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KH2f5DrX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D976F606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D976F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KH2f5DrX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798352907;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+Z11WCGYfeTZlA59fTNVTCc7l92JEe6tnQjJ6bWlE+I=;
	b=KH2f5DrXQbuxY/SbNz2ZsgnL5Ylsrjn6bCHV2LjrNpx/3A3jouKgYHatSHQ4O94g6Z5tky
	sT2iTIQpEwqILEfl+xSwuJV9HXW46PEn6PFnn3JbC0XszuAUlhyh4NHYCD8edcDHP9F5lx
	VMxUox/tglkuU+idTmSqkcLID01pj5c=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-452-ePYKM993PaO9-D6LRYGlwA-1; Sun,
 27 Dec 2026 06:28:23 +0000
X-MC-Unique: ePYKM993PaO9-D6LRYGlwA-1
X-Mimecast-MFC-AGG-ID: ePYKM993PaO9-D6LRYGlwA_1798352901
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 561A71956089;
	Sun, 27 Dec 2026 06:28:21 +0000 (UTC)
Received: from snishika-thinkpadp16vgen1.tokyo.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B7316420;
	Sun, 27 Dec 2026 06:28:16 +0000 (UTC)
From: Seiji Nishikawa <snishika@redhat.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Seiji Nishikawa <snishika@redhat.com>
Subject: Re: [PATCH] sched/deadline: Fix stale TICK_DEP_BIT_SCHED when a dl_server is dequeued
Date: Sun, 27 Dec 2026 15:27:50 +0900
Message-ID: <20261227062750.2875242-1-snishika@redhat.com>
In-Reply-To: <20261227055657.2868706-1-snishika@redhat.com>
References: <20261227055657.2868706-1-snishika@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

After sending this patch, I found that Michal Blaszczyk's patch below
fixes the same problem in the same way. It was posted before this one:

  https://lore.kernel.org/lkml/20261215153044.1181809-1-michalblk@google.com/

It also skips the update on an offline rq, which this patch does not do.
So this patch does not need to be reviewed. Sorry for the noise.

Thanks,
Seiji

