Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023790;
	b=nkgnjywS6uVeptg4syaokKq6xHGCHKKP5LXk4mQ/KxBA2CiN+PMCJVj5qsFDfNUi8Dc7
	 gUJDzHs14lBRfvA8vAIWML/CHYD6NcBQPc/6DgP4v9f/oMK8Loi09/YY6TN6GKDg0Uk2d
	 PaIlCG5QHcmjKuR6qtuyMv5nKmrOol9kGfRdq56px0f05zSl3adTWfX5IchRgy9xGtZq0
	 EzW7GZmSuwPRlQ1ZdaGFbZO1+bppO7Ki1xCrGeHoayAeDY+FolRfZJHd7d+n1jmC6WKzb
	 CVfDq5BoCMgCfcHar3aT2AT6By6idqBeJRnuxZr1uMgnyjwCtJO83NkaV4TD2NzSkQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
	b=XYC7beScrtK2lu1ATgq4Diw6zOCD3PIDP7MwDe8u57WRGYPLk0HfLDRiYoKnLd2UL6Y7
	 +9z2UuL56b9rOaOidZhHXl7BnMY9VKKOsviHOltC0/W1ZXCKy1yQ4otbiy4d4bfI0N4by
	 uyC7gA6U1svV52w+uu6U/Y6PfxqwBzZMlgPMaTe2LRQ8TlmjM7T7+r+/L7B+XNaOCFK8c
	 VDPfr475pwW7tQYsRlPYqpnbPsx4vKC1Ee2t4bvpi6rUhTyPHIrVeQv8HbFHLPYTLJVCh
	 3yROLtGCybbIZUAq7jiY0SLzxf/1ziitorxtnwacfQ2FyxwDjkScn/rsMffGlMgPE6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lr92gxQU;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0746606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0746606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lr92gxQU
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2685244c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023789; x=1797628589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
        b=lr92gxQUP/G94Ri2Bms1MiUOfsJCDw3xX4mvdUv81DSdcH4ouy8YpLdzZIBoTHMiBb
         Rh8rkdRjcoEq85woXDnjE6+DDwfCrK4STXrVO5uuUIb/M31au7QvhB3xqa0YR07JpcpF
         isbpxfn263Xx1C33jLkBAchYd2optVj/EdmWq6kZkDt8SiT+q/gskG31TRiRCEtBdH/R
         milMrfSGv4e5kRaiAcKpELdy2EkMa8XsuJtrll2BDahXTCqkpnCsk48gu9x3zbaJFhbT
         3kzk8Fs+8rMQRoSPMrKvEA0DvIsvYiLURp3qOsRs54pTvO58Vzt7X5Jz19uw9HUo8xGs
         8jKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023789; x=1797628589;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
        b=aHBTUXoRRwNV2Zb4hBM0aJ+eIymNvbxjvDsJHHTPyHu/H+O1eNrN7s0RAX1sX1NIL+
         FINN4peAApbgxYHKVoC9WD+OtOHlFdGWn7EOSAEQGxN0jfCnan1BadnzzIbM6yTTK3FR
         HyJX8+suSJ7C3ar0OSRGUZXKQj275EJXGNA7cxEl01tYpF0iI8bZUdBs8lwp7VymEB8J
         A0w2bf3t/dGu5kfHP794RrGGyBddZMyilX4MjKifrCLvzQ2HitNvC2b4aGXLEAcIgjq0
         qfHWX9n9xeDi88o1YeQyIsoVhpaCy4Ry3MvRTdar/diN7HWZiCMPIuPnv0JUMrT3Rtpm
         rvQQ==
X-Forwarded-Encrypted: i=1; AL+hErEQseUsOjznLEuW2K2D+SMuKtHilO06iK50hYyY/NJrhU1o/NkhrVVb6CNMFNueYhKKBkCrNsTW1jmN8jk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zRxakFAoiNbbnt89Xh+tR/do43A0Nw/+QXDIiB7BoVIKnmnN+
	KHl/F2zNFLptaI/aVa+XyJtUeQuzcMQrRmDlNXpp7YxAHwdXTYJC/cpvo8dWpEthKyg=
X-Gm-Gg: AZFdTZfMj9qlBrCmGaxgerIkW6SVIst2BnkhYdG27bcCYshUiY37q8JLHHdkXqCIzHU
	45GfUu+CxV/5/+6fEpv9VfBURjo7RupeJOefFCPbQkaQmkzdgh6iN5bRjnY423o0PNFAr73RxPn
	XKWKN0jIsoWT90y8fGxFcqMf0OJCj3aqIZOOapvS7Myp6Irb+tJIizo6bosn+vgpAr6pGBRlgyN
	6DNDf7EHh0ijX0tGKjx6hWu3rkHxLzzRqTGZN/SCtZxNDGvW1FGmLWnVR1k2ux7qsaMJxZyK8XO
	mUQ3v5eRDZRstqOKuZ96eGWDkPw1yQRnJdlu3T6iFdnP8hy5RdxTx7VkGnI6voIHpZApxI6GnE+
	K+KKsxX/0TAoVwCghz6awph2MqRYt1grFxskdQhIWAlYI/MI4WGlwk2vfJQTfn4kl91KxJGXjyC
	H10uuBhVjeOry7ZfBH77c5Ryh+LH8p3MwnyKNr1T/eG8AmhjT5enGzfSNVUQnj0/JtAJODucm+X
	gDps6ON1a1IIfIxtx7faOBFchfPFNVyNnEzTCXCZxGBBvvr7CwzQfmIOzLe2MZ+bxQYAmofSfEE
	F0XA7Vl3QemA7CVXrr7UUkFDdTIUSBxk/FUK0WoJkeMkS49Ka3gv9vs3S2Ydoz10r4ZhibbQqA5
	H4C9fe3pzamK/Sln0yfw6ke/0fFh92MsA4hOFlyYsBT0DWGM5
X-Received: by 2002:a05:701b:4206:10b0:1b2:559b:67ed with SMTP id a92af1059eb24-1b614dd9ef9mr3137215c88.26.1797023788839;
        Fri, 11 Dec 2026 13:16:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Fengnan Chang <changfengnan@bytedance.com>
Cc: Yu Kuai <yukuai@fygo.io>, Christoph Hellwig <hch@lst.de>, 
 Christian Brauner <brauner@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>, 
 "Paul E. McKenney" <paulmck@kernel.org>, linux-block@vger.kernel.org, 
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>
In-Reply-To: <cover.1796907506.git.changfengnan@bytedance.com>
References: <cover.1796907506.git.changfengnan@bytedance.com>
Subject: Re: [PATCH v2 0/4] blk-cgroup: reduce the per-bio cost of
 BLK_CGROUP=y
Message-Id: <179702378616.371922.491548391777059267.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:26 -0700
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


On Thu, 10 Dec 2026 13:18:14 +0000, Fengnan Chang wrote:
> Since commit 7693e1350b06 ("memcg: make MEMCG select BLK_CGROUP"),
> BLK_CGROUP=y is on in every MEMCG=y build with BLOCK=y.  On single-CPU
> io_uring 4K random reads, BLK_CGROUP=n gets up to ~12% more IOPS in a
> non-root cgroup and up to ~7% more in the root cgroup (root-only;
> 2.4-5.9% with active cgroups) than BLK_CGROUP=y.  This series reduces
> that overhead both when only the root blkcg exists and when non-root
> blkcgs are active.
> 
> [...]

Applied, thanks!

[1/4] blk-cgroup: skip bio association until a non-root blkcg is created
      commit: f35d17334448869148db62e8dbd78220698416f5
[2/4] blk-cgroup: unify bio blkg lookup into a single RCU path
      commit: a1d4406472c248afebf01b8c12ac2451a1c1f930
[3/4] blk-cgroup: update the blkg lookup hint from the I/O path
      commit: f3fa588da2a2f773ae5e37490fd6d013b0912512
[4/4] block: check request adjacency before blk_rq_merge_ok()
      commit: 5705367ccee679a30c5b85e9981766afb08f82fa

Best regards,
-- 
Jens Axboe



