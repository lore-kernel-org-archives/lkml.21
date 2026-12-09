Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786529;
	b=dLR90Ex4nS8KGMVJFUHeEows3jdCG1bc5BIRh9rTQOB/ilNTQM/Twupe9JOwfs+DZgj5
	 Nt6k1Vy4ThqFoFwtUdc9aGVje7OtYaTQ0nq0vBeBMmdaRVmzo18v1nQJkKZu4Xy+TXN8N
	 xSjZE6zfvOhJGarHEzf+XUp8IroSg730HVgsW/9xv9Qe4MLRc2JbIfQ8b4en4gkqB+4ts
	 eZYYfovf4bGuxWc8l9KCosRTSyV6NNqWXYoTapY9/J34KpmPhNXm4oQcStK12BOZxOv6M
	 Ybsnbj3Bj+I5YophtvHrcFokmMqN7YgeOwyLxuOgEYCcVefluvBmb7sN6p/zSMmfRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
	b=yRduIMyZir+FP77FTIWRb2qy7659ybmj3t+eTzQ8Yh4L36D8AaRYH9gAFVU11NTZ681b
	 /c2hTtou8cUuz1QxhpUdgNHn8uLqLK1eadiUC7FOpxBJ2gANDZxzPU/5QELrLJZOycbKG
	 UUyhKFnKZ+33jZhjHM9pRogwpdvTqnHtk/07wkAHZW3ltWm7t8zDMOogtgOmbF9fvFmSx
	 vxbPxVuldSHeQyWRSNSdaKwXB5hStWdQMK3pzeP62/dggh/FfttrFALZqu/UqHQpXfsDM
	 VlnLdQWnBuW3HjNBYW4fKzYYEkwYaBUxv9Zlbg6kceYAfmIyHCD9wIBU2Nf2VdoZKKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AOpbQ3Ho;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D0E606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D0E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AOpbQ3Ho
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so755781eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786529; x=1797391329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
        b=AOpbQ3Ho1KP2v26WLldwo6BjDlNzCb7CGmC+Bof3Ic8vEHOHM9LxG8iZ2d9LMUMB86
         Od7k72klxmp2THIqijcVGqYltN2NPq4LO5rY8Wi+tTkcs1k7TT+Q8mS6tzEn6q3JrmbX
         xX0XBPnf/9STmAa2AEjGMFmxsgtj+Y8725WaTCRn9Dm4gHGFf5VhgZ+BllDgULFAG+mZ
         fVzOUvJgP3sMvLtO36YvX935MX2L4aBVCC/dSi8qj0rwnPRSjzgpyiHR5t2KTZ/Mdamm
         xPgTidmf81P9YDSw7bOTM8qY3oGx41z8jqlvRgG2Lez600wMoOmBK35obR20Pf0xRIOb
         TX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786529; x=1797391329;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
        b=zr8A6Gw0sD6fYGoMkeEScGIWlSZDsw2uyZqanEHn0bgucqMdOsFDoms93Eaye7SPBY
         A07Opp4QiPct9yu+xoctIvPxK3COBVe1+wwzrnQMMxjijI0+k5dJGDj/JT0RgyR8kXLt
         8Cv1AJE0Gil6LN7g+OG7ISG5Jxk1WWTuDiLr52o7u+9XlEZTr8pyTbH/JQ5W1s4JvZNU
         RY0mSNAcPBmu2dbNL7bllzuZUY2MB72vXucL7JRYWYABxXMdsl+u8LDeBvXw9yZS4X6U
         gusjUMQrbp0AqjOuB42rfJr8PSFT0TSo4reJL8UXxyz/mWTQZ1vaHS9KrB/PDZkG+Np+
         aI2A==
X-Forwarded-Encrypted: i=1; AL+hErGM45vndGdl6gHSqn8eH5JUC4O2vP5FPLfd6Iy5uwOffbJkg0B3DoPDwHWbl9+xjRIsqf4XDk6n8lUzcsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW9fOAEoeABzMwNrLRSTQ9kT3E0mqmNJry5Avqv5ZTHHbFUKRJ
	XjpIuFfaRnhGQ27sq1UkBF9uinTPSiG+srrtdWdmnhaxisEYaMSutyszHdqaMT04FiueduNuRGW
	GevN41pc=
X-Gm-Gg: AZFdTZebeDcp7sF0t3pS1TApOIDQ8LRk2pvSCI55uEmmC9j3duqFJmr8+PvrKZXILh5
	qRK5tYVGbNg90SZ3wqnXyoJN/wBZ0xZbnbet5XoncJIW9yZYO78yZDaoywOuq6cuJDp5EX+Wh4C
	lj61PCAdX+kzw614QxhNxOQKNElhNb+oUDSrJ37ZD1iIGSyzNRwQDWgeQf80KKXfnRUpqOXd+3f
	aC0NigmQweR3JfIZCTaK4IsVENTBv5N38GUyEOYOPF3ZfLJH3O+YOq46dQtBO93xO7KsLGySNwH
	X2RSlbH0iiJ8u53HhHCPdyYzSMMEPc+6q3E8ntULqxp53rDIF+pYQGNHHuhUlyfsxXj/IHe6VTd
	zvUkNX5nJHyxEWj9MwuCeJbLyiTC//pE2thFNytIbAnLqKYSvskXHsn3ugXnW93litd0G+YOVs6
	eOXlf8tHIG8eM3+z/KL2Vv02HPP6xyyxuUj6RA225CuU0euOiCtSGb0kOBE1IB6LcixttUSvxSx
	qD1+DG5k+xFq5fNEY33pyBs8ZFLtLghTXNFBpXgNu77k14uULT1iASDX4O5OY7tPmpmTayNLJxX
	C4MA6kw58z6tIS5kmxF35ZN432kscMLXhsDQZ0rmkIvr0q0rEgJobtrU9zFmRPFbVvTG23OtJ5y
	qFvxfD5Bb6SQs/0jl64eVRQS8fzex2AgXoqaRKYHEFosCiLSaYw==
X-Received: by 2002:a05:693c:41d1:10b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389bc389b98mr1300239eec.16.1796786528489;
        Tue, 08 Dec 2026 19:22:08 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Gui-Dong Han <hanguidong02@gmail.com>
Cc: cgroups@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jia-Ju Bai <baijiaju1990@gmail.com>
In-Reply-To: <20261206150222.1382977-1-hanguidong02@gmail.com>
References: <20261206150222.1382977-1-hanguidong02@gmail.com>
Subject: Re: [PATCH v2] blk-cgroup: document benign race between use_delay
 and delay_nsec
Message-Id: <179678652772.15559.2578383387644213496.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:07 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sun, 06 Dec 2026 23:02:22 +0800, Gui-Dong Han wrote:
> blkcg_set_delay() sets use_delay before updating delay_nsec and without
> memory barriers against blkcg_maybe_throttle_blkg(). Document that
> observing the two fields out of sync is harmless because throttling is
> approximate.

Applied, thanks!

[1/1] blk-cgroup: document benign race between use_delay and delay_nsec
      commit: 6266125b0cbad55cff820b99b880d47d51e4ea8a

Best regards,
-- 
Jens Axboe



