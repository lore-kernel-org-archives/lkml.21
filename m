Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824992;
	b=jqn4v45zcX+XHuazVOJFxSscK0KpEfzT9zaFzieWqGSQ9V9e3ITv4AUEc/cP5A082gQP
	 J49zSqvdygZHACE2Y3jxjCnUVZpSKJ/NZ76+TCMO2zWw9U/Vl+Fv+pWjdOqxzlapZfHWn
	 caK7wevqan/Kn7AX5bKCCDSX6IspwgmDfMcmEXrsgsBJPMSPCXmVPkp8EOa5SnlvYb4AH
	 s7AUgF2wHmZ/yBHPJlPiRRC4yGDdsmB7m+ci5nYjJJUH4QW6UTCHmmANecCfpDhYP8A93
	 SBCR5dSPWqSZqzbmvdrXbKXaZix2U1d9cQTa3R8bJhwCKDtek/QymAnmDYxpnC3kxmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
	b=eEHZdpH8nuTr995VnR+A43srLJk8TDGtPs2dOQVnLAOLAkGGYMyxZAGiBLUTMOHpKc3V
	 ZpLT8sp/YuYymzshX9TpBz7h52ryHW7wDGbNOrNe288C9Dpo1hVX4eEPWSF2afIgc5Knj
	 UEHg8yKn9LNKjDMeeflBOWo164zzzG3F5Ol25uSnIvEPk1vR7HK/qHyGYIpFp0KSfkFUy
	 hclpRZwb2oOWeflY6FWdZygVWo2eLUykAYpqqUaJINTlVFIZLxFpZ4MFcvjsg7AVO8K6D
	 A2kD8uZottgG3V8LwmmWNhsOhFMZpIZRtmJWglvOcxvnVpbQrR/GAPsq9FZo5FJcN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JVRMFNno;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8CE606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8CE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JVRMFNno
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so1389473eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796824991; x=1797429791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
        b=JVRMFNnotIlCfFzJar+qr6e7C23mHTE0bDwbAAUTF5wFGUUPjac9QWmPzH/ZGSWrN4
         KyXu+/f59J7WjFayVil0Q74a/cBEQPukLdepPXQy2tyRtK3IUUL3Z/MIUN8oL4/oFGjG
         UiuCks8+V4d/TMNAYhSz1ck5PPEkboduSP5ZP7jAlK+KNePQi2c+P+D4aMIJMo348Znf
         Cgd+q2+EFOYcYqCSdjtB0Tv4DoWKgCij4YPxBBiso5+4FDvSemk9lej21C9veUSzYRb8
         fDz2rLuWRcIQGSG//AZfXq/UW2qNzJ3G9MOdnxJ9XCaDtzQl+9l61I/GTAV5FPffBlHR
         lfvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824991; x=1797429791;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
        b=gl9LPKr75jb4Y9LJIbppmtt/CVgUQzonJq2rGdhQZee48g/P9ES/e+YZWoJwlcOw8d
         +CDyjSo+Wa6unzh+6c6LsJjfB/PuxFhwLcPyvBZ+pkM/1jZ+nhJG1qyRkEX9dD0/69VF
         60JOifyOAxxLjBoLxcvIVSqrwsaf8yqvz5Bsp36G1iAqocH2Wmrfg8PRUXJAXsms++EA
         KRvCM0cYSciCy86a7UJRVVs7rLZCuDj8/V+/G930fBTRm2WQAGEdXr3jErP7TrfiY2DA
         j8wG87DckVfvTc3BZe35VX2lsJwQkHx59Q1YF75FbJjHGCR9fe3HSeDGipTbebdqtqVL
         t2Qg==
X-Forwarded-Encrypted: i=1; AL+hErERxXEv61+IxgA/H2FCNmeLmKcMZb6Q0VnERBzw9tMeyY3IrUoHwEkfo2Eqzx9izEsv0PqQ6O7nSzy/YqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjKKAVrKs6rbp3r06a812KyxQKTBi7EDWnyelqJUwbTdJ/lGr6
	JRmsCyzUHiSr8/CKLJVgYBQ6pY/1b/knD6A+4Sv15Ur/ksoSPUwtKFknnUh+HSOFP5Y=
X-Gm-Gg: AZFdTZd+RoTIvw3tw03+Ji/FH0q8o1s5DJJSZhmKq6lvsQ2z7oT/etBvjBH6k/LW/mj
	0NYMpGUjilXbG2b59wgCio/olqniHSk0zAH68ghZ8iwkLLdFxa637cCvQS/j5QH6tsuQCDW9KWu
	7+rKOzrG36a0GVbTzGN2f4js1iUh5pTZ+aKbQif65OHSUxCJ7af0CPW9sWhcOPUjyzaEODngHCO
	sUd3RlA/4hhHHaDZJ/O2hdX956YnCmBTL2dhe7M+PGhTOz8Icrp5e0Ss3ma9HKdvKCFRRDnAigP
	ezORaU3gj8i5a604X/k1+aE9cUFJjIQiUXQlLvqqw/OTcgOpJX5/AIblrEZtW6Rw2oBfSuexAdW
	MdWj+l2W9bG/rfEbgMbcsUkn8Kb+8fTuIIJbu3UagEZY9Cn4E0gVMiHoSkCaEQbMQSzc6cGcsKN
	0H4eVwgk65LGXwBXr0hn9zmqUDP28DcEIv297FhH0YcHQvG6e3lu9sIeOlrPQBlZQVJ7g15cyRV
	Vgj9if8QZgo1MFxjCRkcdLItoh0SHO3g5diei3eb9ifc212aE5vajyff7D5cEZnfToGmnTRsnuC
	mVw0hjh5/qLc1c3VPBL8ZLxF0Rk9oNrXEyjTbSWADMh2sa/9JCktDShRx0E0SYF8L6d5f2gluVz
	KDh5npyAjlmB0d7xjuLEZHOr7gf5TVNLX8dk+fBDHi/gaMigT
X-Received: by 2002:a05:693c:23ca:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389bc5d3195mr2384832eec.19.1796824990563;
        Wed, 09 Dec 2026 06:03:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm8385031eec.4.2026.12.09.06.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:03:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH 0/4] drbd: fixes for the DRBD 9 series in for-next
Message-Id: <179682498886.6093.13132555855225772917.b4-ty@b4>
Date: Wed, 09 Dec 2026 07:03:08 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 12:33:27 +0100, Christoph Böhmwalder wrote:
> four fixes on top of the DRBD 9 series in your for-next branch, for
> problems found since it was applied.
> 
> Christoph Böhmwalder (4):
>   drbd: remove the unused page chain helpers
>   drbd: allocate the connection's digests after its net_conf is set
>   drbd: don't truncate the divisor in the c-fill-target 0 controller
>   drbd: pack the trailing union of struct p_twopc_request
> 
> [...]

Applied, thanks!

[1/4] drbd: remove the unused page chain helpers
      commit: ecb3e0ac033728e1749f1e4222b7ba43fb387e90
[2/4] drbd: allocate the connection's digests after its net_conf is set
      commit: 7198b760ae4f2ad7e5740cbb60e318624788c9a2
[3/4] drbd: don't truncate the divisor in the c-fill-target 0 controller
      commit: 92fef3e21305cfbc588c76ca1184f00eb150b024
[4/4] drbd: pack the trailing union of struct p_twopc_request
      commit: 22719ed5794a43d18b66356e3b3002574660fca6

Best regards,
-- 
Jens Axboe



