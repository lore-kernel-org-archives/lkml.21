Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751557;
	b=kPMNCnZlOpAGmjJowaXXwiI7KjwDccg6v5N4byy8tkOEV8xN2YcaYUfqv80k9f16KN4U
	 iw5Un2k4lsROH5ugaxXWnCi6igJj3QDpf6+myjliz+/nP63hlGEJmKDmx0nw6cALHU9eF
	 NbWOeMfq2NKRgvmWrTDzh4OGAcuC59Y0uGl+H36mZRZYNAtVwRSZr68Te9VotYmLTc2Uj
	 N2Z5f1URxxmrGp5Frzwkrr6z7DWbYcFCVOG+xRI/XcJUMKqrGWBmwECi19GhLQfACJXVa
	 dPDCspzDp235unrIJf+Sb/t2FxMhW67Y7P2taPZW5RktReyd5rqMrYbqWPQBWG0PnVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
	b=AqMCo8jDngFAWKAw+T8PwTnRB/+KlCgs1U5W+I9b682cqD7/QRrnuCRZocISnIIevmgz
	 TEGLhYFLkymhXD/IKJRF695gDuBJInK6MuauNddl0G5s6PNB0KIBqHlyd+oS06UJX2Imd
	 Lo63x2uDPHg0NErPm6i1CGSfiGLDW4S9cHJAjSxtZTB9BbikgVEHvbB924BXovOptOBym
	 VmDDZW1sSaHsizCta8KeoL491xhdoov8IpRDMbQXyBu8T0VyabbHiQ7P8PpYql0uLzuqr
	 zJpPe5cRD4adPk0NIkJMiqc61FBCXqrr9ydGL99yU77u+Ktju5goYf+4RHArLNmUCTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlnVYemr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198D1606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 198D1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlnVYemr
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11570867b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751556; cv=none;
        d=google.com; s=arc-20260327;
        b=n4dxeTMqJdvz1YqIyPzyL7bvVeaD0LvOPKeOXnMhAAOaJldatQapBP+pXtG50na9FN
         VokirQBh5Wy8Uvz7/fEaL0F9sJqwBEsWUYY6+rRruARTPbDusxjO5Iwb7t8hbR7gwinw
         ZzfNawRwd3k2sy5ipkz8NYMa4032yvHOj4iGXY9WY/to0HeSabMhOCOBUIjGOW4aWkC4
         B1kWlxPGzHI/Wv1DKJOM5XAuubz7tR144ZxRFqefA81XvhO7D2ecyOtOlE/e9AWNLX9B
         HE8HB4eB3EarePfktk0zR3j8UqEh7D/DXA9B+sqBlMP2EpiEkGPRYxHxyEt3VE+8wbuG
         hKLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        fh=aKLjshMoC5E0V+8hzMP3g9/1qjhs7nPnmU6KBJRAiyU=;
        b=snx+xCvM+cVqCBTdNtguHR1cOkC85h8Q8bgzuBd2SKz8WyP3XUV2miEPZf+B08uvfA
         5BTwbHdxu/Q/LiDoMwD1zVRhHu7Uf0m/He6S5nvzHMFCDlxhPyaUH/83KNziviIBIiz5
         yNrxkFpILob5DfMxlxNwLcksHinA67WwOOz05jp/SBXTeG5rLmvCbiLimoq71C42QsFw
         l03/UdFnUg48zASNxKjkHDnIksTRJixmNAAk+5kl2LOM+5wsNWI23n+SVC3gJJvJExA8
         nKq+sV/Y5KRO/vfS8Fzpq73EKP/7AOPg+5y5WqqDk+jWEX7id+9uQsORjWfhIL0ulLm7
         kl9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751556; x=1798356356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        b=rlnVYemr3lPqRolBLEwl03xPI6Ucgf7M1Ge0MV8okE6107CqKy4SouOJr3nOuZMtlA
         7z2HM94AAaJurN5NU6hvJlVG9Js6b25er9uFCZ5njVjCgYke1PBGwPF8gMsm7dGzGNcv
         Lk/Z3Ub2tazZRxPSLEkO3mLl3w23UEKyVKSbDibw7I3OyTGbEI3LlqObyeyPn8jlhkBF
         /HZZButetUc6mNTQKyrPAG4o1pLQ+kgfVepvhqD1AoTi8ckpygwrjslUoK01dOnVtlxh
         s5gUTfeR3XtTPUm9CLvqVYgrYUykZp3xP+5a25JjLUdpVC0e9hERxWgDdMG6UFo5ieYa
         KsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751556; x=1798356356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6iBuLFYca84u6tJgNH1SKG3XaFw5E4I3nolArk1ga00=;
        b=jKNGTzoQp97QSk3IUaDH8gZuHEEeEomBSFf6WfhfS1swvXppkGjKHP3sjNME1IYXMP
         SMVJk0kmLf1ZhsRbI7P6Dace80ARSXMz7XI8VyZs1VEqPfU5VyRfGlCFhjEqf3N3YxhK
         ZyWJcgTWT96n6SSq1TB6jHzQIQTZAvKYRpSHmTutJyaoak8C0XVFsx14rS5aybhaWnvX
         cTkBW05NQces1dUNujVEXq4/eXwUv50UIJTAeJi/CZh8eIyYA/MXdbfznPgimoZuKC1U
         69j2i7l8QdK08i9W3+nxQw3yE0QQQeOHnsfOF1GFyK+SA/dDvzoJ2M6WSQuI+ZRZ207m
         kCaQ==
X-Forwarded-Encrypted: i=1; AL+hErFmNT/NJHb6bUSqYKHaq9Yr5lhy1E7Yfuo5pW9L44/yarBxECo2YVV/+rB18HTJEz9iaXfIKJxnHeCZjJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+/IYN1bkq277MzZYdWnwYUUpjlSj2Q435kxU39hSE24JPfXkr
	gos1kjRgmiK2Uj3Pelers1nnhJsUEA6EQnsC10Wu2mkw9ZFZkRjUxrF6jJLRMt3Q7YDt+HlGyYS
	OJsMSdwFrhSB6WsY43tfk+SzeXAzTF5c=
X-Gm-Gg: AZFdTZcpSvZb8vOem5ax95CXVDeMze4U3/J7hOrPHaFfFNEpgpCb/8Z8oWL8FY7sHX5
	X6NCO+zonVV/eDqGbknNxc2xHnAmsro+23s6XkWbx+qvyXvQEzeIrJVFVMLC6Iq/epUOfOQoT1B
	oN3BMej/W6EzeA1BM5Q5g/24+knLti5q9rdmGydNWEhc06Ym2BTZsIxqRE0kQnxDqFGTyu7IHF3
	bZGi9YRe+DMz55RodrC1IXJd7AUZYOEqbg/1ohQF7Y8l4XGHuG0BJ1mGzkhMKD6odFXDxkAtnvB
	dfsl5D2/BtNjyy40ZEJ9MmQ7liggFD72h6LBr4Rxs29SwkEcDidhVgfMzteuxYeHeayp1pb/8xG
	+A32fZJ8fcRW8iXt26X52yHFl2QlTNI5GWZ2PXzS3fJNjRSRQu3c2glA4I30=
X-Received: by 2002:a05:690c:e650:20b0:8b7:b6dd:f77d with SMTP id
 00721157ae682-8b8e327b133mr8283557b3.13.1797751556142; Sat, 19 Dec 2026
 23:25:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
 <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
In-Reply-To: <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:44 +0800
X-Gm-Features: Aa3M54rhfMT0Fp1f0b7cOVLEg1UpA97dsocNYtuNvrRilESXCWEL6XuHc8gDveI
Message-ID: <CAAwbnpeMNGC8B67=j4xaMrDmHxn1b0s-ja_XRnFrZzh5shtqEQ@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:17=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
