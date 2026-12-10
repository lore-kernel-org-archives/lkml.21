Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919342;
	b=bZPND5NUUQE2RkzBJCZIWMwSEp0gbLir86eaO2P2S3LAmBddr6Ot9nXgrREQZqYoTSXH
	 GRmOTCjk1ocbrg4fDbwQqS5RHuqz5us8+z/Ix7IgdRoP3DTsoBaAh9nzqJKSWXLSStH/N
	 JBJ4eJTv4PAVRsRyM6YFKEWjplCDPC5J+TTh++WqIQFN6a5/rSIVlFEkMCaLg3m00imFf
	 RWnIhSJ02QF2zmDrKBWz/ip3hm1tHQJepyIgjAndx55J52hr5Y5J5ghFdFBEt97d+dFAP
	 hYPzBPnR1z/Lh08MFcR8NEex0fVH7C6gmLOpecQq2Z6+hpKQ97TEdfhvhzxCOV+RmeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919342;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=R0VqddX36tW3Z38NayVTQJVm1bAkNUvPQ+ghCqtDPBI=;
	b=dONFKqKacfsHbXIyypKx57F2VWFFx2IWfrkp6Lju5M0tuwvGH2a6IZ2Ovt4A4i2Jc970
	 erpVJV1z+NoNntCctHdOIjK5VPDimjL/S2ajhsUgWKK/bn6ugKKtR6u8VUpqKkk6qSxdU
	 ykxFu63OoDWEjLWmW8dFa2Rfu8lD0SWU2jCeHhUhmm3CP7gVUJSjoZtCwLxX7Ny90NnbX
	 Du1ngHf/74BnHNCw4kAbdHS0Dz3ezC5ljp1n+AJ164f8Kv+lofoU4hHblIutyah4gvT1m
	 TEgWPR3qAFXDi9S/RYi+iqkOUDmq1HlU91UXFQkHWBXZs1KleTd6BMJXH9WsBIh7lyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M1MTKVhA;
	arc=none smtp.remote-ip=91.218.175.132
Received: from mta0.migadu.com (out-132.mta0.migadu.com [91.218.175.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7519A606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7519A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M1MTKVhA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rPZJMcvGK/depT4V+hxZNmPSugb/pcLQAzwza/3xh24=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796919339; v=1; x=1797524139;
 b=M1MTKVhAaiQrtTk7d2cmCxcA2tcTEJimO/ULVonLd2Uv+s4DGLlRNoIYMnu6FXgiGg7Yd82v
 CalnLQFhy8pqQvXEYKmv/PTSfV3vhBXuTM+3j1EEPZiXRyB6k1G6v0FG2nYv9vTG3uTi46J7Nr9
 QYhNOMAghYmnLTSE+5KyAGpE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 13a50f52a9c08ec4;
	Thu, 10 Dec 2026 16:15:36 +0000
X-Mizu-Trace-ID: 13a50f52a9c08ec4
X-Migadu-Flow: FLOW_OUT
Message-ID: <9d9cb421-68b0-4e8d-b438-39c504533b27@linux.dev>
Date: Thu, 10 Dec 2026 16:15:35 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
To: Daejun Park <pdaejun@gmail.com>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org,
 Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>,
 Pankaj Raghav <pankaj.raghav@linux.dev>, "Darrick J. Wong"
 <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org
References: <CAGMCw4w8E23k91P1yT1n6j2NS4WGeDfe57AtuTVRe80WHJphYQ@mail.gmail.com>
 <89b558c8-2159-421a-a1a0-1a64c1e1cf67@linux.dev>
 <20261209020250.7-1-pdaejun@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261209020250.7-1-pdaejun@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 02:02, Daejun Park wrote:
> On Tue, Dec 08, 2026 at 02:08:46PM +0000, John Garry wrote:
>> I think so, as if the write is aligned wrt the fdisk block and we only
>> support boundaries which are a power-of-2, then we should never issue a
>> HW atomic write which straddles an atomic HW boundary.
> Yes, that matches my understanding too. As far as I can see,
> blk_validate_atomic_write_limits() also requires the boundary to be at
> least the HW atomic write max,

Yes, it would never make sense to have a boundary smaller than awu max.

> so an aligned write should not cross it.


I am still not terribly excited about this change, as my idea was always 
that we would align the max HW atomic to the AG size.

Anyway, FWIW:

Reviewed-by: John Garry <john.garry@linux.dev>

