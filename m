Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620615;
	b=0BqBtXr+9LIoSswnsmVzq6M7uUHLvW77BUYGzXdCzbS8m6AK6233nhAb0Q5+k1wl/sK/
	 gJO81rNsLtIUn0r06qdWLaCKuES2EryNJjiEyl+AZhc6dpIMJlHNsjaOeNqPPQ4aOTaKy
	 OhJFOywjGeLtyt+7l+qNrLTpjWBhOPtHLRgNhy/5uShMIIPoVVL4XqIRdlBmItHFgJx8R
	 WbuFqEGo0wMCYuEUknpDO3v6B+PhsVDUFwLOEqvBBKo6ezMU65izudT08W1+GglxjSDTu
	 uukqvakt05xoKBQN5QhHt7jcb1XWjH6RHY+xlYxjlgPCx8aRS3IMuVJ1AVvKGs/85fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
	b=CHkkEn0fwaVsEaukkT8rjVK0tuMC7NrnAaPtI3yLPtt8Ahts2yQ/ve7WEsVZAajbpgRx
	 Jxtvze8rZ5/mqZjIoIXJeu/c/jn612v4z7QInRDORTfUrTBEQEeXHMHlriJGSHAXRTrhj
	 NrEgK8Voajzna10xmTUmCJrOV6NAAEFiNNHybkL0DKqmKV45nU49rr3uocUE4ktWBa/hP
	 lrER8UHLVaP9kTFcpw96ZRLDlmDO+bTSxb4Ni6suQ80+0lIJqai2nYqDohDQEZTV4m4qz
	 Ht/lW4NRVeMRLbW9m7tJG/vBhcw028KNmZsXaoUkjKn52GIX7BOy2k/TNIG546gi2Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqLQzxoe;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46197606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46197606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqLQzxoe
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so19968055e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620613; x=1798225413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
        b=AqLQzxoer+5NEnmQjeDcE+hBB6ULvYhppX/ympQ5w2uKNC5ldR0qT0uR13Q44+TxGc
         cHBdW0fE2vC/kiJbevmVwZOOOH8MBrZoVVcUX1yocaVPE63D5hE1LNw0tZSPEsLJBScv
         +MWIGpRt3xILw8Mf7mWDhebxyba94hexQrKcAm8oyvAmt4b6xUJnd6m7qw/2FUVFLgc0
         LJnjh8sPvW/K+yZxwgaRSck3bTBBvTbDeB8CsMGsBZdCpeTOhmojyOFSczIa5xfSG46e
         Di7GmwExwMdhwMwSO4PxSKAl8FxAtOardWAbqh+H8MdPb8z5oWdOVOV90MycX8OkWpkW
         Pm6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620613; x=1798225413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHcq6EQICsHZMypQex6VgFIZppdvpqFjg7Fre164XRM=;
        b=xvpf+IUwViXbi6Mxoq20rgy9a6xQxeVSsCBVTO2ZQEfcb0pt1J8f9KBoqkXXYiErZz
         LD3d1/VQrrHZZ/GtSEzFyHUzH8LqH2gnehFbJlQ3fgZvjDJCobE2rs4A8CMIUgLT2DiJ
         5HQdredFDW5ujOo/bHZUSTgTkhFqTptKuOkWulnN6lN2tqXg+QubAufpoeziqQF3iS0D
         m4NvPdiLt7OpPVDAsrPrYjbgZsuH3j0FuB9RSWTM0z1UDguJRAy5PdkhiFDRMVzoTMBT
         9lrnYOYqTTwB6jJT2bHWtEjnrRWDhIHhUq7fj0R2miiSzCnkFGaENyWrrw7NC5EZoNwF
         ivEA==
X-Forwarded-Encrypted: i=1; AL+hErHwNKI2U2KCOWIEnBoD66eMm4DAfzpVsASAhhG0km6E/vWY1tQnOveHVoM6tEYwhKRA3u01YctjxQ9ac40=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF6U7zDJ9bpRQ+O9BKXKewOIoqf28pk+6Wu/sI9Jrz8IOcQFRg
	lqJunacrL7UWQOSqsvXBMpYJK9xTSH27DiXDJmLapI6HwdTaHGNusTClcHuOb0c=
X-Gm-Gg: AZFdTZdOzkwCevy9UOqPwESXrBGq4mm6YqB+UCLWVgBA2foN/lhQ6/yixlWi5oSc2GW
	91AcefySwXPK2BnfgS8mZsB9kCgZhgTqnLbRUVRDEcoAnLQLTPeAYj6rYGiYd1Y8Zv5Gbam2Q62
	BK9VUSnARWZoXOcLrPDlRHhI4csB1l2rpZEEPuTcHBYCWfv+TQFeV4xGtj+FAnPh++5/CEn1K5t
	HozeZFQ3CEnuasGyRlMkoE4x4DPH261xwYxz9dH98NqT8o+/Uvixy/eEPjgbBQesNrZa9mgB6/A
	kBEza/wfzUuZgmrJ1QCuiLFEvyAs4Q8c09DToEtvfjOmDEzfk1iu/sTIo/7AR6vi7DF3uPGWLfF
	q0Q0DFhj+OwaDSsZpDsqVX/oywdbuw8RIAcJNTCjxgja7PFxSeoQMXypdWsqbQKZpZ/ZdDCNNC1
	VYHS4Tc1XA+AqImd6a8SGbwDqd86uAZBl5MYLdnnhk/W1japp2XsjUxQkXLj6686R8CR8e2IjYq
	7sCbUCe5PzPkxlqI5rAl0hRUbIXJ9uHQt7g0GbqvxzIc2ZHX5dLSmSeappITbnIgrhx0t4wQJFS
	nIVTGR+EerIGKy1vEaob6AmJ3I/ZD9xMzLQ+7XbGgIcJ9ipJOIdC6mT7QLyxg7dWnTR4fxzzZca
	QdZUqYRF4MlqHGJavlxG+mwdj4QzY+UgSuaJ+
X-Received: by 2002:a05:600c:314a:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bd9e0eef8dmr123502535e9.35.1797620612537;
        Fri, 18 Dec 2026 11:03:32 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm32533135e9.3.2026.12.18.11.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:03:31 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: linusw@kernel.org
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Fri, 18 Dec 2026 20:03:28 +0100
Message-ID: <20261218190328.46030-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

On Wed, Dec 16, 2026 at 09:57:33AM +0100, Linus Walleij wrote:
> So what about
> case PIN_CONFIG_BIAS_HIGH_IMPEDANCE:
>
> and
> case PIN_CONFIG_BIAS_DISABLE:
> for disabling the same.
>
> while you're at it?
>
> Rename the patch subject to something about implementing
> line config.

Sure, I will add PIN_CONFIG_BIAS_HIGH_IMPEDANCE and clear OUTPUT_HIGH_Z
on PIN_CONFIG_BIAS_DISABLE and PIN_CONFIG_DRIVE_PUSH_PULL, and rename
the patch for v3.

Best regards,
Gianfranco
