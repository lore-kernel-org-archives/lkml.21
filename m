Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069667;
	b=cpV+BZ0EbhmceZncd8OrPUXRzzit8q7ag/SiwLgmJo2jxIRF8An5hdElls5Mr6w4oQNp
	 crz7KhbbHPo4Nm8+K92wtCTBFXTKiQV4Xp4KiytXrs/nYcOifPzUOAuA/pfVXDFZsygl+
	 VWh2sl2Qi9+CagffOtzTGp+VqRpoCmIrnh4Cmm4QbNvIHuEcYZ3ExmmfnU7SGI/1OJAVp
	 SmoXO6GSFADfApU45yXrHjrJXHJ0f570iqVn8dljYN871e+Lg6dluQRKH2wDY5ssv2kvK
	 Wx7dEmw0Yb7FUayHuLxs0P3Yj91x7uGWIYQVV9RC/pebu/ZBbXrtBmmbbhIIYtFV+1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QYL8eFkH1eF21rHj+4DtVy+nOGHduRst7HjiFTTr5JY=;
	b=awZaYhopNg5B7tA7AXixGlMqzedqJGjOVxyXiZzkPidyi02NF+ZnaiT+nZy/49Um9D+M
	 1c9375R354aS4jiwL49DTOHHVBXmwax9s9wLOO3thQXPZzKJi5Elj25gcNRqJOJ0lZsHu
	 fIvQ3lUyww9ZB+E64xZKs/hn9Q9ZBjT8JydJ+vJfjqknGdh591v+uKStrZvmjjpUSc5LK
	 2znxaBJNSmPOawnoKuG/tb/hVnPMKUtURZKvwwdVNfYIolqgW9jvWv5miPBxqehXOtk/A
	 u3qiHeV1YiNNjiqyxsqzNJT2Jdk9eDZTrto8H4SquQrWIa2QnaMqvV29NNdduOe5IUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sy2Uc4gk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3700C606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3700C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sy2Uc4gk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so99027445e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796069666; x=1796674466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QYL8eFkH1eF21rHj+4DtVy+nOGHduRst7HjiFTTr5JY=;
        b=Sy2Uc4gkrfabA7ZProgmUCLhHDcltw9L00T8DCUQLa7Wv2AAxvnm6ZEHKosHUHmdXn
         UWrFiBM4P/Q/3uSfBPffOeQuPbPi1P+OYtnItBMNrTlCGSTr7fUtXlLiUnXkZINTN8yz
         nJsP2UYvNIfupGjNS7K8W+ppbBxifsiv6XA/Hi95hwG2tQ8T1hV8w/RNPhskCKmSagE4
         abqg9bwxLnWvFKOACGgcuOyPUsvgb9wivCj5KGJ8qUfOLhg84Ozga3R9ibgzevbrPqch
         ByfoEuf0xZzRPNjRgK0VHX/TLouLN2eXnqQuq+owXVdTIOITh2/dVqswfKt9HLbVCAPH
         IkDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069666; x=1796674466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QYL8eFkH1eF21rHj+4DtVy+nOGHduRst7HjiFTTr5JY=;
        b=uCy2kbkwtW7Vz0jhcJ4Acq2hyA9eSfVclrbFi22kC0rrkpwFR5C1zCcq1LAX6wAW1g
         5f28yOJIL2WuLfBVXlsYLQ4ee622Sz4fY+Rg8E4ZLxqJrWoAOEivOGlDPbnEXmBY/k7C
         KSRHi6vLWZs1bjF9Ap7ZzkXRe0oMoDjc7Je94dU7gA1cfojNzaafYDvqyE9TFLx24PJv
         3BjCHkCdBpi3C2wdCiW5K6dZFAvPZs1oqBcrLUWOg4Uyr8Mf2xU0QxwtPMp1JMklJ3L/
         m4WrDKd5CxbrCyZRy7wu5ZCaWoLjQsEUL4prE3sePSx4hGaHbWLs7BLeDUnq/k/ybe9S
         uyJQ==
X-Forwarded-Encrypted: i=1; AL+hErGcNZ9wLAjc+NfDArCq8Tjzp+kRWOGmLDf30EAGRp4Z0zYJ4sCvmlevOj7CFZzMTNKZXqLB/IeJp/wxE7Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YsB8FcgP05RsVJ4m0gld91XJ9q+xxynCZwCr0o0hLDjlxxS+Y
	2drX6POR9l20ASsHC3wSDUND9fTPq2r+yjG2yX/de0T2QfzznxZ4JtAA
X-Gm-Gg: AZFdTZf7CcpU88aD55kBfRqBG+AO730sYDJ2ePeEhGQklg1Ka92u55wKV/FiUYt/jkO
	j6GJvnL3uMOyOMAWNzwRf8dqtcEhxI87KpffFs9R+rRqDadGoYb1EIbQNf7VdP7O97Hb5aO0GR1
	km4nNgg3uoeXol0y3QyFIDpHGR/el7Viiq/xfwc0r7S0VHa9gKKU1d/R3OOgmVuRoBEQljrwXBB
	OndXX8XUXPImUg0rVBAgT6KMQhqgwmoUw3x/SFUT0nOSkUa7qMix20HZSzyMOie5kBKZB0YZe3f
	nIlcZgqOdo0M1EFn/4PVEzCKzvhRkwALSp0ru4DbBhKbaP+Q83GY0EGGYmFOfoS0kzmumECClln
	z5F+LschIArdTry7EUkF1Cv+//dKJY9mN5mWnHUM0PIZ3AOkFoXPBMKREuAthKKivAYFCgMsiDV
	gQeNZTXdY95bSfzfwuFuIuJwOcgEaRWRUxuwmPyVqmQv7USmoY6EBZpZJgoGms8wM29WkhP2HRI
	aUT2fUab4WStEhN3Ol0FhOP3qUit/0HqMcZPYsPpBcP8l2cbADxREpOoB0XXtmpxeoZv3i5Ss5V
	LMdjfXKPG9DL2NctCiSKYOrZtwPrAzl+3t0IxFnrRN+6xf+gryyG9f9+18zjXlbXCd041PpaFVT
	W
X-Received: by 2002:a05:600c:3b1a:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bb88820bfamr753728175e9.30.1796069665443;
        Mon, 30 Nov 2026 12:14:25 -0800 (PST)
Received: from mtardy-friendly-lvh-runner.europe-west1-c.c.cilium-dev.internal ([2600:1900:4010:1a8::])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm56580425e9.7.2026.11.30.12.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:14:25 -0800 (PST)
From: Mahe Tardy <mahe.tardy@gmail.com>
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	linux-kernel@vger.kernel.org,
	John Fastabend <john.fastabend@gmail.com>,
	Mahe Tardy <mahe.tardy@gmail.com>
Subject: [PATCH bpf-next v2 0/3] bpf: account for local storage map elements memory
Date: Mon, 30 Nov 2026 20:14:01 +0000
Message-ID: <20261130201404.80321-1-mahe.tardy@gmail.com>
X-Mailer: git-send-email 2.43.0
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

We started using task local storage within Tetragon and realized memlock
omitted the memory used by map entries[^1] which is significant in our
use case, this aims at making the memory usage more accurate.

v2 changes:
- use map->elem_count instead of walking the elements (alexei)

Link to v1: https://lore.kernel.org/bpf/20261126131318.470837-1-mahe.tardy@gmail.com/

[^1]: https://github.com/cilium/tetragon/issues/6139

Mahe Tardy (3):
  bpf: reuse local storage map link and unlink helpers
  bpf: account for local storage map elements memory
  selftests/bpf: test task storage memory accounting

 kernel/bpf/bpf_local_storage.c                | 41 ++++++++-----
 .../bpf/prog_tests/task_local_storage.c       | 61 +++++++++++++++++++
 2 files changed, 87 insertions(+), 15 deletions(-)

--
2.43.0

