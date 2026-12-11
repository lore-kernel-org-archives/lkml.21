Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999500;
	b=GSTflyaPP4EIXDOXDSKbqAM1easnaq7UXaUh7G6JHfJSZOyoLUfkHnD7tMohrmQWu5Om
	 rABv/nBHt4j49cfnnAZ2VnaO1c6cWhI0jow5sy7wQAyZST7SFlW28/T8d4d6NONm6sXIk
	 T24aOTHc3Vir7lkiQlaQPtq6TgW/hbLjqL2NVcC0UX1PLpyJfS9R41RHHDlbsEyC9hnDE
	 oxzN0pANRIpbzBKVubgPV5Kzuul/86XCmOTMT02ZhZuRaxCYKyvXW7csKggNKLodJgDGM
	 3DMBWUw4JvGqMuvXiQ0Ie2sGR7ccAlHDkBVwozpnGkGJIFf9FEsV41l0dlFQ6+PYcDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
	b=yqELd2RHlRCfR1e7Gz1MP1q5/3xYcH50aLkLSVnMGO3KKbpXrSuSrxJDhwUKuVC4Gxgu
	 kSkdhu0lGjVgG0bE8MEFZsBQg8l9cobCXsAiNeA0FBm5x7HX8PXSoU+k5Nnhnot6/BWt5
	 pcKLVrIq1s7R6ELc0eAiVp72jlfg93sx8EnlHYkZSlrJPvVgg8m/zfyayTaG7znko/qN7
	 4Lth2A6BU2zpgNESXAO7vYBqXjNGi759sP5oxMERt08PVIgaIPOvGGu35HvF+r5L8uZpY
	 j5jCRrDMDgY/j5zQjA55Lv5gsYSCe/OLrW717iJjdTttzbkC7kjHZfdqMjxo1/LOWJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2Dyrkib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F10606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2Dyrkib
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-677d35fd1d2so1049557d50.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:31:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999498; cv=none;
        d=google.com; s=arc-20260327;
        b=ZgzFiLhRp6MtCNyc2pHdRm3j3TuZdhqVjfJ9rTl6CoA9WQMQBCmvowFLuNScSGuLjA
         eQ+SxY5fPym9kApG8wiSQCCZzl3LVz3F2NfuyDFi+RjU0FHCxWjEQYrP026BLWGhCGOD
         wxaBn+t22hSqn6Fwq33LzNGnh790QX/oE/WyzAlEvBVRJwxk7lXfwa73HyrGrYHuAW0m
         VGs2cC3Y2N6DVRBnmRRbAAuCyuG8/x1pT63MkKZCB3YsppNc/S083lp8I4RC9vS6PDPt
         lanYgkbRJ5oLVeae/Z52fO0RFcjFuvqzhmZI9MAWGOaUQ0Cz8ujjCkp4BZmnR2BtH6LE
         ZTwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        fh=q9QyJhE4BK2KAPe87AkahVlvJsYvcZhb2m7VLvLYWzk=;
        b=heIXR6xj90gEqfpCfxgi7SEHXVoIQVCYWttYAJL0KUzI6YYIl4Ydg4rLFQQu17Hmmd
         9yQ9QJyx45V2PqNcX3xbCuIVHjJRJZy3pLU6vCAylKzrgYOu/zdARSgV0mRKulrVDKSI
         GZJdlNMFN92xP3RIh/3uGOxsC66uwvNRy1zzr0LVL5UJ+eXux9T5gfHk+UfzrU+oRUld
         cIMzwuWo+XSFuLFESyhBvup57fKMurqEZT1CSEbMPXUzTxCSMGk2dGLIu0kyCryKaaRJ
         eXpvt7QZ3WryLKJkJR+jqO74A0U/8KMNgPr5Kx0lDuO3o/MoTWmaja5Zy+EWPjBX/to1
         n/og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999498; x=1797604298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        b=Y2DyrkiboXPgCX+f7jMFP26blo6M5kqUTepaG10KZQ8hjqiw6aofGYlAjZ3TYR2Oln
         ZuFU85lL4YVpeZZ7oYJJj5Ir/U/86LUE33CcVZeo6NWxz7iYcLgaX+Iodve6NA6Hf8sH
         1qmT+qrzcnd6pdYgvYrMeXpBZ09iHxtrOu7CuVtijpSAt9iKwV281pi0+rXreU/pjC+3
         A+3W+SWcoNST/bMBEg1hzY7qGCGNpdmVVVLD1yIqWmNmCvpEtJpFQn8qc7XuAYgwojpG
         iFdqUu7Htd11vxNs3QSnGMQD/TwjrWqNCJHrIfgI4JRNIx7Weysuu872yn+9MmHXRHQ2
         dEng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999498; x=1797604298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        b=oidQcXP6A6VYhObRWzJ3XYYyslpaBeJOkFdSY3L74j+WKw83LNrVlCCLkzS5SWMEm+
         LJqnsFtqB16qnyt3eyDHRL3vQaBVdVRlLGoE+ODJke92oXMCknhHV4CvG7BMvN+8MQPA
         RO9XUCDAJOpz0XazdzXlVBOUAd/RCeG1KMIwGFmHxDNPBtL+8LRsRBZmkQmFGiLhyuf1
         mVbC5PQwOfOOGRcchLLifqj6lz9DG0ksBDdYWF14bWwzgKa40Afd6WGhM/bf3WQ6K87Z
         nvxfhKOhKOnat9I4VCfndCKATvDKqLHV8QeSOcvbfMFv8qJsl3rpQhAcERSbMhDQDood
         5Ezw==
X-Forwarded-Encrypted: i=1; AL+hErHXCM+6lxh5s5c5JMpnWBVnCMRXbOT/aB4FJM79DSAelxVyebRs/Y3fX9YL0YItjJhb/gb0BruHqThCJvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAVzA6J3frIJUJADVd43BbMMwX1WORG1hav13UwLu+oEHYp89q
	y5BqyDo6ZJsMCt8G8MEqRV+NWhO/QV07AX9l81BnToBSf0/fR+105V/5YWTnCYIr/pGCC/6ADIS
	X4apZvlPBVUtSWeATtnjiyoOeQjY85mI=
X-Gm-Gg: AZFdTZe+3vp0vqHpRXRH2kYsD4g5+GuGGt8+p77PcuxfCxuOkAMgCXBXGXRVqwWkGoW
	9b8BOezPIi7zF+DNBpHVBWT5mQcMpSWm9zddGqzOZ98zTlOZGU/DO3di7SvV2H3s/HskDJtK7KY
	ol0FVO08Fv45W4uZMFn+j20AHl95DH3f3D0iEh/iXCSRafqi1pftbbTxm7Zx19lpLn/fX5bZ3iN
	RDNw0wuAWOQvWng021eCAwEDeYe58Jn6d1oJ6hSJLBCzortleBu76E9S3xC0wS7ooNNkvsLvlT9
	a+2WLFYRWrox+Nl6p5z9MFTbOEoPozVVjFKS0EjNIbqZa7+TKToXM4NktJ8oob2PgQufRTYO0UF
	Fhw2/7Ab7GUxgiO88m87mHVkmQgyWvx5S6+Vk/BOuwBCJTS99Nj5Qm9nY/pcNJGJ0O2kz8c9G2z
	jz9+wyTD6GPrrkk8cg3w/LTYrdh8EqyCJqhEzseG1OBeAzdA1Ih0IffimJlD6dL7n0Ua851n+HR
	nB4nDM0RnVMTVCcNeXFBClVkWBnNK+ifohZp2LocQ8ylCqsy06ksXX8TqAyDA==
X-Received: by 2002:a05:690e:14c4:b0:679:c29f:5989 with SMTP id
 956f58d0204a3-6805009f744mr1616586d50.35.1796999498019; Fri, 11 Dec 2026
 06:31:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 11 Dec 2026 16:31:01 +0200
X-Gm-Features: Aa3M54q1vRrE0JjLE0RNv09a6fQMcVmzUlaRjSViJ2UvUqdrS0H75py_025_wxU
Message-ID: <CAHp75Ve6qnEaXewR4ax8s=6dwZXYoo4zASmwXbcAEhsfCwxL4A@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:55=E2=80=AFPM Gary Wang <is0124@gmail.com> wrote:
>
> Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and missing groups and functions data for
> INTC1055 & INTC1057 & INTC105E.
>
> Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
> on the AANT0F04.
>
> There are no compile-time dependencies for each file, all pin groups
> functions data will forward to set default when pinctrl upboard probe.
> It shows an error when run-time dependencies are not mapping to right
> groups and functions.
>
> The pinctrl-upboard is provide additional driving power and pin mux
> function through native SOC pins->FPGA/CPLD->hat pins for flexible board
> level applications. it's probe from ACPI device id AANT0F01 & AANT0F04.

Now all three look perfect to me,
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
