Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796367748;
	b=sd0luRkpP7g+cjpSWGYnsGB+rmw95FFiRC28zIf0FUFLBIPSRsVndadfaor5Q0KAVxTQ
	 AHSp/IdXLt1SL4VLtMHDAziIxVezy6vO7AqOT3d79JBb9iZmdFIH/Y9aWJqQ3r18+zHvp
	 UmyU4YwhYoTqg3L+Av9ITqceuxuh4eHe6dJP6TMGynl8NN63RHJVHpooablT7MROaJrtF
	 FB0QIxE9V+SB+gwPlSCB/72Y5tyHKs22oPzfbliYd2CI6Rb6G2GTaa5rGU+bfYUCY1rWW
	 m/B77RFKWquH8t3J2TTly6NRmjzxJDhewcAJOm7FkTzka0EvIouPgmoPgFFR1rINsXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=osCpiWB37BRo4i1mmPGqhahmWZS395Li00PDQMtiwzE=;
	b=NkZsWYj4VpNClDAGswiox3jRpePMTixv8jzCS7mmPwi++0NJnBnzyP0Zvaal7zuZRZ5l
	 SWrPJZkSW9Y5dsNShaw8DyvwB7KnpdI3scdZO2sTPBFZfHVIWrct5//P5nK4tC5IfHTAa
	 /WC1PJyj1sIeetJaKCoUNz+rjh0kNoXOB9ro+FxLhYDZ6ge4ymtBd8fAq3tYqki18DUte
	 o7fNqODJl/yy95Zm09tMRBOuDq/fJcj/ZX0ZXoJFtzRegeN3ObGwl3UMw1y+yg1IElYIk
	 VL5gbNM4cGcdAHZu5od996dOT7oFfMwK88h/YY8lJh9oi9hlLeVdLHkpm+6HRb1PDtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BLTB4g3k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55182606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55182606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BLTB4g3k
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso280374a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796367747; cv=none;
        d=google.com; s=arc-20260327;
        b=MNQehNONAS8o452LtKLhg+WiiiW0Gj69LiDmuCpRSiQLDlaL0XlNPYlOR8bSplTAXK
         ZOO0crZ6y7x+WTwjcwwjWoZeGJ4rGGq+keYwv/AsKVHjJhB4CE4fbnmSBuwHdOgYXj0M
         CrQhLJdlUeMWQNVgC7koNxKlUYgdNzVilk3kphe5knx3GN6rdEQFThpd2Oic2nBOA5XG
         uDiEupjz1oM8ad/JN0Od127TegCdDTqNlEOs7fNEBYIsa85841dFFJK01ctrHl6uxIul
         Qf/t46ZeepFyMptd44XvHPDtKheA6GfsLQlve5HLpVOpcLQKRraXYeX2t1dvwh0L5l1d
         0JDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=osCpiWB37BRo4i1mmPGqhahmWZS395Li00PDQMtiwzE=;
        fh=8gWbOIQNh4PjvFXtizNLegzYcteCSAjea/OLNThwUhw=;
        b=kMsE7+xq4sq5YBz/aJYEX+Iqd9UNvcnlVJ4GYg1KGPi7qkqlGRr5O7uO8Za9wXDXEs
         fbVx1mbYVfsqXkwhXA4qrGsn1EBjLfHc24GVXs6lLXDkj/tq8ql1AoBTKHXMuCFy5cCo
         5DBF3vf7nOjyxX5b0SSiTyJ0mRp3cZ7qRdFkNBxRrmW5cBnh9cN+bF+bIT6hxXHQdYfw
         WCmvfhtLZpewlDO9YOqVqo99+85XO0LOPuqo4tBHq7GRPc2SqkFzxql9BBbJJrpjvvdQ
         Hzcq8U174UuEOndU9XMsYwhKEYsiAD9/973JF9P92csCUfH5mcJG+6F0uo806eRRQCgd
         wdww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367747; x=1796972547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=osCpiWB37BRo4i1mmPGqhahmWZS395Li00PDQMtiwzE=;
        b=BLTB4g3k3vAmTOIxJy0AD3QQtmetOeQdOf00QIbpD55j0V1B9nzgxry+LCtD4htopL
         4IVO9Q12rWzPc8S821egJMsrHsvE/9HXOQyKi7hm/jfjerDCatQgtaLdlLXdJ5C/DfCu
         zhcSKXTtgAzjkcGiyAy910nBrBZxdUWPOGkc8ogSBqjf9gmzLN/f86j25r2wkomVZyLa
         /83CLyajSCf2T1LrnLD94J1QDzuNwBDC0jS57Pf+3EjxIndIL7s/wg1jRwIJ3CwaIwPL
         dZJyQDHJ4MBMcMW+GjCUTzx8sbI1tw8Nd3Fvc6DalJDnQ7YZ1rwKVo0hjiE6p7vUEW5Y
         gf1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367747; x=1796972547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=osCpiWB37BRo4i1mmPGqhahmWZS395Li00PDQMtiwzE=;
        b=TKp5BbwsliK5W77oGSTSXzwfKAXzmXCStojXQ1VAeq76dKlnWnc3D4h/S6CMvUAiMy
         iZlu36jwTbNZlnKuR+f2BtpABtFgBjNZDd/ZaicddTeIxHsyfs559nDqdbbw763d/7B2
         oCvP0p2ktYyGY8UtyN2uW/YLwFbMmdtx50x3KGY8at9bHPEcXmE7cEsxeXbNTWQ+C4GS
         4rfJ2tub/tTfU5tFFjJ0EcKuQmL9hzlwudgoDvjN0izd9f44qhX6PRiAij1kG4i5WZ1A
         cSttZzBY9hiUFwqd3Q9jrL4XxQvxU+fGufRxV+bKOaSa9FZXFR6HBp+sgSoVE6aCf1x5
         S93A==
X-Forwarded-Encrypted: i=1; AL+hErEUFrRKAlVia6PYoP1YwkjtOeGShrQDP+CbURTmPDmCxQLmiCYPhxFb3PjULyIPHaDQ4fH8mFdZi6NvmPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+O7DgbuMYb8ckQsR06H6Vd+tUFtNFQOppHod+RKMG7s90O9V/G
	s9fCTQav0ML/ZHtMCsu02aSmI9l0D4bRyUT8qppD0jvb1tL/Twa9vwqPpfMUdKutEI3mc8HRZ57
	yUGFZ0Shc+MdFhq+8MbRBqSTVsBmUTcKxkkbC2VFf6g==
X-Gm-Gg: AZFdTZeinWchJVgFZS+PTOV7YUNps6y7l0trjCDi+6DTozlyOfFZExfY4bksCcmcFty
	1tFAdMAdmNEIfBoh5ubwcLxhShUm8fSbeWCK+fmojhkpvy/u4prhX16kLe/K0f/iat+MLWvYk0m
	+vKzXYEyRbQDN0xLJZ8MlaK94iKxVGBtWqouLcIaA4TNfKe60injGkxISI2jBeq1BK9CBKeA1fb
	CgogCxL6qGr5Ukjo9l+RtOzOQWWkdJ56/bRdGS8w8+8MyqW6eJpkF/8FL60Kj8pkvpb4O/od+qT
	KRwYA/NWo1vi2E8K/gjfaNxwIPCCso0ENDq/JK2JakmIXpav89nYiAMDMImTLxhYknfjZ+hpuWu
	dI00Sg/yKqQcGn8ICQ41x1xMIgaN5Xts7iskG2vocU3P5E7/udY1LVkLke+GVctFqiQGlnse576
	Vr5KLbs/M1dkWGNfTSfJSG38ogDlOo9Sw2YzL+x5scrQ+BfFrmTxuW
X-Received: by 2002:a05:6820:616:b0:71a:ee31:7b87 with SMTP id
 006d021491bc7-71bf2086d6dmr910054eaf.32.1796367747240; Thu, 03 Dec 2026
 23:02:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115103845.56074-1-dennylin0707@gmail.com>
In-Reply-To: <20261115103845.56074-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:02:16 -0800
X-Gm-Features: Aa3M54rGUcyKF_jDN5C8paRVObz9PRK7-DLRPKGHWDebrSzFtoKn66zJRys_MZM
Message-ID: <CAGEkeHcXi5aHbn-YD45mRbej3uzfu9x_QOHidQDz83kV9P00Bg@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: disable the 'ads' mount option by default
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Cl=C3=A9ment_Smagghe?= <cle.smagghe@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 2:38 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Since commit be310476e886 ("fs/ntfs3: Add basic support for alternative
> data streams") the 'ads' mount option is enabled by default, and
> ntfs_nls_to_utf16() treats a ':' inside a name as the start of a stream
> name. Existing files and directories whose names contain ':' are still
> listed by readdir but can no longer be looked up, and such names can no
> longer be created.
>
> Make 'ads' opt-in, so that volumes mounted without it behave as before.

Gentle ping. Cl=C3=A9ment confirmed the fix in the regression thread:
https://lore.kernel.org/all/CAJ6F8CF5FF6-+Z6tOA7Gz=3Dm_Cvxz-n7G=3DbqVY5H+fB=
CV3kbo_Q@mail.gmail.com/

Tested-by: Cl=C3=A9ment Smagghe <cle.smagghe@gmail.com>

Could this be picked up?

Thanks,
Hungyu
