Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344845;
	b=PIQwnzxTzp+2r2CRZJUOJOfNg2i37vofJNA07Hk0DWCes5UG8Aib3sTAxwZtNPzOQVBH
	 MuM2NP+bCleqcOFylH4a/IViJdzok96TgX6xtHqgQcj54GRZqsDAIegiVY3DT9MtS9BPC
	 Gpckv0ggiyj0nBb+NWezOw2bQm8kOgshObp0vpv8vHlXzJ7n6xbNbCUdKOovw9hxfjP6m
	 xEavlPUsEWCXsbmFz1hOxiIAWwwoFQkXd3tK8erGe9dJuTA/QXOO8vzD86yjcddWom9LH
	 mhUjr6nNDTT0aOuazEBHw3z9wEoAoz2jhRtlH6DihmJ+MxVTuRMJ5usJAFN/HyuDSAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344845;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3kQLuv6tsC8KDRkPDtevqL148nsrkBerwoFtLEBM1kY=;
	b=PIwnjacBZHuewmzXbTWzP6JkIjeQyQdfinqUPt/40Z965hvgLmdwvG8d36UDii8X0Jdm
	 j3adOohp2tHq5BDgG4glFTDh7lOOcSD5mPkheFeWkA8k8kbxNSJRMlNUV9TWm9RDpFwEF
	 cKl0xNZSwZtohLykpMHU0nvs+5gwemTrk9rOB7NojNJ8G/3iznrHctp8VKw+g4ia3GTAv
	 xZ3Nb8lYb9kzrXB3vVEw6kTnDA6Y/GGp1mylj1i8yBdrJcePJlYYo/bevTCjb1n/GRa0G
	 VoBKrT39pKphogLQrUv9nr3h0pE1pzylJsSJJgtzu1WY5hQIVI2T/fxITbpAM+0IR9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sgHdiDHC;
	arc=none smtp.remote-ip=95.215.58.49
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4F1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sgHdiDHC
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZvbpDLGupkWzCHWDu7esUyR5FWduucbLDcD2meEqrH8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344842; v=1; x=1797949642;
 b=sgHdiDHC213ya4N1ZhyKZM9ebB7lyPdKUU9SigUr/XNvX4ktsAay9SXhPJO/H2LOiCrpZoKp
 OQ/oX/JXFTAs6TKEX6/Q0Olc8PQodJOq3FIrPXICUSrrluoIxXD9qF3QPUhdVVrjVqFVOMsbwTo
 Fa568k5g2SNbUXwegrwFpNo8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 37234d89dc9dc115;
	Tue, 15 Dec 2026 14:27:22 +0000
X-Mizu-Trace-ID: 37234d89dc9dc115
X-Migadu-Flow: FLOW_OUT
Message-ID: <556f95c5-0169-4112-b96d-641fbd71cf08@linux.dev>
Date: Tue, 15 Dec 2026 14:27:17 +0000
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
Subject: Re: [PATCH net] ptp: Protect max_vclocks reads with n_vclocks_mux
To: Kerem KIRMACI <kerem300yt@gmail.com>,
 Richard Cochran <richardcochran@gmail.com>, Yangbo Lu <yangbo.lu@nxp.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213150739.916-1-kerem300yt@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261213150739.916-1-kerem300yt@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 15:07, Kerem KIRMACI wrote:
> ptp->max_vclocks is updated under ptp->n_vclocks_mux in
> max_vclocks_store(), and n_vclocks_show() already acquires
> ptp->n_vclocks_mux before reading ptp->n_vclocks.
> 
> However, max_vclocks_show() reads ptp->max_vclocks without holding
> ptp->n_vclocks_mux, and max_vclocks_store() performs its early
> max == ptp->max_vclocks check before acquiring ptp->n_vclocks_mux,
> causing a data race and a TOCTOU window under concurrent sysfs updates.
> 
> Acquire ptp->n_vclocks_mux in max_vclocks_show() and move the
> max == ptp->max_vclocks check inside the mutex-protected section of
> max_vclocks_store().
> 
> Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
> ---
> Tested in QEMU/KVM on linux-next (7.4.0-rc6-next-20261211) with
> CONFIG_PROVE_LOCKING=y and CONFIG_PTP_1588_CLOCK_KVM=y under concurrent
> 4-thread max_vclocks sysfs read/write stress (1200 operations) with zero
> errors and zero lockdep warnings. Also verified clean apply on net/main
> (035e85510185).


Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
