Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797395393;
	b=OapB3kalUgftR0Gn+SGu2xnePoAl6Y0DDD+4dqV6szgk322NF/g6kjl/EfMhgMA17xQ7
	 Te8s/twSJrFlaOZii6H3/PKzvXkSo/RU+2M6kPehxYn0vVoJtjQDiUyHEjpigI5ww7GRM
	 PdbDthArLo567/dEpH4gP9WE5EOnxD++BXxeYWCOrjeSeSrz9QgGgPT7tNpl8Q/UDyoLt
	 pEvavhVEmwvdDyt5lffn6ytoO7W0QKl3Z8XssU6pdwdmCQEkkF0awT7karScWAoKGChXI
	 bjuSDNpEMJqZn+pjCmjWsPdtndtKRYJH31Dn7cbmkjijt6M2zmCXjBe3Hq72FPMqGGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=us/DNt33ALSl9QAh6C8HP6iswFJg37lJnGhyXAOr5iU=;
	b=rfmBzFb6Vp8Bu4JKJhJjung17AJCpzloCA5N5wMczqkAaM1jdHBu6r5Oo8o/8nk+4H6+
	 5BEy+CiVe3LVHwpv6CPYW2VG35/GvaKy56QjAu+Jk1+/NzKZzx05w5/O/no5Q7TiNqoja
	 tMIff0gSxilhyDre2Eyz/FHfAI/GTYRe6j+naGQXLHPtotLIIhbFOlKSKxBDu0Ic3xl/1
	 BwPDId1mA01j97kVkQChfcrPddkV7niuAyVyqLUEi3qDyoy9d068FbjoTKAM0qXFO2Tic
	 dsZokaBm6UOSp+hvcPTuhnhbPAcf+YPioRsETnwPbTvt0rAS0icGowauIcWlgZ1KWdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiWNVo1y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C535D606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C535D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiWNVo1y
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f20b304c0so112383385a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797395392; cv=none;
        d=google.com; s=arc-20260327;
        b=QuZ+oLPMkXptgSmQY47s4vz5XSiRz7rb8XYm2TJqunIyuU4scHTlznJPQpF9tE5U9j
         HwnW2QPDniwrm6v/aFkcgZMlov6+NzMh3fP/liCcau8uRuZk973XUaHJQJDksnu9DzVf
         Ujv/QJYOwaeYtvivQAdnX2fP13NSZ3Rmsgub9D/P26uh3g62w+0Ojzp+RTjACeeX6HgQ
         dLwhdbcNuyNcQ/XgsIGBrDE4Ky+P8qRZorCVk01NDpLpcApDjNa9ESaVAOThh1T7EJzd
         Lm8mtZSE8N7dHgI+LPeonOQoFkO749wsLeC6MfmtoAM0EQ18YN8UHc+MnZtE2rlIacQm
         Yk7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=us/DNt33ALSl9QAh6C8HP6iswFJg37lJnGhyXAOr5iU=;
        fh=9KmZyQyPy/1hrvFOUCHEm8dpawUdhdm3+1W0e3NFPn4=;
        b=Rum6bBKbPM4fc/aK1+4fPiGRaGQRN6MSGCUnhiRp59A7LsJbaFEB/cr1OFGWz0tT5b
         Lh8IA/FZN580ZuaqlKCegmDFFSna8aW7ft736K4LdhKbVY38q1ijCiE/1MQdoV6u6Cji
         ndRHAj/yzg3Y7d10Koz8eYmNrGDmIHImQMmMe68dHW/jeFSGAQpVg/P8T0b/QMnzHqKz
         IIhJa7ibT3ASs0jn5uvJ2WnisGluqVdEfPymUAHsoIS7/4kMbGqvBuOmiFf7OS0wPVeu
         gz+gPqAlXGDbcm/a4hkJGdqJciEH1QLjvlPHxWhdRksn7JIHUTAqaVfoP4lI3IWg/qIO
         s3aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395392; x=1798000192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=us/DNt33ALSl9QAh6C8HP6iswFJg37lJnGhyXAOr5iU=;
        b=JiWNVo1yWNJ7lIq+wNVFAbIM+d6q8iDH99/eY57xZz5ytLYqMr8IvHUfErXYhhDde+
         KOg20AaFjk54arKrlH3+5FkUwAGW4LVzhzt1Qf9rtIoMR1RMOhRRQzfRtuKQFVXZMs+w
         YlcogRZ0dChnl3Agz3W+fHLNxqQ1a+WuhKs3dfRkvpwXbJnGT/tyDYgDLKjjgMTZIhFY
         0CIBukZCpJzvLAqTCmLNF6BWg7tn6VaObxUMCtAJLeTakmWCaqyZXIZ1zcI/Zbq/SzA/
         Dm40koawfXApKxWrvDL3uy0li6fVwgO/fK/ZPm11Aq46F+TVb+2Uz04aJJgoi5eASHAa
         jDEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395392; x=1798000192;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=us/DNt33ALSl9QAh6C8HP6iswFJg37lJnGhyXAOr5iU=;
        b=u/usUdO/AejuUniBBM3cMNMPDn4QUt6PbGv0qc5qKpMpUufxxbWedCBDOFM8+/tLes
         54RUYFxse8kk1yuGQ3nIHDLQW5tTsQu36vho91i6JcyjUa66X6xdqeJXIycf3efSjsXE
         OKYKkwnEKjV0SmK2h8gQvPB2JruAXoHUeSPwnFaACOeHbSAENMVC2iBGI2/CzV82/uNK
         5VH2qs+jcqjOKMEEZvXaHUaA4kWsKgl4jlU1WeV0iU4NWZEGk6bpvf1xFARmPwPqxxmt
         d9u/JFR8Rzlm6M3vQbGwGUwZqIX8ydHLi1iL4VJa3zFG2ayvfhLTUEX+W7b9DkPqk6rX
         w2qw==
X-Gm-Message-State: AB4q+uHSMIUP63q4eSrr6Hucn0E5TM8qj2odJUuAhmMraP7k+21hdMKv
	kJ2wwl6qTNChsB5PZmMA+RlkT73ZPa6RhfPhh/p2DzcLzAn5te2XvGOrrLLzUR4AC1IuDHfm2lY
	2uK2nMiz4pP+Cu9u47p5hqNgRvm9q/TQ=
X-Gm-Gg: AZFdTZccwvZaYmjjhACwcg4EFIUD1o8suiEdIgjl56V/FlWXxDRUKCtNJVvC8qMIi1i
	1FrRVsMeHU1BvC+tQUXRYqsyBoU98YKftbAKBtazywXtUEDcTzHjvjlrtgby4LME9vRAMIeFOEt
	8dC+j8SRDf1kZke7hgRK9itm47N4Xj+RAUs/6p+f0VpmaXM/AymrVSQcV8//qn8itFN6h/qwnEm
	NNKYnEIsmxO6UwsUgOX9/MKcAYZvLtI7mbH2HBhKBI24+U9vt1oNgPj1/iAdPXnjmaDLW7YEMVo
	0oIgm5ZC53KLMBKoi0UKkWJfkJmOvFUiDuQmoq/txt+40szu0cVQSvVGjh0J7cHU8c5XabIdhcv
	s+ZAX+lkqKoCsEXg23L4M1rzKpWVMrZZS316AdYa8xMepbbO373/4SqzlwOy01GXmGzWzrO2DlW
	78yiD206hoXSeu7Et5gMvriB41A4DwTae6gtOqKZW5n1L3ZYKn5xhP7NkLcpj3bzsTPF7BTdrm1
	1lZx49zlX15c5VGUjf3iFTxOMc=
X-Received: by 2002:a05:620a:4544:b0:947:7857:bb73 with SMTP id
 af79cd13be357-94d4963876amr259719485a.63.1797395391807; Tue, 15 Dec 2026
 20:29:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215230446.22864-1-deller@kernel.org> <20261215230446.22864-4-deller@kernel.org>
In-Reply-To: <20261215230446.22864-4-deller@kernel.org>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Tue, 15 Dec 2026 20:29:40 -0800
X-Gm-Features: Aa3M54pLQunRBOSyOj22CuIQNUkCG0NNu8Ty2n7d-GHkwiPDm8akbUSXIertPK8
Message-ID: <CAMo8Bf+NdgLx_8L2PnoCytZa4ic2tmSj8hhBf3kdkk-Wg1LjQw@mail.gmail.com>
Subject: Re: [PATCH 3/6] xtensa: Use generic uapi/asm/msgbuf.h header file
To: Helge Deller <deller@kernel.org>
Cc: linux-kernel@vger.kernel.org, deller@gmx.de, 
	Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:04=E2=80=AFPM Helge Deller <deller@kernel.org> wr=
ote:
>
> From: Helge Deller <deller@gmx.de>
>
> Switch to the generic header which now supports big-endian targets too.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  arch/xtensa/include/uapi/asm/msgbuf.h | 50 ---------------------------
>  1 file changed, 50 deletions(-)
>  delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max
