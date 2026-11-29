Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979429;
	b=XRTUC44qZH/JCbGAf3clpmTHf3TC3oTUWPXzTuxKNtt2sK/Orcf+btsTAiRtjg21dLnh
	 jFplb9VZf73FByMel1cFaJKNKObpmXjfzBXQm3RgJf9ugnkAkkn6MgRCx9QcMDoTjXgML
	 aI2WvQVutZpYLO+sDgm6Q6BFc5928S8OBfAA3bxN3FAJSPnzlIfDv5MIGsfsmwDTxfbH2
	 wWNtIHBdxSXn/M1NWiIpc7HuXOGY+sIoJd+vqZnSkWWUchKUSg+A2/2tuyngu2LnCckjg
	 JAOnF+ZsOJhsaaTfhUQMHyw2D6i4h+gfrCsRyMAEqi/H8eQmAXQcCIFPwgqRVqRlccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=i/QTpHBcACr1lLL7ZFBCACG0iSlscA4OJecObLImnsY=;
	b=tG2H+uXGl/41xF1N1OVJGI8JiAwLEsgAIrHORgsPKuDdFdN52D8JgNY3gJYegnL91Db5
	 TuMQGjnApfAQjfPBpGSgfAqqzakc/l7a+fby/wEGClBx4fB7v8EmJDeJvs4k8/9Pe3iop
	 r4jsGBkz4GK6PSfGG+wDWezWDzkRqqGP3wJS25FI6uYKXPXhayx3aynH6XEwPVeBbdU/r
	 YYL1qLc0Mj1wRe8UqP9QCWXd03jWj2DFuLvPvbTxj1PNRsHBJZU+0MvRMsuQtaiYnsWRx
	 KbR8iAp0nJO7q0sS49D9XU4otkY7zfaqsqKhfawHem0TPMIe4sp1VYBuQesNAS6IBdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVZbwpQv;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4452E606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4452E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVZbwpQv
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92106d5371dso127715806d6.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795979428; x=1796584228; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i/QTpHBcACr1lLL7ZFBCACG0iSlscA4OJecObLImnsY=;
        b=KVZbwpQvxi4Wb+EOZCbcEaZU/soMYeElf5urhZwUSFWhPMZyK9kxNUZVwd86U8RD+k
         RhzqKJ3AZxUxR84srtnzagDr/MM9pmSo18/RnTxjp63QwrGvKEiKQ8f5CGBRQzRVThqq
         Xh/RLSpz0fJRDgH5in4Vjm9xC+LnSwjr/s4owwRrXoXGiBcTOTpzIIXUcwvCRFYLdCcU
         v+ncCguUFBDXEMHH3djymYzO5+reJ8wNV6lxV1qo3kSaqedvPthd5t/fTreX8WoV6Jvo
         lIHnVs9UZPMFghTRfGYFK7o6Bg6Sh9djyClz9Pf0QSY7++1Cm/4rSFzt0qvZcOAcjzQf
         G5tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795979428; x=1796584228;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/QTpHBcACr1lLL7ZFBCACG0iSlscA4OJecObLImnsY=;
        b=M7vKm8EiPxhZE8h+Bn1r2eKdWpyDfF0jzJwD7WNZrOzUpf1AotuhFqAnrNClUOnVh3
         CdvXkHXs1KZWCFzHEUqy4zVqh32sw2ZPfNXH6MK3qWZbJq7od6GL2iXsZC0VVTM6mpjK
         n2fTj4v9oOnjVdMsOBOASsqNtjX7YVhdogbKGYHCe0tL+n6oxi6JuuevEq8dHYdyF+cG
         AH+YBbyXK9wIGlr3kPojz18h9Uf1S3iQJ5HrDUk17VfxhH0t1wkUwPJW3uXUm5HuAbYz
         V89F+GIgAT3+7r5gszb3Oda/noTbxIAcR3IR6UAH1eYLzPzfCAdnwipOAvLTuW+vWpNl
         B2Uw==
X-Forwarded-Encrypted: i=1; AL+hErG1Ddz3CN5/3Woj3ts0C8fsAvQsAUUc3tSU9d4LSH9+u2xWj3jbDam0m0erCJlIlZYjyedOT5yMFeSRjPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L744RGex1eMbQAD0mKpe+Ctbo0W8fBMN12VU98s+vRI3StFsI
	uBLw4lU8mIvGepMbs/6Tpo7EwgXp5cxOWICXGbT2n6M5Etp+ZR8NsKmd
X-Gm-Gg: AZFdTZfOUAVY/uuse2cfexHTA5S3WgL1fNfcIvNzPzq7+zlrtkwwzM0o+QzCzlrMTx4
	qE2pK3fmuM3qEhmcHy5Q225vblx7qunt4BbERXPBOWxFJtqxVkS/Bw1/+qZIkdcjjL6fn5+ScSj
	BzbskLOgp6ofZ+rUjY+SvrGjf5VZtorQF2MqVmyJdz8Ozcb3iX9Jg/W6R8og7kyNd6uwFJJVcKl
	MEo317SxJsj9zt9Aw1Smugraa/vha75xQigxasrACX1OcN4xYPv+1Ds07W5KK5+9FCV5BrQIwQc
	fe2qwboWpYSYGDFn8aMEPDr5328ZjNVN65pxQfM/NISLJRBY4KnIPlfnKdDv3xNXCvW09W71OvO
	MXjcIOyKD0e5ZSmeWxuLxQVNDMiug/A0qcCiRe9zP5mLp4tdeoJey4VyZnuOz9qYJW6yi+7WCtI
	GhCaL2CGxGQo6QytHa6vsoHclgRs//7hCmPMBrz2PqTMbFE3Qn7g45UFO1TccuGGl+1VrhpJtZC
	fOJIaRMm8sBLCM2Li1uQoHU2UzEE1IBR4MO9MSQtNWefFDvwNuH5AfQ8agBJVnGRVaFhbSOVzHE
	y48a332HzZQPAhBWl4rvG5msPvBkaFqdXawwDG9EtFvQ6G5XrsCRoG6RSea8VRToxw3AOrm2enO
	rF4wbvJOJUB8fByS/O9Rm9xX9
X-Received: by 2002:a05:6214:29c8:b0:919:5896:e93b with SMTP id 6a1803df08f44-92134b3f322mr537670576d6.19.1795979428047;
        Sun, 29 Nov 2026 11:10:28 -0800 (PST)
Received: from runnervm3lb7s.ob0ekxp3bd2urlvam0p4gi5szb.bx.internal.cloudapp.net ([172.208.109.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213514d20esm275387766d6.23.2026.11.29.11.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:10:27 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>,
 greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] staging: greybus: loopback: change async field type from
 int to u32
Date: Sun, 29 Nov 2026 19:10:27 +0000
Message-Id: <179597942728.2146.8146570185363401376@gmail.com>
In-Reply-To:
 <20261128-b4-greybus-loopback-async-type-v1-1-62d4f672376b@gmail.com>
References:
 <20261128-b4-greybus-loopback-async-type-v1-1-62d4f672376b@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Greg,

Sorry for the noise (and for the earlier HTML reply that bounced from the
lists). I missed that policy on AI-assisted patches in drivers/staging/,
and I am withdrawing both this patch and the greybus audio patch I sent
alongside it. I will keep AI-assisted changes out of drivers/staging/
going forward.

Mitsuhiro
