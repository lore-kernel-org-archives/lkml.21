Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584102;
	b=M4DgJ4XfMNzgJmWCvfEpbBr9qa6FnEn2+7DewJxSQpaZG8UdRfudd2a5Pt5MQJcRf9Dq
	 Y6y5ohV3JDhO84v1Uv7trEs4kLqyTKS2dTfJUJCcbknR9zU1kQ9of/1XPJJrLa/6DxL9G
	 Iz9sv738QX99qmuc4m8/NoNhbMhsVJZgj3H3px7alIttrJfeEOcEBS4qfm/hKXVrNAvqw
	 NBShRRt3zPoREdSrTFi9cPzv0tBitjVsBzzgOuJNAPQ+zOjQm+csm0+u02aAdc2bbw6EU
	 30YekXFnKlYqQqSH8IAcYHV+NHZAK8VTP5SjxCLgi46VOwNG7sUj41/Y4JKNGJjIUdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584102;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=m7UGxQ3i2yrSW3q5233es6GHVDKJudpLJamlUbYJPAA=;
	b=0GkozPJvBFye9iQb4/XbwADyo9gwq8mSH2Bc7ZooRrhmuW3gneXUyi2ooRzNqqLb0OQU
	 WiSpc96kQC4HLwGzD/LcQnYmzWU12CVgsFJ5/ZG4EAEGl27a+uiabUaNVejdGxNwu9lyf
	 iPG6pfZ6RYzlcnRFkto96fZoaKjJlIOCY2m9xDkYQ+d0oLQKPX46XslA9/92HgUZA0tLT
	 6JH1CZlCYsAHxjyNOfQqH1qb2H0epqHHUcbw0NJp+ScGp6U1OrVZfgY5SyG+rpsptnEwa
	 x87WIQV3GAqQglTIntwyIM97HAZA6b2d/QWOV/7dWOB4hSY7Hr5q7SU5lj5RDCfFcpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DA5606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DA5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9905d61449cso569166241.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:08:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584101; x=1797188901;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m7UGxQ3i2yrSW3q5233es6GHVDKJudpLJamlUbYJPAA=;
        b=cj+Hs8YDfrVHvmNeD5YhC0iDSsjJCAxPc0yOH8QSWulDzqtDzd9UFrhhWfVKgpNV2g
         4I77Uh/2Fy/J6COEzEt75yIpdSdmITn1/djKSdM0TRKatiLpSpKrzPjyR2tsNVzqe1PZ
         lz3kSvgw/RQt4Qw1BtFTDJH1wUtzJQG7tMclmE2MXtGQ2rRVdOrdAAd7ikU5laUkrq/o
         /dgYIElsmib76ZjK1aTgER18Zj6U8f0RznfLIWazSNXqIUup4Ktif4mXEi5Q1FRURmta
         iZio7uov3vaE8rV86ANroneN1mal5Y4TzVyMA1zOl6X0O2qH6J8h+WJN5WAiRP5+S2Ku
         7Hag==
X-Forwarded-Encrypted: i=1; AL+hErHnD1MHmjcyDmphyZ1Spo52svKURqG6EB7PpyaWVz8/z8mXd0FXMMnxNXSeCyh1Z0zgnRrRpS/6GtNsj5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMRpL6LfrKRBsF/9hW+AUd2P7YnxomRKKgOUheUG1de3cJTa1A
	QaJGBQr2PwES/NVr0iXnRIrvYr11Lk95JFExCItbnbEFXUg8xo/MIDFZHkAQHKIe
X-Gm-Gg: AZFdTZcUccfj0JbioAQMEh+WM8Ml2I+vFXgvGzBi1LMxQorMZ8GPiTzESpOOPYtuwLS
	MSl8UoBU9leYYpp1uuGK3NmlfXphrgHgxTrgkRO+LlCkiXIQQ0QL1DRn7UPU1M2k6kW4PLX83il
	Uu7Jv3bEhrmNWYXDD0ttcxV5GX4u7optzT/9i/EhxHZRHQL05DqrYLkVgJfAWt4qOR7T3wYKQiT
	mx3I9lokZ/lPXEhuJ0Xb/l9PP74Ujo1P3y8ic+c+4N7Tm0dNFNfYT1upxUkDug472C50dlGWHY2
	2DnVFTnfkh1+GQgRoeSEFOZIDEDL8cJ4C6I0n+/GujfGGo2I9m0k8odvOolurjchLfWZ/sywTOI
	2sULGQYWxSVjnrEkZGUNSxU28mF18+oqE3Vj/9XfgBaoqNep+sfthBZV9PH75dSKNjtjvPWVswM
	PfTmsIHxr7P0KkmKw4lmC8+JyynKcLqtLnwZVOmnOtR6ClPbS6KpXpnpVtfI/IX2pGXFqUExxBw
	JtzFDKB0AagYp+0XhvDY6YGyY5i9nhId50IOTOWXjVAx1Cu5Z+NNY/ScNfHGZERQhaWS++W3h/d
	WxA4OBfpJ9XSzPYZRgknclmKyzkEPXNH4PG/SmbucAoLSblTjKZanP+i95e15x4F+Q==
X-Received: by 2002:a05:6122:1d4f:b0:5ee:4003:6b93 with SMTP id 71dfb90a1353d-5f01cfc229emr7285268e0c.13.1796584100751;
        Sun, 06 Dec 2026 11:08:20 -0800 (PST)
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com. [209.85.222.54])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f035a0bdb9sm1214300e0c.3.2026.12.06.11.08.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 11:08:20 -0800 (PST)
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99e0b348a05so494556241.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:08:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGyj+XLCyTG+DnVj+QX6OPc0oYzoQqhcHGQA4uFQ6sbWWE2SuqKR/Xnal+Wtz+JSkbB7fWOS4LGcwxPBAY=@vger.kernel.org
X-Received: by 2002:a05:6102:26c2:b0:7db:c46:20e2 with SMTP id
 ada2fe7eead31-7db0c4623b0mr3407239137.21.1796584100452; Sun, 06 Dec 2026
 11:08:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107132407.340796-2-blum@kernel.org>
In-Reply-To: <20261107132407.340796-2-blum@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 20:08:07 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX7v_wLVZmynpeF4+TwLw9y6o74vDu1eq+P_nqXw+2Xjw@mail.gmail.com>
X-Gm-Features: Aa3M54otZ9nCSzlSdIV3ZJcKv6Owved-tIyMcPknJMC3ftDV91syGP25ahdjyWA
Message-ID: <CAMuHMdX7v_wLVZmynpeF4+TwLw9y6o74vDu1eq+P_nqXw+2Xjw@mail.gmail.com>
Subject: Re: [PATCH] m68k: amiga: Mark amiga_model as __initdata
To: Thorsten Blum <blum@kernel.org>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 7 Nov 2026 at 14:24, Thorsten Blum <blum@kernel.org> wrote:
> amiga_model is only accessed by amiga_parse_bootinfo() and
> amiga_identify(), both of which are __init functions.
>
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert@linux-m68k.org>
i.e. will queue in the m68k tree for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
