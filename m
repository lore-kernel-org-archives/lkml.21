Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681332;
	b=Lxj45mXofMRIXHJJp8HZ4oPnFJued+3MYd59utPjsRACnNPZSx+ta1GPApbvw5oxynj4
	 gFTAW3ByzkVXljJrbNt4oiB+lb83XhMc/yQV+g5alYUOi7UgWiDdQWq65AxdVt9/usLH6
	 C+nGxhwuwp4zPoqvkuiJbh9Yc/LwEHD1ZrO9jkPOx1KDTZaJtbp2JkAcpW2265vvXkx3v
	 dlhIA1yZg+ilbD36xwJojPEQYTDNs9tZ1T2unXNYLmHrCVijp2hZti1lmfQqRss+iewo6
	 /x+zcZwBVozpLO2WvF9C08ZabBcfKu5lWgYQcm3mtlEhHIDBXsZkbyTSGPzSdut3zyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681332;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KVP5yK00k4oDz0IMGboWbIxBY4GoRStULYIycpXQwww=;
	b=tfIKN/QccwBtpYh1p0wFvjcUlco6uAoJ/XNpB1OBKrE+IaWL35XU8jsR5PutKRygvW3u
	 Tf5XQCReePeBliaB/g3wHKgHvnt88QTYcllW9hCq2e1Id6CcANI4MMfVdNb/mm5D81PE/
	 Ox13t0Yg9KfNJNdIBk2hnO6f6wqLRf3NJw+YxcBi2F63dE1IbnVSN0pb+KvayqiyXrVzz
	 PW7VLAvicUUIvO6PK+IV5chDPYBRsCewoXSWSluhPcZYpeZsTANR+wd4V31EPMp1pGTo1
	 qk83cOv5eUXYPiMsvNnBrUUMiDY8nsLBDO1fO/r9Xilfe1YuQbqZtrWArdPGwAAp1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lmKcUeWq;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7E0606A699
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7E0606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lmKcUeWq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796681324;
	bh=KVP5yK00k4oDz0IMGboWbIxBY4GoRStULYIycpXQwww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lmKcUeWq0r3rH0UdKYblmFHnd6n77qEVQSaXvWMqxjQOywINgHglzYwgen817F4e+
	 Niu/D74OlUYhEito1PxC1kKgwaXHN9USZ8u1+hfjWBldtYkMILDvbKUU2/oskk79/g
	 /ygCILiw0jqgHviewDHOIj/hiA6yDTQU6KTP4l6Bujv/c3ur6L/nJBcxKawA1XuSJK
	 UClBgCcvI0lfPWVtwDzBxhnT4+zj0bhfHo+fQLe/c8eMs+exYoi/7Ax4JyTm7WB/Zm
	 05JKO5wJ2ZmWCdj+NoQ0DXDpeSH0v4c6v1eW41JEf/fbrAC0JYbJGjvHkFUiyoTSbD
	 3VotxH8uq9wqg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jjx7w5vDGzcGr;
	Mon, 07 Dec 2026 17:08:44 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: sashiko-reviews@lists.linux.dev
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-rt-devel@lists.linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 14/39] selftests/sched: Test the root domain rebuild in deadline_bw_test
Date: Mon,  7 Dec 2026 17:08:31 -0500
Message-ID: <20261207220841.513911-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248179@kernel.org>
References: <cover.1796296313.git.mathieu.desnoyers@efficios.com> <7cc515df44c4d54245ab5c3427cb3a7a3bee04b1.1796296313.git.mathieu.desnoyers@efficios.com> <sashiko-outbox-248179@kernel.org>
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

> Can unchecked probe(NULL) errors cause false passes or wrong skips here?

Yes. In v15, a probe() error will be a failure. The cases that need
room will first check that there is enough, and skip if there is not.

> What happens if restoring sched_rt_runtime_us fails with -EBUSY before
> the killed 50% task reaches its 0-lag time?

The restore fails, and admission stays off for the later cases. In
v15, the restore will be retried every period, for up to one second.

> This isn't a bug, but both death_zombie_hotplug() and pi_departed_moved()
> open-code this ratio instead of reusing the existing
> bw_of(ZOMBIE_RUNTIME, ZOMBIE_PERIOD) helper.

v15 will use bw_of() there.

> Should death_zombie_hotplug() and the four new hotplug cases in
> hp_cases[] skip when ext_switched_all() is true, as hotplug_server()
> does?

Yes. In v15, main() will skip all the hotplug cases under a sched_ext
scheduler that switched all tasks. death_zombie_hotplug() will skip
too.

Thanks,

Mathieu
