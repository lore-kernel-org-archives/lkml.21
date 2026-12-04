Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347474;
	b=P7wgEeaq1b6KNVF47H8Y4Duz+EF1r1ftQ2hsb5a+LuQurZr96e+oyiyr844rD1P6aP3X
	 i74dYLwuzsfBwlG0kc4mzGXFYBNkt0HniCDgFHo8Z8E3eQHns+lLTiZ6C9FgpiRYB2lgG
	 /B6G9r3OsnGbyLtYx1jV57TDIn55SJVofGtzlCuoXRpxMVfkJ41r1MW1ImQAZ9O1wnqLf
	 RzRRL5SAXGFHxwJ5c1iNoelDqfQ/DdlWMrly8YekhqVqb1xUKhfPss0X2WjLJqNI1XTph
	 jiYIyRy3DqJN/86XJ3eGxa9LVMqML+UXRnKsnciR7HRbSTemkNLpfHcZ/y99SnNuRfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gRmu5YgBUjfjnoop0lKEzh2O032NTUA+Q6VDhnXm+uw=;
	b=yN1VW0QNrZUiUyvisGeh+MdraNiHOLdPiRxJ5mXjliyXHG9O354TwKX5/dp9Eow5tgOv
	 JAyOa5CQUA1B6YGDxRFPOq9oOWedb46/nZD7783NCIkUilpiv35CoSE/dMxG1Kim4R7rz
	 BZW/rnlwc1B893s3q6Bbx1QlOqYa/AhOiuqdV1QMkxtfaeiOiesATvJ6WlAxqEuWoI5NJ
	 N2sbxOHx1nVQ4ZsRSpwutiQ1hfjwFftAF32lW1D2bqvtJNhzDf5qcVayN9XWaXnNaJCT5
	 oF5XQV2cbJ4sp6k+tidrBQr0UbYGh/cqE+6LlLjJETluXmy41RDZ7I05UADylP0hA+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wdb8ZSvE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C14606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wdb8ZSvE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso3492155e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:24:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796347472; cv=none;
        d=google.com; s=arc-20260327;
        b=gBPUquNtq6N+Z8Dt+GUse156rUWLCfqt0rgqHeXVnlV2N4w4824LpMoyjlSo5QWdj5
         3Hd2xj6jMYDd6QLdNuFgvgaHGsbO7ju1sWUy8+pl74khiKOhXKe1gK1i1FPeMGuUw3GB
         XG1qvOGnZF0jZu7OL6yhbKi0U+pUO/hlpy2twfpfgX8akOZMxpkd0ARv7Vu8RM88VPt5
         j0+zRYo4Qq/faRbIPOGkjjwQHRMc0MCl2wcsSW2BQ+9IVHQ2Nx0fC9xuWgb+Bm9oGO0y
         6tN3cEK5EBqRfuHUB+hbjFz+Jeq+FQTBq/KpYv2k2blEcoat7pgzLeLdYJTuacqLvwVh
         HEoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gRmu5YgBUjfjnoop0lKEzh2O032NTUA+Q6VDhnXm+uw=;
        fh=iRBkbv5JKZ4+vFcUnsIR5d84OoU89cegXPWyzD+ngqg=;
        b=bRFxgZBKl0/Ocp4iqTeDkzOJOoqTJTF/hAnYgN/ZT46ZhlKH1lbaUWHhDWnGb2z7u3
         ysVqZusYbqSIzy/XVBkBoK2/q0qoXJo1utKSpc4pBHFRDiEkjjTSik/CJwAWi0zaqaHH
         SMrAjQzmX4H8cD4av7GQHYOUaNMq1cc/i5/pUuFIrzd+jrfxYaFoK2gXUBD8HKc5vicS
         yLDBOXJI0sheocKvenEXfPtS6276UvLGg6tMiVSZ5DOmWzhzQeqjlNbEAXmBVZWbWWsu
         NLpGPz5SbllFN/J25iPh1DrxsEmHb4jrq/OnGeisim7VaUaroXw6bwxTO5EU7fCxW0mv
         Ksxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796347472; x=1796952272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gRmu5YgBUjfjnoop0lKEzh2O032NTUA+Q6VDhnXm+uw=;
        b=Wdb8ZSvEELZMg5QKdMaEtoWRgzRmhGwdtZZfzDq26g7U+bGBPo1miTLhXMKDdIIQM0
         lNyMoYtsDco+LpUOBe966/TTjtIUfP4AoAp+ax82i3g/2Wb/b0WeKdFbXbf05HwpGUBr
         NMsit03IuFmpSA7gW/13yuvy6MQLB/YYD8Ujf4I9QcZ/rSRvGkzbzH2KZaaq7T29afb3
         LGtsG/xo3J+humaUEUe7R+8Bj2X5spLo3ROe15hcCiX4aJTGE+A0QKXaHtuxMngYVFNp
         SjkSYhtXkem2HQAfaIJPUltSfNLpNNfAhbBP8yMoZR33HCGSKgqNMe3BgaKpGFiGaSrH
         25Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347472; x=1796952272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRmu5YgBUjfjnoop0lKEzh2O032NTUA+Q6VDhnXm+uw=;
        b=qcA0QK2Lv9A1+MVy2aiCpaP1vE1i/oi+z5cbCc0yfLcGKC7910vmSQdPtroePCx8la
         +lMs73rhlNF5OZUIDQmdiTIAKhw+n2vpBwNvDoEerPRwjo+4SrF4bH747ZJ+jdVLNckI
         5vM+dgFkFFiyvy7jUF7ILYgZGlyEPK0W0n7Xb7uu5/vUe/ejXFVDYQF34meA2DqSTkmU
         rsrkXJGPLaR6iIJG+44A4ywFb/K7InXygXc5N979tkeE/MDAI9YIKuf5+Re/HbB7Fw+j
         z40X+cB2xL0gl7CYmfYoP4qiL7f0m8GSispDZLV3IDqiJdqy1O4WXq+eiSq3YAaRpQNw
         Uy1w==
X-Forwarded-Encrypted: i=1; AL+hErHnuh/6as4sI73cXmnDs9BMV0EiLJe84dllL3FGIWARqp2yiEjMQNVoAnwGUieyZy5f2qumrGXrmChy79c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Se4LmCQ7kPt+9FpYQyX7FfxNFX79gnzuE1NDyWPLnRv4xfXSx
	FMCRGeMM81XE2RzFqz2MZFHTehdPMlfhMyxVHjvQd+2I5/gVUlfY45dt8e4COW4K5Y054Rz90vi
	qszKkcHTPWuoxp/KrTgEmdCLzAWT98OXNhsGD56pT
X-Gm-Gg: AZFdTZcqp+ZNxJQMoZjkaxQZ8vv3eJ9RNBTI+JfZG6LXcSKHOSYkAmFtGGdMKR+Ogru
	JAcT5SnyHsdqMcSG90LeCpulPlsIjDWS6znOh89qGB6xsUig57612XvKFwZbhKS5UTnZuRlRimq
	wTP0bjy4fT/V77qfj+Vxki7fLBw6QfrpUaaj4Ku45aXHI8U4Em85gD3iRlGe2rmxPv9elfo+8Ms
	wAehVbNMWIyZe6VQzSWyv8YQ2GegQevz9uQDhe8PWLl7oddjujX0fOO0cXrinbbIN0ci+7DImo1
	ni9MUtdzBH9HNxQju820D+PNtka3+wvVdcjLe/IEqFCUII8CyEuIH4SPYvROhrw9313WyLv6cyz
	NB6eILzTGhZRr2eg55/61mY7pSpcCR6oHTSI328bx3qgwWARklnE3JJPhX1nozRdu0SlVho8gHh
	hUOsdqELObsqMY
X-Received: by 2002:a05:600c:c163:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bbeb8d09d6mr7011035e9.31.1796347472184; Thu, 03 Dec 2026
 17:24:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202220649.4142702-1-jthies@google.com> <CAMMMRMd9wZofErR_E8B+TTLpnD6_YjmC2tmyJQnqwi03201Muw@mail.gmail.com>
In-Reply-To: <CAMMMRMd9wZofErR_E8B+TTLpnD6_YjmC2tmyJQnqwi03201Muw@mail.gmail.com>
From: Jameson Thies <jthies@google.com>
Date: Thu, 3 Dec 2026 17:24:21 -0800
X-Gm-Features: Aa3M54pdvZznwYJZGbSrQyjz1xP9Ya8CyCwpiQ1E_lDn4ixGPG0a-m9tNXfJnR8
Message-ID: <CAMFSARfuXaGMi5RLpLccB0gh+ZQQY27Ot3CoSqFszxSLynETsA@mail.gmail.com>
Subject: Re: [PATCH v1] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrei,

> I wonder, could the compiler or processor reorder these two assignment
> operations.
> Perhaps it would be better to perform the ucsi->ntfy assignment
> later =E2=80=94 after `mutex_unlock()`?

Thanks, this is a good catch. I'm about to send v2, which gates early
events on ucsi->connector using
smp_store_release()/smp_load_acquire(), similar to the review bot's
suggestion. This should resolve the ordering issue.

- Jameson
