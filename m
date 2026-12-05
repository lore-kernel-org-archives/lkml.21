Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496443;
	b=i/ESO/SXBVap26wd10gYUSsR+fk9CIuLn2DeFc9DHWMLEMLVCS59Kfbqz/QjI3zQ8IS9
	 C9NJL+A2CzMz2A0Xm0pdhUcwrCy7TIztmTAPbHEq9XoU1YxUuHqDrIazyXQWHWaIHNs7S
	 CtrqbTK3gGoVocj18qw+2OoOL44e0Dj7RtPz8EbeomQXighSgYYitDXR9CEuTyNikqzoS
	 7pLNZEZHwXMTdK5YOEUS1o7RuRPdyGs49d3cNWQGoefFKJ7Bp9B5w9zS8uFKnFLnloGvG
	 nwAfyrp90vSYYWUON4d8eod57y96irBd35/Yrj795CgvKXGI3mLpjgyn8WFK/wXic4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496443;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=r1VWOO9C+RqIb2YEX81I1SeuUzLr8/9GlX+d3lGC9u8=;
	b=KtfsYVkR/c9fnyhzbdoFsF71wRyqS9K5ZUIT8dstQvaKCdieNdqcq15ekx2Nx1n7NCHc
	 EfHirTK00q3gw1sqo3+R2r6dyexNn9+G8Z0nAOfQKKJTvyKl41N4WCgDP2ot5P1jc889i
	 v+mimKWRnHy4WrdgGcj7cSpE/+uFw14TuCRKMrrNgDxBzsABBrhzMg22vmidfkIaFniXK
	 NOjDjRXdMft+TgD5+mcfLU8/raLUJS9sX3qE7SDxyQh+R2ZFwrg4wSXFUX5A5IZv9VNBW
	 oF3EwnfSxd5XtmNshIz9CNW9gP8BtWGi9Vf54a9BrqvBvZhPY2q727nKC8VLx/Zthaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=XcaL1H5V;
	arc=none smtp.remote-ip=212.227.126.134
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81788606A682
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 18:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81788606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=XcaL1H5V
DKIM2-Signature:  i=1; m=1; t=1796496440;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:c4oVBvsLjHSD2AzpDo+JGNqCTsgY
   +9SPoKww7dA1NNTPNuN6umo0U1psNEk1gd8VWfYj0vWcfgYietMObrixu6FZnNJJkGCe2OAiXqU
   Iz+eBrVmcWdyMZS1G+wtUG1EY+pKNA6Ai6O3RUr83xWx9tez9xYaDZ9ur3K5IPy2p6lYXeWdXdU
   lkzy2wt2YoaLz7+mD/npvM5uHubgO80RT95RoMd8JkdC+pX29WreA7zHOI8SWBfAcCP9/JAap5f
   y45u/gCrevEUoteeOGMcrHuFU49UAncqtlS6s3WWaLNvtwm7Vx6vsQ+yPqmn68xVUYvDtngYIhh
   D4zzKU51A/2FfA==;
Message-Instance:  m=1;
 h=sha256:
   Iazgp/YZmzIk5kGRlrMRK7vRhD7t7F9yWCL2f9cCjYk=:
   jIawgaQeeD51Pj1yH6MR/Mar/OklH0Wj3kBth2yyrB4=,
  sha512:
   ThSUcKW8UKLQQWYjBn7ITFQoe8wmC4kkvfQaycCvm6sME1V7iULqVyVg4mppTWOwmwz+Rv1WlxkQI/tH5b7jUA==:
   jyu9egwbSaqVMgJCKJo/AfnpnUcTRKDeYZiMrsnAyNbEVwr25tuCDIfD3zt+o4Nqbu/cjWBxYDr5NE3A+h9LzQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1796496419; x=1797101219;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=r1VWOO9C+RqIb2YEX81I1SeuUzLr8/9GlX+d3lGC9u8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=XcaL1H5VFQIl6qCjkWxh0ZllqCetP9xE+5DLJSijbZ6h68Uikmp90yxfgsMnjiBe
	 U0h6V651QWldaAPX5bSqtYcmma7AtLZV7Y7LqLcfFG6M0nRTdkzdUxqAVlyZV3e+B
	 ntohmHUdsR+ggy3is7baia7er4uqet4Osdn4PpSkNAKtAWP/QK94BEbuajdytY/fk
	 WBHhCAq5jtqLJPyToMuQr16rx9/1GKfe1/YD0MAjKHkSqW2/2l/s7nDGQIDdlybbI
	 Pn9eEJLJDFmWLQZPOJQVbbAVRa0pczMO+B6tsWn8Pff3PyA2QmqkevqC/lA4F6Y3H
	 8D046e/RUTjCU2SKKg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1MBBCI-1xkO6P2mEQ-002B4q; Sat, 05
 Dec 2026 19:46:59 +0100
Message-ID: <e6fb09e3-ade3-435f-80e3-41381030e9a1@oldschoolsolutions.biz>
Date: Sat, 5 Dec 2026 19:46:57 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/3] Lenovo ThinkPad X13s embedded controller support
To: Alex Robinson <alex@ironrobin.net>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Steev Klimaszewski <threeway@gmail.com>,
 platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261010145519.8370-1-alex@ironrobin.net>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <20261010145519.8370-1-alex@ironrobin.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:kqN3LA9NF/oOsDubKINdZX4pvM2lwNhyXy7qn+HY7bT28vuzz4w
 5oE1FJ7+ap6I8MFSNbzZfBOQiHCGRoDyQVyiD/wpdpFO4iJVAzXC/2suyXclbYWAK38rSlZ
 OIqDrhJVgtNCW1967dQ8WtdK+Om1vcomOEeGJyXjvbm3V0EUhN6OiVFRfF7kdUjn7kid/jd
 Fm7zWf8X95xZjUVch7qpw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:2Ec98qF+2Js=;gUHI/SStTsvqxod1aatZpgEgdkE
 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

Hi Alex,

thank you for this effort.

On 10.10.26 16:55, Alex Robinson wrote:
> Add Device Tree support for the ThinkPad X13s embedded controller,
> providing keyboard-backlight control and firmware-driven brightness
> notifications. Its event, backlight and power-management interfaces
> differ from the T14s EC and require a separate driver.
>
> EC wakeup remains disabled by default because lid closure can trigger
> an unwanted wakeup and no selective event mask is known. Other EC event
> mappings remain outside the scope of this series.
[...]
> Alex Robinson (3):
>    dt-bindings: embedded-controller: Add Lenovo ThinkPad X13s EC
>    platform: arm64: Add Lenovo ThinkPad X13s EC driver
>    arm64: dts: qcom: sc8280xp-x13s: Add embedded controller
>
> base-commit: 93f51579e7df248780214094418f205253383cc5
I added the series onto my LLM-assisted experiment [1] on bringing down=20
sc8280xp sleep power draw, and it works well. It about halves the power=20
consumption from 1.78W to 0.89W which is good. I haven't seen other=20
negative effects on the Fn key, other than that Fn key lock actually=20
does that (function keys first), which is sorta the other way round on=20
X1 laptops. But since Fn and Ctrl are switched on the X13s, too, thats=20
only fair.

[1]:=20
https://github.com/jglathe/linux_ms_dev_kit/tree/jg/sc8280xp_sleep_clean

Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

with best regards

Jens

