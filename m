Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025347;
	b=TYyYdsPTBFKWZhLieqScgKWu7X50X9oJH1jO0yn3AEth5c73KWiObJ2sm+xCdKRJG4tD
	 h/56W+tXNjslQNTUWOPV8OQ8v8dGzW2giWQhgyYSshZanut9fmQfxEIrm62uXioi6VZTe
	 NYI8vjbaN41LGVY7FDNhTfEMy50WOG77MkvHfFABLx3HVcxiSHRFyq07tkqVXsZOkqdKJ
	 6kUsLWubOD6n7lZIQ8EZw3DgW96XnNgbcOGT0yq+HWeFEV196KFuoTGJa49EDP6PMzIwd
	 fciuXlDFuX37EftMDBAwoNzvvJrT9CW4IdO0r2WoI6lRpd6wkdUPDiQcv/H0LzEUoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
	b=DPPvit523ZRJOG7cVSzVexGeRrR1sK64xU3pY4mYqn5dh2+niuilzr3oP7y1U0UaHyMm
	 gJxi22DBhbk4hXIhyN2aTjuKLomW7eGXnXBTwiiy2A0Pw4sXXGLH/EUKHxwjXQl2FctB2
	 FFFN5zBZwqrpoFf4iiBFP3luSMGGwuaAsiAETo/LQIS2BsYwOj8BnrYDFpMUdoGq+XdKo
	 +2E1N62k9xXBLvwUqjPM6Fy7ZNAOkgKF3bnWy4A7KvELAJ4eZ26+q+42HXLhvUKImLObD
	 k/T66H4hnQ2xQV6evJ8TgUwxXSCLBcxLMvhYkLSsjAcPoHWlOt8qjqETE0f7tcAi38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnBvbnOZ;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776DE606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776DE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnBvbnOZ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9495d543c42so125908885a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025345; x=1797630145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
        b=QnBvbnOZ2tW9jhZktSpryZYcFe7G7CerSmK1PoliSeXgGalx0lVIyu4AxO1rYu0yiB
         3nS8qd+lbP3Grc9xX6W10fHKcvAACcxd+TXr9yuW0Csz0gyiSL5nWPThj8YByivDT8ye
         7WLzrDm+4pshRRkfJDCiHI+hCSjZQR4vyY+M3OUrUWOzIuTNGCHD93bBaBllXDK8E/0p
         d/NcxT8UcYL34dnBAWKF1ePdrpgKxdJWJ+fVYPK/h+ATqcFDti3OwOH/BBYSJyyLLTnc
         8nj/be7y+i1eYSHI1lDnNYuXHcEFbgisQtW9Ul3eZTBoui3bR57U7HkT3h6R93U/QzX0
         F6QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025345; x=1797630145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
        b=o093qXl4gm9w78PhQncEVYUikE+H/wi6jQL/uru5eXHbuXXtTH1YlMGJYdYZjZzkHz
         zmKZBPev2uxT5lljC0UgfEhkqco7B23/i8v3dbqc3poIoDjAGOttlVwbQDn3Jc83trw8
         vZGYGDETwQB50uVm0Um3mGHVBLAeMmNnowfq10XYOyD2wtEL/vdrxO6XH7ktamZY5b3k
         4pEKw63tk6blPR4WgpFaC9OSaRCzs5GSMhGGpGAcxW3+De0qgTCsBGJwV6q0s2zEZrPj
         GW2pyrVnsokVfACaaZIuRx4h7IYDVFDGL2rDoT0Xt60GSb1PdFlCjC2qAfQuU/7bEz7t
         KbXw==
X-Forwarded-Encrypted: i=1; AL+hErHXm2inGmbwj9Ni26dItJaANTXXLkU82IMDFcx8vn8O5ED93emCm6QfRyHv8DW3YlxtewtS2vOfNpGirbg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VgfXaWYMn6M2qsxBJKNy0rYBCraAxX1j/RELj+tk4OG9hGMGu
	mQYGq/Mp2fI5OePCUtRFgsuJ4NmvJDb2Sr/ligzidW7CvpnJxWx8JwLy
X-Gm-Gg: AZFdTZflWSo0GmkcimGAo75Yn9BKYpsBpMKSK6n87b3dkgYqp0YnlG3CzpOaAMj5//U
	ZnvCW6jZi0xvklPkILo2KmbFK7nas5JvOvB4uFY24bMtSDlLXVBN80gIxbLVuXwyc04ANohq25A
	4ibeyTcJbGq2J+JUSSjuNY9E+ccfuyt9zNZjMU5CTWYo597BsBpe8SQBkPXRg2Z0ofHH847HYyx
	rIMWL5NIhvYDwJlbIdgnv1qmehKaIMIq3LsYGbHIbwNH/aHQw9A4AHH4u9JU/tLbn9S8IHgfhcR
	QZfYTM3PlXmt+AEPtQblQH3sbRGGDK9q/9KzNhcvsjnrpPzpZz3+RpVKwpCn/5mTpgvKzg5pJQv
	otHTn+VcPINXBGlkvKp2yce9sKYvZg1EIBwx99C7Vo8ZlMbbzFvVcecXGnn9HJvk+a1yYhzNI/U
	vo8E04a/shXvbV2D3/LdtoGqYVIk1Xi37RUQV3K0VzFQ+HD6CgCvWR0yUf+kG9sYRUMSNnQxd2M
	sifE2PK2HyvwDcuAoW33ymWwmVBgkdCrA369hvrXQoYXkiHHSwYHaEzIrKirTe+Mo28uryyMHSJ
	tL7egHcKQ0nlp0oGMRc7IN6kpyB7I5797l4V2lpx6hNjEkJb60nThK1m
X-Received: by 2002:a05:620a:3912:b0:949:7502:69f with SMTP id af79cd13be357-94ae6e8df1cmr606478385a.78.1797025345347;
        Fri, 11 Dec 2026 13:42:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c7bsm325900585a.23.2026.12.11.13.42.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:42:24 -0800 (PST)
Message-ID: <ef787975-fd96-473a-bc7b-a3aacb38000e@gmail.com>
Date: Fri, 11 Dec 2026 13:42:22 -0800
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
