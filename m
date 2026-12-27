Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384250;
	b=Pydtp6eUmVO+RbSYbl5ZSMkiPo9JxX+tsnn2DKyWi1jc6VFg0lIa0MFte0xD3c9itmDP
	 9zrKxmCZKVUVTnQg5T3VM71I6LdOBFR7cI3D94rylNWuPKjKiXqKgGgftsjq1NkEufyZX
	 DvBXX7twbGkS+Iic/UgCwkdDoKpE2aJd59OuQ+qwfh1Kr8il0dGBtSne3JDVAPeOylWoq
	 qOGLSpwDy5cl+dVHNP7s8w3uwzFv+Gynj5MqgJ2dPbStrB7cqS7WZnto6Tc5q2pLB0L0b
	 TdBU6tK02eM1thAD3C3VaoNx6sIHE1SfPHGVaTP2udONfUkCoMuANMSzEsdvWmaQDIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
	b=NXhP8NQ0Lhrloj9bU3oF84U3GXfLB/ycz0E3+Sjz7ZsXmQO9vLVnx+lTLHJj+lRfhvUK
	 ivBmkEtEB2IUW5Qz4I/0ZGxLtY8cxz3sV8B65AQ1EJc6yQ/0Hi9zB1Tf69Zh5xKDukLyT
	 4cnb3LTorlPsU+h2denOx1gvYokS84PWvZtGAssZDMZ1zonXYqKQmrVvnDq0PhXZnX/fp
	 QesdtMU2kSLEUcQNwOLkqWu3NoetaS6DhGCMwVMKQNJMGoZll82a8ixov8M26nJgvgXw9
	 xDjBbtyAbfXni/Zkb2D8j2aN+NiMmBMf0rln9zq9W/jG6J5wPcbZvjPFpXJ+glDqTmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrtY53aP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79E3606A321
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79E3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrtY53aP
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so38654067b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:10:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798384249; cv=none;
        d=google.com; s=arc-20260327;
        b=OZ9eENNJEOC6eUR4TtVL2s9tGhKmmbaWf+PBEbGyvny7PEGRSu6ClxfnGCQT2CXJdn
         j4565vu49GdBdjIBggSxzB9EA8O22EjqQkR1WDyIoxPw8sOIyu1SBNxv2i0fTb2WzUFT
         PGqT3H4MPOIAFsl14sWodiGNFSGpuSOH8yke06XLKIXNYhon4pJii7M4qROCuCuX0wfz
         fXsrPvYZMlpLvCFM4MCkT6wE2Hd2lZor81WmxTs+CDfbrG/lyRYpX9kmBiOITOwVwoTE
         mCyjixBJgB5iuSnEeiyVo+owQV35/Jhp8djNoMony6jcMxCw5M8eZI9LHvJFwnE2jeOF
         +klw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        fh=8Kjx1AwJ348C7pQzU3AoXVyvTW6OJQYVKgRalk6UD24=;
        b=q7a8KK5kXYrUSQ4CL1nUCddCH4IouMYB5gxmBQlUQ39HdSWbVlV0mj6P0SFEKXdwfS
         xOzKGKvmVJMcsF4F2OFgX2+FoNoTApfqkHHCrfmDUktjeufVg2D6vTZQ785Oj7JArNIb
         qcQdXLz+A4/LtEeoPpZNvIdkfj69fSce2mSuYeGZVY4/qVTYgKr2QKZGbb2/BfedaVGO
         WzsniR9KZ2jW7pR3m6H76GkfxT2CZZTIn+vyBne1QE1hLP+YzazAyyDmxVGMn7rsojL6
         mRwtOkHvB4/Z5ER9UcUK41PlQZE99Ea/knp2K/JOKt+c6hZp9UOztP3JAQmns8Xffxa3
         o56Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384249; x=1798989049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        b=QrtY53aPBnh8shxnlQl5mHxPE41PNuNs8pHCn+69baNQaJwgNuzmnqd2M5oMYxTgj0
         gsnDGOjZK7FxMpC9NZPF/Tf5+nT+zPJwdsLleD1CR2AF/T0V8puQ3voAZhPTRsSxGtpe
         EXI9qnv4Sw7GmWhoNK5EbgmjV2bfNsoR6rnUg3HNMb5iXHTc5yvILF7QJitHsi/rMNaV
         srH8CTnNijwINKuymbLSqlRnXLZxFcpLicvYq5xD2iFUgl/GcKvV598tNg1o0W7cvDQI
         jV2Txt9QupLFPlGanysdSfr0Ho6KW5JhEXBw2sntDiUoLMC8eHDFUoXv3JvOlA4OqyLH
         Lsvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384249; x=1798989049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5aCiQJUpOSCup7T7PKenKgYLwiaammmCzOrTFaVbQQ=;
        b=fn8tSAQDQsetZRwT9nTIa1Xhs+Fy7u1j6yabrR5Km/Hnt0ljr0DHqHs8QW9P913WUo
         aa6QhEd2Z3gYYDw9G0h8Prqena/4KZ/SGaIhrZbRemn8RSEG13yC4mQIY4xV33RK8vRV
         pziVmC+96FFzRiSS/wD5m7JCfZqfa/iFCCejQfkU19c6virvhLsNi3ecIghfRS6UQX9R
         FdYVS+QzMGpS2ylLxA1thlYIinUq1ZGLhR08Ednzo0c0deQWC+6bDY5vxX2jn2158dic
         XVXKGJS2ee68XKXXEHp03lRUBDDCumtSRdcpQwpV5EZMIKip6xQNlsv+Mh6MzfmnW12l
         oORA==
X-Forwarded-Encrypted: i=1; AL+hErFpbJb0ixkdxlZMyVgT4Y9gpMFZ23tRMjXRjQPPzi8FYTMwwiXdnxcp3ya1Jc1VksR1SVEeaAhG6Jae1L4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/v5OVj+ZevoYrnMDRpoErmDk46JGmNWRDrVtc8rF+k57csgqd
	FTeOo4VbGLkWCjbEYPm3ktGBms7FfO4L7F+ykJ7vbtq2AXAYcblzwal5o4XAdnrTDtSFOFHbQJV
	REfzllHuercPeRmWE/gIGL0emX2RZHTY=
X-Gm-Gg: AZFdTZd/OXpKnI87QGvr6z9ZmWqtg/6iSlxXth2IHXBslXmYobH3xFeAaFp8cNmjJ7H
	cOlFf3xNElV4wJ5DOY/3FQXfFSd/3BIjFCMDe/zguz/vvfdffLQngAam+NRikq0hLEOW/o4jko5
	PrvTsEfR/wjoUmT9Zi0ThSe0hcfN7dZtGvMS1sPRawHG28AsuwHpdtQr8Wf6uHrJc5D8D09UZFv
	Khz/fhZOW3RGhgiT1aTUqvHWHEtdtN+6lFtaI8+A3HWJkbYExc1j8OVk73i4XJo5ERno77GE5dM
	XjLnZi1DwIcY4sTc2yxhj9jzG93yfDvFtfQMkpa69egqXFxgb7cKH3ZNFLm8dTyEdlvkhoguQiA
	rrVXAtyt4qwJHABn1wkD8QSLA7u7A8kQ98+uPFT11Ve0+54YiCBfYjtmlejTz
X-Received: by 2002:a05:690c:103:b0:8b3:8d8:e985 with SMTP id
 00721157ae682-8b9192cf73amr54297297b3.57.1798384248808; Sun, 27 Dec 2026
 07:10:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227134418.612271-1-congnt264@gmail.com> <179837946084.3287.4778937420723909026@kernel.org>
In-Reply-To: <179837946084.3287.4778937420723909026@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Sun, 27 Dec 2026 22:10:36 +0700
X-Gm-Features: Aa3M54orOJbpqelZr5y044UEzWLzQI4ZlUXdF1SbPFOsNLdgCXUl61vJYGuX_cA
Message-ID: <CAJpJ=Gv3Q6jG5o05eB0kHxZnnto9K5BMupG7Pz5ZkZ9wpOg70g@mail.gmail.com>
Subject: Re: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on
 HCI teardown
To: netdev-bot+sinfo@kernel.org
Cc: David Heidelberg <david@ixit.cz>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, oe-linux-nfc@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:51=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

All three issues in this series were found by manual/LLM-assisted code
inspection of net/nfc/nci/{core,hci,uart}.c and compile-tested with W=3D1.

None of the three were triggered at runtime (nci_hci_dev_session_init()
is only called by drivers/nfc/st-nci, and Patch 3/3 requires a TTY
driver whose write() returns a negative error code).

Thanks,
Cong
