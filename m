Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775806;
	b=gp6Pe62PncYFKgj3129IneidIZ1oX237EfbGoAS4sr5TlXIGUtf8ARF7kkJ1T2eyXIMh
	 IqGA7Vyi8s1qFaPU4oVm14fIQ7ciue52HEMGPYAEZp8lR+HJCbgOF/1CDYO5LMBAYBle7
	 k5OWFcVG4m+V/W6QMB4DPfd8kSqFpQv7V48ZgEjmgwQEQZr4EeXhaC6ba4qqQLJWVfMFI
	 UhrLSaW1o6jpjbixA13AAN+5VLg4D8wAAk/ogq3D6VAFHVROt+msnB1knkuI9WJOlAj+r
	 LzJByDve5QLnh0Yfe+qNU1WFmqy5vQxJzLyYOIj5kgKq05te61YYnqVsWzy49NvuJvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775806;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=wXQfVzO76aAKATzDnA1VqwZ+0B2WWnuMovQK3zDI29M=;
	b=vpGM3mPOWEOoN00ebtC02lD8fvZI7AlXa0ARqYYC3qbmMk8HdiEv8n5wnDz7IGMiYkbL
	 L/twNhYw9df0VybAIdreDa/XwwHgTojhVJUHPYAa+hVvvEb2mPpe0WNP/ko6voGvSQ8sW
	 +WUAmuEUalbdXl504O2oLeDgIiTCzvoF0cEahHe93eeUzQnU7dkiW+biQkauKhqzycrJt
	 GqRBd8YjOYH6eMKbhQ3rFAjxZ8/OyxfHdhrXGz9bUbGsqONzFtB9jla4fbADdDgmj23oa
	 inVwBIFESlnUwC6/EfHyZiQ/91Bo+UvC4jnm9968XO8Z7wFkHN5uFsM1Fbo9AFyMbnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=JompFHhS;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D15F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D15F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=JompFHhS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797775776;
	bh=wXQfVzO76aAKATzDnA1VqwZ+0B2WWnuMovQK3zDI29M=;
	h=Mime-Version:Subject:From:Date:Message-Id:To;
	b=JompFHhSdvucMPcfNtHuW5JSe7PU5n0S/TljFzs600NbHc1gPMH/0o6iuKgYxhicd
	 nMWgukc3/qhtCXoPAo+vXXB57gLkXWofWRjIlROzvPz/2yuQzmfn1vbcwbleYmNZpH
	 qdtj5ACpwXwLf8TyaBoTegEvAE1x82CW2QsttiAk=
X-QQ-mid: zesmtpgz6t1797775772tef6d9f83
X-QQ-Originating-IP: suRt0nUZJlJ3X3gxH4VvNuYf3TUKQj564eGEe7eeSFc=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 20 Dec 2026 22:09:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1433125459466163016
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [BUG] orangefs: slab-out-of-bounds read in debug_string_to_mask()
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
In-Reply-To: <CAOg9mSQ7PUbOnDi9S7R0yUcuiTnXBiEgXMo-8TBVvnTg_7SP0A@mail.gmail.com>
Date: Sun, 20 Dec 2026 22:09:20 +0800
Cc: devel@lists.orangefs.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <0E0BD594-F91A-4FB0-91A1-C67B32E7FA91@m.fudan.edu.cn>
References: <72E52CB0-6860-424B-9DEE-23BA39235F2B@m.fudan.edu.cn>
 <CAOg9mSQ7PUbOnDi9S7R0yUcuiTnXBiEgXMo-8TBVvnTg_7SP0A@mail.gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: NYI3D8Z/EaQc5U1ia9Iy7Qdy/j0tySmU5v0RyPxqQoi83ktRoYkqxMhw
	mnoj0U5uaKMgPPq3NzbS7zFD7JLKj637pG1xgvI8pZTg6jCDgW8iQm6CfVen/3ewqYgddio
	tW6sYTjdGaUITj+NsBXDtgmBFnngQ8jQNXZQw0JH1v3IylAD4dBvvN/+tpmLA0LO7mbmPwc
	6BMNtK2aE6xeAzFg4hQ9EITuMQSHqlzzrU4zOSFQnqXdjAOyC3C4N+RA5hAIgnDXa/jyrvc
	+cv2QGEYqf7yu1slvrhtry7f8PhpOH0RhWGKK03vonMNqqBEzjlX9dAbzsEf31PcNffYhN3
	ZGNH8h8B0AIHH4+8St8ie9KzHod7B+EG5ig+3vDyzZsQWgFciqRwKY54iH8MPWS78O76D+k
	PWBMqj2nO+6qpNPzxs0+WV2Nj39qgTX8svdXM3XmE7blLSCUkhDcgs+2acS0DKRWDJ56su0
	Hb29r2dFa4Jo3FyOuJoqpwoUs1p/GzhQxJY72+t28/zL3eBOZzMvtr7BKrUaddpdz/5+bDY
	rZQ3yOSHqlXoVURAxCMy8Xa+By+liyT7bgxkE4Es9HlCBpjDSLQh0Tf8Tw7zTA/0zN19yvd
	90UHU12Bk9HQGt547AJAJkj/ja5H5pzwljn+txRAkJAj6WJOecqSgjJ1yR6jOQ6tnfTkotl
	p5gE7CvPiwJo1UKA7zT0B9Abhn+RApvSbqeWXMEfMwrQJebbh48X0cX3egdGvZiDt9ty9uK
	838IcuPiO5eKCLis/HS6R6Z8aRXS0idpXMtcVIGJHj79IDuY32Jr0JQUEn/V+zI/ELsDb8Q
	OS0EVRwhLmI09WVM3amQVjsbUk6vGlibIBD8DT7BpCbgnj4kOhHH4mcqps0k/6V5omHAtOl
	XRK34aYH5ZFQuExnDg3Aj9eyGfJNZeonJu2uSbYeq8o3cH9kDthvZji1q93GGO50Q0jtwen
	3BBG3rTTHbjqKqaDxUvpocgzOuSbnCZkuc2TGt+JoTjDxEE/PbhTvGcW357rn1HQP5nH3dI
	ScoNCx+PpEDIRRFTKBvM0jR8kMJKap7znsGHjyzg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

> Thanks for the bug report. I have generated
> a patch and have added it to my
> linux next and added you with "reported-by"=E2=80=A6


Hi Mike,

Thanks for the quick fix!=20

Best,
Kun

