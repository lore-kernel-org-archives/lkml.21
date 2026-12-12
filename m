Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797036267;
	b=mrpJmUSneijtlKhSQaPDYkhO6t6h9Xi5ynbS+RfVTegct0Iv7ghLnq+hOFEmLia2bCos
	 wu0uK8S2fXwzOW+TAkuUl77uA4GncE3dwYX+fmaMl+aIwFQkha7j9LzdL9kSTJ8OcRA2/
	 n0UAOpMQXMiIoHsu+fONYGSmNLjI1rovMCjxv4cTxzhMVBCQPx4d2nCRS3/Q+A959KKjR
	 g8g7qPZTnpsNRFPS5OkS2BIUOkyvdffRgCngA8LUo02kRUp6wHgZFFZ/2V/wQN2lp5fE5
	 yXbeE/uJ78NCmf0J9rigIEw0/y8XYN6bXe2ogrBxKHJZ6kukHaFfzrTfdxHpRqvoE5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
	b=KdpuB2T6j1XFuB80ubxEkBtodYAq2WSyzwIng9+hOrQz6yHNjNQKAHRYCXQB/L2BvLO6
	 R+qBApzneb2hXhKwEpOR7jdIQtyRK/IWQTyVAr8Y94ntSXuHI917GPwcad8/nH4RTDZSF
	 gg/geTkxOf7/d9aaz/XmxvqO79CqUXrLdsU5zFV4s26ZcB4GYtj2BpDAyf+IKMewAGB9o
	 3Gt6ZXFcn9gCV6JkzGsLJvwU6L8IVPoPuWPam3bPsHdKAR7/7d3sHTWHRyF7esaSmsSYc
	 TPpC2DG3mOk6cUFj9DqxC59mxmRIspMRHKjUrq6UwR+BV6tAZCQyrHf2yYAOopfX03g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmiaXcL6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAC1606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmiaXcL6
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso705660a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797036266; cv=none;
        d=google.com; s=arc-20260327;
        b=mM6TycHsuAoG8reHcLESVOdi7Kl7o9N5xeHIZBXLSsflwnTnrUrDMujg3Mpw3WK2vd
         cwW8gWE6j/8BWU0cvFXbuTGmWcdc9sgop12OlCfS/NywZjkpuAdgoXFwSosQTBbib+wt
         mQbbb+w0UHPtJ1CzBQ1m0HmFr9z9gLU0jLcdaZPx00KXSFoYnS5f/v0uGj5h78TMw80S
         nHdJ7du7vW3LM5GekZBw0qjOl90D3GCxoJTkQZtYb56qRqDhLdXzE7pM2kZ/GDwdTfik
         7o75PohxDDuM35eqNtE+Deoz+5ze7Y2U+J7zBlkU1sNsABp+sBzjCPJism5H4rvvNyMP
         l2WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        fh=nPz/QAAMti4g/g5CJh7UKam0CaZ5WBSDxJSMrH6NuRQ=;
        b=b9uFMV2eo0U8mGpfui0sM7Beki9Pqr4dUZuwS2RdQOX5tn8aOuelNaMOVwOPBIunj3
         5CnR/e4P37asJDlzKYns5xjExTzyD25/VIjfCJNoT4iZHmANQ1RmERvcowUbnViMk1yO
         /Yxbx2CgIuekRcscRV1adtd2Wehmt9jEj9rFk1TT/dfOQkN0ZfzGxt7LSLW2Wry7lJHE
         QUzfe2dKX/+dLnXVvUUT7cm2lPAfv+6V3jYMVD2kpudSk99QShFgR+bkQXut1H7ZCeTX
         sMbdf90z/rSK/89A4gsR41o/Y/uWzk8rd3X6dpwoky2yEXetNUlaPqbnTrD5WdvnCjO0
         IDkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036266; x=1797641066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        b=YmiaXcL63yAUF/Vio4/UUNiDFERg2TM9wZKRriJ7RctMgaatxDE5PCvA388HLT+a7s
         bVmHX7QKvwoK+Gv2oDItHHTbC2V7gmHYD9jliMNJr4n/mqrB1q3Snk8V+G119ykfxBRT
         yhJcZ3qv6xNlfQW/RNNvqvICRQEXdpCFwYJCGd5820GcNY1kBndzwddAG5Dww7PCyBdc
         70Ic22x63dotCNrrsY1WlDCwmMXHle2Fidw4eI3OUF9D7tM0JrcKWdq3Yy6hrAVTRSAI
         dLdUhNWg8HDfzn6O/+u0IG3Lp0+u2Tta0xGqXTBFrQjtanDWUVww2pfT2ZfizoEC2aGD
         K6jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036266; x=1797641066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ggRggF9NL/IpuZvMQQyuWB6GD6O1TSS6utObhC/qj2M=;
        b=oVt/ymAhmAMkppt8DbO/AJV/rjsolm8f5rtR7JhckQ4rEDkwgy38rhcZWDQFgpGcj8
         3cDhJBkSeUT62QkqYM+pA2xtvdPi6t9V8ehmENoeN1jWcE0VDIPzIGhv9c3tvIYzcdCr
         XrZ5Zgqd6IKSQuBSGHWmiuqWoK9nSd1gzjk8Bgz+nJCsREMQeZ1guAHmG1s+9gCevf3L
         Lrje+FhXHrzN2UEmEViKRxeOMX6b+U0hpaHtrUFZiyCEMsvqGXi1EuCzAHc8r5B4/mus
         gPDxfLcmorGbfDVr6xTb3qQh+5w8obyDVZd0c81VyKCrhZJXdOMw1CWjSJYys0fPhXiI
         Yl+g==
X-Forwarded-Encrypted: i=1; AL+hErGKxLp0tIFpwCM3zF1uqwKNM8LS6ymqmEvquLKO0gNMOcVSVxu2u2T3JxOowcFPsWPo3UdsIOSPiYGRUks=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PPSzPG9YLH4kHtghjhBsGM5FpoDDJJafQmEW+Fx395gCAyH5e
	erVxV7db0t7G6S7QdF9PJQfhKo8CC+8xMDzvUc/b2sXJXUlTe6j9p0+MabFCmCF+pEPvlgekPsV
	EI4RfHbD6zPN4KvBYnZQGpCDj8A/okSI=
X-Gm-Gg: AZFdTZcZ3aHR5remK9GexGOPzyDtyML2Q8/B4GG9LG0Oj6Ujrtn9y24yDaSCPqsTrqb
	9cutQv37REF68IsbB9lbO1cqtiDtRKerTjoZJE1jPdMOAssV/2i2Ri7tAZ0gGlw8HI71BwG+IY6
	0FDpaJaPhC/tJrACoY8ruGvnchqErYEbxZW+lG3DTleRgTRmGgvLGTEPnSX/WSQYLF/9P6ABJa2
	YzyuLESkIjfO0lMkPuadVGBVeihG3FB5Mrpv241XrupyHW+zcrZzznaa3hPsSw4W5u3PJBDp+Kz
	sQgwlZHtbmwe/g/MCFbHz6dRrlBhoP/3yBCu1JPym2M8psEKLyZekorsdfqi0IErgC8/yliRkkj
	7of6tTd636ac5lGrj25qC8fiFwQHwwrjIRTTYhdCAcxsFe1YFJU82uEK03yFAOeQhj6dmEwRgWS
	ib0Lw4yjoXdoKQ
X-Received: by 2002:a05:6a20:4305:b0:3e2:7c10:d482 with SMTP id
 adf61e73a8af0-41f310801a9mr4735323637.16.1797036266435; Fri, 11 Dec 2026
 16:44:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261012100816.331033-1-pmazzini@gmail.com> <20261012100816.331033-8-pmazzini@gmail.com>
 <axyQiPfPj8tBwPPU@zenone.zhora.eu>
In-Reply-To: <axyQiPfPj8tBwPPU@zenone.zhora.eu>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sat, 12 Dec 2026 00:44:18 +0000
X-Gm-Features: Aa3M54pqWbgDnRp0lGnRzDfCc6Pu5PtUmqomHV0xkrRmUtSH0l5bKNlRmlAmcu4
Message-ID: <CAAxh=jt-0NguWrP66Vm_Xxk9fR9COp7x-e8U+JsKfyEt+vVQBA@mail.gmail.com>
Subject: Re: [PATCH v4 07/11] dt-bindings: i2c: mv64xxx: add Allwinner B288
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, Gregory CLEMENT <gregory.clement@bootlin.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andi,

On Sat, Dec 12, 2026 at 01:09:05AM +0100, Andi Shyti wrote:
> pushed to i2c/i2c.

Thanks!

> What's happening with the rest of the patches?

The pin controller needed a pinctrl fix, which Linus applied this week:

https://lore.kernel.org/all/20261210182619.377618-1-pmazzini@gmail.com/

I'll send v6 with the rest after 7.5-rc1.

Pablo

On Sat, Dec 12, 2026 at 12:09=E2=80=AFAM Andi Shyti <andi.shyti@kernel.org>=
 wrote:
>
> Hi Pablo,
>
> On Mon, Oct 12, 2026 at 11:08:12AM +0100, Pablo Mazzini wrote:
> > The B288 controller follows the existing Allwinner variant.
> >
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> > Acked-by: Andi Shyti <andi.shyti@kernel.org>
> > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>
> pushed to i2c/i2c.
>
> What's happening with the rest of the patches?
>
> Andi
