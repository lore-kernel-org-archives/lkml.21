Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797620055;
	b=qqPmTgAsmlXpWqj8rPtD0bHJnDNPB88wvIlaxETS2jxf5ea7wZAFV+hpw7XLh4e0BGdv
	 63wNy8c26GaGNIJYtCzIciDlN9ZuiXm1H+dcvAh1IHcyjoRz/wIZmoZcFfSu/tWF2jGx7
	 0XCm5hoMI84ryUFJzdlJDna5xjlhGWjENViFbP+4uZvjZZyL5vbsZklwyuLb+MZqp/Qcg
	 ygwawbA2FKfuH8qB+dwD4rb0yHlVtachCfmcb1YwcZ1/ZEtp+Z/M4geL8mGzVDfzEayi0
	 vZRQQLhQ5z586LlktKcRgS2JngcBt7mXVTNrQ+eNCzdtpvyYmf+4PNMhQLUq2QX4rHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
	b=5kJSi2B+Yi6z0plquaJ9+ONHq11iHw9z8GEuCckYrU2tuNUJRg7E8VprDIae6lwVwor4
	 lNTukxhw23fqmhxHayvMkDEnCj6LxV4FdJ4FUpMTYyVIRi8eldJ4jpDGkJ2J+lUyoxkGo
	 FZ6kS9ekQLwJkB+Eiv3JlVgEX/W5dUqvVPb8cKPNd1V4ssncZVusgOCDCUtkgC23gXL/L
	 ikB2rrApfK/y7u9XY6uuMnMA0jSbDwipRBhU/zp45sBXD7xo0sDGU/Y+eTBZldv8VRee7
	 ZujogGSo6N7OPHZV5NoZWwHWfbUJTwcU7OIxFCRGflUH0eaW75lStvlTlLoljwg8DxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrJKRSZn;
	arc=fail smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CCE606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CCE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrJKRSZn
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so1143379241.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620054; cv=none;
        d=google.com; s=arc-20260327;
        b=IpNIR3pu32LY5fOJJ3k2yopm8FEi7UxhCyr5QpRiWEugFTklWudCHPe91rKrxPb0dE
         bRt+f7j8X6frrxN/8q/JY+5Zg6T0hkmdY0wyYmLuAwWi89Yhw2ziJbSX1y6EXAKC2D0b
         32WpI2OI/yCuz8Q8gjhUiK7WGMGkv4MErdsuNnxHiWPVbtMsB84QjR5g8rQjZ/dK6lDV
         5zktLNh5l2SC1RTKljX3IBjramOkZjQnUSAAz+AWN9nQHEmqLuFCSb/wK0EWS4QgmfSC
         Zqsm0rQpnZ/7872ymNkE56+7F9cJz9fi7U2Mwr/ERoZkactqop4iDdDVtyLhekGGH/IF
         KbJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        fh=P2tiXF7zNGDj5TU7XWVYYY/+9zqkJEP1VUg/vhIYRRc=;
        b=qs3BR2ZiNwNZGW5RpWFl7DqDecSTyVzev/XdRUH1ZNBp879H/Bn3glHoDKzgUohR++
         1QsxTZjFpTGQdzKO/98pCvtLwjpXN+Vdn+5K+CwXTEaXUQljcjYWviinsRrj8/we85d0
         SdTvSG6Ic3w4RbP8CQiY885spztNKIcmpAZsQ+aq0/5LWENkkrPKDn6xx03YxFPxjHpv
         ql+WRK6XtOciO+IvV/KTXTL+iacH81kMYQSbduNpXiNygECgzN+XRpVrMdksJLzBzfsj
         1HMYjipVWA6Aub+9IirBRzmWdMo+WmTwXcwusVva0IWWNhwWMcsEeBK8XXeeu52TB3US
         EWyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620054; x=1798224854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        b=PrJKRSZnj8FzQAsdImfk/NNyI1vDgryofJ9FHHo/8rtBZue1vTW+H7tEn7LDaPn2mT
         3p6rHc3SCVt0Jpr0v/EBLEPZMAjBCndDSh2/dY5kQWE8NYbhL7Ylsd7VMaRjkUrhTMnq
         hjlx6tUGlHY/J5rBwbu72pYXWXISzRkpQHW/R+gpfdJAzdQ9NCSKg5wlTEgCQaIXo5Gd
         4ElkVHWud0mdIa6wo1l6EmJF/fVD4TZS89/sle0DxqB5IKIFkcTQCsyMbDcimh0loJc1
         e3jtG8tG/ycsy1bD0Jdz5WVIAnEWORLMFzFCKmP3Syv3WerR9hwy4PXAohQLs4jnQ5dB
         e++w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620054; x=1798224854;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WRIb5R2Un9cjn565wsMcc2Hq0EQL5kK9JpZMlfuLv8A=;
        b=19QTrKb9Zv+9nvqNRf82bc+NIjljTmBz+lrx1vbvTNCD1f/wuFJG/kFRxT6ELojWy+
         UaW3+d/u8SrNZsPwhwyZ17pi8aUktakEoZgsc/d7KJ1Rb1kyu3rpG1d3j8a3abNMeQc+
         IaFRjzM04lnWRRqkdRGJbXzty0m5UNssfafVM3YfDp4mHmziqg6xJzqwtAVvSCdGKZPo
         8E9hwHL8uaV/0Dqkz+YlCVs/ft0muFhdX0V37g+Q1oi/xYB8sbqDlf2yq0iMenqoRgAq
         e7m9AlxL/7PK13IiHpBvkduOkgFYdVr8Q7IoZ3Djvt+bWsdNz+1iOGB5QRVPvYs/Bz1S
         3UEg==
X-Forwarded-Encrypted: i=1; AL+hErEWIlhtfAOvaL+UaiISONxg5REegd6Z2NAY/tb/pPCB9esnJmKUo9E9/BGRSxVwob0KHGVedELfqDaiVl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhP4HdcVvMEXVW/xLjS6jy0IgWmHSOy6mwqSL0KrziUw+SwZB/
	6y6b3OYRYYPVGP+Fi4R7C1XgxADlB26sSkgV/EizV3vwrGh1yzxxifJj678MVmc4tN5F9aV0Ly8
	vDJ98dZmiZliUjLkxGw9tfTmaJ0aA89k=
X-Gm-Gg: AZFdTZc05AxvSR9hv2Im5ef8VFxySGSbo4lQOdsqFvdBNDfO+gKldfKHRDE6mZidFnF
	vnj/8gOvJsuHCqVhCmDTHAUpH/9VVbFyjKLUGrkUmUuckMOeqoc4dXXtyhWhRtAZXYHHzkyuHI+
	wZIp98wN34EEhdQU2ZP0aSpZMg//3Uk1DtfGKwDyC46weHNWyZLa0M1lpitBKwiqQj29gm1/mek
	eyCCRNJRzTb3YWXSgnctTZcaJCS1Nm+c16yDghVAFg+1D6nMpu5MImLcHbwtlHz/ISCUilY76Zg
	nLYVe05uAB/Bkox5fHcXK/LpGBd0n6Fd6UNcqr55xdtmifQi7V1S2fVn3HpdcIW91D/0nCqC3ic
	lsTnV55FvVAD7jTNLq7FMwL3SKOjcI4npuHpxTLSj7oyapwwIHo7F8JpOd/WbcPbSVtQJYfdOXu
	Be5FTHu77RQiEYAtXz1ebJ1HqIi/27jL9Rqxux+g==
X-Received: by 2002:a05:6122:894:b0:5f0:4b06:4c5e with SMTP id
 71dfb90a1353d-5f1bf8fd13cmr3530991e0c.0.1797620053689; Fri, 18 Dec 2026
 10:54:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net>
In-Reply-To: <87y09mmz0r.fsf@trenco.lwn.net>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:54:01 +0200
X-Gm-Features: Aa3M54pLp_Vx9GYrBg486JTMEIWCU_0diHrQ8DDsEPyK6hWsF-2QOFJq-v_TjTc
Message-ID: <CAO=70tRTmTPBH7sfQVswsSZfePypZj=4Mq1jKcm5HwP3fOR2yg@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Jon. I missed the sign-off. I'll resend the patch as v2.

=C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a scr=
is:
>
> Daniel <florindanielflorin2020@gmail.com> writes:
>
> > The /proc/meminfo guide gives administrators only the ratio formula
> > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_rati=
o,
> > so that formula yields just the size of swap.
> >
> > Document how vm_commit_limit() adds the fixed allowance to total swap
> > and compare both settings on the same system.
> >
> > I reviewed this change. I found the issue, drafted the
> > patch and commit message, and checked the example.
> > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
>
> You did not provide a Signed-off-by line, though.
>
> jon
