Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600776;
	b=r9TMizIEWQsZ+YmO+fCfem1FyiyJoGXbvGPbcnbFMF5M5vjs0fThvr2Ypwqg6JY6w16/
	 4Zrxxhv9OwptlzJlMgRPkDtq70EIGeH82BZWwcbCO2ZLsJXUF8AzfSQvhk6g23DaaFFat
	 szE2ZDTQ352bcqiPt0+y/SdAUx9e/E1SafJ9tg2SsjPCTBLxG3pWwxhU5TG6SG25qCNha
	 MnbEaN1i/WC9DEhwsv2mpDjIOgdiDU+hqALO8+TbXHSf/smFFTra1bA6x9cVu6pFpQGN/
	 gufR09anm9xJigZkxqyLZXS1BnBAzvzcFlbEMgIWFsS0LNwhvLRMWZVduFi1anqh3Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VXFdoMvXWVXEcs7SmL9hozRNlg/snmYVMIpqRtubJlw=;
	b=NEZa8FO2YJ4DpKM6SInguLDQ4S4br0SCnZpuMQxVjHQa2HtpEMSGrkVt9G9+UykHZvJi
	 3Ps6ZYr6fFAzU+rJJlcdGTI496Fww1yiYp2QG6vQVaCE9bdp/DQlMdpsbr2Rh1WdCT0hS
	 XJnWkzgBPR7/3hxW2yNYUtWshb3y3qwN3M+/sc/+imuO8JKZtenDUU7xNFgSBAPww9WV/
	 2wTb8FGZkh8wF6q3feY5wRyDjuwVIKzz264fIJIMmW4A2HVBv1wWLlAl9cnPwqha2ZcyN
	 bHEzmu1ask1IiQNYmX2g5X///KBrK6eLz0HG/iGli6WQ9cXYoGyv+khkSWkdxlFo0lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="iAt/IzBo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07282606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07282606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iAt/IzBo
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9245325b810so18876146d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:32:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600774; cv=none;
        d=google.com; s=arc-20260327;
        b=ppJIqPhMT+2qN9wTMfu0uAsNM+QBdhWA04DKMmGGwgIuFtgoWdi4z8oS1ZY9bUh6qL
         PwXEcicVjsB5lH1VDWObE7RSne0cBCLg0wgYqYCuh3XjwhG8XHJ4t9EroHg3XlDyWdKI
         9+jZ9ugkeiegVBwaJT1zwWoPFz84+ICEqZw/ZMT7PhquwOZePPNH5f895MHTkC2MSYX+
         rQ8Bh65+/XdfY+7vUFV1CKjnv4q6jDsjUNuwAXTG3rlBbnlJYPOLoLM0o4ciPUscufNP
         TPOBnf/LrOhf9ywRVniOMwX5r1kL8KspVQTOZp+d+EQtdMoaU7fO2B1UZFxkrdxMl1AD
         svIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VXFdoMvXWVXEcs7SmL9hozRNlg/snmYVMIpqRtubJlw=;
        fh=nXEaWQkIRuXRyv/D5ewbQsb5CNtDEd0SphWgVb8xlWo=;
        b=rl3MlNMlLJj15heL5lsQBdNdkUj7ZwNswl1dEsjEPhSOymxxUqdTjrYWBIT95KdOkO
         GpdRizA04GBtxKT48McpeAL4LE8a5/7ArVhCKlSsU6W3E9XZ8Rt0DpPOlWRFq3bgfaKD
         WYfZVsL9Gzi9qSMyD8Q17lZqkv7A/Lv7zgvrzfK4Kx96D+Jsps7invpq/Wgjw931jXHv
         ZqqPdPkIgme06WZR0lw8Z3q5LKrVllkruWpCPOkmL+5wpqk3sCEC+ARVry3X/faoULWU
         Xya3bMYcTm2oX0igiEjCn7EQX7DMzcRq76Na3kfEF6UhbGauunxXeLtBQSNn7oBrR7tO
         kIBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797600774; x=1798205574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VXFdoMvXWVXEcs7SmL9hozRNlg/snmYVMIpqRtubJlw=;
        b=iAt/IzBovqHJBdwjRQoYAL64a/j8XsFRCcEEfsUm/o8j/jHtsYSXu8cYbi7xdUT5UJ
         hHlHNdYnJNgFDNEHGMDJT8ue8Qox0coD+muJzurdlkdvuPsJ3IDIeyzT4uLug79K365H
         W5GwcsSeRmXC7hfR46g7JYE4xz86+CxtXP6mPAPQDCbLVs4SZ5kvDX6oCnwQVJq0hBOn
         kT5OHZR2yRSfJsZiO4tIVtdviCq3RXCtZqSkMjgV5U0V1Cn7mQMTMnA0F1hsn0JCjw9i
         IUTYlzPIjLsbZ88krGMF1kT5w1Hqa0Tzizz6EI/rSNl6aNyWZQB8EiMp0J0ln7Q4hi4C
         qDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600774; x=1798205574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VXFdoMvXWVXEcs7SmL9hozRNlg/snmYVMIpqRtubJlw=;
        b=XoDZyY8az5GOPJjz4t1LUSKFcWllPDBqLdC5FL27OmgnfFg4VPfVkTrRQlW4CEGJlG
         MJNURaQU0/7M1GjaAxRKUM9ZKU6tsG5Tq4xhelUOIkzawB45vph+AeV63C9qke99yUTp
         NzonyJ6AcUHwfsXM7qW+5v48OIVenSXUNEAQzg1v+HitqQulu91PRYM+yAGzd9XXvo4Y
         5MoXiWYKAvN32X/eV/l7F6fvGdy+3dgV6+3gLiuLyQ1kEghguapwAKV8OjUd0cNXgN0E
         j1UKBIHBM04BA06Lf81ZI0T2j8U3xhlelxmAtpgDNwbFRDKCs9v6Bmzb2Yh2v3CGVJSF
         wFtA==
X-Forwarded-Encrypted: i=1; AL+hErE67yGhRgYdlsHIPXl+WhoIAbYCO6hfGE8KoqeAa3Rt/y233vAbHEZTbWsNTjmVP0tveOyynHFlSDcJI2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqZ/tGEhL5PPjyPODL7CHCirqpTDarx/sWl1Yf3nxH02GkmqH8
	HeKEKbXOJwYXTXXq5r4w5Wnp2/O4mRoKOb1zcRVTRaY0Q/xKNKs8D931eddidat4O/L0FJEZ3ST
	fEdwRkd4UQAtzk1s7Q5n6AIkKQ8qHNnTSSL+ME7m6
X-Gm-Gg: AZFdTZcZuS/tMbKCThDUD8yEKkPwOwvni6iy2l7PwHGdqnWCWngy75b28NqTUpbT8Jy
	93GMRfswkfrIhFKmcnMjEvOuETq462Cu9iEgCay6rIwGN5Aoos2q/05AAss+Gu/nf+LuHZrLzyW
	W7WRY3QIDJlizP2bqNfIN7vJV9ZCPyG/zmRtcmmJbMc7YLsxM861vcJvHq7zVhUcQ3OvpLcEGrO
	s+AJbKheFCDSsoFMuHrgl4EHlXGgjBr1EbjGAMW0PJ2AXMr3IU8U4VLN/l/eE+iJN0OXuimlHUG
	HpS9IJ9qCiSyT1oP53H7inz+4fGWg65Ydhfc0LDKKtVLrzXVV7HbswMAopae7so6SnbXq95/a/h
	1Xl+HwhD3WJxzuH+sCdR57AK+/p4rpczXaOaBySKSqgmyKul2PysmUZR53hZvivdXMOBdwhJ4KD
	I5qNmy+WTwj0p3iOuCuvpIVWTaxZcoDU/wThR7YHnthK/eI8vnjfhvdY2guDGU7pCdcg==
X-Received: by 2002:a05:6214:4105:b0:924:219a:2753 with SMTP id
 6a1803df08f44-9246044a6e4mr36893046d6.15.1797600773022; Fri, 18 Dec 2026
 05:32:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6a6f4b62.13bfb6d0.1ecdd5.0270.GAE@google.com> <6b22be40.7c3e3350.2473ef.0000.GAE@google.com>
 <ayQC0ug7jnsMpB-S@mit.edu>
In-Reply-To: <ayQC0ug7jnsMpB-S@mit.edu>
From: Pimyn Girgis <pimyn@google.com>
Date: Fri, 18 Dec 2026 14:32:41 +0100
X-Gm-Features: Aa3M54qpHF1fgQFUHt-YMuFGumX0Azw6rcFFuUAmRw7sBurRlRU28wbq-nUxRMs
Message-ID: <CAJWNTGx78A6STACMSbjp4Y7_BYhQpGb+MpDqr3AeoP=fiiOLiQ@mail.gmail.com>
Subject: Re: [moderation] WARNING: proc registration bug in jbd2_journal_destroy
To: Theodore Tso <tytso@mit.edu>
Cc: syzbot <syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com>, jack@suse.cz, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, rkun422@gmail.com, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:10=E2=80=AFAM Theodore Tso <tytso@mit.edu> wrote=
:
>
> On Wed, Dec 16, 2026 at 08:37:20AM -0500, syzbot wrote:
> > Sending this report to the next reporting stage.
>
> Um, this single line isn't particularly useful e-mail message.

Sorry for the noisy email. That notice was only meant for
syzkaller-upstream-moderation, not maintainers or the mailing lists.
You and the lists were CC'd because YuKun.Song's patch email CC'd the
bug's moderation address, causing syzbot to record all recipients and
mistakenly include them on the stage-transition notice. We merged a
fix so these notifications won't CC maintainers or lists going
forward: https://github.com/google/syzkaller/pull/8328

> I *assume* from the subject matter that this is referring to this
> syzkaller report:
>
> https://syzkaller.appspot.com/bug?extid=3De413bb4c3ce26b8a056d
>
> And it appears that there is reliable reproducer where a crafted file
> system could trigger a warning:
>
> https://syzkaller.appspot.com/ai_job?id=3Df27e9311-e123-47d6-8671-2b79ace=
11290
>
> Cool.  Any reason why this should be considered urgent?

Nothing urgent about it; the bug just moved from moderation into the
regular upstream reporting stage, which sent that full report right
after.

Best,
Pimyn

--
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
