Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796060007;
	b=vBt0zO74ob3f42SXtxlh4skPFAnPMz4oequYOF0O0MyzuEn22JbwS9UflK4BBgm38Xre
	 ptuwjpLsm7mX0YAqw59OjB4rUWE9/CTM26v/orIMOdjHqx4ZKfEpBcMQI+V4P0Cuh3/n+
	 oCSZ4rr3raLmjah4zXfF25BWb1eDRJznYYzY2ND2jkuWAE/OMhgNGh6ooQ553qU8pULx0
	 OGaiwEhTFTRC9eipNxcaZ21qN/+2ZDf78f2eChczydm+fsX9eK1oVIFTLKOrKSIxsa2PB
	 LI4NzRBxViz2VCLqFc9cMnWeiABubv3giLdEhCRKLDwv5K4nS6tX5SE9vt8GZiREbPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B3YCWfxGlcvAX4d5ZXt+I9cwlm88eeuEMMajLfz76o8=;
	b=zcDhOPxDJcd/ZeeEy5gvalv8NQyWkMyvVsOB4ZPTwxbeEicL4wINjezkagVTUH9OLs7k
	 svQuxGkg7oZZg3fb3MTFUftkJXbd9Jyq9VDqUpFXSSZ8OoRLKjLcc62jioTRQxLDprDcz
	 vmSyWv2FNm9neKyBFQ1mleus1wPAurDwZGKfTzJxKPcyHz1Qv+UBkb+BjDKKsw+HxdcqR
	 jLbIz4CKEaNP93osw+r8O42+oHNXMcAOXAQBRo7ZFusYKUSCtxEz9q0wZJfgcGXA5yquB
	 ucoxF1A88TszDfjEKBA87uptUI6d4SYCwBNCSFV4ZbUIjtr7NS5ER20d52cZXcc/V0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+UWBbqO;
	arc=fail smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA50606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA50606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+UWBbqO
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be9601f31so9174452d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:33:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060006; cv=none;
        d=google.com; s=arc-20260327;
        b=G7+dQ9x2+v91KcQS4/Ie2stpQU0cIkJiBFJND5CQWm6QI27pkN4huOT1XwMb6yf9Uw
         qNhUHE8ufrARYzNcA2E8hzm+EsaJADdCnvEo078Hf2gAvc8BvLdZCYNydeoosFDFdjrp
         DxSpePgxTv4bkzuV8xUwPAPwjZB0g3D08Ck6wpxs+oG75PqggrxNzOJutNT2a4HYk2U5
         k9HR5Ld0Yi/4CI4V7sSjtDCjGWk3YcSOKcP0shtBxEqLuzjZuTqYreAX0x2hDr9K3UT7
         0DlUFMkkPDTC1Xh2ds+zWr8JNrcFU27czWCA1FHZO2T5gwI7dFiiCADpOHFlxiwoXUQ+
         vfJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B3YCWfxGlcvAX4d5ZXt+I9cwlm88eeuEMMajLfz76o8=;
        fh=JvGjAdk3CpayOoZCQpd0WJwHLdG5CMqhkPJvVBIVcr0=;
        b=hoy8AJYJj8mxPV4t7vi5z3fYcJ7nRmRLhFDayoUaPDQiQDRIqp/uT+ya6d+Q3OX1De
         IsB7vTSfOy2K33hv5szgTZE/laPOVTU+79B5HxBOhDzXhUvrYyA109alTklviSxnKfrD
         T12ekgQ2Y7vyOwUdNdpP9G341/7LtnhOrehpzLslNRuOSP1dSRHkc26uBmsSqe/KWChz
         bhaMeqhTbZ5DlYUXzFs57KcN+JUIJA50SUlgcHJ2GnJdaCyoCr2ZK95mOoYR7p48cXdx
         zZzZnyOt4wY0/HRnkRZsrJIIiLpqhEP8Ji2Q+5kMQrfni7ZANuIpy01Hxg0P56lCm5RS
         TOkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060006; x=1796664806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3YCWfxGlcvAX4d5ZXt+I9cwlm88eeuEMMajLfz76o8=;
        b=d+UWBbqOswHKCehzjFamcwgD8EKSqb67UCmLM0gSDRe831vX4jz6yoUszyfTYH2IpS
         rq2U1VxuuWnlUYBvEGw29Rq3C1dM9tfJnwX8cpRC0iKX+TSjJUpzoPtsV8Pcf0DuAQlU
         s7FiXdMn3VJ2HAXlVbXSO56tGFFcSh+I1BVJSoc8RzXAyz1T5qs13ipAB8D27ozzR5gV
         1GgZkMXb8a4fkPLLb2tAtxgdmer7APiAQcWOR43yp8CFLYhL95UdiWLnCp6RCzkKf20h
         ti88UuEXdVcwSCfuOAsEFOnAM9tXXdt0pRnoTySJP+03DiDjSv51QpIjvvAVIqr23X0E
         OQnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060006; x=1796664806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3YCWfxGlcvAX4d5ZXt+I9cwlm88eeuEMMajLfz76o8=;
        b=ete75GoiboNC/6vZnOs1BcJwxFWpjxu7A9dFcEfODr5sLPMAEA9KaTRhC7xxTLbDOb
         vBRD8zXStMuQkor3IgjWvqj3x3eLSyKGBMRybbC0CRmiC34LGJfgYnk+GsZ56XJmrKZO
         BKju0E71BEZG/7B42dnf+MC50cJ/clp/09Sr+Z/mRX2qQfzl54Vh/ya9zX1/ZWb1TsTY
         de4aL2x8CATmWyxkssHT1C2zCT1Vs1sewFe9IwukYse2AoLqZSqmM1HcrEtctBKRHqj8
         Ji/1zoPUwdwiXYghW6q0U1gIdXwiJShEY+v1CDGk3VkHbMDAYRWYhwoA/ciJl3J+3lnM
         PUeg==
X-Forwarded-Encrypted: i=1; AL+hErEUQ+BWFHss0tPhsQ5saEvVH73LwKAqDumW5ZJ9LiEP8ZMgRycZbRRVAl+CcPPWwZ2EHOLNyIOBP0s6Wa8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HGk9cPifVOagJwmOU0BQzni2SN+/ECL16Tht7HZJ6k9fb7Nke
	cSqv+7EnxYgsOgwuuuXliKdaf3c6eqXYMe7nxWdtkKDM8ku0obwtPBSnp+B3BjsupztX7tnIH8B
	v2e8dUvxAMEA8L9fOs5lRGlVya86i63I=
X-Gm-Gg: AZFdTZdkbHEH/z7HYOZVPN2Ls1BVEYaiX/CHWUSNIceH9kwcJei+PDFkjILbQQ6Aa1z
	zGOb4jdP+NnFcSNoV9dytj9aHJvFYw/JWgdjen6CJ1jbUMcrBYeOJvZZ38fLLUd6ucm7Gfdn1CS
	hXJZC1W/BxoRW4Ggn7xTHIMom8z1+06hRlvWUcNWIfbimQ5YCED6qqs2xxNhrTTnV3RFixC8hw5
	Nk4O0EqluMVNUXNoUoY/ZcewPlEMIDzISSEFVK+6Nx0bnBDJ6OrwvW2MML9pzp0w2wjhP8uCBxS
	L+hVTIqVR8VMNd6CHBKTUaGWPdi0ZVCg2E2X/qqz1tnK68fpxpM5j9VeW51XRJ6sU5uPp0C4ExD
	e9C6dDJ3VVRToVWwybczGqXjPqy7EuI2CyxCXCaPOnA4UonfXGXEM81BU/kZczQJlFEDVCORMVk
	vV9uuZPYwPy7OMBoCByl79kukvzeklv9btD4sIEO0wEUpRTO72NyfN2D+U5cY=
X-Received: by 2002:a05:690e:144d:b0:67a:8c43:753 with SMTP id
 956f58d0204a3-67df44fba7emr12265349d50.97.1796060006391; Mon, 30 Nov 2026
 09:33:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260820174633.1570398-1-alishmery18@gmail.com>
 <6aa2fe72.eac42b64.1fb192.4ea4@mx.google.com> <CA+YCZ+oe9gDvL1VeeXu-kCe-bZu3nbFUKv9JaUiq0BWvNLe_qw@mail.gmail.com>
In-Reply-To: <CA+YCZ+oe9gDvL1VeeXu-kCe-bZu3nbFUKv9JaUiq0BWvNLe_qw@mail.gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 12:33:14 -0500
X-Gm-Features: Aa3M54p1NsLHSk9l4GE6E_8zj4G6qrq4NVVBBaSOR6jloMxVQpL7OAXxEWNT19s
Message-ID: <CABBYNZ+k3FxfbtbenAt6Nb5m375y0+vhYbZju9YO7kKbwbxC0A@mail.gmail.com>
Subject: Re: Bluetooth: SCO: avoid deadlock in sco_conn_free()
To: Ali Firas <alishmery18@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ali,

On Sun, Nov 29, 2026 at 11:51=E2=80=AFAM Ali Firas <alishmery18@gmail.com> =
wrote:
>
> Hi Luiz, Marcel,
>
> Gentle ping on this patch submitted on August 20.
>
> The Bluetooth CI passed, but I haven't received any review feedback yet.
>
> Is this patch still under consideration, or should I rebase and retest it=
 against the recent SCO lifetime changes?
>
> Thanks,
> Ali Firas
>
> =D9=81=D9=8A =D8=A7=D9=84=D8=AE=D9=85=D9=8A=D8=B3=D8=8C =D9=A1=D9=A0 =D8=
=B3=D8=A8=D8=AA=D9=85=D8=A8=D8=B1 =D9=A2=D9=A0=D9=A2=D9=A6=D8=8C =D9=A1=D9=
=A0:=D9=A0=D9=A1 =D9=85 <bluez.test.bot@gmail.com> =D9=83=D8=AA=D8=A8:
>>
>> This is automated email and please do not reply to this email!
>>
>> Dear submitter,
>>
>> Thank you for submitting the patches to the linux bluetooth mailing list=
.
>> This is a CI test results with your patch series:
>> PW Link:https://patchwork.kernel.org/series/1149255/

Please resend, it is no longer listed in PW.

--=20
Luiz Augusto von Dentz
