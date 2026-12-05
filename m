Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479476;
	b=dmbxzM9K76xe1dDuOygqTZA0c5pwqxL8ubikEzSx4hLY1JSGY0+Wm/m6Kws3mTyt20rQ
	 Z4TuDae0IatsLVpVlYuQsQNRMlMNsPkghfBeUvVeV7tBMKlSNUZmByGiLZtvcKjQ4eLF+
	 vxN9p3FutGAlfb8VUxLXfLefsfxAqSHSs2PXJXxzXgI9ekEmPj8ekWUogSjdk/N4iMtFG
	 ZFU6v4SkZLrLQ6DFF3tHpnA1nPktWpHn3/hOCPe+y3YOWcvTwPzedwFdfqGwMtuVbhblG
	 9v0bLD3OABqTEIf+goLuNDu4eoJA5OKR4gfpJTUvS3wLPY/BLnMpHDheXbXGrr9lpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
	b=FHDyM6afgvClE9gdZ6hhp20LGPYg7MAj3RW3Fg2CE1Knq26aEmu17egjxq2uw69aQSd3
	 SeX8BQgEXDQ+OaUvyhmq5gasy/ltBgsCaUmLo4Qni/Xpf+cqNB/h8qbqLuX4L3wNpVp8D
	 57aEr8vutE91ZmIwoXZIczuP2V8gD+mzEXt5qWzyJvcX3uSgmJe6wnGm8q1mZbhK1aRtf
	 Jmox3I1q9qCeTYFGN82XyItwrVdXMQeDtHKWV6lB36RytFkiqe1hv6TJVb5I0tqxrgcQX
	 PLS/xY1BWWmZUlPeP5KxYg2P79Wj/fyWeHjX6lttzggtp2NFA51UuEhkYzo8nhKv9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jhL1GBWl;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3964606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3964606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jhL1GBWl
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387504e1934so2023204eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479475; x=1797084275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
        b=jhL1GBWlG6x/SHPKgIrOZ61ALY7QuUVxqsA6mdRyvxyDNabjMAPJI7Q/Ofj9Aj9K+U
         OEZ/+k4CNSCP0J/zje1P72ke14r/EcBe6QBDj/w+TEImLyr1YlhqpFqZcuI5d7R61ng8
         OpiXXUV2r5T3FM+kYUWLargjGbvpGJP+TqqvxqaPpP/ypqoZ6AAgJbDpGEJWTIoYEAzx
         +yPzHkb6OUniw1ve5iZ4hrIva1X2lLDUPqpKPfptQR9pz1LhgJVsTkwa/QhL9eE8K4Uk
         KNADRevWG2jAIpwXjLkUarQMmvi8P3nxCifUS1tHxJ2xTbAAMg3AC+qhJNnnqBm6TM5U
         VRaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479475; x=1797084275;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNdAcfNRvcyZC7C9PwZ2bbdnsFCl/OTSkudfiFpjRBE=;
        b=Lozejjdklq3wkiRkHyXFXoo1L0QZJunM6KINgV1SlmfeJOU4NlTd9h+BhufcZc/FXA
         +ivncY6XnQOsaBC2A0FPYEAaS9jiLtOAF+LmOLDzwpeLvr1V8MI7F8XphFUyQo08gku9
         /0ne8YWviOkbaWORoDhwuU5ryyVBbCpCRG8QQmmbtoEbmsS4Vnhxq7qhKMAo3VqAgE4j
         jv0GUT3C9xkENNrQjuqAZcnNYH0FYix846ArE9ml36fPRKdLQ1dX86b7jZNOC+mTk/HV
         kyB6K8tKjbcA0bF5YHw+NDGbY/JpMIaDkFPRrSOCmPdyiTVCe5r7ZnejtxTTXxeldI0t
         eVCg==
X-Forwarded-Encrypted: i=1; AL+hErEAmCB6Qazgx1M8mqMxnuV0tLUM48cE72iO6y4xqdA+zTbIAALk6uKqNCdMlGZtqMdc/m4vZRAryTrOImo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgkchVxdrcvqZA/SphSK0m+kUhynfLmIHKeLLmQmsgyzYFKaa8
	coqlJp/dhXABRYiNobx4Q3/VmXguGJ7HEWDxJQ2g+EZLdjueIMwJ/0Ofk/NjH7JkIuuPtpAvBNH
	ADyz4j48=
X-Gm-Gg: AZFdTZf2EQBFcqgWotV1hWo6NFdrx+pmK3kEy4Ozyo79mF9Sb8Wi8dQeFr3XFYZqd4v
	r4ZEJ0UKmlQf3rsJ67mjc/C6aJ9BK9qVmVHISD5R0kg9rGWmPaaOhG8NFiqnw7avOyDzV/5l93u
	LeOy2C0xEFuYpjmnkRUAyCh3BcCZDhVfER0318WJAbMKvU+udgjuyhN4ivkXgthLF92WnkvLqmG
	YkxwrCKRSh7BLPA2yr9LacYdMqmIvpvG+xtWtMgjSuBn6ftjLSy1IYiyH1LTOVcW5ZVumpvTCtQ
	mwm7dC9AfFbxTYw/dUSIwBG40x4QuC60muwbtLs6wrhGIwuKMZWYISXlhYa2jYtGPgdYC7QgIFd
	zBcjRvYU+XKCTiY6yDKIloxuQO+PIEoIjLDTRq18wgYejuJuh9A0NzbyLvy+hTiwSAE39mvVRti
	PUj9kf7hcOljqqn4aNypxRJ52Qdtgba45odVeuy5bfJ/xZpoWSDFc44QFAM5Pcb3y4WshLwytqo
	xMSauS/YTInE1ABhdkz5DTmYUheW+9hAPHHtpLs1NHxoC3tnI1zPjm1jy7jxRyz1a5JlxcovGm/
	PTIs2aD0rwWZ6Yb6rsMfZ1vByqr4fR/QT6zBlaUi+cNI7j1m3wrNfFBoT5ryo6AHWzXzRGvVSRm
	vU9XeTTvnXuC+17zrpkGOnZ37rvRJ5NhhcyuXwi9y3jBCx+a1
X-Received: by 2002:a05:693c:62dc:b0:386:c960:278 with SMTP id 5a478bee46e88-38752154359mr5232182eec.17.1796479474686;
        Sat, 05 Dec 2026 06:04:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27548551eec.7.2026.12.05.06.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:04:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Mikhail Malyshev <mike.malyshev@gmail.com>, 
 Felix Moessbauer <felix.moessbauer@siemens.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205104926.1213768-1-hang.zhengyang1010@gmail.com>
References: <20261205104926.1213768-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/io-wq: don't change the io-wq CPU mask on CPU
 hotplug
Message-Id: <179647947389.12625.12311286934873329999.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:04:33 -0700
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


On Sat, 05 Dec 2026 10:49:26 +0000, Hang Zhengyang wrote:
> The io-wq CPU hotplug callbacks set a CPU in wq->cpu_mask when it comes
> online and clear it when it goes offline, if the io-wq has a worker at
> that time. Since commit 0659e44ce739 ("io_uring/io-wq: apply the current
> cpuset to new workers"), that mask is the affinity registered with
> IORING_REGISTER_IOWQ_AFF, or all possible CPUs. So CPU hotplug changes
> the affinity:
> 
> [...]

Applied, thanks!

[1/1] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
      commit: 9eabb686b85ee4e59b988fa8a593e102e2cd2547

Best regards,
-- 
Jens Axboe



