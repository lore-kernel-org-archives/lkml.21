Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672121;
	b=2jwYMytYUTS+nA6FbL1QJsjtNwaz8FUOo5Pd66fm7lN8Q/Sy81ZMOyW8NkD/eusBTReN
	 ptpfhtb6cdPPiXpZin3RZnsTuLQju3r50qc0wIs43HUfqssGjmsUOp8hdhylVX5R5NG5X
	 8RH/2P6ggUCFH67pjwScaoxGGXnU6jk9bnK0Bp4mP/5QoCCYjmTraiaC0IK/v+PjVUsFR
	 glWwVUarciIY+ahlA/2Pzi4QpgLOXJI6R4ZhjDvQvSz40A2B2P6s7ReXyNcvcOrxVfm92
	 w31ZlLEiOapktJeAgvSb3LmXB8kVIew+uCC4WT5KclA/HR12YtdFx52VbPWJZLhi4Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
	b=s0V0mjnUnVOFycTFNaogLf2ovunBavON9mRQBi0UTWRqBjo8TTz6YlJMe4ChBjRmmHK8
	 wJ2w5xZ0HSbz7j+J364QxGMffrpn+l/poIsb0JK+rcMCIwwWCzK9S0V+1bjV1Dqsthfel
	 3gdhR/juWy2J48FKCKsQrEpi1WRDt5qQHbnY4yR7g4tM7eFCaLOiKyLGrtPTIqmUb8o/P
	 hKMNpyWPIxGQzpsTb1ubEK5aorwaqi4N9nyZP4Lkw7Lm+fW9vwXAYwkKsigydMDs7oZ6F
	 Wor4mZhiRQYQa4GJK/WzGOm3pUQVcUK9vyE7jHtxBkEPvR6/R+V6XZB4Fkh5D2ChSpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KX0b89U+;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A23B606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A23B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KX0b89U+
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99ac154431bso587924241.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672120; x=1797276920; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
        b=KX0b89U+7xafl35g+GumVwUDYZtiN1w5RP4v7+yPiT5BfiT5YNhasEn77mgm/lTJ+o
         qVD3PsRjSoE2Bwaa9RPdxZft19MgQ2dXDbHmBYpUM5CsSVNX+bBtEHfIH22hrG1m4PhB
         Gmf2xAB66GyNGzUUpd9Ij2idiH8zOGluof8ioFfrQgGCyiRw6Et5NUHcpniibS04yprC
         SpOSndqHluRP0uNnjsN7+rg1RALAOlPDE7Ma5eIeYiOw6mNRk8yVScq5QybFzVn4NdKl
         orDtaKarSctFzGJTx2tAkAb7O8GuXJ3068FEQ4d8l45g6xZba+WOu47hRKaHpg/wDppE
         AkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672120; x=1797276920;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mClII07PExfyTjTo8sz/non2cv5mL0MBahmuvdPQm0M=;
        b=ohbmzFGyL3sgOGUvFHWPXZPCk/45EtnqRlYQHfWVOspz4joaBEJn2cbolRLM1eoCqO
         L02bBOhrybXJ/N94bwblN27kD1AeXr/dlKSD9y/RW4nKIQr0eT7Ai86ykCA/woG0nDyK
         PmcE1Cvx34a2aDdDkpzUEF6UzIxrLT5nDPHxQCsF/gAIsaX3Ro+0k5ggmGedg7CNlbRJ
         U4jzxDjEhTQRj5wiCUjUFIKdKVnIGfTsqes/VhkIyCm+TM1XMZ9PazxflxpvsTYiiMya
         0V0OXCCDnFZbFF7srlFIvZ7biIjXju9jQMr8KFhJ5BrYcbeCMy3y59PYOQE1aQCv1IAr
         aplw==
X-Gm-Message-State: AB4q+uFJmcRUZ4EwgCL1LEZ2qHkbrJLGDUQr1aVomWpd+nRsI2FbyhN/
	rcfWABoSkgYYJ0O7fWpsK9h8xhpmXfVZTIA1K4r32iKDukQXwlQEZ1kQsFFmZQ==
X-Gm-Gg: AZFdTZf6J0E03WlPEcwjBSFPL6Mt5NqhSmtfaInod6iyQ/r13uJ0JJNfqWZENkVwTJj
	zCLtAzRNo/hdxjS9xLbWmYct73Ak31bYiOw50Ai7LZekqwHPO/1ft4/vSEuk9EJOgHjZ7ucbLaW
	acR6zHMJNdTjUvXoY3WVTm0E8qpte5oP5ZBsQvT1sgF3t6SW0A3G7wGfGZcOZakaJzQbqbGvLQ1
	wCjibGMdcNQ3vVR8YHCIhiuEbH3CTO5UPtsBKa6K90dfKsapgNctbzfjM6K4mLc7P4LHaq+nRiE
	kvbqr+8hrmmQUZ6xQps//16Gn1NcSbPa4kZy2Hw6fNX/9GrGfvww5C6ePeiVswOUDDElCk+Y29p
	/iiKvf75GaiW2sXChcU3qBszwb/dOFODKnXlnxSCWMXBW+/oRnoaN/ODUvX0qWhqx2w/r2uL6ys
	MbX4TxXres4Mnw4GuJo2V72dszOUqH3A/V27B+1Kl7MOAyVetl4h/DDSqQmUHMQ00TzpOubGKOa
	Fakpzo+DfzLj2xtwxKURCq7iRUK7ijZcEIMM9jKuMunYQ5B5x6RrmOkuadd1cjsp9gMvC91YYF9
	YOaK3QEOaiQzjGyLF0R/TbWGfRVQRivjed2ekJJ6Rn1Z9df+GmSllFd2UfkHgYjuD2KVBTIcvgH
	CSrRImnk+0t69uIrlol6cufezh8OMDolhXMfQ
X-Received: by 2002:a05:6102:4412:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7daec9085e0mr10179864137.37.1796672120221;
        Mon, 07 Dec 2026 11:35:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1038057cesm288982241.5.2026.12.07.11.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:35:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 11:35:07 -0800
Message-Id: <DNER3VMWJC47.2DQKI601HV96@gmail.com>
Cc: "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>, "Linux Next
 Mailing List" <linux-next@vger.kernel.org>, "Mark Severson"
 <gr3yf0x87@skyn3tlab.com>, "Yonghong Song" <yonghong.song@linux.dev>
Subject: Re: linux-next: manual merge of the bpf-next tree with the jc_docs
 tree
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jonathan Corbet" <corbet@lwn.net>, "Mark Brown" <broonie@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "bpf" <bpf@vger.kernel.org>, "Networking"
 <netdev@vger.kernel.org>
In-Reply-To: <878q203nzl.fsf@trenco.lwn.net>
References: <awhFZdaQIUEMbV9W@sirena.org.uk> <878q203nzl.fsf@trenco.lwn.net>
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

On Mon, Dec 7, 2026 at 11:11 AM Jonathan Corbet <corbet@lwn.net> wrote:
>
> So I pondered on this for some time, trying to figure out what was going
> on here.  In the end, I reverted edb9f53371e4a, so that Linus only
> receives one opinion on what the minimum version should actually be.

1.24 is the right minimum. Thanks.
