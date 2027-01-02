Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879159;
	b=uP69ruUnpqDY1lIg3tkz7EhN97rY2gH2DXv2II5lunso86yIfnLcdFZtHE1RDHUHZoKQ
	 R5DckPMys+0m9OaG5kLgmuKSlyOx8Lk4DRnEBXHTWNh+pzZO7MqKW17L6qRBNE0LpFnIV
	 5hhzbVjDYzWhCxrTo+eA43wBomuPvFN4Z3QjpAfnLIK6VOS5ionv1fRUDh2arwrLqJ6gD
	 ioqnahhBXjiKP4L4JacMeGwvmX42efgfDSvwZVU+rKWL6IxlYChPnhPkKO52KA3PQqLsP
	 H5SMt4qaFdaLGoiNlx/+7O33PLbw6G7qB0bcYeQg6RXs1yfDqxV24x/8FXbGSnS6sBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879159;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cb/udjkwQdg9EMS0NFW+6qiuyeKYMCLKb1bh63YClQM=;
	b=NxqDYz6Uzdfy6FMuK5K1fnrDLiWSR2MW4wmCM6ljmn2peuk2B5HO47KC5Ag4q/awWbLp
	 si6o9b97RvUeUZHIweV2DgJ/SXbWur0qtKEJOItEHeiOfPfmmZrsEYemfQ5KmqB5SZ0NH
	 5pUOv/tVcI9mw5ShwTomQfxvmVBfj8k0YrT6YU+3OUm5h+ky/374NeX/3mL3HtRij1wfw
	 +OR38H3Ps8XGGTvMYExfTIdToXQLSeD7sgiRC/x8N54PIoLQ9w/x7dkmXPGBSfB8pdkrR
	 nht8AdGa1zXWdIDW1w3rBiCVCPeAsIKkkTroJEY6IKO5vkcGyCVrQ4EPIn11MPvDnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="r3PFJiH/";
	arc=none smtp.remote-ip=91.218.175.225
Received: from out-225.mta0.migadu.com (out-225.mta0.migadu.com [91.218.175.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75E4606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 08:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r3PFJiH/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iM9dWVwKPA2hJ12Gzj6GgmauhA0xGfjY15SEv2B+C64=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798879155; v=1; x=1799483955;
 b=r3PFJiH/WKxGpE35+hzCs1JDPTRRkpdMt24rpS/40HIE2sBZKTZYUr1dJvr/Oyxff/wYtroE
 9SeGkOesNmd/pOO3LuocLo2OwnbBn1OI3uxAQfAwy+VTU5ooqdBAZkllLe2puDhMfSwmKT3XO41
 +TLsL6S1OFiT2hYEkbj4M4CE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 01489cb39ca2c71c;
	Sat, 02 Jan 2027 08:39:15 +0000
X-Mizu-Trace-ID: 01489cb39ca2c71c
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: sreeraj.kurup@linux.dev,
	axboe@kernel.dk,
	hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme-auth: reject invalid suffixes in algorithm names
Date: Sat,  2 Jan 2027 08:39:00 +0000
Message-ID: <20270102083900.2668-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270102074630.2769-1-sreeraj.kurup@linux.dev>
References: <20270102074630.2769-1-sreeraj.kurup@linux.dev>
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

Hi,

I have sent v2 of this patch, removing the unnecessary linux/sysfs.h include.

I initially added linux/sysfs.h because I assumed sysfs_streq() was declared 
there. However, Sahiko Sayed pointed out that it is declared in 
linux/string.h, which is already included indirectly in this file.

Therefore, I removed the unnecessary linux/sysfs.h include in v2.

Please consider v2 for review.

Reference:
https://lore.kernel.org/lkml/20270102080852.3162-1-sreeraj.kurup@linux.dev/

Thanks,
Sreeraj
