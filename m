Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796625847;
	b=GI3wVtmBjXwViKiuNsIR52Th8Cvi1XiV9bOPgWOiZcfoekYN4hq2Lgir1RVoq5oRyBQJ
	 Ofw28Lhf28zT4FLeNs2dKaRcV+kDBW6Ufu2ewOQ0B8cdXAEsUvmL15uOm6N19nG8TeKTV
	 wcvgIt2ywfoHLhMOsFk/zhOVr4DLobd3J72/akibBLpZtl97kcHIFCMVS+1ygEP+lYoEv
	 OT39BIrZgi8NDn9AuauQmg4aC6q2xjs3A6NrEuGdeLQjM9MAOFX8EnCeYayk5QulOBd/G
	 if71Zh6sxSriZBHeIMetslzsUVaoSfGmevWxBcFgzm0DTeusyl9ub5MNNRuWNJA11gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zs+U25MwCZm5/1IWMrnDyTfwPUlPH/GQAXiWlqt9lac=;
	b=WeeSusZjvPZ/XUgttdR+lljAhVDZ2S29TNIS+PbjGrMNcwNyGmQZRwn1rGN9Qj3NUruT
	 f7Vj9fkbbHAYCbCjFvjKkze9TQBI6L8W8/El6D044vtndm1ts/rAlSUWBSitim4amyshZ
	 W+9wPKjdFHi1Scn11j+ne7paaO9+zyiJOZzhf9wr//yBxPgOTRN77B27NzYcreVkcKng2
	 YA6aRcCU1JvBh6VJz+PC8GId6HReQ6PD0O5y6wcmA85pGrcqZYGuc+7ld0qRGO5vNp8Zr
	 cQ+hlXp1r0vh7NIsZ5fO+sFaWh/gSJ3cPXdU1YCQMX3QGpi/sOe/OfP2F9Y/1iROt8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0qIdJd7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC55606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC55606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0qIdJd7
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so4231612a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:44:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796625846; cv=none;
        d=google.com; s=arc-20260327;
        b=S6KxT4BSJFahwge7/XH+hAzGCSH1j3hGOk7MuuW8GNaK+2hIykVzXY8ug1M5C8Anp4
         eS+LFe4vUPZaAIfwhmieOEt5HiDCmc0LC0wzqbo9oPpRo4R7nU4z9xjRDD2RKlL4PDD1
         gvsjzOIdE0TxjPoHSOVAw9q7s0u05psFDpQjmd9NydVRhBmJOwG3+ZhjeZnBtSKa8gKx
         HswPSzj9p3B0yFjqV4y9e8jeVcEQLFG1HyhY90m1BzeKgghyxxpTKcqTySgbzs3hUemq
         8Iw8iNMfTncQiKivpa/PU5F8+uwJMxU69Kr/9TOIoKY+mAm6txVJQ51zJKSHM+wuOdAw
         FT0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zs+U25MwCZm5/1IWMrnDyTfwPUlPH/GQAXiWlqt9lac=;
        fh=4+hvaWRkBpyvlXtfmOTygpUbgfW92LWAr8aFQK2q9Xg=;
        b=r2B0NZrUcLRISqJeWYZCx+cGcBrbHthZn2Z8AIGBNrNozDn0xrSxOVq+zOGa7nb9T2
         BrehYv3c5pJk6TpmUven2jnA6tPZ4Wq0866Cjtxjmb8jFbCzANTnKfRuPdsREjvJMRKZ
         jTgfH+2e3wC2tHjPZapJ/+fvo9AibiS+VXqId6z1iFEW8tBJp6hu8B5qXzT/VQ4dzs5T
         k6kmFFKrS0jvr/mO+6tUHw96TazJV8x0JEjtRX6JXQSgDnioeKDPGfYYrKbzQUYemQa4
         ezIZjiSMrYMM3erhXVbaH5He32y1joMuAv5lb/ZXXCITWk0WBikxGbVkJbX2JKZ1DNQN
         NYhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625846; x=1797230646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs+U25MwCZm5/1IWMrnDyTfwPUlPH/GQAXiWlqt9lac=;
        b=z0qIdJd74gwNXrlwlgoWKJF91EYonP1z+QEUc1R+ZtY6oji7m3qnzvEPGkY/jJYKYp
         HvH8KYmZtq+hcz5LAJnasnhNdyoraLRblZXUl8+AWHXR5MoG7Wp54Spa7sfKTVSzRIlz
         25GPRCGXSTP/U+TyQtMAwCm4+Gnina+fDtValErArcLMMep98LcDow+owfXYOiwtAHUK
         Gzk9To1bV8f7HsIxlZwBuQeMm393iiwe+oyvOkBxstTjJOxgTsUvtylfr0C4F421e5A2
         oPRpar7yR2706606qsEwoImDjwYIuLzDXOrVYw3IH2dStSwFeo/Lab5GMpes7mp+rdMb
         WWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625846; x=1797230646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs+U25MwCZm5/1IWMrnDyTfwPUlPH/GQAXiWlqt9lac=;
        b=Ij4p7V/Ys5g3wclmz6BGyEMQu38WuM78gY8ySmKM88CjFTcCvx0nyXEXyz9ZEnGw1D
         G9owUAd/Cltvwb8U/IoKh24uEsIEhjofzXb/hnIWX7dWAYg83ZmC9pPZQiS7rmhGCkxM
         dQ/bpuzKe7SLLWqUegeLKU4ZZIcfI1BC4LAJFVPYbzgulCb6Pg2b7a8TVQndMvUDLti7
         tnah8CpkFfF8vjLYQm+6fsOMpvRx6qpR15kLUcOIz8mGLXa5UMQwnSDPa8gnrbLuZoKk
         flOTiHuuoBxI363M89LKQWPWzXQX9YCWW7DOUn6WO2cmUDQy4TNZMkYotoj18E+RplnS
         8e7g==
X-Gm-Message-State: AB4q+uG3mf2ZNwtysc6WU1AviYCdVI+AVOzudLGqX6MBCfCJaMV3SyoM
	hR53eoKpvYTA6gcalRuOoZpAhjpcc6xosl7m89ei8fT+2ZZDt9wVEp6D/JqA92eJFg19hA85b0b
	rt1N587nceevn7XZ0UuwM2Y/Tx2+pGh6IHLTh
X-Gm-Gg: AZFdTZf7l1479Qwkkc824dSHXcqNCEFOGlYbUOcxvllnMfrB0iOwat5amm0zjWylJVL
	0BdlefiMz9mrlIHpsEXG4jWBUIgkx9MI9b0gpC3nsCLtzJ9k5UICo8dwHR6WB8Ys9dH3sEA9nqt
	A4gqv767ppTK+3vxcEqgDp5cgukCb9/WbMg/cQjHV65Yw72TAzRTAO5LADNYyknQ9XOoGFDdc/r
	FY1rVipHiEw6N2rgAsWk+W5nPJwGfWvoYTXXGjrO1hVIfwFU31ShinvGSTBrsCjvfrRxBaS1YeL
	7yUoaw2fqSa2PZXKCBzZF/wz8V6vAmHC93gi+8uYFFIxmNVOgZFv2eDIYfESC2bT0cXV3BrX2ii
	naike/3trPqj9YSuPQqX9M2OTboohbP5w8jAEm9ciMeG8fSiROG7LHoC2RhTsaQyPJ3HV
X-Received: by 2002:a05:6402:2713:b0:6b8:7e86:3e90 with SMTP id
 4fb4d7f45d1cf-6bcc2254933mr5455837a12.38.1796625845858; Sun, 06 Dec 2026
 22:44:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gmail.com> <20261201-kfifo-kunit-tests-v1-2-8d2a4ff45ad4@gmail.com>
In-Reply-To: <20261201-kfifo-kunit-tests-v1-2-8d2a4ff45ad4@gmail.com>
From: Felix Huang <akafelixab@gmail.com>
Date: Mon, 7 Dec 2026 01:43:53 -0500
X-Gm-Features: Aa3M54rcX6Q5rvTuWl3_nS0DECWa9U_cvXyaXk-WuhNypHfljHPWqN9JX7pUMpA
Message-ID: <CAHqDnwsp+CnmW+YWq5cbcsa-Qy5t0jGF_Gpipdf_NG+qgtSY3Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] kfifo: add tests for kfifo_avail and full-FIFO behavior
To: linux-kernel@vger.kernel.org
Cc: stefani@seibold.net, akpm@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefani and Andrew,

Cc'ing you for review of patch 2/2, which adds KUnit coverage for
kfifo_avail() and the behavior of a full FIFO.

The series also cleans up the existing kfifo KUnit tests in patch 1/2.
The cover letter and both patches are available here:

https://lore.kernel.org/all/20261201-kfifo-kunit-tests-v1-0-8d2a4ff45ad4@gm=
ail.com/

Could you please take a look when you have a chance?

Best regards,
Felix

On Tue, Dec 1, 2026 at 10:16=E2=80=AFPM Felix Huang via B4 Relay
<devnull+akafelixab.gmail.com@kernel.org> wrote:
>
> From: Felix Huang <akafelixab@gmail.com>
>
> Add KUnit tests covering kfifo_avail() and the behavior of a full
> FIFO.
>
> Verify that kfifo_avail() reports the remaining writable capacity as
> elements are added and removed. Also verify that a full FIFO rejects
> further kfifo_put() calls and that reading an element makes space
> available again.
>
> Signed-off-by: Felix Huang <akafelixab@gmail.com>
> ---
>  lib/tests/kfifo_kunit.c | 54 +++++++++++++++++++++++++++++++++++++++++++=
++++++
>  1 file changed, 54 insertions(+)
>
> diff --git a/lib/tests/kfifo_kunit.c b/lib/tests/kfifo_kunit.c
> index dbef9d2c6..eecc20a67 100644
> --- a/lib/tests/kfifo_kunit.c
> +++ b/lib/tests/kfifo_kunit.c
> @@ -199,6 +199,58 @@ static void kfifo_test_peek_should_not_remove_elemen=
ts(struct kunit *test)
>         KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 3);
>  }
>
> +static void kfifo_test_avail_tracks_free_space(struct kunit *test)
> +{
> +       DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
> +
> +       KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 0);
> +       KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), KFIFO_SIZE);
> +       KUNIT_EXPECT_FALSE(test, kfifo_is_full(&my_fifo));
> +
> +       KUNIT_ASSERT_EQ(test, kfifo_put(&my_fifo, 0), 1);
> +
> +       KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 1);
> +       KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), KFIFO_SIZE - 1);
> +       KUNIT_EXPECT_FALSE(test, kfifo_is_full(&my_fifo));
> +
> +       kfifo_reset(&my_fifo);
> +
> +       KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), 0);
> +       KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), KFIFO_SIZE);
> +       KUNIT_EXPECT_FALSE(test, kfifo_is_full(&my_fifo));
> +}
> +
> +static void kfifo_test_full_fifo_rejects_put(struct kunit *test)
> +{
> +       u8 value;
> +
> +       DEFINE_KFIFO(my_fifo, u8, KFIFO_SIZE);
> +
> +       for (int i =3D 0; i < KFIFO_SIZE; i++)
> +               kfifo_put(&my_fifo, i);
> +
> +       KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), KFIFO_SIZE);
> +       KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), 0);
> +       KUNIT_EXPECT_TRUE(test, kfifo_is_full(&my_fifo));
> +
> +       KUNIT_EXPECT_EQ(test, kfifo_put(&my_fifo, U8_MAX), 0);
> +       KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), KFIFO_SIZE);
> +       KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), 0);
> +
> +       KUNIT_ASSERT_EQ(test, kfifo_get(&my_fifo, &value), 1);
> +       KUNIT_EXPECT_EQ(test, value, 0);
> +
> +       KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), KFIFO_SIZE - 1);
> +       KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), 1);
> +       KUNIT_EXPECT_FALSE(test, kfifo_is_full(&my_fifo));
> +
> +       KUNIT_EXPECT_EQ(test, kfifo_put(&my_fifo, U8_MAX), 1);
> +
> +       KUNIT_EXPECT_EQ(test, kfifo_len(&my_fifo), KFIFO_SIZE);
> +       KUNIT_EXPECT_EQ(test, kfifo_avail(&my_fifo), 0);
> +       KUNIT_EXPECT_TRUE(test, kfifo_is_full(&my_fifo));
> +}
> +
>  static struct kunit_case kfifo_test_cases[] =3D {
>         KUNIT_CASE(kfifo_test_reset_should_clear_the_fifo),
>         KUNIT_CASE(kfifo_test_define_should_define_an_empty_fifo),
> @@ -210,6 +262,8 @@ static struct kunit_case kfifo_test_cases[] =3D {
>         KUNIT_CASE(kfifo_test_define_should_equal_declare_init),
>         KUNIT_CASE(kfifo_test_alloc_should_initialize_a_ptr_fifo),
>         KUNIT_CASE(kfifo_test_peek_should_not_remove_elements),
> +       KUNIT_CASE(kfifo_test_avail_tracks_free_space),
> +       KUNIT_CASE(kfifo_test_full_fifo_rejects_put),
>         {},
>  };
>
>
> --
> 2.56.1
>
>
