Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013360;
	b=da7Xrk6Ju+SLAp428oXSIdFLtNlZjmPfoW0nf4/2/1QpE65kon4QjEVE3aCYOu5SKkse
	 CIFCD7DVB3yeotyjwQPfGJ/mBKSxkygCuwuTGTJh5RoqMHZqHdkINZKIIrdH2uByhEeif
	 DIUoA8d5pqUryCB0EAtP3cUK88YGpbf0qaZRNWP/84mYNFf9MaDvdiLTW+E1h3PyEfW0A
	 vbH3gVS0C31+VHUWScZAmTXpLxEXpMP87Hx842+opSPE1IyvXyjXqLFaYTwhHqN/AvPBS
	 gr6zpv+SfRyTZClze7D4Fe6CBMiPCX9wT9yCD3ZQMRdcoAyxp/IKfM52XwlkMq/fVvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KK2Pa7lAgIXm4G1UmrRyFYLG23lCWcrOnmvUplxGf9Q=;
	b=hG0s8sNbkRh4+hzsuhSo0clY/GQ/R9y1DSK+Y2jkiXL7OELMCGY0UU1tqdiqWaJv8xQd
	 kFpK4aPGf8XyHdHrrxAfCrzvKpborZgh2TA2GrdFWsC/cBnZqvIPmxVz2G4GYZwouydMP
	 WWh/FK0ZzD2+O6ma4XS9ag4nOWHFG4e4Jldj5XLvewANDGM/Df0Mv7jKWWzjtm8x/5hjx
	 /wzDkeNcBLOS+OhuG7jnFzZbjZEojHAYtmfWZRVC5R/yOnwe2mlHeOnnWa239vHLIGxh8
	 qZe3JAdNaUVgBXVzdbfhitGrgo7xgfwzLvrlAehA+ZnY7seav78YAVbu3QF9rmCKsRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9SK2Xvk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4B7606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9SK2Xvk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso99525755e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013358; x=1796618158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KK2Pa7lAgIXm4G1UmrRyFYLG23lCWcrOnmvUplxGf9Q=;
        b=M9SK2Xvk88D0l8IOLg0m1BOaBmVL82Oaat5ouciWXeC7w49IBVYrmzEIgpN62DLkTL
         F3iPVcVitJR1wNfp7amGn7lWNbwV9C+xX9I5xMRdw0OOrWYYm3pksyReiAwQDANR78Gg
         yJJsRWq7XiO0cA/LSQwZDbiMDfYigWuzAsza3jjtsxkUQK7L4HSJPib1pGW58poxpEfI
         995Kkffa30qp01Ry0v5mulW15lXkBeJnZfIE724iI4jDXZWqSed2LU/pHfaEP+HFpGvs
         pNb0m2XNHGZerCuzyPSjnF5RVyzTQAZnh8EUYWr0BvGH52x7TU5KWJjg9qMdjKo+KRwE
         AIIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013358; x=1796618158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KK2Pa7lAgIXm4G1UmrRyFYLG23lCWcrOnmvUplxGf9Q=;
        b=Yy8Kge0w9aGaN4JvnoFEZF0f8nkqhdC71JqcbCqgfN8om7/L2l5QiYp39fPvmw9/WU
         QuV952Xngb17Qu+pySTiESGknmmhb78GmWrZelyL06MsQIyiqtJkpC0vmx2AwKTDCtBE
         mMgYlHWgyOYpjxacqKBm/GuiFq44HPt9kaqbHiq9SmUpxhkIg0Dqgeed/QrIWN0Zg6wK
         INt/HOIvdIQen4wTg9CQKcYO1D9m1PSCA0zKpXObsjUQxQ59S0IekWx3c5jGpEfe56xf
         SGQjH6Fw3QhcCbE5UkPEb+Qke8BU3KnGkRZuMT9EidMN0OWfCK4rxC+JMB2olVw5djd8
         cbVQ==
X-Forwarded-Encrypted: i=1; AL+hErEf33JeCnL5rWyKRbAsV90o8fsRg45crX498f3BYWA1xhgt/r0vM7sRd2a57S57HVzDfKFVOa0gPe94Yh0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WEnc22ySVPsf6jFXpSVVYb0BTQFP3OOs6MDugpcB5ekcCu8UN
	ks98xKv/BISWT5qTsy4QRIxZBpt3XqjHKqUrspbPCN+J9BRV4CDw5pop
X-Gm-Gg: AZFdTZfEuR8UKJh6U9aDyaZxaB4CHrbpUvSWvLfbPrbrWiDlkuljup/m+FNrjrB9Gbl
	k0LEJ65+e5HLWAi7yESfFSzXNWyd4V5Zyj0S45CZ1bqFuXOwHq2tXzoxGNKDPQcunN3YNvmSHns
	xdEJAH0PFQpekb3OTZUpqGQjg2i8iD8GwL0SGRaNIJIpv8P8pb9JhETkP3CQXI2MN/uvqoJcgO0
	fWQylk8ezHR0XkLBONjel6cRI5UhrouGiTwaJHoQRm2UVwnRfQWnTWpXWIbA3rNOXgD+nqN+Dp8
	2Q0EWUwC9zqW7EO6GJj+rvfDp8FHf0dp+b0WL+pocgoYN05OZE6TUqnpLBSUHiBjJfuPH0IN+VD
	+grDDSotSxChGifEzOO77I8fX8qOd5GC8VLmsXN2ISpP0utJivqcQyEbn4R1uQ0yZWeXGVADsnF
	kAqDcTOdM7HVOhfmWf6Wc1WBCNa87P6itZNRzwl9VK7wM8l9Ngng02cxZPV1vsokhEg1QV6+UFN
	qHkXX7rIr+OU2dAcPqf/4Rp4YDFNEz51x1mFxRM/G7t23NKbnfoQDkLU8niahGYJCXhCRagdM3Y
	uwqGpmOTcyWfFBs/Qx/nEGJ9zNsDx9zriZ0BD5vosC5OTwoNLUpcBX+OnlvKLbOIB4sUtXQnBVM
	B3BlJTbRHRrPbjtOq+6EAhWnlaQin9MmY6WDODK0ZEdk+5FfLOEqFXtcXOeI8NE/MahOatqw=
X-Received: by 2002:a05:600c:46d0:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bb88817eb2mr663329125e9.19.1796013357722;
        Sun, 29 Nov 2026 20:35:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-095-114-224-004.95.114.pool.telefonica.de. [95.114.224.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm567065005e9.2.2026.11.29.20.35.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:35:57 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Wen Yang <wen.yang@linux.dev>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Gabriele Monaco <gmonaco@redhat.com>,
	Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 02/14] rv: Fix ha_monitor timer and invariant underflow
Date: Mon, 30 Nov 2026 05:34:28 +0100
Message-Id: <20261130043428.28631-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <f373c9fd1652b4c5789fddd83a18b9e6e350c588.1793900349.git.wen.yang@linux.dev>
References: <cover.1793900349.git.wen.yang@linux.dev> <f373c9fd1652b4c5789fddd83a18b9e6e350c588.1793900349.git.wen.yang@linux.dev>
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

On Fri, 6 Nov 2026 01:49:02 +0800, Wen Yang wrote:
> Fixes: f5587d1b6ec9 ("rv: Add Hybrid Automata monitor type")
> Fixes: ab2900ae252b ("rv: Simplify hybrid automata monitors's clock variables")
[...]
> @@ -351,7 +351,11 @@ static inline void ha_reset_clk_ns(struct ha_monitor *ha_mon, enum envs env, u64
>  static inline bool ha_check_invariant_ns(struct ha_monitor *ha_mon, enum envs env,
>  					 u64 time_ns, u64 expire_ns)
>  {
> -	return READ_ONCE(ha_mon->env_store[env]) >= time_ns - expire_ns;
> +	/*
> +	 * Compare as store + expire >= time to avoid underflow when the
> +	 * system uptime is still below expire_ns (early boot, large budget).
> +	 */
> +	return READ_ONCE(ha_mon->env_store[env]) + expire_ns >= time_ns;
>  }

This depends on patch 1 replacing ENV_INVALID_VALUE (U64_MAX) with an initial
reset. Without patch 1, an unset clock holds U64_MAX, so U64_MAX + expire_ns
wraps to expire_ns - 1 and reports a false violation once time_ns >= expire_ns.

Because patch 2 has Fixes: tags and patch 1 does not, stable could pick patch 2
alone.

Could we read the stored timestamp once, accept it if it's at or after the
current time, and check elapsed time otherwise?

That avoids wraparound and lets patch 2 go first so stable can backport it on
its own.

Thanks,
Karl
