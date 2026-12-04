Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380595;
	b=PwUmAJWLzNC4ffSLDkSSVExX3l+Cxm+LZviB6PWGza6XrXno/Ytp5jW8N8zG3nYwGKe2
	 zv+QyIebp/7kV8gQj4vx+//wOnigVaEkjEhJnMlygjDWJUmCAPwULt8y35wnqAKX1CXyt
	 BAd/c7TgwZ376Omi+YI3zK3KWKg571liX9v24xPzIc2w9rvSK/OG7jzNUNMF1C7C8z6cI
	 1fmlIq3XfmUjyIf6RNmsgFJSAH16Y61PR9BanBXknKWCQZ/7rD5QfxMQB5oYQwoItxE2m
	 YHxtMeFlCTuZ22p+T67r5zMUulBmIZ9OEXWdOOf3LRxlGTAPUr9bQwxeksDM5YRiETw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jml3rhZNjKoN20nPHL9p0jogOmQonrRxw/IRuvWC+Ek=;
	b=18tkmrlEqztA3+EcYdo6uxee3Ul/BMBY1izd+NMIQmt0G7rIr2JDsVLk3eFjqzdf/Evr
	 YWRNrftoQhk0zfPMfpdCFZ5XB4GQ7yO9w6sPhpXXITLzOGsHWF5QdQeogypWS/tnLUlDy
	 FrXSdOXzxAmg8MePCGxpaxlLlA7ysNAo6N1aAZ4SVXdr+6tenWZm1qSuwmJ10r83w2jql
	 IrZYcD+kQi2D7TTdzC83bqlTteAl8/BtieonlFK/VDvhGX1MOCUxwJuHQTs7NokJ71oYc
	 RywaY7WXV1eWh+DKw3qUFshBURkqMRXkPrSpsUF5E28igVvlJHmLj2wlw9LXdd8ECOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kvFNZGJo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46484606A683
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46484606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kvFNZGJo
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91e7fc8265aso9872616d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:36:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380594; cv=none;
        d=google.com; s=arc-20260327;
        b=CxaFWGc4TK5yqlgRQ1k+Z3MEXnuRRIfeEDc0XWnJqPOri40sZY3NFx2bF8hoY9b0/C
         55Qx0KhSzrbENoKfOjJH7YFboyYYK1aM6cHs2O1uDG31kmO4i4uGX6S/Pf76wfAws/od
         Zy5tNuw7NmFYjQBKaQsJTyk2gS1N4Bg6v5XvFZ9kgt8lOIfPwP+GXCTRXTQizj20L1d5
         ydVsYBmd9TqErpsV7ZcIbBxiy+huQW1mYEBjKdtoL/+vehYRpEbhBD6GF8xDqkZAH7c5
         K5WA3cNzqaOZP2YjqTJ97FGRT0XH8Xh5a1skvgt6SA4FsA1DDIxnZ+4qqppKp7HmsrQb
         3vCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jml3rhZNjKoN20nPHL9p0jogOmQonrRxw/IRuvWC+Ek=;
        fh=oMLwcrN/XpZbCrbSKkk+KfKVtd/oND5q+GsYJw4cZek=;
        b=eHqksXE8/ODKUm8sJm+2+/N2/tskMPoehJtDcaIu2oD/F2om86gLy+jY8OGZ/mW1wR
         NArovnIQ/8OUsRc6nnSpY4Vd1Wn8ZxjzaSWpT0gPhMMBA+4MM27N2XMn/EAuDhqsD8I3
         ABsKEYWKWM+NVJ3O2c/7j6tHSAHf0w3/FNDW6fc4ZNHVUVOqAm0h4PCa+4weK6ptaYVG
         QCM2doIjCN1J/GiKdlJao/zPhy0/NQKLFIM6bC18RQXCNIVznuC3+stTOIFpHvSEEeG5
         ySvL9UVVx56ULZ3QZWY4fT57kPIM1FZBPc2FtQNrhlYIg1ujYKU5sLehEDDDAKB3VfnX
         vM/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796380594; x=1796985394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jml3rhZNjKoN20nPHL9p0jogOmQonrRxw/IRuvWC+Ek=;
        b=kvFNZGJod9cQAgBKJurEltjc8LEVpB4v9JhGbhwY7zig/33P/5BhclMWy+586xH+FL
         nLlp6PIn0tk8iompGPpiNG01UMH/f5+q6CdoUpWpyDxw0uMgQkw478nwbMZ/n5nYY2no
         IoTj3P0Q5ur/vyqBo0SKW30vM51TaPFz5DCXAfojuDAtNWChUlC1FApjxgbYJeLYNs60
         Qfs6RtGfkDw4REwRd38Cnwzj7anM966tFvvZTbCERfugYuPHcSlsqXlKuL/ouHz0AKdE
         f7hn16fU5B3t1BMlsDFl/Q89qHlI8qBz5e3K9yqJQYz6/7ZItXtsrKaYdP5uOTbtduc7
         +xuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380594; x=1796985394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jml3rhZNjKoN20nPHL9p0jogOmQonrRxw/IRuvWC+Ek=;
        b=gvsImbXKyimeU+2nZPyYar8Uw8Wi5tNR7HCZyTjyYsQJp90k7Tn91kqHrA2anHOLkz
         /8H3mDcDb3ej+ouch6WRTnIT3sIKmFNVbIigiZaVjm2qn8x1bP0Pm49CFtRJTlKPqHPG
         YP+7ARVHCmM5D4Avyvf60Qd4PsWybNWym6WpWLp7ChdPEt3BhyY4Cl/IhuUlbVNYuIST
         oKKXkGLSiI9FKEKQUGhB/Kqz17WdG9kYNbMBe+STtOOLjFKMD2Q0vfRgzLIyAYyG3b5U
         3oNS4iF/4VISwg7clJCPJbbd5Ov/X40lj3xPHz/+VJm/YTHI5iiuyKEk29c3tCFFNzHk
         ciTA==
X-Forwarded-Encrypted: i=1; AL+hErFsZ+mprssNkdo78ZkRXFf3YsqvaAQEWvofrnupTz4ObsU1C5xJLCTN+UU+HDfsAra/x1p284GGeQ7I6J8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qOYXHgSJ6H4PcPZB55/tJ7k5El4HLEepHAc9tfN9FZMYQqN9o
	n6gda1VExhCwdpNNiEMe1+r50Dj40NxAywEHnotkG32JVD1b5A01D+Jga9PTdcdbrmoA2PPEdjf
	gq85wYGdvhUY+uUfVhbyyzL7y0dOLnUussFuik1t0
X-Gm-Gg: AZFdTZdolZ003c0cGfhaIDqosWAKgcrX8shYfc7C2fSwmntfxSy0/tpofJ36njZtNis
	5e90v3brVbdtHg3D03wdSjvxbS6xJdr1eBBb4CJz+usH5croaYzuuv/aEmEhdsIo52YaIEcbirC
	xILsJTwRbuZOgi9onDerP8/oYGqTvAu3eTkAqi/NtRiZYz9Qiyam+CggOLiGqcNQZBoR1vxbYD4
	tvN7ybL4l9vAMOHt+bhw8A6894lDf6vlE3LDIVlh0amjYx/HjK++tsU1IZfxVIN5ID6uGZRCMl2
	+dkg5dQRVnuGqvMEzd/MQN1fxhFiU6hYROY5EMKeHRgHd1qVB50MqHEZtpzdGgrF2/AQf7K6GKA
	5DTuKf1DUTwnPnoZ9IgL2pWUA/ktG0lsvb5YOqz8euAomuhOLDh1cpVwJvma9s2HJwNfXka1znU
	CAiqGytr3JHx/ghbNrodjCVIw=
X-Received: by 2002:a05:6214:27cb:b0:91f:355d:d7f4 with SMTP id
 6a1803df08f44-921e2449505mr22142806d6.18.1796380593728; Fri, 04 Dec 2026
 02:36:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202180854.4154340-1-zhangjiayi1014@gmail.com> <2026120429-sharper-approval-9326@gregkh>
In-Reply-To: <2026120429-sharper-approval-9326@gregkh>
From: Pimyn Girgis <pimyn@google.com>
Date: Fri, 4 Dec 2026 11:36:22 +0100
X-Gm-Features: Aa3M54p5bzwT3CiIiN4jbYo5y9_qCEmtVd7xPBocNo0xH4e6ObuINzXRSEhI8n8
Message-ID: <CAJWNTGyQtA2JbMKwwrzY3aJx_WUUveiASbr5xFQT-Xeq9Xhs5Q@mail.gmail.com>
Subject: Re: [PATCH] tty: n_tty: hold termios_rwsem in n_tty_lookahead_flow_ctrl()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiayi Zhang <zhangjiayi1014@gmail.com>, Jiri Slaby <jirislaby@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+0479f67e520e4910d370@syzkaller.appspotmail.com, 
	syzbot+2430ce6b487fe0119d03@syzkaller.appspotmail.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:02=E2=80=AFAM 'Greg Kroah-Hartman' via
syzkaller-bugs <syzkaller-bugs@googlegroups.com> wrote:
> What changed to cause this to be needed now?  And why the "private"
> syzbot reports?

Hi Greg,

Regarding your question about the "private" syzbot reports:

They are actually public. All bugs that reached the
syzkaller-upstream-moderation mailing list are visible on the
dashboard (via the Closes: links); they just haven't been forwarded to
the kernel subsystem lists yet.

For KCSAN data-race reports specifically, most races turn out to be
benign, so syzbot runs AI triage to classify them:
- Non-benign KCSAN reports are automatically forwarded to the kernel
subsystem lists.
- Benign ones stay on syzkaller-upstream-moderation indefinitely until
someone manually forwards them upstream with #syz upstream.

Best,
Pimyn


--
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
