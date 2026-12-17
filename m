Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484286;
	b=LTD3tYw9jnhDf56VXIYGqcy1OOn/j4+woepyezfF3/BqxXry2DLvy7fvzSsrwAHJOEB2
	 ekwsoahtcJfbjH331WWXGRHI5fhiMCqSMBGcF2Bm0Hmtpn7k5XaN5BJVNozueedTML4Ev
	 3hJf5OKuV+9Ved0/+fvdZAnBT7MBojkHIS8vLQ0qd/iuSlLPe0Sd88+F6PVUflb85Ik2V
	 EQPa8PkK2Ip8q8rqPfroh0Zmz3IyT9wFL3ZlXJgwb5ZCmGeW35Q+iEc02i+i5SnNMzHuL
	 AAQM2guSqjFtPuYtmOpFf3cH/YIN9WJQ/UQlFrCfzXsWcgEq07VUG0qXbRnjAuKy6lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
	b=BU9kWSbIX72zCAwo7QuAJysW7DxoZXSnLLWJFoDt3wcVWKNYVwsJDHWBlzbis/Ap2xNw
	 IBJlR/Jhw8RCTx9gn8yGMiiz3Q6o0g8WvsQbq9LdCdQLr/ZoQpDoBoQGipDPh8zrN/0Vg
	 8mv+9bS3n7MDe6DaosZ+TOSD9j3IUuvtBCttYtwVREp6GqWdk5FUJTq9HTBmecNVh+oUd
	 +/LqGX40yxpaJ2Q7Zgp5HtyeyJebS3YchWZhCZdn9twhuTiBXTWs1w769aaQnZeyRL4Ni
	 QMrfBVwuGMf64lQ5rXhOYUvsCT6OYz4d0srLsjTFNTDafE+gfMz/DEXAueYFv3QFDCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKHlHLUL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948FF606A327
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948FF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKHlHLUL
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so367472a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:11:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797484285; cv=none;
        d=google.com; s=arc-20260327;
        b=FleRpMqhmNe7yFHiKn3gzjA8f8m/cX2O0j7JS5v35hUlNDkxs3OIW2QvYqX3c8AUuv
         8eP1cBrAAxUqpgNOQH2T46NnYRVsr0Iyo+Lwp3L3sU4cXUDqmnuAlmrQadqDwB0YP3/B
         c8/nO13pKZOkEV0cvD6W+foB5eS6vwCvf83q+ODlSASGUTgpIwsqdc6VZ1Cb998S7uDr
         xfU1SB74ZH9UxTVxj6DiAwzXlapqnMm4uitEN+WTYtS+HIcy+vqOAfjf8/8ULX8VvbHY
         Vb1fZCi5438b+TwNV3sDYnA3FY1Lr08KrK21L9m6F4PZYePy6JR2322ocq6GeYka3rxO
         +ygg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        fh=0mwIVF5iibAxClnNIIaNioh2/PvA+WTwRDDDLIhWMp8=;
        b=h0TgFiy4loUnyOrDXrXIrtFkRcpMrAn2/B1F+JXEcr3EPgCSxKYbkJThDyAAdSnIXo
         On/y7yA/9j0s6LYl0TvXT4ZMbWs+tr7K2SaiVTNZ51dJbs9rI6h8aJIBZcYMfvVDxeVo
         OIsGB9GUVd19OWHkE8y8ywkrJx2gRFHraYaMYqXED1ypXjq7ttLxITgqXthqJ/99/V/Y
         p+cLtYGNqes23qwZrFkRGwUJvQPoQVRet1QcJMrpKFi0tzWraOz8KVSqK5xGbVe0A3jH
         05DWcH1AJ2DhUuAKe26rv6cD9LvEVfdGoUYaZDFa3ymPfkQr8B0UqGB1gJhOK9IxeN7c
         yJAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484285; x=1798089085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        b=iKHlHLUL/W5NDkFJR+V0nFbBPGgLB9P59EMiso3/yOi5sX1WNQokFkK2dcg/FcC9iY
         gp5j9FUZLVo/IA5tlZZxjsKIEW28028weJ+tLNn2uJEz3dOmeNRNAyr3wbcS3YSdHTcd
         77htoFg/US7UfG7hCDIJJAKGdtVycPPzMNu6Zhk5AExmf7aMWI9eNplbKR5SBJHg1zGk
         kU9owaRn8vdEWRNoHP7eNQOt1qk1GrcQ4ZzLKJPznldWlq6d/mzCslaLjpaqu2lWlR30
         O3JLv61NlKIlK2kg4RVcvr2h+go6AG7Poj9GfKKMQeMyRBNn9RPgO3OxjddSTeTQOKIP
         rcHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484285; x=1798089085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        b=XmOErb33kjF4/DB0CHzvuvRdo/OxLDV6PPDc2ypWdBgaHlXiEtk3QOkViqVa4tbDF8
         fjYUp37TyR3pzFiGWGm8zpF4a/RSaU2dUif4bB87rJQpB+Po6JtzkSmagndM2eYYzMeI
         xnx0DzIgmAkbHArvjJAdPb3pXIlc3bnIX9TBkTZByMILi6Hn6N3K93TnnMsJ7l0Fux+f
         +HrlaIHbgpLH65zYvodfH0vJoFZenqa10wuhjA6JIk8iFqohfg1ye+qWHl+7rPkFZq2Z
         z7aLJqS5o2bWPnOxQK5MTjrJDUUu6X9n0CDAz+fUbo/LEHt/Wzi2QQDZ8B6v08xU2VAv
         0xYQ==
X-Forwarded-Encrypted: i=1; AL+hErFgd7NdUfuNRoSpwp6pUWsXOHhs34+4elo/sCE8bFKwJXLOoPhFWS+o/2bJ8v8au7YBqV1y0GyfGvznc4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0G75isjsUD6buYYQZPvcXafBrcrbowI35Orx+i4g0BYyKCVc+
	Zfa4u0RcGdVJG7CIUk7a4oD5kNzPR4NT3tc1IV5h8Viph3eoy0VioB4fT3cp7ojvNH5ddNq0S46
	3ewOh7sHqJFWOJIeCR6j0/nbnyO+MP/A=
X-Gm-Gg: AZFdTZf/+spjjepZ4qn90qPMcaNTGHLtgiGfdEPYyYzDodbwUTcwZ6g6Hky8HB6XjaO
	MyCc3xrJegTEKFTe9MXsUlhU4HJNPFgcMTzvLYzcpqyUG/OK3FGpuxJuT3se9hjIxwTH37JIzub
	yho2+2+8kmfgl/PLXOxjGZaWaP+pEJJN5eP4tRiR3a6mttOQec1P9/kkdw/DNpQam5lS4nQDC+6
	ehvXS2BiOkF2f4qIghPiHw7nMoFIz1h8WuafoKfby9BJStP9CsKWw0laGzu928pBrKbZgY0MIGH
	qTw4jbaWZ3O+gVnYVmJkmrbW32ug8MOLOqKFsJYwNopL256Cuc/fbLJkr8F9me+YVjjqglCSM0b
	NbMOIHIyzVg8PBTyW4F7WaLyRzcaZgKs9y0NyTOgzZPXWtKZWwv6Civp4onQGVufBJEPKVot9WI
	hkMV27odsrLP/pc/M0alzfwrakNqy9wxMunx6n/y8V2aODUWx5BaVjBAVs46uaQMrCl+o5olK7J
	Oak7NVE9iE8+BFnwflXFnajjcy/a1xTtmZNJ70fBVQtJGOSdeg0zRI/9NpiAnJAje9qhk3MVlR2
	3113bBxlw5vCa/0b6covr94VEEWQN9o=
X-Received: by 2002:a05:6402:450b:b0:6c4:4384:49f0 with SMTP id
 4fb4d7f45d1cf-6cb349b2505mr378095a12.13.1797484284815; Wed, 16 Dec 2026
 21:11:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260312193717.12221-1-rosenp@gmail.com> <7jwgbrijeldghk44tdg2be5q7o7vuj5np3nlbl2pxuln6c7ll7@ntuquxxdnfmm>
 <CAD++jLnTJGt2YXo6ASXEjPPsMbrr+Mz3RKcCVeUpaWEMPm6DOQ@mail.gmail.com>
In-Reply-To: <CAD++jLnTJGt2YXo6ASXEjPPsMbrr+Mz3RKcCVeUpaWEMPm6DOQ@mail.gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 21:11:13 -0800
X-Gm-Features: Aa3M54og8V2MOI7wnOTfK4a4tCVxVilSVGgdmGodprgqTdqXnivP7TJ0Lbf5RaE
Message-ID: <CAKxU2N8ysWykVBcrwJ3s3vkKgv3M3b4THg1ihrfsA3pr1E8zdQ@mail.gmail.com>
Subject: Re: [PATCHv3] gpio: virtio: remove one kcalloc
To: Linus Walleij <linusw@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, linux-gpio@vger.kernel.org, 
	"Enrico Weigelt, metux IT consult" <info@metux.net>, Viresh Kumar <vireshk@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"open list:VIRTIO GPIO DRIVER" <virtualization@lists.linux.dev>, open list <linux-kernel@vger.kernel.org>, 
	"open list:KERNEL HARDENING (not covered by other areas):Keyword:b__counted_by(_le|_be)?b" <linux-hardening@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Mar 16, 2026 at 7:01=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Mar 13, 2026 at 7:09=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro=
.org> wrote:
>
> > I wonder if it is worth it anymore. Why combining allocations is better=
 when we
> > are ending up using more memory ?
>
> For the same reason we are starting to use Rust in the kernel, despite
> it sometimes will take more memory essentially. __counted_by() enforce
> the same type of runtime size checks as Rust do on arrays.
There's no runtime checking of this. The variable is unused.
>
> Yours,
> Linus Walleij
