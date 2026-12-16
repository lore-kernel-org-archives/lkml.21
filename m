Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408886;
	b=dpBC8Vqrpsz83TuNB4qIdltWmcj1fwxX/5fH6bk56mj8HrqggeLbcEypGGDg7MgwADHy
	 jg0XiDz2GIz6npiYlqd1XFF1VbNzjh6N+OzTfrZe9i+UEMGBFqmJHdpkGD+TdsiGq9WGU
	 t+fWhVomSfBFKxElTCm4UPtSQyHyqPBCh8quFcAzcNGCwsSieC2PDfSELl7Suj7Bn5ZKN
	 DBgLV83ppCDByC3+JCLaFhmffoHUV03WEHDvs6U2+3QPvaXbDfwn3f52GkUDG5QH7QASx
	 BiwZB+rg7ixdtLsxaQg/o3+eV5pH9R6sL/W3Ir0weDzHnbDjVwm9MvFXnJjtwfChjfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408886;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Wko1LQtr5R8muusAs2Qp2JrBbaeWkmBV8lg2bL3+t38=;
	b=PdoR0FoHPRBCHED8o0lw6/OwelcA/yD2BJNEnF2BDOgWckBf3d/8+nDoXUZODX9R4lmu
	 JpGtt8ZukcPGRnd7GU7HwLsLAsgq11jpbhIgtl0f4IcCxv2gOBAlzKidqu7qM4YQ1hr3K
	 +PDcb+p8pLl/UCn8HTivvqv8lONpuzBflTc+6FAV1kzZNXo+Vxxu1eNphg00p4jTcpdM9
	 B+uuFeqofPKgPtvBZu98DvVL49ER1j26HRbLPpkpHRulYji+a6iFEZVL2eDnS3u23D5Vo
	 3p2i33JDYNUfrRZ8UNx9L1nHvurFoWCqC17R7J6e8+pSVH3Vnld28oRRrsLUtleK/dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=igEsqtAT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t51yZpY5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4DB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=igEsqtAT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=t51yZpY5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797408884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wko1LQtr5R8muusAs2Qp2JrBbaeWkmBV8lg2bL3+t38=;
	b=igEsqtATtPQDOdZMPHu+QBczXkbENjvSn+EivI1nj64cF3XVDXxgmYUwIikr9eYbjy7via
	269Grkvc7hN9Sw7bUkPapEGcod/j5uM7e8IicMyuBHUAW9UdhNVO4MaZYpv1sDzWF3Ce3V
	bZ4UpYHITWjnUAzirQy7YMTY2cTUrK0=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-60-7IkF3yWlM7uB8VHDutAkbQ-1; Wed, 16 Dec 2026 08:14:42 +0000
X-MC-Unique: 7IkF3yWlM7uB8VHDutAkbQ-1
X-Mimecast-MFC-AGG-ID: 7IkF3yWlM7uB8VHDutAkbQ_1797408882
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-68069689023so2170381d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:14:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797408882; cv=none;
        d=google.com; s=arc-20260327;
        b=jORf03ZJTUBSwdBMPJSDEjXQdVPeceK0jdy2jaHLrvORGP3apD6CVoByAHiKaYqgZt
         2TGrBBTD8GNsD22dYfAhKtly3l428v79MlLryw984WJDo/2JNUejHJ5R8mbUKFseqXEo
         J+RtGFFrftZSSfqB8kKoL8+OhsNCeGVW7yn1ths41SxtIBjWn3zPRj/kV9fvn7Hw+1xE
         53a9mJwigs6YcR15MygGD27SX4OG/Z3JnU2zV6T7FCTyvhOq9BUyqfmeGqLCJnLErj83
         olOYtUObG4wd70B4bgizIfOcrwIVZKRrI4VASDVlyLRgKUoRS3lwVkuXGikr90TrMplt
         ctVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wko1LQtr5R8muusAs2Qp2JrBbaeWkmBV8lg2bL3+t38=;
        fh=wxopwIMk9eRT2DorfgF+KAtGUTeCqWibc3rYsEydPKY=;
        b=ZRo+hY8AambrenuEV+ZcREjCSFSAkQWR478k2kPKDpkFGYGsumEKfrwWn0pMP9bHTb
         q1duQ/is50/uKKAOCczuQgDP1EFTGxucZQCoiv0QAaHqVFsJOlQBWsltmT2O88UH5iuH
         Ye3WxvVjAuieTa0kS3Pbb8Ysx1CzPA0cyvzSE52GjAL46A5OIZL7CE+k+gBhCCg0Be13
         CYo1IFPXeOdZ0AablVF2oMj6Zk5oLUj5f23jOAwAANo7GSvAqBE0HN52z/5cE0YGwazq
         vXlOm14LRlWO/IuDWYHVKE96R/XH0/bN8meZrKlztXBbi5PpolpizxRm82OTd1PLRiuS
         XiRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797408882; x=1798013682; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wko1LQtr5R8muusAs2Qp2JrBbaeWkmBV8lg2bL3+t38=;
        b=t51yZpY5qRbhEUVhGuuR8UFlE87kNd2VNI4EwKsS2hTOBKEaO2UmlMbADVa9JmF9AF
         bUitgZ9uVolfh7QkPOIJSrdLvmbDRZEMGtriGP/y4QbYqp5Vlw8G/GuQI+fNrn/iorDx
         ntadFeC/pjZ9lX8vqdx5mv4tPNPM/InQB4MZI/P5C1G5TdK5jBnrJlmQHDf4jJB2dABt
         NYhEdxOWL7i95Bh41zGnofHdwZjYLYQwh7H1oL+6uPGFjIVZ+2KcxaYhm1GC2KnzrlDc
         m2BRBENRHJWE4ccxzymhtOFjxEvxYUwUejlTdYvw7w71wsZfzc6+/dbphB7z3EgfzF1o
         zfPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408882; x=1798013682;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wko1LQtr5R8muusAs2Qp2JrBbaeWkmBV8lg2bL3+t38=;
        b=HM4D31eG8TN/bvCFqE0kN9mZvdLZKsWK62VuRZAx3KSaOJH/ZZMpEOtZADiDSd1/F6
         x4zIojXpuTBzandSdLOqPFRCQHlPtmmqPMKxTMHbmrGE22TzxXDeLO2oWHPhBDzvItnv
         LJHBu6Xw9MWCo8Q09J126ytI+81gFmoijmRO9Vj6DAKDJG1/UGYG2myPChr/gsO/SrED
         cQhPvZUFRZ5np+ioPhcQ1Gg1qqhzCieVY3fNwHYzDVOEwibD9WIHeeeHRzMTmVtRHBKM
         1t7sID5ydelmrnl375/r1/3fgPLFiZH3dXpZZCjdFNeYxrmtIeT3VD16aYPL+rLS3Pa3
         37DA==
X-Forwarded-Encrypted: i=1; AL+hErHGV89rsfWFM5aMhghtb/3Omu3M+xWNRcxU/rVifeAx8hKmLWCptuWiPRPne6oleQsbVhuWVfj0u2ZN9to=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnKwIx5545HBOP9IqvIELzYM4rQc+9fsAPNYLRmqCgRl4QTx/S
	5z5tc9+/pQb7QM/1DEhVqNqsytgzhmO7ouFSD+mZvmFxaihIujTc2u9UjPD3pVOLFRIQuFTYKNT
	EDqz90Qd9ARjaBctiCns4jb7Byrl1X6ZrOG1nbjh7u6QWQSq4I29WU8ReFrYjzq9vQ5S+T+1eAH
	UyKvaAvZbZGim11CDXiltJftJX/RoKOE9NqbFsrOa+
X-Gm-Gg: AZFdTZdAPIfFJ+hjdIp4NEM7Pt23HVFr+yTf76eYoMFT7ELOS+FMn8ClrNxq7roSUz7
	sZn2OdckQU/17SrCQd0nma+2bVQnucU1W4qXJqeUsykFpS/U9PO5CtnEl8JNWpmIikiG6u/O6/T
	4PbFooYxaplnL+Ko/Ya+i3Tu3AVFdlkxFUdE0w2ZlPvSOUeBhRWU44CYlkkAM9QS5YCur+B5Bhw
	b/6rvYwsJBXWUdKtXmQX8HpuHcHiWLbkdQjg5HYM5IMFUY9vD1zSXU/3A/vXxC/kwFTEjRZVbHz
	Yltn+3kR4TOm8IzL
X-Received: by 2002:a05:690e:16a1:b0:67e:5ae:4d03 with SMTP id 956f58d0204a3-680a5a411eamr494368d50.41.1797408882141;
        Wed, 16 Dec 2026 00:14:42 -0800 (PST)
X-Received: by 2002:a05:690e:16a1:b0:67e:5ae:4d03 with SMTP id
 956f58d0204a3-680a5a411eamr494359d50.41.1797408881672; Wed, 16 Dec 2026
 00:14:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216043629.1484-1-cod2643377464@163.com>
In-Reply-To: <20261216043629.1484-1-cod2643377464@163.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Wed, 16 Dec 2026 09:14:00 +0100
X-Gm-Features: Aa3M54pcttuaNXVu-xh5c-U3h2yzKPcgwD6R7hQiUW0wNNh66sd1Ovn3jhAifkQ
Message-ID: <CAHc6FU5ssX8cK0O=ac8XK=hO_JWpJpa+=my=rcYocHLKqbJn7A@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Annotate lockless gl_state heuristic read in fast_to_acquire()
To: Yi Lu <cod2643377464@163.com>
Cc: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>, 
	Ruichao Liang <ruichao.liang@ntu.edu.sg>, gfs2@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 05:41, Yi Lu <cod2643377464@163.com> wrote:
> From: Yi Lu <amatri@whu.edu.cn>
>
> fast_to_acquire() is an unlocked first-pass heuristic in
> gfs2_inplace_reserve() that checks whether a resource group glock is
> cached and uncontended before acquiring it via gfs2_glock_nq_init().
>
> While list_empty(&gl->gl_holders) and test_bit() already use marked
> accesses, gl->gl_state is a 2-bit bitfield protected by
> gl->gl_lockref.lock and cannot be wrapped in READ_ONCE(). Reading it
> without gl_lockref.lock while another CPU updates the glock state word
> triggers a KCSAN data-race report.
>
> Wrap the unlocked gl->gl_state check in data_race(), as an occasional
> stale heuristic read only causes the first pass to skip or try the
> resource group before gfs2_glock_nq_init() serializes properly.
>
> Fixes: 0e27c18c30f6 ("GFS2: Set of distributed preferences for rgrps")
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>
> ---
>  fs/gfs2/rgrp.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
> index 3ac751e..a9db0de 100644
> --- a/fs/gfs2/rgrp.c
> +++ b/fs/gfs2/rgrp.c
> @@ -2023,7 +2023,9 @@ static inline int fast_to_acquire(struct gfs2_rgrpd *rgd)
>  {
>         struct gfs2_glock *gl = rgd->rd_gl;
>
> -       if (gl->gl_state != LM_ST_UNLOCKED && list_empty(&gl->gl_holders) &&
> +       /* Lockless heuristic; gfs2_glock_nq_init() serializes acquisition. */
> +       if (data_race(gl->gl_state != LM_ST_UNLOCKED) &&
> +           list_empty(&gl->gl_holders) &&
>             !test_bit(GLF_DEMOTE_IN_PROGRESS, &gl->gl_flags) &&
>             !test_bit(GLF_DEMOTE, &gl->gl_flags))
>                 return 1;
> --
> 2.55.0.windows.2

Applied to for-next.

Thanks,
Andreas
