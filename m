Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366490;
	b=jxe8nvZV2QFjbU/BZwm/BbXlQ5YxBSx9IGe0QdxZSua+juFvwGDXa8JRwWDjk8+A+nT0
	 y79bqKkeceP10kWeMlT0rZOkohjRthuhBANAWr4DPMDIvrfKIRWXC6Z0w8yT/KBhap7ht
	 5wM36gpih4w2oHlMFNJM+pQEVdjiIGHahlpA+Jo0/XFf5dUIWt2zZ235JjiGwenxRfTsN
	 P9417lWimv6bEus5HyAgw8ZFCuOCRMi9JwurEuiWAwW3mN3KcrHnqgLb1DKKTiciRhQva
	 BxPungVdAnSBksVS77IZLaF0fg1SrlTOR4sk9uhg716UzMgVB/06lCTcvlhVjNNOaUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=veKCkREMeXBr18ioSPu/d8oFh/xabGAN6QMXsoMZBkE=;
	b=qYGDAHrYo9H8yt2sbeaMhkjEevgCzGJnpeCqgzu/ADBa0srUq5NRkE6W4VANkGJcLWoV
	 RVkfO3yJ5P1Q8W2gFhZHQwJrF4u6ZHbBnXFslP+8aPUR1Et3wYPoJ22EMu+yVV++dQWA6
	 uWinad8cTNSx/v7NjiOfOtbxShBkDNA+56I8CbGfTeJ2bsbmay6dAMM2aglBeD+CM6icj
	 vvw8RfgXhldu3yafk7sdPpO+gbEqmWMaJc74oOm9JJUu4/4KkWyEVsqDkk/S5rq3aDEoS
	 7uVSwVmPXuoaRuxzGOkap6NPiPQesRmvJzuy05hCtyltUToclz7kgsAHPLHaRhkb5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8AuF3pJ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49437606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49437606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8AuF3pJ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so34782765e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366488; x=1798971288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=veKCkREMeXBr18ioSPu/d8oFh/xabGAN6QMXsoMZBkE=;
        b=z8AuF3pJClSpQ1dksa+SIqlDDq8UCxkZqp5c7SQfoaAVA07V8vgDcauGYMhqNDMY9y
         vaEwtVcPtHqexMBaai0urvmtrelFPnq2yaZpXZPhORYEhQKWfQHtQsMD4iZ/xobiJhxv
         rGgJEumrGQ6d7BQ+G5gbkFbYRKjKlnG8M6jze9/rHMwwzwWeohVQn90jQqEs06ZoemeG
         yyZNC2RZYUTfa2ii58FxekNH+h9HmU0Ifw3WXpbJaugo5HKAnkkrdIJXthIgR89eaCJB
         FKgEpbANkLJabdawUje5UiJbyxhciUcQz647XFN+4XigPtgWmPu6sTEpXBk8kfnggVGc
         IwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366488; x=1798971288;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=veKCkREMeXBr18ioSPu/d8oFh/xabGAN6QMXsoMZBkE=;
        b=h4oE+8fTYtSXPIavycc5BKLx53T4dow8N+eJtusAffrreADYYN8PM9A9iylbV3Q1wD
         rbWtLcYkePNiDixfXOwlr4DA/RX9EcvCEb6GJPf0aA8v5hfogMJDF9iIPnM3BGuJHJO9
         9r4bnkXftWTDBF/Ge9JBWLk6Juk/2x125Mc7R/bicaG6Lbxu7mNgFTP0klYhFIyz3WUQ
         aE7NnHDAb/IiK5K0T48M2CCLM7FWvaEqlXbHgyFCMc1Z3M7oqj4j71GaOW5ULI5EbeGE
         w0d/Da3cGMFYrkLhHXUPxAFEyEPfxiU5MjnTwXuMPFEbvfg6F5Znqmhl9tUYpOYoD15p
         imXQ==
X-Forwarded-Encrypted: i=1; AL+hErEhUOfxC9AGFQ5PhOEqlSAEyk2IFOaGP7IPOkFYxPRKarR2RpPcyGgqyZULze6HE5DqKAEgiHcgeLM/98w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHumPtyXbidx6GxwkbjTGrncp1YLudEYH13Ez0iNrQHcufZalH/
	xFSKSUkXnXCusomUh15crKODQyTrSgIHlp9nEUv1QN77mzbobeP9CuOLf34ic0rb
X-Gm-Gg: AZFdTZeDT5lPi6LqAhMyhP9ZcmIYl4YG/fEFMlQNaOI7KfftZRJP9yM6Vsg2ItNYXM6
	KaCqaOHMA+OALVSCPXsq48vHoE+Mk0aP/r/IHvTG6npZwXi1lHq5gSfSuThz+4kP8XNQTXe9tRU
	BFdsNJOF2E/PT35j5mTwmMeRZ1uOhLI0Upkj4dfQynOpJ+3s/4Ea5syzE5w2f8uYQELEixeg/+d
	r6D4p0cao1XFUYHdZ/slqY8B8EkZZ5OZiGHb/GTGGjb9dfk96raQpzxPt3DufbbhIVrkxeXkmEc
	N53dKNEnBaWaQuGhzFvyK58+Q6v/bVuLWl8jFI4K00AFISgCsNH8kZganx3KGOf6L9NAtg2Du02
	Tg1+bVmglo9wck2CwY5l4RCuUflW0N6cQrOR564G20O2uIAhT2cQZGvlh89O+PmzXatI1YJ7VnP
	tTTI2SNrTa0aXngCXRnhwB9JfLXH1zrkMFUGCkDFDXZPkpxHIOCz+hCp1olJL7fFbky8Hq3yX95
	mfyu3QhEqS/hP0F8yq7nHjM0CW4pIIls/Ce25TGn4FhKcdufHaooT1L/M49kt8EVOuyWNc2ebtC
	o4V3v+DPLrvKUtc4cxiN5uFB3pajpua+jYwDu7AB66eEidJ4nNa58lqZ0HlBV6pEdU+Ax0/FgcM
	llR1oQu7Nnt8=
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr245205695e9.31.1798366488295;
        Sun, 27 Dec 2026 02:14:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm501603415e9.7.2026.12.27.02.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:14:48 -0800 (PST)
Date: Sun, 27 Dec 2026 10:14:47 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Bishnu Neupane <bishnuneup4ne@gmail.com>
Cc: Kuan-Wei Chiu <visitorckw@gmail.com>, akpm@linux-foundation.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] lib/math: handle x < 2 in slow_is_prime_number()
Message-ID: <20261227101447.6024f97b@pumpkin>
In-Reply-To: <CAPMkEqYAD88ACuMao1Pz2DZgFbhnPiPJKXzFwg=aUOTMHPbr2A@mail.gmail.com>
References: <20261225135352.78621-1-bishnuneup4ne@gmail.com>
	<20261225205848.4282d3ba@pumpkin>
	<ay-1iDYbM44SpT19@google.com>
	<CAPMkEqYAD88ACuMao1Pz2DZgFbhnPiPJKXzFwg=aUOTMHPbr2A@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 26 Dec 2026 20:08:26 +0545
Bishnu Neupane <bishnuneup4ne@gmail.com> wrote:

> Hi David, Kuan-Wei,
> 
> Thanks for the feedback.
> 
> I agree with Kuan-Wei: since the prime-number API is only used by the
> drm selftests and its own KUnit test, there's no need to optimize the
> slow path here. I'd like to keep this patch minimal and focused on
> returning false for x < 2.
> 
> David, if the optimization is ever revisited, I think the untested
> version has some correctness issues: it returns false for 5, 7, 11 and
> every other prime above 3, because x / y >= y is already false at y = 5,
> so the loop never runs; and the "return x != y" in the divisor branch
> returns true for composites like 25, 35 and 49. I compared it against
> brute force for inputs 0..99 and it disagrees on many values. The simple
> trial-division loop seems fine for this use case.

I wrote it very quickly, on holiday, without any real means to test it.

David

