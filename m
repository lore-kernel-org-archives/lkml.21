Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960343;
	b=Gu/tgCgPzoxDeuKV95KM6vUSUeQGZSPpEW69Bn6e+CV78EP/e3lVLffE3DJa7Q1MI7SY
	 gu6jE9KUYMfUwC+NkS71S6dQcrt0J/aHhefGUVPic3cse+98oEeqnaml7SOANupODSWOz
	 XGbrtH1JHKv99N4dApxzVIZ51/GnW3ROJ1nHYlo89qutfVKD4CT0ec/g2VabauEF2vkjL
	 oQzg6WkCQusSz3fEkaH+OTkXhulwl84QMpuNlXEjKAfX/jHXqfE42MLNIzvqo8flBesBP
	 5O5c10He1XGtE3skNBtL65jyJPxliX2RJXe15TrrImQ8TjQhfTRqpdQbnH+fnSA2IsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
	b=ZUfHwQ4Kpj5WGMTh/+U82y8DIgACEAnkY25+/6lMeXO4w5I6hV0u4SCoPdSdz8h31q1s
	 yUTrqtuQH5PouWg+Dbjv1FQQeUjGqG6XxvniRtfP93eJH7HllVdye0czWmnlWGxA5ii4p
	 9M8zruU6d+BKMhblDovLLa5DupdnqJf6b8rwlG1OXOppzu8jvZsmYcjplEbzX8VjL4ZOg
	 XHaYU70joIlOyqSpcNVB1wdUIsYcwA1cRjqOgqrKSN76mTEvaAX9LqjFKL3mLnm/G6O24
	 C64lkXUGJTDggb9jpZvRf7DZMzcyNkxcOBi6paJ+tXe7oG951YMCKsUI8Tn1/SrlKdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=cpRXrvlg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757AF606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=cpRXrvlg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so100817f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796960342; x=1797565142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
        b=cpRXrvlgEOXQtsrTZM2ZYd6m9xbr47sj3mSIRs1VvlZywYxngFsO01eSf/H2y5Y6AS
         WZyn+Xk3agvbuJYkWzY+5IUQGo71JO7voxDTrqasgDOnmI5TCNf5FSrffglp03YHaRb+
         FBWd+nb63DtXUuQObdO3JfJlvWNVWLviE1lAncDMaaj+Z3JTyYZaIqf2FiRm4ARXkwSr
         iOx5XhRNEGQlCRTQpIIwD9J8lLcE8WPf29cdkwATdqAi1U1DF25of7qZ/9U8iY98PPfZ
         aTnUBmcECQdBHbpQackEk8qZL5p0BHmPOhK5q2YNC4S95CIqKhBjLtWd79Je8WrZhzPe
         Y+Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960342; x=1797565142;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
        b=RB3hTcsixLeu2O1fd+OaAG3Zlgk5HSw1ofVBD/5g0aLmbQQInlJ3RSuVpky4Hh13Mz
         z1SDXIRmwy7B2sU0loHa94YxgADkyo3xHaX8C9nTBxebRA5tIyKJBRpWqo97wGWalAgy
         VoBEdKEed0jrY3/3ApV6JzyTF8ZmJkroUJmf7G84cBDrETgAIsUELLiPD+xZ8cRwivKT
         T1/+yH55E15IZ+cznettYZoAmclPWTq+AuRy0hCeD1l9DuwL6L/3sr0SzKlYBXTKsv6X
         FX9Z3Dqs9F/YUxTNAN81Q2mzEqZRcjsTi+gtwbGDjl94zqW8w/0qHgCjbtxZRNBdn3fA
         Yliw==
X-Forwarded-Encrypted: i=1; AL+hErEAlZZSccn4kt4DaRNAd9P/6gPGFaie0NVb16pPrzkj8rbj2IKmHJH2CJLC1Dh9G0Rv5fSdsFZOHsfQd3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSK7ahepDDC2kktdrKQnT9dg6O/7SXt4ej7KtJNmZs3BBWAwkf
	g8id+tc6exvmkbaarcsX70oCzNjL5mNKkjQTff9tck6DjN7NGbkt+rs=
X-Gm-Gg: AZFdTZenACQqIbwhLkkiL5b0NYkkSQHURkgYh3kw+czMMgYaN/LpvR7FQRI7u5jtIw0
	fKIEgV+c78W5J/rSKTP89WBCyzoO7YxI/NHBj95w4lJQFPclCrLR/TlAa+brh7Vqb7MZXqiQzTR
	ZHZhEA9gF6GXVXbWMJz+01rkgHgbhO3XBprfw6XAQYC3fmWI7yE6LTu7yQwnrxZ1Gs7Rk+IPNiX
	Ow4VdMPmlp7ZDLK/vcbLSCTKsqsuEZbepTX3rFyH0vVtzt/YX+RYELCKWXAtCZbmaKDXZnxfd0f
	irWfJfLxYyLMH1o8oOx2veE/Cqwr6n2vFIj8JomYqG5nEbQ7LshMuz+tW/njq2EA5Y9+FXL1+KM
	AQ9yPO7LleSdrxwrl4WDQCywnWmSMEVM+VirUsH37DTyjJNfMfT0UM0f3Ei1koPIXhh0kkL3Ce7
	+i5A9LGVsM6Lga57rquvq7F2sjlzTd+ZrW5OYy8udddLiSTlFqqRACMjhGpW9dJ8BR2oza2JXBv
	qV43Dgy3dhwmOesXpr4K8nvb8qP+k6n19EfNJCnNCDNM69w7thxsL0CSx+hjsoqdvQFQl8xMfW9
	rcGmRE+R9RQXlRYK9thDZgvqTmaueyFFk+AETi+wK4+ATjEPHbDYNnm1fHmcfvNJgtliIZxG2En
	TJcDCdg==
X-Received: by 2002:a05:6000:40c8:b0:48f:bba5:732e with SMTP id ffacd0b85a97d-4e33e59fec6mr1628462f8f.57.1796960341751;
        Thu, 10 Dec 2026 19:39:01 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79946sm2374558f8f.24.2026.12.10.19.39.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 19:39:01 -0800 (PST)
Message-ID: <c9155bc7-6cc1-4ee3-8074-b4c89ef94896@googlemail.com>
Date: Fri, 11 Dec 2026 04:39:00 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.102649807@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:32 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


I don't see the build error in `fs/nfs/nfs4proc.c` that Brett and Miguel reported, but in my .config I have:

CONFIG_NFS_FS=m
CONFIG_NFS_V2=m
CONFIG_NFS_V3=m
CONFIG_NFS_V3_ACL=y
CONFIG_NFS_V4=m
CONFIG_NFS_SWAP=y
CONFIG_NFS_V4_1=y
CONFIG_NFS_V4_2=y

which might explain why I'm not seeing this.


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
