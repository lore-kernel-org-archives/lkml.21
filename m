Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916478;
	b=v4r0qUm2LDJpOzNeDboo/Y4/mOyMjWofuacrw3YcmGhfFgorwZBF6Aytd430ZcPSrhlF
	 Dw36b+aZqx/wKtAwacgguucYwZOuUaILrZdrWsZvHazVgELRp2VQwSYQBBgkoikGImqDc
	 K7A6o1PlEDxJswZJGJ6bdmDE6WnbWGI59n0++yzPsoEuEQ/OPEGbmBEZzQ2KR4sCKYLNR
	 VaXQqob3ALNI6LgmmgQ0FWz3IACJzJfz8fv+mqCjdjugxi/SmFptRdzVv2pEaHc4x6LJ5
	 wurdo+NlDNBfxZBL/nPIK45znVp2ul26w3Sbcvc+RHOO2ZawTdM7E6NSboOt3s/cM1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=SCCT/fbc8JlKUGnggS8gFC3ZFTjWGHhmJPYcIZi/fBw=;
	b=H4FVTzV7pOT9uxrhdWt+JXd/+irW7C4GPfe2u4dhsHOVlM+LQurNxKr0xamGI35gNVY0
	 DbW6aaeNWO1yBMy3tMuZG32vmS9mTLAzDDxKfa7lTCKTq67DBeY6nrMCJ36luryydKEwQ
	 p3kHGuwAk2F3o+XI1fZAyloFGeu/yVYegSCXqWKvahCEOGltFKv0G4UwSLGAo8tqVbX4K
	 YMD2tM8cBumNkQLRMXuck432oO7aMf3iGJm4yVibtaHuh4TQpjFjnnnXZEsLIH0q6Tk1Q
	 vGJ8AzZyQQu0bT3TzhqKHAyleeKEW42iCSSHb5bS2omW1igvXNI8dBYXtUceooYW2Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxD+7Kbd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58E6606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxD+7Kbd
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3bee35a6c17so4399221fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:14:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797916476; cv=none;
        d=google.com; s=arc-20260327;
        b=enGpMq8VLk4ax41yNU4nbAnwYldwUnopCGzYSKJc/xKMwQ0v14iUd+eeE1DT9zQni2
         tVIUwQAvX1a5pqK+wQp8JKI9Uc4GI/ATs9jR1sartE1QXmC22JX+IlrmZ5azwSNOoYZw
         DvZidIDnzyjJZq9mTTKfh06HZKrxdD5Ui3GmYmwd5TNsk5kezsDHkVApPVoXPxLs6IMS
         nE5CGlfkwn5ayFnqCKtxkL4LcXmBnaTyomf20ws6B7qJP/wucXihEC1dJhNJMDa1o1oJ
         mpQ6tEAy6ykRTS/Y0hW6YrlGXkgJ0isBlOA+zg13OCIM9ByLqRKCp+fRAIlI557vg3nj
         BacA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SCCT/fbc8JlKUGnggS8gFC3ZFTjWGHhmJPYcIZi/fBw=;
        fh=UqA4KS9r/hgeG1RPxuSSfgGQ4LtQRlGiNOnFHhFm7vE=;
        b=b/XFQ5TdIgB45Jym6KmvWRLsDK9sjIh3jkYCZzVqXzQz4qLR9XPfhKSgtdWPWsSYsi
         ekFHXEDLNzurTMToBi62+cCONyEJMDynDGp0q6MGUYrAhEykapt22ls1M7iyvSOhwvF0
         h6jgHPCXVIxwNt8lsfpMwJ6mUWh5HMkZm8I4H3uj4NDkYJagdzk/XOKntoFhbYuNZe2e
         8RnzZOj1TmhtqZdjjvvT9ziujIqhQxnAf1SspRLBrpN0NOcGKVSES5Z7iANfaiLRAsmF
         d0dNi5tgFRyvt8qu8ZL1+O6BAgLv/LG1JMQWMZO5XAaQ8J6wQPvXF4XKF5LyswJOyrWi
         FZlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916476; x=1798521276; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCCT/fbc8JlKUGnggS8gFC3ZFTjWGHhmJPYcIZi/fBw=;
        b=VxD+7KbdgZ7pfh3D9j73mPuD7fdU2wf64fmNYYY8a+4oVKct5Dknc2Up7I3xRtVYhu
         cim2kYwNvzUHhWEjSWc3UBQ0sY+TtElOgMLNcv4olxbKHm6NZ8P44/q8o0g407sne6Ur
         YN0zLQUdoM8T/qZETzT/+9QU40J1mtDJWMtqBX4uVVacZHPYnOwpzZK9alvd+OhmxsT+
         KJj7X/vHmpDWamGOBrYyHA70vPNdXL7gyuvd+icHdnOeKRbdziGRjNq91ZcAWVj4Xtki
         Ectg/ZJ1LPkPGjkc3VeD5pIqFT1loX3DI44kuFUOFibm9xYq3+RJiJfZX+NJ6tScsmKF
         bUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916476; x=1798521276;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SCCT/fbc8JlKUGnggS8gFC3ZFTjWGHhmJPYcIZi/fBw=;
        b=QksRpW+IJ7bgarV0t5MKE/377ixJNJiqZyW0VlPqBotgL5CYwdj3D/PQ6CV8y5qhOI
         nNyD3EMTp8ALkxds54jYHzvHNBidqCVWUBsINSf0MuYnj/djIsMQFq83oSL69XvAdlBC
         ON895hPQZIyn8w9eAUc5s9JMU4s8G/dmbdq6uxHSHBpN87z/cOoa9IEF5g01QiYi+Ryd
         uNglb3MA6yKszWl6KPPp/mN4xupiR+Uj1KH6kI54fAx8YDXb+enZ4xiB3yRHqC9yDmn8
         egQdjA2MzApYosi73QSxF+nImf1lF2PldJ3oy1NojEb8tBURFH+mO3D8wRWKt2N0qND3
         +WWQ==
X-Forwarded-Encrypted: i=1; AL+hErG+GmasVWuQmUOZsctM2EPTDjUTInc0OVovIrOjW5IobG9J43sdQW1dSdBRht1ZaBUllC202ZaiXd7RNY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQr5InaswCVtgYk8yVTlOXV+vjvrb0tpYQdpSM3huCbTRiXxSM
	9nrtFizwnT2qJhFv14Od6kEl1YKoaEk/nGqq46S3QDqcO8ejCs+whD1nAt6VebodN9b2o7dh/k4
	R1EodKG6r60cGOO/vYfGEI5x0LrLok5Q=
X-Gm-Gg: AZFdTZdHDyIJtm1sPHketPsdGl/Sd5XNYN4sPV/4liewnjvyxateMAkW3Ze+TQSzW0m
	/BBF9lOUyFJPevjmfClwTYvMEEvnLiKrtXQXJg/+joSRBUXSB/kFSTnQPfiM+t8ubNn14BnP7wC
	wQN8rQgawn6rqfzFoaT7vL0JiF7Mk5jcUxKq8TIWKf2gr7mYhmNx8PjsQh9SBxLJgiIdU3DvEnV
	3ukdmzmQ1f1kO0ot9jI1+O3Xg4yaMYdf/aSybwgmMsQGmVtqd9EjYHElFfpoFZR6DRYMsJdx1Dh
	duBCdfH/ioY0nRdM/GSM1gZWoIZBN0QEnUABT7gJQn+UCKDY+3bR82RNtLr2sfNxcEeBsr0jr3t
	BHQAGEtBH6NRvwU52ifpwJchtE4LnvNB107jCD/NG2YiFpneD/KBZsfSL0srxJdQN0DymMgIL3m
	AtV5Hg4TmLALbJCAo=
X-Received: by 2002:a05:651c:1607:b0:3b0:4264:988f with SMTP id
 38308e7fff4ca-3c253b5cccbmr2528721fa.7.1797916475482; Mon, 21 Dec 2026
 21:14:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Tue, 22 Dec 2026 00:14:24 -0500
X-Gm-Features: Aa3M54rjkFhlbIlJjWzsukSzR00m9yLkoFqji2oOuJ9phyaiGjoFKGlnXwq5dGQ
Message-ID: <CAESH5odjV5FnxCxX8Qps7SmAoM3tSX2jXKPE9DYxA8UX4qDR3g@mail.gmail.com>
Subject: [BUG] rust: cpumask: CpumaskVar dereferencing can cause out-of-bounds
 accesses with CONFIG_CPUMASK_OFFSTACK
To: viresh.kumar@linaro.org, Miguel Ojeda <ojeda@kernel.org>, akpm@linux-foundation.org
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

With CONFIG_CPUMASK_OFFSTACK enabled, CpumaskVar can allocate
less memory than the size of Cpumask, while Deref/DerefMut return
references to a full-sized Cpumask.

On 7.1-rc4 (287afdc7671a), with CONFIG_CPUMASK_OFFSTACK=y
and CONFIG_NR_CPUS=8192, the following safe Rust sequence
triggers a KASAN slab-out-of-bounds read on x86-64 QEMU with
two CPUs:

    let mut a = CpumaskVar::new_zero(GFP_KERNEL)?;
    let mut b = CpumaskVar::new_zero(GFP_KERNEL)?;
    a.setall();
    core::mem::swap(&mut *a, &mut *b);

In this configuration, Cpumask is 1024 bytes, while the underlying
allocation is only 8 bytes. Depending on the allocation addresses,
the optional Rust UB check for overlapping memory ranges may
trigger instead.

I also checked the relevant implementations on 7.4
(c912c0c963de), where the issue remains present.

I wanted to report this finding, although I have not yet identified
an appropriate fix.

Best,
Georgios
