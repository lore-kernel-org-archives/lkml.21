Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796159918;
	b=NBt3Cwg9GsxXd+MDDky6rAwy05+BxEzXGZzqQFs6Dh89VRZTptEd8U3vurIvSfSmkJXk
	 +XfS3eGiDtZnmID4Z1Pm0VM7xoEBwmWsPBS0tYxju43J1p9H7z887B6dQkwmK56GYx0FJ
	 Z5LfwOOAg3YBvqf340MuR/yo/7OWZ+iefUCYL0Sa0eASrnDP+e2EaquyJmnwIgmPgpxnG
	 142lEgPj9onfsB22Xwvs+ysEQEOaonu56JdIjsrXVUFmgI4r1zbC1yCBAjIsVl2mydZAT
	 6quq2ZB86Mg86LStccIdo3gsW3XN4VMEwGEZU/XABfjA4rn2BdrYdtvi5L0xUSjtVqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
	b=BK0OesEDncIW4GgQGNXyLGopbpwNLgMTCNtN7K7XIilr0/pyEfNykNF7UmkZoDAimZ7R
	 0ezNusI/3Hs2mNIddR0TXIcv8fCnzgG5G8Wu7Bz9z+90uowmXi5eigaOBIp6Am1YmwkDE
	 apNkyBjjt+3xoBWAGiPZgbGa+gk4sXcXpQj6nSTO/tblBIX0YcjmBNL9G01bJFKrjVHdA
	 M3ZOu0xOHVpFACY6WuD7vfffQiPbL3n8ZGAO8ePcDdzUdCzbqHupr5OVi4wK+ilopLbN4
	 8C9o9xSUcGvnCeAxKQiD63ObbuUT28kCviKYFun8OTJLv+iHQAYDuRAsfT+K0VdwSgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGkn3hzH;
	arc=fail smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CA2606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGkn3hzH
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92116a3ef3cso138757836d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796159917; cv=none;
        d=google.com; s=arc-20260327;
        b=Y5Y7g7V70LzzhGRKzKDewgtHMdUqXNMA+WSH3Dlp12ym99GJKKocgk6BlZomEXPSp5
         TftgyXYfx7ikMQR5a2mye6uKvvp4x8wIUi8wWE6hVuaALxg082wzPHhNpyHRs+bLYEsQ
         dijAAzdSwqtibbqJhVbSzNjkMtQYOTaFQnD1MWRKJrQ2AKXQ8r48MS7TEdlSx8vADHVG
         13hsNWILrXXIxSussqTidEXz93FPcQiPXJS4kpzX2c0wk0QzvZron/Oh5p9mcOJ3avIC
         bFACHr4D63L1VbLiKz3OytpkJQJ61SbxbvsMe6BgjWNQFfvu7SGz69XP9XpLm4cxm0Je
         9KYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        fh=FSUoFoup93/IC9hGpGDu06qGjC/0OuXG9SMRqwYxSh4=;
        b=ZhW2uwNwkNV8t5lZZ4Eh2x6hdE+43/6kAlIRfC8O6D8qaXrrXUzPDXbCGG04DP5/CV
         Hsf9y4X/GFk+gvUf2gC1AQ3/td2vEhbVuVZEZMUTBANxuIwl7n9xg9SMTtX6GryeOuEE
         H3zW4qZx9Mkxwj1EWOVc7WBeBjFXUN59yPoa+LExF2cC3ZNpqzFzMmn56bibxrMyRZ5w
         wZxWeopT7h8Cr6tlEl7ufYskxdgeNA1KGm7bKsWPVfFZ1dPDYr8WavGItaxxvzY/xKtK
         rkx/yXWuT+RMqT0amcbxXVhyY52bjyK+fFbuosktZw6mbUQerEvwy0IIuNvHnwunkWYo
         xo7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159917; x=1796764717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        b=tGkn3hzHIxAdO45ZTufmak0DvKMGj2PvFpa88m4llKDC4AsNJL6uYYZzgDSOK9OoqP
         aRtQlrh/PWEuckNjGwW/koMIBzAjvJUHboIqIW2wj87wHo5ZLFYcPCTriyrAAC7VLjX/
         dSgZEcczHtOGFdDMPsTRX5R1q1NhrCeohOOtGRQrd7LACJe/d35n3Mjnjw+RCqQ9y0sM
         Ds0zIxVzy4MDS4lhs3QVD+CVEVGAQl+/tKtwzsINwFgZew4RHjBAf6jU7qDOYm3/4aTD
         n9ifLM0yukvbip0bEtADppoK48Yhc2bEwdamzJKhbBsL/47bx0kq+4L4xRXawBApYkAT
         rhLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159917; x=1796764717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        b=H0DXF60ejzSBLa73F5wbdMEPhge6ilW01rht5VCjjqjyI+iuftk415rLyQrEdvGJPL
         7et/w5VGq2EIW9nfQckfu66agKR1leODqgIUXKsHXG8MW4FRlxm0hWv3sAOzMpfcd/bI
         5LoJo6TRcToE9UhvNi/45BRmEQHd5nw5SQ0C4yafNp1IhrL9VSQgNsQo5ABifVaLSlSL
         +1EzZ+ZU0cBrcwoMxzpImgWbYq/5X3BH+SjHBZKzIvQzTaYIUh34Nq7A9yeNwdcPGDmY
         ktNZm9T3pkOLVWOOLpyRklrWJvgyTQsrkfRdrFMZjRBlSHKFs+ASQNKU0OUUqzp7QVeQ
         QIRA==
X-Forwarded-Encrypted: i=1; AL+hErEP0h9SMXsKBBu+xJoskETKDxUuuPHCsiRkOb7juObftsUc8xrYG/ay73AGJAvqF7cg6ZDJevERlrjAagI=@vger.kernel.org
X-Gm-Message-State: APuU4Z84q7h9fROy/FySbYAfnlOXWiPfzS267ZDyGa8OrCujNE+IpEZP
	4CGSjT6k8RVq2hZA3S9X03wjeqF0LqBgJyBd16RvcUMcMolTtNEYSdPaYmgHS4vfqmVwEYQSu9G
	CthWwDBo7bdwaY4tmhMge8sc6yj282s8=
X-Gm-Gg: AZFdTZfmAmAtckkdKa8r7SVjPE1L3+7NKK3j6Zc0ovmbRR3yKKxnxCAyO6lw5dp4tNO
	wr1FUcgjPtCSXH839Ze51qIWT8MneKKyVrmIgsf58zHadkYxn6eBvJ6UPvCYK2QKKQJgOf+4QFb
	2oOZ3SsjKhvYYI5ylQHJDmZdmjR1wr9x+3PH6dB/p89IvvkNndkEiECLP330BojYKbTnABKcRI2
	dwl2G2NA62C1WqzeP8tIO66ScjdrnjLViPGuaXpAwIEiJBZuygF04UXCXo0c3yNJFgk97EY157S
	tA1TA6IQroeMy5IJ85inFN0+qrP8/Le+ye8haQrtDmgIfNJyF5x05KYNPqR048AtzJmGotk7KHG
	3ElucEcocXA/Af5I0epZ/7lKgcnQutSBQ0MyTvwjqdx/7Vk80bWsAuRXZeB4gBSdkcEsBtnX1zN
	IXbRfIAw1kFN2D
X-Received: by 2002:a05:6214:2683:b0:921:9ff4:40e3 with SMTP id
 6a1803df08f44-9219ff443c8mr211287516d6.0.1796159917260; Tue, 01 Dec 2026
 13:18:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130122035.1586780-1-dwindsor@gmail.com> <CAEf4BzbBxNWrT+VNwXKFwgjqid9xWACxD1jzwE-=FyOJ9wHVOQ@mail.gmail.com>
In-Reply-To: <CAEf4BzbBxNWrT+VNwXKFwgjqid9xWACxD1jzwE-=FyOJ9wHVOQ@mail.gmail.com>
From: David Windsor <dwindsor@gmail.com>
Date: Tue, 1 Dec 2026 16:18:25 -0500
X-Gm-Features: Aa3M54rGAUpoMuAsR5FJK206L1vFRcegYMEsRi4c4Z2OQ0M4H0dxbS_ph7tq8Yg
Message-ID: <CAEXv5_gS16oSL0BquDyqDe_5kQ=Ypav6URh3mNCAdnzBNf_BsQ@mail.gmail.com>
Subject: Re: [PATCH] uprobes/x86: Recognize user ENDBR64 without kernel IBT
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: peterz@infradead.org, oleg@redhat.com, mhiramat@kernel.org, x86@kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, andrii@kernel.org, jolsa@kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:40=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
>
> would anything break if is_endbr() detect endb64 instruction even if
> !HAS_KERNEL_IBT?
>

Shouldn't break anything, AFAICT. Reason I went this way is that if we
update is_endbr(), we'd be doing the check unnecessarily for kprobes,
fprobes and JIT, which will never contain endbr64 if !HAS_KERNEL_IBT.
uprobe case is the only one that can possibly have CFI landing pad
here when !HAS_KERNEL_IBT.

Also is_endbr() checks for poison and endbr32, neither of which are
valid for userspace.

That said, if folks want it in is_endbr(), happy to respin it that way,
