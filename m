Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302311;
	b=FxB/90DUAEvM5SooVqb5xc1/N4Ll1HDfhTVZgyRFyJZkWQ7d2G8KJz6ferBxAAw6vsCN
	 A1SOmzJro+ppKFvacyk1FyeuBlUQAOHYvnKRQ+cfSRWSaJ1U4zXQMQzRS/G5uHwQKum1v
	 7KZ80qI5iMUCZAjuoNx9GbdJhQoQ4ozEQxJ8EenE9Lk4vLGxlUPNd5EIx+89j8hkRByKG
	 NDMVsv0LvcqFwU3t0N5/3NvRPS85zXcBWBPnPNI7HNRxwC0vMcLbFkPNJuHEHb9P5fA7h
	 9s2T0I+BeBj+auw209iCvim8xvCh1KU+l5l8j3PR5Z+EWJmFzt1YteVUBD3zq8qh/ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8tnry65BGv0QKfHGrnjV0aqu+UgqxTV7U/+cskwYfv0=;
	b=pzD502HIAtXtYgpZ6n2oewE39KO0JeJ1QTtET4yjvRLHHSghs/9MqErOrz5pMv/anZPI
	 45kcAaYRmx41OghHgIpSeZIGMQmBbkuiQRjiqsirBeUqF61fBddqVPattykevq/0L2sII
	 UbhViOs3CWtSGsz15OyEA3zTcNG+l7KO3AWsqhDS7Idg387juFL+eYTrYakuPnVNqtWGl
	 EV1NpBDY24t5iBNR70yt8N9UWqVw1Mpie36xeRdCv8AoOJAIBCekP0MZlaU852D+1wbcm
	 I+pdWEQNWXg5Ocvt+T0aI2wgqojQC+ojALJEYcvJp4n52Lf4rIZXAFMZI+47iE8SAVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RswbLN/q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5476E606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5476E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RswbLN/q
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so15752518a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:51:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302310; cv=none;
        d=google.com; s=arc-20260327;
        b=GrEMZ7LznHyhYQY9LpzIs9PQLNquF4gFlZM1935jerXOdLzsAB9TyfkrIzcx64sbX5
         OA/ZLviLDG6Uvq4K+xCKOLYKvV0P7WMGCHHDidz7aWqon8tFht62QriZPRgCzy2IduY7
         fH0YkAKe1pJtmP6Shiw0081hIFAL9Gok87m+BDaCHXutIaeq17wJKGs0yFgbWSRJchSF
         pKN+iz2jpWcWEDQxFKNrs2AVCPj0Yp77C7LCL0kFd3iiMvCDLH+JOW+ycMMdgTmiWlXO
         0AgG5oUKySrrZbUnOC/9RnyYIK3ftiDT7IuF5gEGIbLBX/XfL/4C2og4LEy3hX/qGl7p
         1v2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8tnry65BGv0QKfHGrnjV0aqu+UgqxTV7U/+cskwYfv0=;
        fh=8By7zORBTgK7wC6Lbr4B8WDAeWXHmI+Xa8CKEr9do8Y=;
        b=RUPutMWq5C4K0gtv8Z8AEEeSje/cvdJn5H2tTH7JH0cOfjl6yLSvO46nyBcK2pldrF
         MrTXIPsB2T2dOz+qVKTIRvsTO/tz0IqYlFHajHFa9iC5YYUu9gXkSGy+63LLYvnoOVfB
         DRw4e4Xxq5rA2NVVC76QMKtO5yE4e9OhsrCok3hdMiwUqxidS9z/8n/ZVnT+4dGLFJkl
         RrWoYuUy4i9QW/80jAhB/nhcbuXFCVHf1ElBiXmecgPSSVetgoZ0TtatyNe4kFBpk1cH
         c+NFZJx2QmJAyDBIHyMc6dKCWAfjtD7pnULP2JxY7zUq8H4W78yEQUFMht6Mk+mnWi2k
         hM6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302310; x=1796907110; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tnry65BGv0QKfHGrnjV0aqu+UgqxTV7U/+cskwYfv0=;
        b=RswbLN/q2iYXfjYmLJwzRqt8uQ/WCXbcfdYYEuBFFfsur1cjhRYp0eR1YEFkPAFsBV
         t+kTrj+u+/oyC3G7XcUBb2chsEkP5kRDJLHgofdymJzvBy56cyl4Eebab94VpFPpKQVX
         fNUo9iD8CqzBu7GgON4sUKLhH7/IWxSBxBP0h8T9kfjwRLlXvU254zKsDfMAVqw12Hkn
         sVcQ/9HlGTEV8sYk70FA87ORj1bJxmKN4PYSAuMisSihTvlVSxU4ryY6NtCnNlt/yDXu
         7LDzDVvLkqyQIn0tHV5CLHUuE01Nrp4ib7M6Wnx2xYixTVXHj18wjt3J3S07nBgG066U
         0ZMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302310; x=1796907110;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8tnry65BGv0QKfHGrnjV0aqu+UgqxTV7U/+cskwYfv0=;
        b=YrZNi8Cht+YS838+S4AW71Pn/iSurHO/NPX6MdBB5Pa4pgK74jYpT+lYm/FEW/4pia
         CEqzD/0Innw70xxpyt4PD6VB+A2FKazbP+y2u/D/k23D9vmQFrATmqJ0nK1caCFhN53C
         SBmG6U9nK1/eaPEIRyITqUOFA+hUeyI9SgAKWAaPrTAIboxqIjbFXBzBDIOVbGoNuGk2
         3NCcqGoxRgSLas+TySwXyvjU9swqjAj9APnckihDkX79gujj1hWJCaMrutq5jpk1v4kh
         FSAAuxR1WJxEwBVsPu4hcA/OaXFfgrDFUfx+sQsIzz+QC4VyNVaUS9uZudyFHEOch7v8
         f+eA==
X-Forwarded-Encrypted: i=1; AL+hErEi3WlHsYUmlHEKrbPsX6oevyjtdQqGotgy+kmALvUPXR02ivbycSpparrwpVmzg0AMvHP66vDn1osHMtk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dMwOXUY5JQutj3NWd7gc2/4O1M+uEqMFEwZTJA+UwqYfdVZvy
	4hPbdElxe+21KKnMCFnXSZvPj9A0XPJTQF3J+AaDt958DSIikqS8SiF9kIUx5WUGtB1vbwUzZBb
	dlqDocaBYpXIEZtxVmPzSpuJJ9q3y7g==
X-Gm-Gg: AZFdTZcqG6LsnRaikki9dkXLGDwFxQl/cjIlQ9Qt0XbmY0d68sav5SUWV+15E5MwI9N
	QBgqoBXQpmB3Jbwst1Ow0FwC3itzP2Q9G0x4YrlRypTS+Y3G5YZYB9sAtWbg58rdSSoNEltWGUb
	QOQ9HsfKpAxi+O2qyI1Nc2Pf8MYCBmeaEdWG/kbBkzCuzOVxBeYm/tRO2+L2RcpF+hZPY5edO3l
	oyf/3zecqS4MoXoF4VkUoAx2boEDPwYYRm08sWVZ6TT4cxBsuU+0Dyj0o9rtZcNxqVN5Cd0061R
	ZApkLs05KOza1wl/tBRMaQz17etU6dd71kb1ht8bwI2sK+BxU/BC8NVduQFgqLS79TcZIbeIemX
	zT3Ww4Sai2pD6IUMnXKrurKsjEaV1kgINMI6eptRWp7z58IlHCfiusTMkuKb05pCUSoy4nMkzGr
	RDQB8yF3lcLNMEf+bYRKArWDkM2F6UpuDZ4dXokhzst/0gbA==
X-Received: by 2002:a05:6402:2744:b0:6bc:703f:63d3 with SMTP id
 4fb4d7f45d1cf-6bc703f6a25mr3279913a12.0.1796302309539; Thu, 03 Dec 2026
 04:51:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129183214.3303492-1-arsenova@a7snv.com> <20261129183214.3303492-2-arsenova@a7snv.com>
In-Reply-To: <20261129183214.3303492-2-arsenova@a7snv.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Thu, 3 Dec 2026 18:21:10 +0530
X-Gm-Features: Aa3M54qme8c3zeFXZcl3vH4_Jj84SKU3gPkaObHNuZ-nOqCrTQAB552rPH7eJMk
Message-ID: <CACzX3Au1hMCXig+yapY1mKo7chxt9SK1fw5KHsCODGC36ONKfw@mail.gmail.com>
Subject: Re: [PATCH 1/3] io_uring/rw: don't reissue requests that were issued blocking
To: Yun Wang <arsenova@a7snv.com>
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
	Hao Xu <haoxu@linux.alibaba.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/io_uring/rw.c b/io_uring/rw.c
> index 3a8559ff4dc6..7917d1536c47 100644
> --- a/io_uring/rw.c
> +++ b/io_uring/rw.c
> @@ -490,8 +490,10 @@ static bool io_rw_should_reissue(struct io_kiocb *req)
>
>         if (!S_ISBLK(mode) && !S_ISREG(mode))
>                 return false;
> -       if ((req->flags & REQ_F_NOWAIT) || (io_wq_current_is_worker() &&
> -           !(req->flags & REQ_F_IOPOLL)))
> +       if ((req->flags & REQ_F_NOWAIT) ||
> +           (!(req->flags & REQ_F_IOPOLL) &&
> +            (io_wq_current_is_worker() ||
> +             !(rw->kiocb.ki_flags & IOCB_NOWAIT))))
>                 return false;

With IOCB_NOWAIT indicating whether the attempt was issued in
nonblocking mode, do we still need the io_wq_current_is_worker() check?

With it, a nonblocking attempt completed with -EAGAIN in an io-wq
worker is still not reissued.
