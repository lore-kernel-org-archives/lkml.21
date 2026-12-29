Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517053;
	b=FYsYuWqya+UX35LtuozUxBYx68PwHHqqWpA0v3okWDFV+tRMr8bAmSYDmXQcjG1NZvUm
	 BCNjveLbMntQK5nAJ8eOkkWTCVR2DL/2m7+ufnasvneKRcivxRcJqJJsaBqWKgfrAODea
	 ykeyePlFJ0Z82yuoJr/pggTYSiuVlVHeDkiRBIlp0G5xoipVITorLWqcepp6x8EB1kzH4
	 bEQGhxBKa46jElWZzuy/157GvpIpWDfQx7vfhdj8Das7KT3I/0/RE/GhPw0dBmRQqOhH+
	 Ih0/erPNzuxfup1XQ3uIFPysiJI1yX0E1Z3raTbnGJ/rbFTFOcN1LNLYDnvj4NLlfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Sh1+inNCUMfyH3WQWYrPymimyvzTk3/kdlCNRF4ke1A=;
	b=iWQOXgQtE2OD8T5gd8HtOte3/AxbTN/p0MDIx/BCWiDstbLsRVXTPhXGV8k37qhsML3I
	 WvD7LA4Gwxcy2CUxr1U1v+LsQ7MeC/ZQih9zKA42O7suUrzSm+2z0OgQQ0mjNz65nT/f/
	 bn5kBAmltpMk9NFPmeX0MVZ9XwKY2J58APDesbquCIphjKSscmkzxovNBIMa20or703te
	 HUJf3gl/uYNW1V1LGJsDKP5QRJ4ax+fximT5595K7qB0/llwucTYbA5fKwK3Dlr0ddq0f
	 cBFJXWXBu7oZHj51knvtueTAr4+uJ2EIym8OVs6vJKEkbvowyDfwiNhSX/7j4phk3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fb+PAsqO;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93753606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93753606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fb+PAsqO
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59da68672dso933226466b.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517051; x=1799121851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sh1+inNCUMfyH3WQWYrPymimyvzTk3/kdlCNRF4ke1A=;
        b=Fb+PAsqOn/SXP1ISKcExuOT6RpCH2uABbV17sgbuLwtwCTftIqdW8zTOtpRLuen5k1
         2K6aYlH/vTcNNguSHVNzYj1pSqpsLultxwk4LUYJdsCu3b6vVLyd83NzvmTj1Zqd7MkL
         IanYBRYXMhq8OsugAv1aWXUcwGcw1PQEvr5VIRCkvBEhhCbyJZuvWs3izuQ+QUIaHHjM
         GZIIG3FUnDTO7I7ZPn6LwKdVGD8mh8C9nNHZ7Bu+2JuXKCpPmFB/EW85q8XBKere64q/
         stHGuW8iWo++58h7a8qZgcTYDsgPDB1/4/rMdtiWxzWigH/BYAKivkvwCZYTx7inhLcG
         CI9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517051; x=1799121851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sh1+inNCUMfyH3WQWYrPymimyvzTk3/kdlCNRF4ke1A=;
        b=GV0HEP17wvvqiC8A/K4RoU8Stec3kLp9N9r5J7ARpBqZqfk11qvztEsXGvWwjuhkZx
         2/qwQsgIXd1Z8J6tzY/3QomE6HnVndIypdl41WayfEGxKsF0MR9e+BBz+ekalSbPi8Tu
         Ju2H+3qlNszgvwSY1etU2w0QTlP1yHit0nkH4tksr3VhaXijiRXxGpZLQOfFEhHJThTK
         +/TdKc69jGlJHCPyq5W5OWor1oVYTjko/9iClhTwlWeWzIWdzQo/JqjTXkZuxwml+m4u
         TM3Ang5jAz0x0Cdzw65sM7H+nGksYwwNWeQ3xk54vVo/Wk5e8RBqRDv+GCvna2ZC+BYI
         unCg==
X-Forwarded-Encrypted: i=1; AL+hErG8/zeU66TWY9qnjf+09o98E+gdx4pS5+axVqDJBf8XbiZmTEAF7Gnpeg7zmHTEZZ+t0i+V4lIRIaoQIWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdvGiiFCt57VRSMVKUmRwvPSGHfGxdLCQg4XaSgiE9xeNzH3uU
	27y+gIQrqX4eIk0CqEodhTGk08vcgWhi1TZtzl9cTIcenn/U/Gh7f7Iq
X-Gm-Gg: AZFdTZdIW9pwyxP6VbvqvlkF92IYI46quvI4ip/sx/vkZ7+UNqs68rsO5k5HhZQD9ko
	AOtvyfweHKMH4rRu5ifUTXn4VsGJlsU6NgVF7zgIZs82BwjJVjiGDUnDzsMJmH+AFRvPIdxvjUf
	7ktOXNhPJ2l42rIN8Mx/GgH1WsIeZlLV/ls0AdQgeVSIT3F0ZtPen9brsNWKg/uVcA7Cb49V4XF
	iBY6sdyCfZjfEIYIU+/lhrF5zZwQzai7fvV8VTpiHLQg2EkbypHHSIfdXSrqd0zribpVeL7OPiQ
	8IggQBjmq1XVDQWTXvnLxxWjPv7Vl3B/SWuDyWI/gh79ZQs0ImyI8a8Kj9HYXtUocslSWkhWTCS
	NQYrjfaJbLZ2kIcJGPmFU0UlJlmQt8xP108kmVoyeDyTEJ6mDbKsu23OpGo7iuMQpeCMnqEpgeZ
	CTzNqrsTQo9SsOrAErOrlQfRxEqBmCou0x5QpOqRPjnC8OzATC49Kj2MY5/Sas3IHpqET+siQOF
	zHywrWJTJ2zX/8AtzGwg+uHz8tp83Y5oQ7p7qxfA6kpMj+vUB2fnoET3iGgh6H4Bf/Ojz9gtjn+
	UuS5P0Vl71tQqbi8dYag44gGUBm+7qo3B25PAx42cFu+fvzg48Ui+yIb3Q==
X-Received: by 2002:a17:907:86a1:b0:c55:44b5:8cac with SMTP id a640c23a62f3a-c59ea7f87a7mr1419100866b.15.1798517050819;
        Mon, 28 Dec 2026 20:04:10 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm827817966b.13.2026.12.28.20.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:04:10 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: conor@kernel.org
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	rabenda.cn@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Tue, 29 Dec 2026 05:04:07 +0100
Message-ID: <20261229040407.70357-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221-imprint-pasty-8ac577d2c6a0@spud>
References: <20261221121140.36526-1-matjss3346@gmail.com> <20261221-imprint-pasty-8ac577d2c6a0@spud>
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

Hi Conor,

On Mon, Dec 21, 2026 at 11:00:01PM +0000, Conor Dooley wrote:
> No adverts in commit messages.

Sorry about that. In v4 that note is below the "---" line:
https://lore.kernel.org/linux-riscv/20261229035237.69657-1-matjss3346@gmail.com/

> If Zicbom isn't usable here, do we need to force disable it so that
> checks for it return false?

Inside the kernel the T-Head operations are already used everywhere:
dma-noncoherent.c and pmem.c call the registered cache ops before they
get to ALT_CMO_OP(). But user space still gets CBCFE and sees Zicbom in
hwprobe, and KVM offers it to guests, and they would use cbo.clean
without th.sync.s. So yes, I think it should be hidden.

v4 does that: the T-Head CMO erratum marks Zicbom as unusable in the
early boot stage, and riscv_fill_hwcap() then clears it from riscv_isa
and hart_isa (so ERRATA_THEAD_CMO now selects RISCV_ALTERNATIVE_EARLY).
On the board, /proc/cpuinfo and hwprobe no longer show Zicbom, cbo.clean
from user space now gets SIGILL, and the test with four sending cores
still shows no bad packet (0 of 27 million).

Thanks,
Mateusz
