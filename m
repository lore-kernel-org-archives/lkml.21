Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798838829;
	b=B45OwTiPSWoyqTKJ4OBkrakDSnYEyiQprsW+uqoKCRd1AXaXXqM4c7NQWNB5aonjF++S
	 GE2YsKsBMCoIbGm48i0p5gsMEtnGb8nh3BfyXHxiZ84wyDyzQPLHDQlEHUzPsiwKt4eGx
	 ymZIpIPohXRiV1JqK9FNDgI8L26/Z9n/K//r4lxGHZBOZsVjHsqLyRgQNqUysOqj6oI8K
	 sFV1l8oTiSijvvOVy13Sk4T5iN5d2n7Kq+Nsge/nMvlz/w4KWuXGmypjOu322x2i+8s8x
	 9Qfd/SKbBxux2WP0ORYED4LInTXqu2n7XTKGylTPvmQHstGj09gONXHcxiMkWsHxdAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FzghPGh2R7QsoiK0PEURh8QteFG9LKopJaxR5CJQciQ=;
	b=vk832QBDI4ECtWhj0Y+iWRTDsBIP9fGBHJnYn6paatFER9c1b//jQ1hh6W8UzmIXfdpE
	 nYFzLfQUP7CK5IHvubpTfIXQp4Ud4Lk0Yld/FBW767wh+/bdKHZYAOpoze5oR7P5tA6YU
	 k2vpa8eUh/Yc+BM0G4fPigrbgQf4XEiA8IoInaUCMJssoqu3Iqa2huCKDFqyOCPtXZwF+
	 tnQ+jXvw7brDpBFIZeoA1UoeWnUrUTaQOWtniqRPBIq7XxWYw6AeyOscVTlO2/49lM8cD
	 9380xcmx0hXa7W5hH0825vxiPwDFyXRv8YncPFt0GTnAvRecviavuS8mdPoQ+75qo2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnC15clI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC8C606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 21:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnC15clI
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56077e73778so95369351cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 13:27:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798838828; cv=none;
        d=google.com; s=arc-20260327;
        b=SAtEodgNNHKRFynBOPzQMW+2X+npV0N2SwGSl9sLYd79K49Eq23S0PzYKQvH2P4MpI
         CRJ+wVj+E4tTg2oIqQPnAeDzA5WGZaibhmxaPuuRwbbWPkmwdW5+NN1j4vBI8Fm/tN/g
         MhEBNZXxFETyzQlFvkwnqhdhCyWoJSINuyfpvNKYD3Icfg74LJKMslhKhupyrE8OfXXX
         lbDNitRLMtYc8rMtj1rYyAvGJRi7joscikNe/KnWF5G3CpEJ/NGhzDHLBk8YyH3QUnck
         lHlZlRzrFH+LZ6ni9EYmDv6Yqq8NFzgUkdCBVuYyCOD4TCY28q1MMcx+6R5GD0R7ZLcG
         iMxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FzghPGh2R7QsoiK0PEURh8QteFG9LKopJaxR5CJQciQ=;
        fh=F+NJY9DOvrsyof0FMbmtSH703P9LLYqW3SZx2ntkruE=;
        b=aL8/KNduLBotDDA33XlGJ4X7yvBZLUlp0Q1lY5XQUTK8R0ta00prH79kVNxitemt/x
         HMj4vlW1Czm0E3DBWHjtGKpGk1zAPzJDSNMna1W3H5d2IUxM3KeFP//h/1/0Mxs5k++H
         qGPaq2jxKB8E9yiPEV8WzgYoE2La0nJqO2N0/7jKHV+xvP0ks/m3cY4YiouYdr/l8JD6
         EV6TGSB1b2Rh7UlbJzAtmFOZRLlnxW4blZ/PrXDvyv7SNnnEGUr12EnTtsp7CgrExKY/
         Uo+SG8DiUi2t3puHWCPYUH1KGqJOE1fJzKBuG+9jQkNMUKApGrzZjaQ9zEYpcqiQaw5D
         QaeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798838828; x=1799443628; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FzghPGh2R7QsoiK0PEURh8QteFG9LKopJaxR5CJQciQ=;
        b=YnC15clI00W2vaY98f43ZgSkmGL2cKxB2o18fNFbBZFWdaYHcD9r0ahNhF3XJIvTk2
         6D6b7Iv2cWvTb0kqffHjAkTlaSMaYfC73eV01wasiMyWE7jjKPKX9Tg7d5ynM4LY418F
         cFbj8DlT4AuRt+pcUemgkxojP5TMyF8E0Xh9JCmOcaVJo+6Oe5yGyTz8p4nynxW/hHWB
         I9mCkIokCcuQV/lRSRyRLihki45uuLdzNWbDBYTV91wB7vW6iQtziXH//fiRo4b/zEIN
         EQ1lTeDzerEPziv15v/F9X7y81tCM+EB/Mc96eiNCZO96ok03bvl5WEGOexudL1GxhWw
         XIGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798838828; x=1799443628;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FzghPGh2R7QsoiK0PEURh8QteFG9LKopJaxR5CJQciQ=;
        b=ogj7U7jBLlXZNEHrswXtJqoZ9NpWF3/ikK6bRk/Dpx2H3fJbyjdad4WHsOkJIhdJPV
         mKQoAPw5aFoHDnkyIIhw+UQP6Le6fAZFlY3SxWXDiqvpApRegSt5fq1R9hMc4X7AjmfE
         kuClB5JetjASFpPQI0W6NZsdL+HiQT0ue42JtDoQuTkQ00MB9hFiuDh2vdw+29fpqqaN
         yENFLvZGZbUDznsGxzekBijcbOV15/o3WPHpm6LcWRraJnDh7x7Dayj+sZ8OZTCQaT+c
         beqEh8p/+hOfK9KYPyHHrtdnrvfvMowvXEY3dMdbcuDCpDtgRRXyjbYnKAocg71Vxp9o
         Z2lg==
X-Forwarded-Encrypted: i=1; AL+hErEJ+i+0GEJ9eSu1mmP1pr+jiPKi/ojPjlrcLK72rQoJiU+roNwRT4SVvJm0KycrVRK6xeHuW8ZDRX6GF3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMHwoAA90zm4mbOk82+c7gpVHS2fLXgH3Qt5Mhbw9L31smMOpY
	UZfl9SDbGeaQ+5nOnp5JtElBQqDqfe18fgcvodms4WEIuJ6DZkCGF42qG6VvBhjdR0qE1a5GkVx
	E9Fb0xU6DphvZIr0zOmJsXFvyRjNKBPdNbDxx
X-Gm-Gg: AZFdTZeB8AGJb8X3CnVpNbslZxpEELJzPvA4hr28ZkOZceIpkdXGbSiV3cB90bhMqA2
	EwJ/I4fJT5QaXh7Tg4HEc3FSp8q5P3Ef0TnqgT9VlSXNS7WYOgvKBM+E1vHzfG7DWp2FFClLo8K
	HnkHzum9WbytqdtDtgQ98a73nAq7On+BlnPIWxPR5QIz43yaDByqOHkc2HzXl9DGNo+SnInfuaY
	coOvRcCP8m74OCKN5RNMvZZgfnQdY6TmSGIOXBdMcZtCxybms4TYdrsGBLbgIOEpI3N9BQAyTi+
	3+W174MfWjTf3/z1ME39ERBv6okgdmj3Kc8S+aalL6F50UaNJ9Jtv3cnNnX+EuRZKKjLo1kh15A
	PcYswqqcF417NvmfMuneSpI2Ls86+4w3y0wT07LyH8MCmltytNyvcP7UpftKIs2qnBw3bomoeDI
	BfpDGcLq9e8uvfZRji6Uw5+2mMz5apsEVvZ3JfqiIe/Nw=
X-Received: by 2002:ac8:5a10:0:b0:560:6264:4e0c with SMTP id
 d75a77b69052e-5608f3c0409mr608695021cf.10.1798838828446; Fri, 01 Jan 2027
 13:27:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
 <CAHk-=wjcGi4jkxY-SULHnBCLOH3ZJaATnwJ53VuwVPzqys1iAg@mail.gmail.com>
In-Reply-To: <CAHk-=wjcGi4jkxY-SULHnBCLOH3ZJaATnwJ53VuwVPzqys1iAg@mail.gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Sat, 2 Jan 2027 07:26:55 +1000
X-Gm-Features: Aa3M54pv0TMupB617pLxP7vnQU0zdoGogefhIfvngvivDSkilxHVBl7flI4LFfY
Message-ID: <CAPM=9txDowuwFV+ZNZv+=7SjMh5hdyQF8BCEhs7a3xZrHhCHRA@mail.gmail.com>
Subject: Re: [git pull] drm next fixes for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sima Vetter <sima@ffwll.ch>, dri-devel <dri-devel@lists.freedesktop.org>, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 1 Jan 2027 at 09:40, Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> On Thu, 31 Dec 2026 at 14:47, Dave Airlie <airlied@gmail.com> wrote:
> >
> > This is the I've no idea what day it is pull request for whatever
> > was sitting in the queue.
>
> Should I be worried?

The days between Christmas Eve and the 2nd Jan become hard to lock
down to normal week days, so doing the PR was more a feeling than my
usual regularly scheduled Friday!

Dave.
