Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797395545;
	b=PoboARxyK3V4Pw/Vi1mzAH9WgdTTF8QfgFs/95wfXsPtkj+lJ+za3s9bnmVPpeCUsATh
	 54BgQCuzO2LY3wxH5ZarOrDaVhen7rbbM9Vpd3TQmZS60kr2qarcch4KXlMK1ZG8RODJ/
	 qKv1GCDIgIJc3PLT18TaKXt0Nfs54EYQxv2bUfOsvyf3ha9RcTnUgsjqTcS78XHJAvm9D
	 h76mHotlrBqHvIfooDvbNVKhpoIRDkCXeD7pg0DXwzLuTq3+Rg5w/aITj6LuY0K8niK6j
	 BHHxghx8FoNywoYNupqJYGa7MyQQYqs6WXBhNEQ4eaZyU/ij5PyrJg3S+fvyqlYa8Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
	b=Lr2mZSUO1ndfYxAHBnB1UxJ5QxP9ZsnMT3POGqpZ8PyacfPsopWlMBLdq5g8HMkTzYdb
	 +ogQUyZ1QvkWYj1uCufig6R09v67PkCVS0GDydMXCiGlaa+nlRM/e32LDYMMUUGxFpn9s
	 Oj81Dni/vTkXBKumX2BjjNEfeqznOMdUUInq3J97TX13nXAi7Rh8Z0xfYAjzyuKlR6A2X
	 K+/dDq9MLj/dddRJc5V1mTxwKe6DIDgUrIxIc9I9DAmvt+s83fsZm0sN7Uw8TYUPMZ9dT
	 B3CTXbF5N1Hr0YX+N5CrA5EltB2xtNmOCDtbkkwvg6lYYRK00ko9IK159Fcwtk2d5CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi3rXQKJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FE4606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi3rXQKJ
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94b0361b7cfso143198685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:32:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797395544; cv=none;
        d=google.com; s=arc-20260327;
        b=WtrH+MkFmuRBydYaC4McADSurxwCIA2uKj5nXkap+C+ISJyOFIqWGCrL+tWQqe1WGy
         9RuhH72XoGAy3w0qRaK90HAaMjPrOdQD9Do816cNMKkyBQ8zO7/0tkdO8kH2ULrkZ6yD
         9q9jIw3xhqReNp9ru8trE+p/P8s9UlP8U11zSopWHmmG5BIZ6soB9SPkW3KEb249jcoI
         ijdYGvUFqE+Nk8IB/Y+OeGGoJjiPEOL7GMiSptkxxvCFXaeZkx9rEu7JwVe57ENpzZjg
         swbu1wPW9AAhgk7LiW8r33Cs0GCRoIO7T8ECpzfoXXZ8Edwfz0yTNQ9YSz3egUEmqab3
         hGvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        fh=Cf2RVO2KQmOjpJam0Q1czR7MNV69+2OUQIyGp1l9l9I=;
        b=Txl+kmVxSdg6Jr/65a/Dmz0TOkVOinc8Gd3qoPUrL3aVuaixe7W7q6o8jANR344DBX
         B8rbpXl45Rwkjnp1AASxIqwhQb+O20HtdHvA7RpWc1ff9fYcsoulE+7Z2UkNQLf/3KH8
         t0iNwKFzmHMoO57rQeFDRwTeTro+hHHTPO85zRv1bqaDlPfLaz1+M9940AOIZWOxS1C8
         nyrOHdCnuedtR2v2l3/NWy4LPXLGry/zsEIvXoysLF1f0lJ7F2yZf7xtjb+PDw0XIk2j
         tpp7p584vtq7EhS0M/1xkt9xnn8NKXgHQiMpz/iFh4BgsubISuqWbu3RWxniR3vBY0dE
         hZAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395544; x=1798000344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=mi3rXQKJlQP9QrVlPrg/xVBYdI+uQrNp+I94SGmn9N96ef+C02KAY5UxvzPtvnXB/o
         gxUgp3hY1rK4oUHEuj3D8aPOKZ/FqqhFP7TFj/5557zVGFbQGxSswhbFTMqLsEmF7YWn
         I4rgdrka0jrZNuSHXZGBTAmnXEE46dZgg3jSyQMJfNPJ1BNbt0a1pM7KmJO6DNV22P6b
         GdRZ6szhbtv5mt06cTxCrhWVU85SqHQ/esMUJFqg/jC/9XUUFdiyNLKc3/n7uEk48cAV
         vaVYBICXOsi82xMAlbBuHfJ7ESofcr5vtHWTLV+4ahwwhjiWRLkJnNWjWAI2YFQXerq7
         RyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395544; x=1798000344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=U2GVmvjjNq+KdCgghX3usKocGI9O1uXhidRzQkstKK6CrmLB+LnJuJcBE8ZCi71fOY
         KvglZEIZYizeevsn6vC1VkLzL75z2xYBv1pgRr4rVUI0o+YlJ3a+wqDXz+/sEq1G1vSS
         2KszMPJdH0zcML/P4g4SRdCG++mEX7S6rynFM7XkOnBrtv1C9Zwyy7GXf+dZSQRLh5lU
         Lxha+he1qCaii6ywMKvfM2RRkAoIk1J0KZavUodrnRnx4dh4VTEQalmqX5bdIOcKjpg/
         bu6PLCIuBCPloQN4XqrtCvZkaE9FbT84+2A9JlfUslrl5NcfTlnz1XA3hTEMAuPHEFNK
         cbmg==
X-Gm-Message-State: AB4q+uG7PJTCKn6mpEql+beuE+EI9J97pRwLKZQ5Ebs75h1/HQrUFgxg
	fvBg/lLxAdkCtADROiR62fqxDkSGCSsxV8CXx0Z1V3l67wEUqxu/SmYxzzAfnCLMBpFqQnyhj1J
	FKa65wm8PsKM6yM823J63kbfpzVqe3DU=
X-Gm-Gg: AZFdTZdxigEZAv4ik6hhn33dsdK3Ps9Gv9lhUQVYuwPjtkVDBvAoiJLFdiHtWlIjcgu
	pjyaczBRL4QMyTs6lkIhKFOVPG5jVUCC8mima/yg6ABMNvPfN+rB3ZGzGEwmDw2XFdgi/2OPH49
	aIea7236SfXLmMsWjJmTRws7ThHL4S/myYBbmqBqf6cAX+8IHyEs1LUCUTy42OB+xf2M9ZhE1o5
	/w1Rkqq7OI44X+L3+cfDO8nkmjcrIhTiAVuaotCuzZQkGz3loDocq1RfmnN6s/YFE7N7U9FFctG
	5LCksoYzcFeflX2bPrE1IU9xb6tWi+d9imMjHlRJApQCFuAAi6qHt4mUNg4zAj/oVpLw/JGp63n
	3gqmcCKWmFEj6M99Kp3TiNhEjRD8MnmkNT0CkB+xz23CPNzx7rcFpC9Jdavk+aB8DznyicQqQOG
	ejMV5JsLGm8XuhJaj+dmHc0ZAv+16Lg5nHEXjAeE6myZLevu9BNMUwTA3x08Wl10dzrFU2+x14a
	pku
X-Received: by 2002:a05:620a:4555:b0:93f:309a:ba5 with SMTP id
 af79cd13be357-94d4924aae6mr293779585a.47.1797395543612; Tue, 15 Dec 2026
 20:32:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215230446.22864-1-deller@kernel.org> <20261215230446.22864-2-deller@kernel.org>
In-Reply-To: <20261215230446.22864-2-deller@kernel.org>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Tue, 15 Dec 2026 20:32:12 -0800
X-Gm-Features: Aa3M54opUf-hyIXmyc4DR-HJ4kkNgukHaa3crb2MZy25ESURkyH8qGZxXGTV4_8
Message-ID: <CAMo8BfJ7AO9JYe3uG+D1tSebuq5TSd7jCytH39fkSzvvROOoKA@mail.gmail.com>
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
To: Helge Deller <deller@kernel.org>
Cc: linux-kernel@vger.kernel.org, deller@gmx.de, Arnd Bergmann <arnd@arndb.de>, 
	TAKANO Mitsuhiro <takano32@gmail.com>, Andreas Schwab <schwab@linux-m68k.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, 
	sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:04=E2=80=AFPM Helge Deller <deller@kernel.org> wr=
ote:
>
> From: Helge Deller <deller@gmx.de>
>
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
>
> This is wrong and does not reflect the reality.
> Every big endian architecture in the tree has an own copy of this struct =
and
> stores the 64-bit value at the correct place, which is that the higher ha=
lf is
> stored first at the lower address.
>
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so tha=
t
> upcoming patches can drop the architecture-specific headers and switch to=
 this
> generic header instead.
>
> Note that this patch does not affect 64-bit architectures since they cont=
inue
> to use the 64-bit "long" entries.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max
