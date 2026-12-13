Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797123589;
	b=ZswX/2gPr4rlWFFNwWTfS3j5UWomyYCF+4vmB0zOZrYrcFUwgCum9foqIQ7jOef/4SZa
	 g8F2EaUVevRzEJeL/2EA3olWUJn20bN1WOYLDxkndWG5TS+CD6pbTPKHrpGUjAnehYOLg
	 MC9C/b5EYqu4sHLdDIDSsTH066qmxaFrhSd2BLMrxAn0L81Ak4RQhBd3G2C2Brd4q5TYr
	 uCl6nR9y+JqkygFSmf6VNHjVr2Gwc8G/NGmJdnokUUW4Y0ig5JjHhLrsciqd7M1jvCDxO
	 PlhmjPi83XDbulBQUU8f2wc4CjmCndoY3FzouleOH8HY4LhIODIyC2GjJckHKwFJ+dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
	b=x/8YCpwztjXgRWmeQK4kIpIUPmSGaDNFWgLqbaONCw78zNMCqrAte8KALXsL/BwyasCn
	 qwc7Q/3kkY3fW9+xM1F072RufKXQCIsoA7xKo0CLBneB/y7eg1kNl8EKcrGjiSI8WarkT
	 5gW6D1+FJIe8a5DuYgjOC3btPedZi5sF/J1CLF8rpSZALleMvLbwrQLO3CVQGADSpF7j5
	 2EMd2wkynTHh1LX1zIPur2YDh0oJXs3WmMwwqXvYhzRGQLuxfeISW4BJ/k6aZICMnJEtc
	 YKhsAyS6LT/afyFlSbRAQcH4BHqhIi/6fBR7Esxiy+vK/c386cyj7cPgedCMihBq/Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=krCJUNgc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A30F606A325
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A30F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=krCJUNgc
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5235be7be9so286740266b.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:59:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797123586; cv=none;
        d=google.com; s=arc-20260327;
        b=THAwuZvHUId9ClawWu/78VO7wIpLPWVCv6/rJl3uIOKLVzQI/Wj5l8xaBppeEDr3qr
         LcL+gpNIIIjFlYkIWfuygPaBgNYeHFTg9Yvo2ETsCYVuBDyqy5K0+LApuqF/Ppde3y4N
         vnLbo2qBMSVckeMwFIwoCVXTpG9RKMxbKKb0TbeF5yCwqYa6xPqcIz6qdwfrerNCvRfT
         ovRLlKMIWVejfOMVH5fmmZI1GYfol6OqUkkU11Do8ZVYRaK7Uaa4jiWPYvdyTNshFoUM
         gaBSTwYmnJUUQ4HI4vJEBBaNaaJiQ0Xo45ZP9S/krzuYg3qP/0JmVudkAjSM23zqdf50
         qZ+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        fh=35Yr+LJR9c0pD4CJ/oEUTm9mrEqFuHBg7NnYhUNIsj4=;
        b=mJx3Un5DUfGY1tUpdaySAISM+UZG3/8gZ1lzPv9mE7SpujGiVCZfrRH8mN1/zbkF+l
         S1v2rSiJEkVPSJJGiuZ0cxJ0EauC7dULMvGP7lVc55h/6xzh9bq4MosC/amSRRDqzdb/
         Q5UceZTHTorFMCwbI/sqz7Wt+sf/2NdEOkC/Fdmr6ern4jCH5n/E9GOyQmRZvk3OarUm
         dUoboroII+HvPthee3nvVQ8bC+iD/Y9pGsKtStfJjkXOGzD9A/Kp8y57n5aMgJOvz5el
         xjImcj/R5MK8B034vMwhVIC99/BOGZq6PJo2pIaQVN0qqpNnxmo77xNoBCdboTjOFmdB
         m6RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zx2c4.com; s=20261015.g; t=1797123586; x=1797728386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        b=krCJUNgcPVXnB+4ZHfAODdUBkqNbz+8nTKdAUsULS37TATt8JyPoOHUtcxPDcKSnIt
         n/zE3w+ZE9BX4/o4AD3oxfCu277+Tds4PnmlvdvrnQnomXzy/892mln8H+8bsvKzqnfN
         RWvGzER7NrnMC2Jv51eg8EXZA1lXNRn0mALsGvScucrBUe39U1QVmYbqi5sCaPyEfe1C
         kerHz1EZD6nZ52DS/zV/7qUhw2Ym0bvhAX/UlwDLj+M7opMhkbbFmlVXS54og/cwvIB7
         UEkmjgUNjrPBs+m/9MblMeJfKsI9XnF2m/EuSq5rS+PlwEIpUeMxJ0ju82DBYIXxDGOB
         YgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123586; x=1797728386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFBYDA8u5EJTBc3ljKspG8dJvYfSDgsDAq6JTQog0/I=;
        b=fnGn4JlwemPsyMUR5ZVKAPjD8F1MDECIoD+oGciVgwwb+6Rx5k6c7yHdCkt22wq4fl
         N8QooqdI2FFs14WJ/j8p7Lr8GUDJYUra7WXu+p4dnyLAaXWiNwc6oL9Q3hVBJliWu0q/
         139ETM57EgxTCyuNn82pRItJ3UK0vPJHO6Rlb+3Qt1mfbFBLRN4nJx/llujlcliL4y3v
         Xxcj4Y7nCpQX3aPOwnB8s/Z9lTY5pdukxqdA1B3sPzQoFhc2IBytoU6Vt49oWFmtNmiu
         MTfRZWoEsSNtH8nv9rG5Lx5wbsXnyXv65hHeCiluTtJwZOa2KlEjw60X4EWimgQMRZLN
         /kAA==
X-Forwarded-Encrypted: i=1; AL+hErEYhYA3SUij6Dob5n5yrjPtDJSzkZiCjT1mZF//qf/c2Qx7kHXEop6hUstxDuxMFVV6WdvSyuBXAqgtgfY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sYHhhWPnH3xSxE81T7rgwjdCr9M87FeqZNY9d8YsN27ivZzrg
	MzVZrxd7K6wPcsbZjMAv5MkpOZ5PocdQABcCF+X2O/DCzATHMCbwu2Jusfi7+GJ/tICM13MxCUi
	zwGNt6qS6EHGYLzu2/Gm5w67Kf1/tpd6wemRgnlq90go=
X-Gm-Gg: AZFdTZeeINWN68CaNNeuI3Pe14MLTMrEGJUycfXcd7quNnZXUleBogzRu4muYZFGLHB
	JRP/J65ARKxOgEQfeNJEH7cOmwEyUKeETiXnIxXYVx8f5uV4BoIlrOmfCC0o1s6D+s7eOis7Owb
	UP3Z41OlkAaIjTUzQFQN0yXoP9AuoHdvBYSM3FYuWxJqUdjmYejTGETapggAIUOcVMdMzxUy+k4
	bBn9r6MjTjFXyNBMfpyeYytBKv2grhVzGLCHeC1T9z0NEspufQQ4ztLtA2kViszmgQe9Nn2HJeE
	GFqWdw9buUn/cNJ8mRlQgfyMYr1ssSB4r6v4snAvtj4Dlfckg+NcdT2zLcHPYKCYemtFZHGSJNz
	JzoDrdcLSzK0gKqj7vZeqNJ4BHrrDDr09BL53F+JjHyvNFbYVYPx9TrzUzg29Vm07ZLR9UlPkcp
	upQV45AkxjgpWhaAkCaR/HQmx4BEnxjUIdWxo0vnPyoY0f7vEoCA==
X-Received: by 2002:a17:907:d310:b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55edd72146mr143838066b.26.1797123585941; Sat, 12 Dec 2026
 16:59:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
In-Reply-To: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
From: "Jason A. Donenfeld" <jason@zx2c4.com>
Date: Sun, 13 Dec 2026 01:59:34 +0100
X-Gm-Features: Aa3M54qQ2tUURPSRVK59Go89YpNuPlZKQ5Ne4kwfpblXbtYuvEFr_kSJcjKh6fA
Message-ID: <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
To: Xiubo Li <xiubli@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ceph-devel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Ryan Appel <ryan.appel.333@gmail.com>, Chris Leech <cleech@redhat.com>, 
	Ilya Dryomov <idryomov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 12:54=E2=80=AFAM Xiubo Li <xiubli@kernel.org> wrote=
:
> - Groups: X25519, X-Wing

Based on the recent rumors, it seems like X25519 might not be the most
appealing thing to use in new designs.
