Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847595;
	b=mD2SAMVFgHoV6U5TmtJwW92I4eQ4G8lUvdFtEB2hWduP6qJRbSCbvhq/atCHI81/OpvW
	 9/qQn4Lz2uFFi+itOYhSnW/8lt2y1lDIv3dxBDmN666q3YNPS3vVrwWTt67de4fYVro9C
	 ZmPF0Bm66HTDRAJ7DwCqSDcEQ9ebjfm7TAkmYiZP8OBeZ14stV6p+mExUyoVZ3FuI1Qgn
	 5eY5UTO9D1dgOaQMFaHcxbKO2ziiXHfAPywf0xOg8JlK316t4Ju1W31L2k/rSa38XK4Ok
	 g9iN20Z7AvyIi7Bmvqk7iufVuIAPKHI7SNFXYhbeNwXfUpK9fchvQngdLbSi1KL/Jsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vUtYIpvH05I7Zqpi+yo18/R5Fq/HfwdCCq9iBLjwagg=;
	b=MsEnA5ILqXNgypjuEYlK9W9Xjupxe2p1HbvPgewOLMFLsnzxvp6Y/qSuvkhfwceQ/Slp
	 BA0nLcRUrLZoJkPIDkPcUPNZB508lJ6o58vvJODRFDkSMXBwq8v3S3s1bUlwu7gBW0tXv
	 aikqtSiiXPTdtIHHBNucTKxRABaZYjVhb7T+XGl0s9bCFweONLhq+9fLgOc+5mJUrntgR
	 q5rpwtl8AWpBXoUCzPCP85ILFf20lO8BMoTE4wWgCc6gTUCesjBiC27c8zniRATVprZr5
	 z1hejEq1WFSvu7vM5kZzc3Jlg1BBtnvTDtw6C6CUUCTuZLa7MmaudJeErrlvnMpZRGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5PzAcIQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AEF606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AEF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5PzAcIQ
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5f67966adso35037927b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:06:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797847594; cv=none;
        d=google.com; s=arc-20260327;
        b=djFu5DX0C3g1pc7kbDokD7NjcqqoZtjdYw+N574yg66p6BxBXHX5xyIoQtcoBs+SZO
         wg97NxZ6cPKw//Uwo6oWHA9MiNtmN7vq0bcU3RbJSohhCmseZCmH/ZUphp9Z5qHiSmKM
         ius8gWrrILofJKNKQMU7EacwwmgHZM3Kl4F0jmcpjJoQZk1e8LMwisSRU97OkSxzIFTw
         7XRW2uCf7GcGxmyPu9Rpve4zwsTkCOyRogEEeIODv7tvyBahxl+IjiZkN0szctRcH7To
         QXLZhjqhQFpflQSt2zdrWHu8BnuHO/ev35P/UxYGmLyuji3Q2Td/UMm1X9m1f7VerktM
         1P4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vUtYIpvH05I7Zqpi+yo18/R5Fq/HfwdCCq9iBLjwagg=;
        fh=l9l76U6N4QYtKbCDU4RHNoClb9ElwabRHeDHBeKwt8k=;
        b=FgVosNVAAh+KJPhbfVUmeNdvVkPXsriIQw7w4ql7HX3j9mlDONyOn9Mqri+vPC+dUG
         8ZrNegMy0H6iT/ojioR76QRYW990+uPMlIP6EdW1aKfirWdFO3HmBNm8wj7+eI3LqpCw
         /9v4WJBiqyrNuWKkfk7UksMNQxKo92cDUpxGmTikd7ATDzj8USlOYUxgyKFcGmwCXypB
         qwcl9JEWYPFbY15KWv+dXfsNH9XjoGCvc3ODLDUEuvZ++ZN5kD2mZlo0vEFFARoMHHwS
         VjsXS5Ci9h4kKqmowS9NQf9PAgWiiEtmOfdCcGKKJMSNMAwfz5IQPMB5uSd9H/vZ70DY
         oXew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847594; x=1798452394; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vUtYIpvH05I7Zqpi+yo18/R5Fq/HfwdCCq9iBLjwagg=;
        b=t5PzAcIQ2WRt8Io4JD0ADFvPEw4pbO4zgwPjCWCu+C2+7Grp/4myjsUG37Q83QUnfc
         4expgulikhQpmdne13KKurLMCHON6ap0sIufm1yVE/29y8RojrBgsvYm7nOGh7dLA8Cn
         2igilaih70IxjBvvFwY0o4zJYz9QqQ51om3/xy2cESg3Sjm2TUOZ+sEBy9MGAnFc3sKZ
         620YDwKQhejrlr1GBjDHEoedAyU2fqcspPv5IzZ76QA8rIuwjQV3o4ENR04dUMaAQSsH
         gWdphQftUXrWDlK2CeeRamR4nO4216Y7nhGZXJtTd14600DrZHx0/3apcev1B2cgGDzK
         mF7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847594; x=1798452394;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vUtYIpvH05I7Zqpi+yo18/R5Fq/HfwdCCq9iBLjwagg=;
        b=b7xNJmV1dZv/39in5asRzFI6+RKkDA9IfjOSKApOPVdp+jzsDdjdadM3dwJ1m3OVBo
         Lx/MvIKVn6sDyhK+IuV03WC6p6sujlDn1SW/05GUmuryqkvCdOKez/xbHRChI9UAm0Cz
         SmMEln5ZtW/PpL8kMwXmna2l8T5tItgI7FbKZ5DQn0h23zXwlH+IhROioHJQwZJIKq76
         xyYKAgBGRLUlEQRGuOtNnCD6kLBNg3r4j/tNmPyZ/l1J6du/jHuNnBzPqsWmwIe4IWfT
         oSe91Y+hKw5Gk92LfQ+PrqI+D6K1HGOeynO6Vfec9yQEBB/+gSnm2cUO1dthNB6eZNjk
         yZxQ==
X-Gm-Message-State: AB4q+uFNpsPICsZeRK7gRAoDIzk8Kd3UbEay7ma1OjAcOHWkwwO5Hgjy
	/5P5WR3I/yzQf96UA4SO7NEdmNYDPXLFZ/ifkVmaXVoFzcw3GH3YYo/PDR/ieIqJ4xY7ZYV6WLg
	FVIDKlU+HkxC8pSwHG58sTHv0hiQmh2MT5y1RwA1NYLBs
X-Gm-Gg: AZFdTZejSrqVzzD6grfe2KmcIEce+btJ+xgnNkNQ8wyauZhCaJAoqwAyx9gqUZLNm29
	gZoae6wST0kdh/V632M+qhmTwyiTvEtlm2blKG7a0+TNz5tYJfgpmuFwN3FAigXdKKBw3oMiOlZ
	qatyaoMeZipY82lwWiwYjvfkjg04mHRlPMX1PnSpkXmz1AkEekLuuiTi7slnDNHrehPwRN7UyQE
	dRH1A+BdgYrnYcFpXTppEmU6Ct+kgt45g0L4ILeUix2wynuX9VjpxAxJ6XJ8SfZBLB3ZK7BsuqI
	5vfdbwq7uoazPG5vdVUmeypSJmgZNwr4eo5wCelEivl2VV9d1RfnqV9doiWyCh5ndiG7ttoclLw
	+TPY/WY1MssTYSU1I3P4NZEOCvU69BSV/zO1EcH/Wr+WWAGlMcANHHdEGABI=
X-Received: by 2002:a05:690c:683:b0:8b4:cd7c:fac9 with SMTP id
 00721157ae682-8b8e33e74ffmr24234777b3.54.1797847594337; Mon, 21 Dec 2026
 02:06:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215153440.82301-1-shuailiu.dev@gmail.com> <343e8f3d-3cf4-40ed-865c-7d74bb12af76@web.de>
In-Reply-To: <343e8f3d-3cf4-40ed-865c-7d74bb12af76@web.de>
From: Shuai Liu <shuailiu.dev@gmail.com>
Date: Mon, 21 Dec 2026 18:06:22 +0800
X-Gm-Features: Aa3M54rEcgAHi_vdHbmtXpKNjdZzeWjsB-QM-4XJr91Gc8bGORgCLzty_cO2XHU
Message-ID: <CAAB_XtExvqnVru1_WyCkVHJ2-f237PwG9GH1go4YLoyjZosjMQ@mail.gmail.com>
Subject: Re: [PATCH] media: mc/v4l2-ctrls: serialize request unbind with
 handler teardown
To: Markus Elfring <Markus.Elfring@web.de>, linux-media@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, 
	syzbot+df088ca5706662932a26@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 06:51:15PM +0100, Markus Elfring wrote:
> Under which circumstances would you become interested to apply a macro call
> like "scoped_guard(spinlock_irqsave, &req->lock)"?
> https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/cleanup.h#L325-L328

Hi Markus,

Thanks for the suggestion. Since this is a bug fix targeting stable
backports, and the rest of mc-request.c uses explicit
spin_lock_irqsave()/spin_unlock_irqrestore() (with no early exits in
this critical section), I'd prefer to keep it consistent with the
surrounding code.

Also, with the holidays coming up, there is no rush at all -- whenever
the maintainers have a moment to take a look at this patch, any feedback
would be much appreciated. Happy holidays!

Best regards,
Shuai Liu
