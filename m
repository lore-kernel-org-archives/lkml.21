Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309587;
	b=jI31eEdLM6sls5cMiuAS8RUuiBKDK+15SKn0Avsg6EVZMDMALXfMqWlGOfLwLoQ3u18o
	 wV0tql5OO4GeatHxhNvw79Aea4zj3uSzqshLDsRSCD2Jzza/r06zy6HRqeN9E//vEzz+m
	 m0bcGGeJheFPYLP7J7BHUM6thvGlr4Z5TbPPR8eVViF5zYwDZ7aEEXRTg83RufeNAvt9j
	 Fp7IFZtf4ChtBzPvYJjX0gwM37iXu/CeJGgX67oXSPgfTGfhZ8dkH4zXEzZLRxZmRjk3/
	 x5oHVWBjpd4oW8UPHpG5sI7gpbt8PO+JyGo456rqCfSVLHKc3Iuw+EMY10+4UxbsGAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
	b=bG5joOUJBUDJDJ44eAc2WVgKJM4sKzOYA7cVmkJ2mP+DPxfkVFt3oUQTs506Sat1vhN2
	 YRRrj2QNEgHnwQyTZteRDGkMd6iV3Xa9jx5VKKABu2qrxIE+2/Gdoa2Ao5XZg6s0PNwX3
	 FE6sawWzgv/C7nxkkN05bnZk6qTPMcAG8mvZ+1gLW8Y2h/tAMucDCD1cpJGb7EpHpQr+d
	 bthucUSq2DfenbZ/a0XEU3X77y8LVgtLasQ61jo+/HQgNtP44G1q1MAPF4ffLq54UnKSq
	 1jLYV4sNSTQt5UeYQyOa4rhKzpeHXfyOcKtZBcC4ExRF2Fcr3B8kiO9CSsg/mVnIiIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZNbFv9i;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32DF606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32DF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZNbFv9i
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so137271b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309586; x=1797914386; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
        b=YZNbFv9iYw+/fkt8x/VcTUn//O4rzyu2vOz93d094bqNgk4dRDzOp9w1HqS/GCAaZ+
         0lnkgRAse328GmsHz1ha7J31Ez3q3w3e4HBKofXXWbk42qgJhFOtE2ENqXCBE5/HlAx6
         J5esxfobBHUhn9kfhy2xIhwFYmU7w5otDbPJ12FTSd1x3XdhyGaqlgzhihRqJBIkEEfd
         Bf5RN+eK/z3LVChIeMvs4R8oQWUgh+o3N+aPAQcbHjjf2DOYJmQu2pwfJjSmhsJIDL7n
         qqbIqKilGEyKOY7giy0gq8Zrf8ajO97PfhQxHex+eUnViZBE+s/ZF0hLQYldPNLk5oTk
         fYlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309586; x=1797914386;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
        b=CREjNAe8yOcmS8WyPfpXRTPM4KmWlbZisIRNwqUq5ueiRZEj67iZHd+T7WNdv7Ewdb
         N4tr7hnQe/GjBg4aN9g9HhBiyeXqlcFCn4/I3YDZ/Q+KyXcvaaiK5CGAlmPSAIrXc275
         b5n/MxwktgOBrIeq8LwFQwqpG/evp+5Jm8P09xFFT298imXd3SYq2u7Zt27Vu2j/kCQ0
         K27/n1n1PpFZ6PPpT7m/k6jBhlwfPG6E3l3Q4YqS3bjjgegGQqcdU/GFByCGqSqOF//v
         FISYe5GlxLMkVvzMgRfb23rnv3z9jjAX2Uv5eGO0MiCcD3lZN7FM0+HEAod5rIo9f98Z
         gJIQ==
X-Forwarded-Encrypted: i=1; AL+hErEcpfsgoTycp1fIDyN6j055JcMUU7atykiyIsNkU5Y93TMp+JbLuh2adjMBuBN+57Jwp1f1sNK/l5vcU8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEz9407OKnUy3jmUlXWaqi4Jd7WdhaM3rAitUjxfQcJR55l/fY
	w019QpSu4ch3maqZKALkhBbfrW4DoQHBd4HaDxFtZI5gASpFZ4d3QpoY
X-Gm-Gg: AZFdTZfIkmGuCO11vEpD+G3IdyzG7BnFk38KKYE7jGVKmvYK4pYs57U6cyP8mrL0grt
	QDuKcuNSAavaxAQC/wqjYY4OHGZJQnif79Njc7GMbAi0+GboScnfSqHeuxd/vPW0Qzc6UALhsx6
	V9gNMvu6U8okEFEEgG4lN4Mu2ZezpGxD3maxY9KbmOT+dkhqkMK/iH6e9t5uMEY4jlUyQJ2BAgD
	IWblAc+CJlkyB7yXoykXOUsdudpRUuBBIUc3/Usz3qDGAMbY+8J8NRCDScGWmjVSV8HxX5n90fO
	VV2NB2qzWLiNtJbjXhlkHQRHE//3xDat2+IG2nWtyIsXm/7VoijCvafplbGy0gwA8/aQoohzdZV
	zw6b6wtT5321NB36guFBQtuYcqpUP0m8W5hses9WmZ32+yspOaRxeqlVgIEP/kkzejX0ML3gr+z
	MCHGxj5fw2PLuyKFeUR5Do0ZHHiLnLaNCViG8aPeuWiNkAYtdlCEnXTPFHFArgWKs+ot3YygC1h
	rrUun73WEqT5YuNUOG9zXtjanXN4M24Rp9kxnebYgD5vknU9Qe0pNDiOE+U76Rm+q7rdMa82C9i
	B62uMjU/oBiYiExApDRxKdLWfpqXLbbk1/zDOaX1YQS5WQoSX88p/fjxFmeb6GPWdP0upaUmUNO
	kmYVX77ntI8W6qu9S5jgmbAXfSNpCJpHWZSiE3N5vTyfKXcGd55IRXurJ
X-Received: by 2002:a05:6a00:2999:b0:8e3:dbd2:2b49 with SMTP id d2e1a72fcca58-8e9e6fe0192mr6212982b3a.8.1797309585779;
        Mon, 14 Dec 2026 20:39:45 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm529718b3a.2.2026.12.14.20.39.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:39:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 04:39:45 +0000
Message-Id: <DNL12OTQJ15E.27VM0UHT4XN7X@gmail.com>
Cc: "Peter Zijlstra" <peterz@infradead.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung
 Kim" <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>,
 "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter"
 <adrian.hunter@intel.com>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Yonghong Song" <yonghong.song@linux.dev>
Subject: Re: [PATCH] perf/core: drop oversized PERF_SAMPLE_RAW records
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Uphold Justice" <justiceupholdyqm@gmail.com>,
 <linux-perf-users@vger.kernel.org>
In-Reply-To: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
References: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 08:17 PM Uphold Justice <justiceupholdyqm@gmail.com> wrote:
> Reject raw records larger than PERF_MAX_TRACE_SIZE in the helper.

Nack. This breaks existing progs.

pw-bot: cr
