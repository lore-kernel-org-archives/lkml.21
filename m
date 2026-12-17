Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529036;
	b=tpgGFlJZfIeFPcqxYw2aO7CJ0sN2mTYXNOGrfqIIbAdqOQdZqWUOtC+QWe5CpTCQEG5W
	 fwmZj7PcTx+OpERXJK7geZx5PhRW0CFMJ8ME9eQYGsDn2l1aVPrGOmjBxoj4IeKM3gahT
	 2mfmAensTMYa0KYNRVSDSmiO5HfNrQL9lxCZZwiRqaG1HoMOXYi/DlnSJ6Jzz773iMygR
	 7Nh14BOMkmH2Rkq5njeFX2Svf2yS5GVQXqfn1WQXHNM/bLlKU3OE+s9+pdCOIQ5LBJ5Sw
	 GzvNyey+V7oBK60qxeRcuStbeoWtbWFHtso/tKOz/ODUDo40S0FhSPykE31JMg5AJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=4ti9hCdS0pDB1yzN27RZvHW0zn3HdJTA2005w80C8VQ=;
	b=bbeZ0mGSBO+F/kT2kjysDWhJ44DBAkbJ0O7pQS14d8T6UK7cZ4o0xv7EeEObN09DVJnw
	 MjTEo2691/VhV/d0xdGy5wi/XunESfb/J1QnoQvWs20yiw6o+lpWoQq0C7eLoS2sJYH+G
	 yqtTkRuNAYLLXIa1dg6rah7hb/HpSoVPPzCXpaDLJ0yCimH/SEqxM+CgP2PkClC2VnwVJ
	 qWlzTNEnSPD+E8XvY9BDIcPIhOSjiK1TTjsGOL6O4K8MFrvrVo4Ph6oCJpAbzLDsfQC7X
	 fmlbIkw+Fc4oO4qTDOT2m93bMPxGXgn13bmHZTfAi1WU+jp0AM4BDEdw9OaY9DelhSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LHHeWfgk;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E569C606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E569C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LHHeWfgk
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86288992de5so635716a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797529035; x=1798133835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ti9hCdS0pDB1yzN27RZvHW0zn3HdJTA2005w80C8VQ=;
        b=LHHeWfgkWCNdX4DuGxs2unNPlgW4vy06wK6yTOx0+WksH0xsSjlmQmNwvXDFzy6rbb
         P2J5GkVziRxfeiR45bjLFfQi9m+OqJcKSQwmzxU1AnK0R268A+34+ULv81vBdk7p/AlS
         ZURgSA5MSumh3NIiSWa1eFeIoADhmDShisS0cHZ+ahLyu8jQy3g+iB7u9aJ6iYok2cHQ
         vMOISPLpZCLCUCZORCS0Ya4XHzdMPAtpKAW4xI9oINqzVMUq4Mfj7rBCMtmWk/gRWgoh
         aiVTB1DCcg1iyZQNg/x0w9AxdWc/SGrqyQuZo+PzTALzN42Mwe1H7PH0iWiGm3mzjJwQ
         /ehA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529035; x=1798133835;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ti9hCdS0pDB1yzN27RZvHW0zn3HdJTA2005w80C8VQ=;
        b=VCfYamcKHwS2hRpaHgOBAZPTOqwI/Q7kKEKHmZ163td/tAt0F6hZN3/3g3JX6lUIrD
         WlAopBzC6aws11s8kM87MApu0G1/HAMuGxel7LdAjgrtEw89anri6gEKSpMER6za9aIi
         JPXnc5fUdO5tXXAwrjAb6/cuFxj+O/R4oIXVQVQvltbigbvXCwfME4rmuHFgykTHH+LG
         sNu6FIyzNpuV7evEZdlRnSEcp1GSNwy/0qm51PgQHo8qpl/rHFBjfSyX4uf41AV9Cl/C
         3b2Xq0gf9NCme4Tx5KtbsI5xScOfvyTKEm2ezaxnulY9HON+3smbr801ZY7BkASR/pkX
         fGgQ==
X-Forwarded-Encrypted: i=1; AL+hErGd4YUWOF0t+B4162xWl8rGB0zq/yyh3XaWPRWEVBBo473FAIfqN35TcCy67EGBfbQk+mNH3eqrRxc+mPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj5sxMWcnzqjh6Uc5lJaYoJkIBlwQnEra39Eh+hR5I9RvxkLxz
	2p2YI2Kr0sUGCJeMbfyWfXPGTE6at+xnzfUH6ZDGv/bARBrg6N/S7Qk8UVySzHGxop8=
X-Gm-Gg: AZFdTZcShf3IfpjcUjqJW0ip8jZybXtU5jDlr/D/osMm6YAdh42/0iKV3S8lWcH41jD
	htRP3VfS3HfRqAlCrtBhyMrrR6Bu9jiNvnf8K0Q87fOEUcT0GKMcQXuOLL2+KksCYaaTnt3xPfG
	oRIFs6gpv/jd1CGtRDOMIUGTA0ua2O02CqNMjgcofIIwKsvPyJLBUkeN8VcxkttQFIBIu3kod6b
	LcjdM+hckcOEFSrrXNUeOBbUt3lVbeT2dEh6KN+Kw1vI7qcGVmvYSKkSf9X+UDvbvEKCfo6kwK/
	LPsx7IN1rxKY2ZougXY9OCx8+EvlRR5ieR3W2xsebrfJHSd8TZ1WtH2OWg9j/itdi5vH8RUrP4S
	V9kNgFidvC5Bo1K1s8SQyQQcL+5bUbGds0vXO+PyYD6pdJ2RoxnKsFFexA3RMGcPnFW6uRNPdai
	luZZYcdo05cRBgsBcYc/501uu4231jeXOoa1pCOIg4c1DE9Ve5/G0Wqvd+K0rn4z5Q0oCE6mVnf
	1/EXyrggpz6MdDCh4uQ1vc+NBb9OPt+Wq92GHeBZ4bjjrVzyc6j1z8ZvQfblpLLQuskayiXI72z
	aPdbmYl2xDyBWmIxO9yB0Oibej/Q9f7wTD/u/AD6zUOAcvMvmTr6NK+wc+qj2gKjYFDbFaiX0sJ
	71GoiTeIPUlDrMI4U25BNUr172s9LzsBtkqhLXt8R7Pvi3A1/rkpZJn+6hYHYUUOZ+uyw
X-Received: by 2002:a05:6830:6ece:b0:85f:6f:6c39 with SMTP id 46e09a7af769-8663052b9a8mr1608315a34.13.1797529034917;
        Thu, 17 Dec 2026 09:37:14 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm9306000a34.10.2026.12.17.09.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:37:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Martin Karsten <mkarsten@uwaterloo.ca>
Cc: Alireza Salamat <alireza.salamat@uwaterloo.ca>, 
 Joe Damato <joe@dama.to>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261217143759.21475-1-mkarsten@uwaterloo.ca>
References: <20261217143759.21475-1-mkarsten@uwaterloo.ca>
Subject: Re: [PATCH 0/2 v2] io_uring/napi: enable irq-suspend for io_uring
Message-Id: <179752903398.1987245.4272386207055170932.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:37:13 -0700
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

On Thu, 17 Dec 2026 09:37:53 -0500, Martin Karsten wrote:
> This series adds support for irq-suspend from commit 80b6f094756f9a
> ("Merge branch 'suspend-irqs-during-application-busy-periods'") to
> io_uring.
> 
> The first patch adds a per-ring NAPI busy-poll budget, matching the
> control already available to epoll applications. Applications can
> set busy_poll_budget with IORING_REGISTER_NAPI to tune how many packets
> a poll can process. The field uses two reserved bytes without changing
> the size of struct io_uring_napi. Zero keeps the default of 8; values
> above 64 require CAP_NET_ADMIN.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/2] io_uring/napi: configure per-ring busy-poll budgets
      commit: 7c749db8e589a39d2f8edeecde754143282abffb
[2/2] io_uring/napi: add IRQ suspension support
      commit: 816313307de7d58e6499f143ee84a740d7f646d8

Best regards,
-- 
Jens Axboe



