Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587635;
	b=jy/jSSbmklugv9dVT0KG6gms4aP6xews8S2VzDJnYftq/Wf/V0mV34SQxsiKOqcswdhG
	 zNj37otI+cKB9BpNV+BQc6sLAbpYJgAYjsEFuvHAUhOddP/TQkzRxpYeldLmGrzGMYx+x
	 q0XjVMbtSSAAsopcaJ4n5G3DuR7V1iZPBs7KxpbxVnL6M5WE52MmFIbFtdIrSmyPGyiRk
	 50WAYdzrEOZvq8zygeF9kr4rv8sPj3Pu28NBkiTh2eRDTE9iqJf2f8eS5rjOYfF/HjAWb
	 SrDsvlYq120TcD6yXOvmnpTwoYglD54y2X0DPJWX6VsmZwj7eWDuSQwBEToSr/i4G4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587635;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ZT1Y1gNPvPmaNm8gx5vPqJNJYWrs4D7mpLx05LzIBJk=;
	b=DHkSBgrC8GYP0GBnDNez+2Q4OaQDWcMxMJct0jF9lN1ojBqE7iIRCO4LBLqsADJxgIfN
	 n2UNbmejHDBOOgt1PW0xUz8ByK04KhPoMKSkuCun7qEbrcpeNauathbkHci1AuhDlxMgS
	 NcExL0MQqFnBW+PTFYmPNHKB0CmhancadbShSX1IIFgmzDKr+Dny7xUFLk1PLWqHZiWj3
	 6eTAfn/I2SEagi76juuaaDgBA9+QlbpW2Meui9aMQPWPHPmsfeWHCoazoUV4RVcObY+yx
	 rkY+hbxGqbRiCLd+dPGxdFYcqpfSPp/hk0p0HYhpDSM0SRO1CJzM7ZEugGfqerMuehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCC5606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCC5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e0b348a05so502161241.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:07:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587634; x=1797192434;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZT1Y1gNPvPmaNm8gx5vPqJNJYWrs4D7mpLx05LzIBJk=;
        b=VKwneZpOUtQRE0c7IVz6D33hXAvJ+gtpzhnB7vl/tg79ML85t4dgU6k1sxR4GtbVcw
         beKR4rUxM6fh3fZvfwORmXQWknZj3C0yXP8d0DzSg01JUKH5pKZLpiq2BQJz5uRcWXpa
         wCw/g/aBrrgF7nNKEVIcXdeeFr5tWzllGeSeRBga5gYsF/7WRxKdnlzHGEk+twa5zmRt
         MkJCG9Ksodxt9Scs1NqZH58qIhF/wIkRGYuYLqgFE+ICCCKv1UccTXM99+OcjfalNLRt
         od5TBRr+50Uv7RNkNj09namKTQBHYrIKkWgoGJXaUgmWV/KNyzQU4q36vLk3nfqAQuEn
         lxEw==
X-Forwarded-Encrypted: i=1; AL+hErGAjFwKSO6Zf7bIHponhb+aYfqgYC89MP4nu0NCQAdi+XZrYEZkK63oNbPNvVGD9wnOpRVbNF/7Yu4n4nE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE429AFYioVd/8nWqNOTK///yh9rZL/VYDXArzhsUsLX/W2FnzH
	jJDzZ7S/FgfceR1HHi9SNeYc+3VM+0+NIHhrBo2wGhHiU0F4YK3amZz39TZEKSkm
X-Gm-Gg: AZFdTZdkrV/eO2UZR08VeK1FfeMSV96+b5H3ESW6aKn0dQPT4OWa2xPL/XboOUc4gr+
	C8FIkH4Pv3iNEXQ897FFBOq+y/MtHV2rOFN1Lu1z1bQfb4jl2ynHXac/4HkH9UHFF+MMYY5nsij
	b+SyvXwVfFtdw3NLKdW8tM8gRCGbxYLkzCU5N3Aw1YmsubwgHN6ljerDElMa2JcxkqxwWPvNk6l
	xN+wXG2hLV637MeAa1lw9+1iwkGt/6mkMEPTFjkAKp5s6JzNYrlqkQ+49dDUhnbpm/1jnEOT6CH
	MDwscfnwBkmk0NIV5N6rMcFyDieyBD7/UC+pp+/hXSlX6p1UmQhGSb9nBzAA9872uROf8F0AuGH
	UvKa+rm0P4bcZfojEyjJ39P7o7CYF382QplthjTe/GButG/GBWrTpZ/saDkawWnJibHZ6DI00AR
	tyPNmckVGJLdXOf6PsmvD+scI4/PEAMlS3JuvldYe1Sy032uAg1Isx7c+KJC7LcSo/UhmxgEo7T
	K5gEHGw85+kL+ZBeIg4Z3f6Egfd/vALWHerpAnAmICAmasSPxQQCwKo/Bsmum+patCAZbIUW+wo
	kX7Z/z0TuGoypv7e7ptpUOnrgZwodyZd7YRgN4MxD8clNb08+e7t0EzdoanwaHmZN553nOAIWYq
	SQqlLYAGuQmE=
X-Received: by 2002:a05:6102:1621:b0:7a7:366c:92b1 with SMTP id ada2fe7eead31-7daec7e1b46mr6217713137.23.1796587633895;
        Sun, 06 Dec 2026 12:07:13 -0800 (PST)
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com. [209.85.222.53])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db14f478dfsm986192137.1.2026.12.06.12.07.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:07:13 -0800 (PST)
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9905d61449cso576269241.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:07:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGmLCRjGzffK/DVAIXd3k9VIkjUkPo/LG57Fm+Fkbki4w7Q5QeDFTkzfDdFsX+9MvgNvdRhzWkigE0IHbg=@vger.kernel.org
X-Received: by 2002:a05:6102:291e:b0:7db:d7c:d5da with SMTP id
 ada2fe7eead31-7db0d7cd917mr2487429137.4.1796587633417; Sun, 06 Dec 2026
 12:07:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-4-daniel@0x0f.com>
In-Reply-To: <20261119123558.2108296-4-daniel@0x0f.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:07:01 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWOLpqcuv0ND2xo-97mmqcNbTBozB9rzno5f+Ap3AQxMw@mail.gmail.com>
X-Gm-Features: Aa3M54qOqiI52KKwhTLwWcgTUBRsJoLp_XgJ3TvZYrAygoo04lwNRUd6xnONZkQ
Message-ID: <CAMuHMdWOLpqcuv0ND2xo-97mmqcNbTBozB9rzno5f+Ap3AQxMw@mail.gmail.com>
Subject: Re: [PATCH 3/4] m68k: Add helpers to read and write the 68060's PCR
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> We access the PCR in a few places and the next commit will
> add another so refactor the PCR accesses into a little helper.
>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
