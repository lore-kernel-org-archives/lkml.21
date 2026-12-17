Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542376;
	b=wKl3Vw8191kzrkrtKfsZBrPpTapmfkANm9z8VugfLq1v55gsC3gQmD/zE8bEdXpbV2Jr
	 fnls9bUysgjhyHgDuxBLJAxfmyGBUB1fG6yXhnse/TXq/fBjUqMPACQezW1sH9wvUz8Jl
	 RV68XDEQxztFtPmAUbwNni9/a5KJ33x48wFXK1yRMdAEZJsEtjJ+pcTsO4tfaqdphedSI
	 0+Pz4SfK60kFxR2bURZ5/ZSPYzi/tt5R22hIzr5kyh32wYEi0CWNOUfDytQ/4lGzcCWqg
	 r4j59SsBoHtBiqXni75AIjIjPU8WNb/h6eFmqwvMVlstgRNBWzvyimHbP9/CnjGrg9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=J4EsBwCLqyUO3YCdmEhm3WH86oRIb5DxjF5+5pW3C1k=;
	b=awnel0l3415ZLU3kfUoLFoQnzLbnMjcfF3iO+YddnAeMeBQRv++cwcOaNxcY9nzXQsLb
	 Jo6mFy9LBLflqM6TpA4NPrWmvP/i8gKfQjvmQS+ypi6rZ9ItxkNggQ/NG18ku8tJksN1/
	 cF55Ud3p6WUjM0g5aGtg/iJyYr50TjObzP7NGsS1LJ+qm/2ZGIqEbtxvq7ZkTnHI7znB7
	 5ubE8hdiUPHTTlvJqS+3dJspomUn8+6rfD12+pheiHknC2zU6lW554k6ralELchFskurJ
	 swywB2NkM9chmG0SEmuUuPd4/lqo46AOPGdpZ2R4o9HbXiDE8FL7xXA3LRwU4vIUH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=m7XkCxP7;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB69A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB69A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=m7XkCxP7
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b6202bd026so740438c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542374; x=1798147174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4EsBwCLqyUO3YCdmEhm3WH86oRIb5DxjF5+5pW3C1k=;
        b=m7XkCxP7GqFlI98DJ6EguC9ZUi3NubIygbP4lHsTw7kXWMZSDjUB/DIf5c22JoV8Te
         SQzqzZ0I+IZ33hZT8CVguQVXcikpWrv2ipUWfTlnbpB5iOzn9A59yk5LQz2mk1i6TQ1T
         mIudVSLolPdCz9Ob69oPeVTIJ3ynOLurRgHfNgnSEg8WTBFAtGnP4Td+XAK4Ue+Gnh34
         stIngsNN+jAwqoRTAabYtBPmJY+JAjRXEQoWaytWFkZrDzxc4uaQogxcj+CCG266OclD
         gQHx0cjNg7GljgeE1Kyj9f1PpexUYKW3ei5hHQI6Dwbzb0laIBWK+CzG3LZs7zuD2TQH
         7tBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542374; x=1798147174;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4EsBwCLqyUO3YCdmEhm3WH86oRIb5DxjF5+5pW3C1k=;
        b=PwFv7kQb/a21M2ZKNKoOcl3NmRmI+ZtEe/uR6PyZntPBfN+KP7lJBKP2iEC13UVdZA
         sHhhhQvEujZAf69SxPGnRtXKq0aPP7HueOgdVSoczbzPJwUYzEkoysvVfRQX2YXm1KAr
         +P7oej0sEdJlDpIXCZ3TcLkZiCCgmXdNckNvnZjYmQ++0A2DdGYQAskMe97cjMEQYLK1
         42iD4g+kuSdCvQVW/rJaCNyMD7wx1bo4jIW0N3+Ohqf7hLg80eiZAeDYdzYe/zq40u22
         X9eqjx7DfgJi96biI0m3UeIYieNw5ijgRx4Ld5+fdm0ONaX4UPaXvdtJDTOT2fDUCSHQ
         /ewg==
X-Forwarded-Encrypted: i=1; AL+hErFqCkH9L5MUi81lIBCIEzgs/Q73PAEzMNKdXYm0qqer6pYI6RcGl0qu1DpkN0/nQOlQLOnXu91wGjnT+DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUKQC/OjJNki1d3QTP1zP+BvPJYKmDqvJbSWmpIpRgNY1M5Oyj
	pmknuNbaD4Rku6gwF49hKOx3uJhXq0evGy/HMF/pVQq09FC2+goBryfUMuTapHXOPeM=
X-Gm-Gg: AZFdTZcErh5gwX8MPGZxZDEmgjq/qz5+C7zpJ3CgUgStSvQY8an4Cs97IWmQG7zSEpL
	t+uAdDq17vW4Sg+9rgz26Tu5+fEyMbIgeUTtJoEkYNcW/zZGcPecu586LvQv8BTJF/tPk83tGPO
	V4oPYIePRMjg4rARYFyFh4Ic1j/9RDpps0l7EcKsWaa4n97nKjVUOgzZrwDAilonETgS/E5aArH
	TyHZ7lYGgJ7L0RXKKK4XeJdOqbnzXOgLcF7AlcitLY9PeIDD1auYseEgMV4lpxFkCpjpIwgGDRA
	hrxOGkh7F41g8taHXQ+zF6tCjqwI0ZztmXTngaNwI8iJCYo8VHZFAk+jexuYxInGoAjQSVumV/n
	pet7/cIiDIjHVQCw1NbhFtufkxwYONBHqRI02yu2HtK0o1qndpu+Q1uBWjc0LtI3/ShYBb03UCZ
	LsJ1QYc4yGJ2lOvtLgusCJdMcPDNawraNUmd6NUBBV4XO3qNrEUMa3V5BF8eYI6b9uiHgOAoFqn
	fUWpcXf9ymUzeT1iatTdry8Dag8ZsrAvFEbud6usZckxcJmDV1rAEt3E7O572i9e0qnXQGSWVCa
	xmDrBwlE3J7sKSXqozR1L7pQMcppbHz4C5RfPRYRG+pTAR6PPpoXMx7AjbMD2H5AL7QNn6EbdcZ
	N6s9/iTSd/dutmhLVz/+QfHIlkGYVqzXXVvrGSJOwfCMmP9dtUxV7/8P+PzlTv1tdwjm4VA==
X-Received: by 2002:a05:7023:d213:20b0:1b5:d0f7:1ab3 with SMTP id a92af1059eb24-1bacae92c83mr4236910c88.1.1797542373859;
        Thu, 17 Dec 2026 13:19:33 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm20569814c88.11.2026.12.17.13.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: hch@lst.de, yukuai@kernel.org, linux-block@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>, Tao Cui <cui.tao@linux.dev>
Cc: nbd@other.debian.org, linux-kernel@vger.kernel.org, mchristi@redhat.com, 
 Tao Cui <cuitao@kylinos.cn>
In-Reply-To: <20260817141027.48423-1-cui.tao@linux.dev>
References: <20260817141027.48423-1-cui.tao@linux.dev>
Subject: Re: [PATCH] nbd: clamp the timeout before converting it to jiffies
Message-Id: <179754237281.554638.17535160171909449749.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:32 -0700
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

On Mon, 17 Aug 2026 22:10:27 +0800, Tao Cui wrote:
> nbd_set_cmd_timeout() stores timeout * HZ into tag_set.timeout, an
> unsigned int, and passes the same product to blk_queue_rq_timeout()
> without any range check.  A large timeout (2^32 seconds, say)
> truncates to 0 instead of being a very long timeout.
> 
> Clamp the timeout to UINT_MAX / HZ seconds first.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] nbd: clamp the timeout before converting it to jiffies
      commit: 7a459592605d4150eb08cc23a7322d47aa59bd60

Best regards,
-- 
Jens Axboe



