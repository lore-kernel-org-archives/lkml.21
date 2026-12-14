Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211261;
	b=H3q+svOz/u+WNEFEQPOJ008Vw6nqjKNmdPI+vR26jVMCmtdUpJQ/QwpvKh7MYSLqQkPr
	 mN93DEORof5+WTW0ZaQZOBfuuMGKv88dDSiD9PUjgiCkxppkIkMJ5+UwMQLmryAvyc4gP
	 xgPHvy1Y/kz+JWlRs29bnJefsySFljeOdXR9krcMRwjvpwV8qjLnFGSJieVxsAS87ihfr
	 L/6aVtYJiR5fMSKH6xwP8DksuHSjnVSGi9lTZDNPYVD0TAP7kHMl9nTJguHioUZtjiSD3
	 n7hgPF98ZpDn1Srms3tuDkntadkpV1SuRxltsklSxbi+sEaKJIVgfnvUz3mt4RdQ6BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211261;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MdI1+/ozZqeVusNo+ztK4jZpBCwnw0bYGGLY7jReBnU=;
	b=y8FgXF5xprc/NDElUSYFodqhImhyLFz3ZhD5c+cP66juxOMiBgLfhmvmPOeDm37Q9Dpa
	 AOMVlT4kqluGhp9aMVDCdzSyIW9zTketYY3Xz5zOT0oY97XHuKK+SFVk+1C6JQeX+JMn1
	 kpf9TnbNosFdyuvptMZCr5sPjm5Opd1fck6jzpesDgBqKwbKcekIv/zkwDEyh1m25rn3N
	 wpXmwZC0QONSro3doNxlpJNHNoSq1FsSJPcNG5cQq3rxMXfPoPpeVofjYqNqk6CQ03EO2
	 lPXEvuvtpWEbRJ6zeMQrzzl7h43+ZGkDmNvt3F9zYPq4MWmpIZcg8T6kCZ1pReGtjoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XrIErAl0;
	arc=none smtp.remote-ip=91.218.175.176
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B8F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XrIErAl0
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MdI1+/ozZqeVusNo+ztK4jZpBCwnw0bYGGLY7jReBnU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797211258; v=1; x=1797816058;
 b=XrIErAl0GxtGc9pc5uBtXQt5mcE+vR4+kIYqsGDYtnko15moJOjLCxTAbKUpAQ7diZ3N+uzh
 b2xAVBvF5YQKRtLQhpZb1DHGjIeaJBt62kqPsonP2c5n240mfF4AZiGUNBLeowpGvEcdN5haprX
 uTdlDjJNr6fe7LP9TTGklCCo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3fc2b10e4ba425e;
	Mon, 14 Dec 2026 01:20:58 +0000
X-Mizu-Trace-ID: e3fc2b10e4ba425e
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jens Axboe <axboe@kernel.dk>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Ming Lei <tom.leiming@gmail.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Hannes Reinecke <hare@suse.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qiliang Yuan <odys.yuan@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] block: skip quiescing the queue for the default elevator
Date: Sun, 13 Dec 2026 20:20:48 -0500
Message-ID: <20261214012048.1486229-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261015-bug-block-elevator-init-quiesce-v2-0-505a2b0b1c07@gmail.com>
References: <20261015-bug-block-elevator-init-quiesce-v2-0-505a2b0b1c07@gmail.com>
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

On Thu, 15 Oct 2026 09:52:14 +0800, Qiliang Yuan wrote:
> Setting the default elevator of a new disk quiesces the queue, so every
> disk added with a default elevator waits for an RCU grace period. Patch
> 1 skips the quiesce there, which brings START_DEV of a single-queue ublk
> device from 7.74ms to 0.68ms at p50. Patch 2 renames a misleading label
> in elevator_switch().
[...]

Hi Jens,

Gentle ping on this series. Patch 1 has Reviewed-by from Ming and
Nilay, and both patches still apply cleanly to for-next.

I send from qiliang.yuan@linux.dev now; the gmail address above is
also mine.

Thanks,
Qiliang
