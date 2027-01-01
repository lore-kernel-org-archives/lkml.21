Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818742;
	b=QpqksY+0bXNrHklZu0M+liQPxOIQgZ68G0AjQgI3EE2BqgRsASFWFuD+VulIGzRzruyN
	 UqzZ9HzrI8ReEUpm0ff9kCy4zZy7Jkdi8egdrDciyD7HN24aauub2O2WgWVdwAVibtWT7
	 7OQTbRi8UuvZOxw7Z3zvbNWgfwgQ/lCK/+dMjEtTAXu/O2+SvEJjQvftwaf4hrlJjg7s8
	 SzbL630d9F5up1+Eita9qWNrEjnacymtO3Y7goJtxaAu4YWdR+VCxfUz57plryGdx7m/y
	 kQZonT35EhqthQb4s+GVB8jNVCl0wSLQ+feYz1zWw5mOq7n1uPcosfgU3Bvn2g2k00Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Flectar-Submission-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MjpY3nALkFM9RoAb9ooLFOdZgM6b8IA61OvARKpq28M=;
	b=teKsCpulJXNXaVl+zw+/r6keIzJbcVSJAyG8Qe9FVkHzaCPGt5N0144VvdBFnSnaJ+zX
	 UdG6Cnf29Zam1Lu23QouIQCUZEq7L6jK7mdw4qu+qYFljJhTGmK3jV+u3csFsMNfAjHLn
	 76VlNhHhL2xvP0YH5lnNn5hAvgv93yzi5DO8i867E3T4EMH1gt1trfVhBsI8RaDhHr3HQ
	 pYtBWtvJGh9Wo3xvmBblXrwMog/4M8fCgSGfjOkElPd4DzoOt7IVBX0Mp1FFVjhH4RntS
	 7l1AkMOpxrpTJeK4JwlE6drTpPu3DN+7zSqIPRi7gWtaLa5+XYASrvI9zTuhWhD2Rhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="KB8/VJyy";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A186A606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A186A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KB8/VJyy
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so10586789c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798818740; x=1799423540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:references
         :in-reply-to:cc:to:subject:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjpY3nALkFM9RoAb9ooLFOdZgM6b8IA61OvARKpq28M=;
        b=KB8/VJyyAYBuCxw03oZQA4xWUkO8BjCUWjpELJ6mmj5sOcd37Lii9QcQJoW+ThS/TT
         kgQCbAMRH0qzO3cR4Js8ol6LgzqC+ullyVDH06EdoDcyBUNTQFKLORsDkB45Gci4mBJx
         nhZYT7cZt/EfYWXRHPYy71OBG5g8snsyxfWPfPn6NokXr0Ziifhs8YuokHrBa0UB3sVv
         kB4irrk895S7ZtDZWuRkelHKiMlmhjzjV51EptxPyx9lKJh2XgEHMQFnMi0SoUOoOXQk
         f7CgkwhosbKN5BMBqXXiv2bzZdT3/KTHVIYtLT4Zt1tKCaN2HkQUM+2XBwQW8pwOdOwd
         o2Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818740; x=1799423540;
        h=content-transfer-encoding:content-type:mime-version:date:references
         :in-reply-to:cc:to:subject:from:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MjpY3nALkFM9RoAb9ooLFOdZgM6b8IA61OvARKpq28M=;
        b=tXO4/9gd9Fkg4L3o83IFJLonuTtEfhks9VfjykrjbSO5o8rMf4FxLKB+1FXtYpwJzU
         ikW0m+Ca3jGeO5p2TatzHtZk0qapeuDttBwmYLW2EsGyqcHeobb3BqfR6P8pV35gYpC+
         geRq0H/7qhaaLGMj1o3kBdNOfd6T9w0nXoJe+h/W9XcqWiNpvB4XYs3ch6t95vaRqjst
         3PkoI0XB8ds7wnMLNDZBWqO7ymEiCtyV9irGYLTY6qeQ0tL4V7Z/FnkjWMeEujSlbBsj
         4OSlunDJwY23nOePLT7AcnA/Kc2QFvY1p53sSQDjuBxZJXcGoc7mpO+P4SgO2s2wn5Kv
         ETug==
X-Forwarded-Encrypted: i=1; AL+hErGQAIlpzRnZSo26mTx1qrQafvvbYcYtcup7nQ9exKrSI9l0HNoN1NhwjEEuhhXmL3ahypBptSiPILKAcZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGarELGZF+rcioRaJ7LXM4GU0JyOtAOsFxlUiZi274dkDTa1rx
	yNL+/i+brBuJtOwNdmECuge3qOqas52H0Y4hwvCnK+FLtnM064CerMVaUZoE7RcKkLf7uwJRvz1
	PGCemL+o=
X-Gm-Gg: AZFdTZeqMMYdPI4xRLV2TgDSBMJU1z8ihck3s0WyEEaIu9Dk44VeWkKWiHVnPc9ipx2
	L6BwcDVml8/8yLoLWL3DYTJhYVGKQUrQYpsdKVWQy5aS8r66LLMSv7FREoTwT7O4hmjs1/hHm3Q
	apkZUGldPMUC/TOr27gDHqahsunGWcJ6F9EgM4fWhRfv4MOsSXddINwXMpW/Bzv1rxI561s8NiL
	UzKhbO0AhCUXXbArnIn1JyTsPxHicz27b5WFPdmirI1Z7CNUfOh/twHnhYFJTDIzM3fBOqMuEkQ
	B9uzpDLxSxryb3SON9COkr1JmjRKbiG2Ky+mi/91wiwNSr+jsxs7tGXoXTDkUgiAt5oJSThDwEc
	4sUI8pa3cnMxZbMisoZGIR4BaTm5CxQhFItkt48AVNuRLg0q05jTNvxdID17zhuzwUs42gIOz11
	tVQgZ4T62hh874D/4Tmf/3t6Z+VOo+GQQyIR1ml3GMR34z4nEL6juHnygy/RKaZHqhCVe566Z+Z
	JksQparUc8aleywWdEypY5eo6ijYLBEok8cPrgJc7hPIZ3zIHoBsaifHq4y/12oWtJwGHFdc4Zb
	k+3+W1AOCbg4/exW9MAyTPsel8O/79lvQg2cI5fK4BEggIq6M7MqJQIRi1lnnJU8/k0LwrFgeZp
	jFelkeomqR3jiYRs4/hVM2N25csZEv4rgodhtBmDUKvxWM4EyGAu3jJ96CVtWQXwdssq+
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr28507147c88.6.1798818740548;
        Fri, 01 Jan 2027 07:52:20 -0800 (PST)
Received: from flectar.local ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm113493958c88.12.2027.01.01.07.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:52:19 -0800 (PST)
Message-ID: <1hvketqnebue184eh5oygalrui@kernel.dk>
X-Flectar-Submission-ID: 1hvketqnebue184eh5oygalrui@kernel.dk
From: <axboe@kernel.dk>
Subject: Re: [PATCH v3] nvme: use XArray for namespace lookup in nvme_find_get_ns()
To: "Cao Kai" <ck@hitmux.com>
Cc: "Keith Busch" <kbusch@kernel.org>, "Christoph Hellwig" <hch@lst.de>, 
	"Sagi Grimberg" <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>, 
	<linux-kernel@vger.kernel.org>
In-Reply-To: <20270101150729.837996-1-ck@hitmux.com>
References: <20270101150729.837996-1-ck@hitmux.com>
Date: Fri, 1 Jan 2027 15:52:18 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="flowed"; delsp="no"
Content-Transfer-Encoding: 7bit

On Fri, Jan 1, 2027 at 8:07 AM, Cao Kai <ck@hitmux.com> wrote:

Will you STOP resending every few hours? Jfc... And fix your
commit message, it's crazy long and unreadable.

Christoph/Keith, let's get a 24h embargo configured for sashiko
so these LLM submissions don't just respin within minutes of
a sashiko review. That's what I do for io-uring and linux-block,
because otherwise you end up with noise like this.

-- 
Jens Axboe
