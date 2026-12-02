Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227266;
	b=LlEtA7nO16zDgnQJ4qC8xSqSznVlWX1GcRJFxqX6ywlczDJ6rxuAnkjGdFQLTwYgzT7D
	 swp+NuIfwhh5G2p+znaQO0+J9UbepbepojGHXfMX07ILpj+LhLzR7lHvWDsLeJUuHZa+R
	 ohDrZy3hz/dT0c9k9nOQD6ab8apRWvLlRJosLQtYAdOVsmbZdS+HLTIUZg8NXZ8i5l6/q
	 eyuMlYphguKs4Vk+tAF9O1pAmqPBxq4MoU6xA/mxra+XM31OCbtYGkada7zBwd6EUBxZ8
	 5I7OqwBofDPRL0Fn/Gl5X3n04dkVB/AVKostbuDv6bALrdcPd3TS00ecUnsQEj1LL2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227266;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gV+IpBOmR5aA099o24JskFSFgtYeyclet0Lw6sAS7kE=;
	b=BbCKWYphA8EfLcEAyK8EVcC7qzruks2od05+0Z6kRX+ZgZ/3amWZgnXwmOKickyXLCWf
	 G3PQNxc1KpWz4aA3HQcDeJpITTkXo4bQalyKFLqza9+9zms2+wJNUQvzYy2TTNs6qC+L+
	 LaAPvHBlqM0Lfg9YYEaLORIRENiy+9hC+WU/RgzrdXOWGfnSqhBtSEs6XTja1CiFQRmBh
	 56E225+TnSZSYDkYTSKhcSDGRVI/fQe54OTN2JvXaVbAoqPTrtY8vTV3mt9lRjfAI226X
	 pkcxYIy1WfHIeW6D4YtW5I2mdwHRfP3scVNrGbap5lnwM0RwXWZ9HmOmuYwtENVfq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Bj8voZ1r;
	arc=none smtp.remote-ip=95.215.58.195
Received: from mta1.migadu.com (out-195.mta1.migadu.com [95.215.58.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5225606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5225606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Bj8voZ1r
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gV+IpBOmR5aA099o24JskFSFgtYeyclet0Lw6sAS7kE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796227263; v=1; x=1796832063;
 b=Bj8voZ1rhO6u55BrWTEs9YJCTI1SJSEtQxaxpfmeqhQxWmH2GQxsb7p4Gwk+PnzZFbOOv6yM
 RWazridEUqO2q06PK9bPooI5L4YOt0VrRYcnZbgpz6ff7Clh6if2xauZ+cOlskHlNCbpekbFYG2
 R+AObXGScGJKKaCnoemXhd/Q=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1b1ba6a879fe34a8;
	Wed, 02 Dec 2026 16:01:03 +0000
X-Mizu-Trace-ID: 1b1ba6a879fe34a8
X-Migadu-Flow: FLOW_OUT
Date: Wed, 02 Dec 2026 16:01:01 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Oleg Nesterov <oleg@redhat.com>
CC: Andrew Morton <akpm@linux-foundation.org>,
 Christian Brauner <brauner@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Andrea Calabrese <andrea.calabrese@amarulasolutions.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] signal: simplify next_signal()
In-Reply-To: <aw_npjc1o6_J7-Kd@redhat.com>
References: <20261201203145.299191-1-bradley.morgan@linux.dev> <aw_npjc1o6_J7-Kd@redhat.com>
Message-ID: <89A26693-0D11-47A3-8F52-371A25E47F36@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 2 December 2026 09:40:54 GMT, Oleg Nesterov <oleg@redhat.com> wrote:
>On 12/01, Bradley Morgan wrote:
>>
>> _NSIG_WORDS is a compile time constant, so the compiler unrolls the
>> loop anyway and the switch is just duplicate code. Same thing commit
>> b7a8d7589a632 ("kernel: refactor: shorten has_pending_signals")
>> removed.
>
>Looks correct at first glance, I'll recheck...

cheers.

>
>But let me ask... Since you simplify this function anyway, perhaps
>__ffs(x) make more sense than ffz(~x) ?


could this be follow up? Or do you want a V2 with this.

>
>Oleg.
>
>

--- Thanks!
