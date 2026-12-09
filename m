Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801470;
	b=EWkGizDIYRS00Lpmu7nos9fM63JBxl/7d2hjJJejpI/St7f99xWBe24oMXAbN/1AUSIj
	 oWu5Vzj3UZ+7Hp+IL1DX2Ewnq6IvLDA4nLMFy0CEHXjzZjgIogXjXjn9yxJw3YP058oYF
	 nUHpDn+obmWhuNhi90YP/toCLHkDu3Rqb99vjfwdC6ZLwuiyg/+9kwys+Sk8eVE/pLB4/
	 G4OEGS/eetMT+NQxzCq5p0eN0Kcym2J2MVT7wUwyL9IDXuig1hUaR7PrBDS/dlh4vXPiP
	 wXE0ZlJQUfgciMLKtnok2LwKl1RPG+jEvn/47nRvqZgkwzDUpLNXVDUXGKu0N4m9D1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=YtSpigaj6QUPzrIFgY/khMnUSqdmUlivQlkXPuxdCj4=;
	b=eQuD55CxCNWjBiUd2G56XAnTSKFbTY6HFPfY3QLG2ofOs12LNTuBhd6LiABHQl4eYs6T
	 o0y5XDHcuoNi8tq1qZse7Voac/OwQ05TdyibEoMW34vTOdAnbeoxRZvWchh/NsDRSesZY
	 5RECTnK3wDia85fqxwrW8aCQUb5dFm0pLXHFdj7l2+J96Kgl79UZ6KnKqmgGDxY7mtOCU
	 sl9zQPb87moZ5zN5vWsLTOKI9Vl7etDY57lOfrVP+Jz8qOvNnBJfikUSJFXu62BR9axi0
	 C4hUJK7LzUqdRsransS4WUSLcnjvPdnUVhOaeXrcyJlbUNO70PeTB/hhKDRM7zEu/nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWocfst5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F849606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F849606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWocfst5
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8470d7d430fso222829a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:31:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796801468; cv=none;
        d=google.com; s=arc-20260327;
        b=bWztN46f7qe0+7IwmkVKCWCVP6anDXSTaBnNjEKPRFLOCh+0VW1cFj1yaZPZr5toiT
         MwS+QocBvXLusQRu4Ss4sd13WNpQphMsHzB0C6LDa/vFFoMoyYO4EVdpQIgOctP7WniN
         LrYE/J2EuaLSE2n3S5pzs88D+vsqTHLz98DTXoYQH/9bQzKyB7rXVdSnLyTRy6t2I32K
         vchXRlHR2JhxLcWNf9pmsa5fqqeb/7vMJp9o1X4p4g/heO4NHyGbZVl6E5lsjOos0Ow8
         Ku9Glvp27lOSfw1vn3H1kWHJMJBhP/6Pv6OKJItqEw8rcODM3VaaXwRWlKragSweXYlo
         eVIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=YtSpigaj6QUPzrIFgY/khMnUSqdmUlivQlkXPuxdCj4=;
        fh=54pX1s7llyFExKrCjWxyNPHdrpVRyYwlNeS7PpuZdzY=;
        b=qVkhurT/Ahi5Cqr2fJRnEH4w22LC2Gw7hNek3ykwEqjXj6xkJGBJlpAm7c5bi59IZo
         x0+J6RUCqBdOMwM5PmC4kjlEznyXrMPhEpiHQIF+mSt9WXsFcighSBcZvkwjyyYUd5Rg
         JF5kkJipdPYiyvV81YT2+ZgtEhRbxtWsoSbYfHeJVjyuNMZg32atBH9q3CGLVgaGUOUc
         E2AgfR+qUPVKvgHOPHUXGXd4pqBlaoFD+kymWmma/kUFM+PARXSiq76/72qFhnHf1dGD
         0b3F5BcitJDdZpt5YiLs4FHovL2MUZCSN2bdmSQ03BXaML/mHD3RhS+UH5NfsJKGv8UY
         3EWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801468; x=1797406268; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YtSpigaj6QUPzrIFgY/khMnUSqdmUlivQlkXPuxdCj4=;
        b=HWocfst5ateORR74soPKsarBXnDnkianUOrM8tL8q1fpvJEVsoOmYFbLeUTcac1MS6
         kS7R2z6hy8YzbaCsvvHkAuri+ReJe2tegHwzr+3AKORTrgkV6ycFLh5NaEzsm2Ms7zWO
         pUf5Ra+U/0XReGL27yGguLmzwz1NZ1pDzJtK6PbtFEU54lEM2TuaVIT90pPGcoVZtExT
         qIuFYESrHN2VA1EvcHw6ynzuQUXPEmHIG/PQNn7lQidbpeQWghN8QDq4gCOn+L7cXPhf
         +oSecO9ttoGkESpJ7fbqIhFS5ize2tsA9ROGdIiPqPOky8x+YnnftJo4YhKMt349D+8H
         S//A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801468; x=1797406268;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YtSpigaj6QUPzrIFgY/khMnUSqdmUlivQlkXPuxdCj4=;
        b=o/VQYHWnM1ll1lEuFbGVHdwoLh/xUPPqsTTMHuJfCoNNpq0EEzqZ4A4jzhbInIGImc
         DFivFP03dMBtqtKzJLQ1JiKO0bWg6Kksoe1uNmFeLbk2AS5KKo45tqMBNaW9F4KOPZhi
         REG33vlczZTrL5357Tv8jifX6mTgONEWOLw4uMxosFF5zzMfV9336hbDhdaD4GIIYQlt
         P/CUKHGfx+0pGEDuDPDZsMOD/pUl0KiqGH6jDPUWr3bfdJ1Tuft8+dGFadq0qXz7kR0Q
         GXIZcbm3l3Vs85GLb/tcz512nVCNy0uelvXOC1Y8LNYBeMyTkeCBsbuivp2YQYYdljQV
         i8KQ==
X-Forwarded-Encrypted: i=1; AL+hErFEfcJXoCWbSZ7D4FOQZcPGemkZSZegH5Y/jOLFDzZD7td5A3roseLuhIEhP8oTGDnzsDnCge+VeLw35v4=@vger.kernel.org
X-Gm-Message-State: APuU4Z++i5Z9Rp083WaspC7X5jgmx2Qt2T7UGj0b2SadrcpUNoos3q3E
	6mxyiwFHbE2CmSCfSN9UuvwsG9QvLRhytf7LwSXKYVctWh6ksNdofDMrxb0mCQlpQj8I4NtLbO5
	LgLVt6eLioUvdfgAw40v8L8SfnKCK/so=
X-Gm-Gg: AZFdTZckxzWIerMDTmhyC3DJJxflH9b8IC0Lg/PTtUhTmUrY6kcW8YU+8XxNtZc6vFE
	tJFAbiXWWGye8AgO0GBFiTA1Ka1Zy/msGD4ss+tcioAgOMKPm6ydT8CkXzjsXCJa0qGj7qVlKlF
	dJg29LNg81C9AGPn6vWbAP5BLZHLaDWq0DEhOSC4yPgbclUY23BIhAmoBRs1XMs/6R12whXLDTb
	jwEVCfLTbUjYevMgYkoN/d4jD3H+T/gzcyUCpvQIHEKgi9jxR6xJhVzmKSpGmwlM8+gWvHKfjgP
	WHVmQHTqd+3CgbnZsowZhdbWK14vcM14u1KHu/PM/pIYS08XJC6qNjx+U0wd6bZlRGuaRf2fsZZ
	IXjLYIHTPgx3YUntvyWSwqdGluGOoqcEXQkXo1Q==
X-Received: by 2002:a05:6830:440d:b0:81c:b9c6:16cc with SMTP id
 46e09a7af769-8643c195614mr1283142a34.6.1796801468559; Tue, 08 Dec 2026
 23:31:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 23:31:08 -0800
In-Reply-To: <c1f74a53-18c5-49a5-a14b-54ed226fa409@amd.com>
References: <20261208162426.76369-1-kh05ifr4nd98@gmail.com>
 <20261209043248.GGaxjZ8EjX_Z2wtNyw@fat_crate.local> <c1f74a53-18c5-49a5-a14b-54ed226fa409@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 23:31:08 -0800
X-Gm-Features: Aa3M54pQXoNA6Ug8Ml2PQQtp38ApXKECXl0qW7kj3bQGW7Biy7pvAAY4bwklnkk
Message-ID: <CAOFUVe6Q91S_rFP90mYxzVG8jv79zgUK6GDC-pYf00a8iLhZ+Q@mail.gmail.com>
Subject: Re: [PATCH v3] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
To: "Nikunj A. Dadhania" <nikunj@amd.com>, Borislav Petkov <bp@alien8.de>, Yuhan Ren <kh05ifr4nd98@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Tom Lendacky <thomas.lendacky@amd.com>, Joerg Roedel <joro@8bytes.org>, 
	Ashish Kalra <ashish.kalra@amd.com>, "H. Peter Anvin" <hpa@zytor.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 11:24:20AM +0530, Nikunj A. Dadhania wrote:
> On 12/9/2026 10:02 AM, Borislav Petkov wrote:
> > In any case, Nikunj says tools/testing/selftests/x86/iopl.c is enough to
> > trigger this. Can you confirm?
>
> A correction here - iopl.c triggers a different bug, not this one.

I retested on v7.4-rc6 (292ac9b693fa) in an SEV-SNP guest: the iopl
selftest fails on outb 0x80 as Nikunj noted, and with ioperm() both the
non-REP insb overrun and the 64-bit REP insb livelock (RCX = 1ULL << 32)
reproduce unpatched and are fixed with my patch.

One thing worth adding to patch 3/3 (ioport_insn.c): since it already
maps a PROT_NONE guard page after buf, an #ifdef __x86_64__ REP INSB
case with RCX = 1UL << 32 and a short alarm() would catch the 32-bit
op_count truncation livelock as well (unpatched hits SIGALRM at zero
progress; fixed advances into the guard page with SIGSEGV).

My vc-shared.c hunks sit above line 406 and don't conflict with patch
1/3. I can send a v4 with a shorter changelog against v7.4-rc6, or
Nikunj is welcome to carry it in his series -- either works for me.
