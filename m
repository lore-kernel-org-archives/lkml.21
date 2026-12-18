Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612219;
	b=3kZ7LOGIoGX+AoD2CIeufvCCamaVsvSSPnH3KCUehrCez1o/BsDxdA1vhQ9GO5sHi/AY
	 GBH98jEiDQ2jl8b1SkmVZSd+abVVa6/kZ/L7IkoPg6xhNdPxCuOk5tp4mNQ8oBXJRvTSr
	 O6FIZDe13l4ahPtXCAtTwQRPU/lVtRRNC4JvrZF0SW166/rEZgXg5CjQ8N5KF4RAKdIsS
	 3jhN09zhCRapwGegjsqFQA2mBW6RacmKURiQ70BXwVUUzKI5wdQHIcG7etGulcE88HXmf
	 11BbUGqo+8Q25wUry2ZQk5HeuRgkBw3JWL3cQFl+5o3SXi6kcxJbQL7jcPONAxA8Ctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
	b=vj51sF8AYCyCu7R2JPHVxxcLA505WHZhWly8nj/VYrO3qFR6fVZPJ0EHeTBcFo4zGf+j
	 Wsbt+tVXdJzNZyXtZUturMluxG3QksjQOym/u8h7itfXJIGS8e2HF+7mYKHfjG+vnVdFl
	 bHArPniT/EoVPDr6quYMjL8shABpruNvaOpzGj3Kan8nbE9fJIuxFBMOERp8IVGVdFgIf
	 ek6HAs7Z2cRU3CsQi3ovRsbchybnmgdCNKP39jkLK1yVmx3BInXACQTQC3tF6aiX7UQyO
	 OF5G+W36eziT1YTXMpeP/ySz2tTO96vCD3CeOTe4msl5gZVukkg8UuCX1tQm8GbEdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bBbJ/WoB";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AFD606A68D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AFD606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBbJ/WoB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so3940768eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612218; x=1798217018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
        b=bBbJ/WoBSOmGEXEbQ7HTZnJqYdrdgfh/EsOhcqONz3PHlN3ohWtkzACqByrLs8njBe
         4MQVPpY3mSLw1+X1NdwlY6L9rQNXxcw+D5bKypKVSVeuB3nZr/V/K0orUsd2AYGkvlRu
         D7WJxxqBT841Unt2AOdtWbwLD9p0ocgLLMYLjXO2Ph2cMLX8l99paiLq/6qWjqJnYDkg
         fGum+Zl2CgOlphE9BMAfCSp4/mfCZYbeQs4JIoB6XgkXahCH5XEIaXgzsTpzg4spQHkG
         Le1qxedKt0LXFe2R1LFP54Fb9ZaBSYR21sjdHHvZjkkMqgpcrwm4ve3KHHUhRGL9O4Du
         HbAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612218; x=1798217018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
        b=k6ZP7ioyNfICMO025cMl3nL6qEOjbwph9qEisybNwoAXEHPIHvY0ie2WA9iRGD5xIr
         zIhrh0L9F+lfFBhMkvTTCMN8hwYIF1ZANbewjCsw1E2qJ+jXNRJ/oCllm44z+oIZgW5d
         tJsfRerIzhLeHHasADPSHJY6vErxudZNkUBdmr/ybTj6Y+04cuQCwtOeW26CIEw+rKmy
         7HVXsxDJ8y7Kzb9k+apfHugHT4mujw1CnwBIoBHkuNx2GklXCmheuqUKhgQztMuW7FvK
         SumolsJKy08xZqXuhQmSdwtCibZu8CmRw6wJgjEoEcWik0VYcF0s1vEFW9Tvcnto/hap
         vtPw==
X-Forwarded-Encrypted: i=1; AL+hErGHrNjPJAPujYQs6QGw+RTFMDKNLjt/75Kkxdas2h4eFBBw+9W8TMQi8bgyongQVdj14Of23pmHPeBhYVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJob8rmwLSkWCAm+6wAGAnZgsasNnFa3hBG1gZ/08eWTSv0met
	ehvOxKKnhg6UdQ/Yh6nf67jsMM3V6YkdYoE9e+RShnD0yP9l7pUJywik
X-Gm-Gg: AZFdTZdytLW9GgxNhr+is2CODvOKKfA9FoPwavBb5pgbGMb8tcPuYWwWK80Tk7gXd9C
	ZMm0XzmtV9v9ARPKdvj3H7bYUzVZDt1qb8BqKB6wCzMl/mE0fx906gDpf2OP7OaThfSlUnk5DME
	Hc/1NnceoD9bDzIwLGbikoz3TpSNrFkLUW5HoMxJM39/FhXh/BSu8EQ5n83H52niMiI0YSFGhxw
	Oqn5ST6urynpBCCnzWKPgGjcM1VDixsTl96tUXss7k7J+x8t3e6AzZ+LDBxDA3uPSlx9O6NLw0R
	KWXMNQNgriIV1Dxb9ClftUU2nMjRhKFPQy3HHu0+O0Rr2WC1ybaQ2zR65tGcm55EDoHc60Z5rgW
	U6Fg1Ezvek4HdK9aZuOLWNbThsnmkvGUYimfRhR+7r9esa5N3R53gmszjRX+mP3NjIURa6byhK/
	KTRy9+G+QnZxuKz/TrxaqVlyE68x7LJ2DP/Rp1hXoTcFUk6MEWivTSz5/26OOAIdykLWZUMypx6
	/NPoyZu/6O4lmfGA5PwqXCw013W1wgnMgs9EbUR69yTA9cvjBP4zLYHXQINYEp/SUV5jIaCPGyF
	o59CgF6DzM2UGLLf54ClMjGbleoocQGy+4JEeMZJP3fdO+uRNLs8xCiPxRMm
X-Received: by 2002:a05:7300:80d0:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a7262b7c8mr7887891eec.28.1797612217679;
        Fri, 18 Dec 2026 08:43:37 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm29452435eec.20.2026.12.18.08.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:43:37 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Sat, 19 Dec 2026 00:43:27 +0800
Message-Id: <20261218164327.275048-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179761065819.382569.7071826839439388289@kernel.org>
References: <20261218060909.55086-1-xyangxi5@gmail.com> <179761065819.382569.7071826839439388289@kernel.org>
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

On Fri, Dec 18, 2026 at 04:17:38PM +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

Hi,

Here is the missing context for this patch:

- Discovery: Found by static analysis (LLVM IR lock/workqueue cycle
  scan) followed by manual code inspection.

- Reproduction: Not hit in production. Reproduced in QEMU on 7.4.0-rc7
  with CONFIG_PROVE_LOCKING=y using a small test harness calling
  nfp_flower_setup_meter_entry() against the unmodified nfp module,
  which triggered the deadlock and lockdep warning below (and no longer
  reproduces with this patch applied, including under concurrent
  add/del):

  WARNING: possible circular locking dependency detected
  7.4.0-rc7 #9 Not tainted
  ------------------------------------------------------
  hqos_del/118 is trying to acquire lock:
  ffffb563c0f2bba0 ((work_completion)(&(&fl_priv->qos_stats_work)->work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560

  but task is already holding lock:
  ffffb563c0f2bcd0 (&fl_priv->meter_stats_lock){+.+.}-{4:4}, at: nfp_flower_setup_meter_entry+0x35/0xc60 [nfp]

  the existing dependency chain (in reverse order) is:

  -> #1 (&fl_priv->meter_stats_lock){+.+.}-{4:4}:
         __mutex_lock+0xa7/0x1090
         nfp_flower_stats_meter_request_all+0x2d/0xa0 [nfp]
         update_stats_cache+0x11c/0x220 [nfp]
         process_one_work+0x289/0x7e0

  -> #0 ((work_completion)(&(&fl_priv->qos_stats_work)->work)){+.+.}-{0:0}:
         __flush_work+0x239/0x560
         cancel_delayed_work_sync+0x69/0x80
         nfp_flower_setup_meter_entry+0x52/0xc60 [nfp]

- Hardware testing: Not tested on real Netronome NFP hardware;
  compile-tested and tested in QEMU with the harness only.

Best regards,
Yangxi

