Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966142;
	b=HHkEHbcOvWPl1CAeQ+32e1p3ppceHXxEW34pjATojeTFdjpE8tGCGxbIrYSAR5pgroao
	 oKpPaadvi8a6tneP6NtbUoxnGsDO8F8ZQPVel204RJVSwfmw0paeOWXjD09susIldlm3x
	 bJWsHlaRtd4Zd/FOlebrP7eVPjPY1KUn8074LAduNIKOAyMlNzhr0A5/WPlMZX7T+Ekna
	 88gIBf5dYpJva1FgwK08NKG7O27dmeWMAueWOxa1Hi2vTBkQRsSgkJ2ceSMoB2ZthPBCh
	 e4CBYWuiw13KDYGViwD/iVPJ3gGUxiNyae7TcFOAGeoO9UaHRY86/+//9x92AlWW7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
	b=AjdyCdn5uSQli2e6l0pB7ntTN8XQFP33APWBR2Z7hQLqX+KuW3XeT77Dp1CjtE1xwA0g
	 elITN++x6u6I6fe0d1KZnOea7v26TMn7BXaPCcQeiDRwVCh+FOfazB5uz3l9AkL5/ptsX
	 ii/at+nuBVdlmzgG7vC8gt6Cm6TicXGZQjDoYxunIf5Te1M2w4vOcV5suAixlR0in1KYK
	 Gf8WFWJTVlY9w1WXeK7BbdXzSl2Z2dTvxioT8ZGgGmGq9pGQRy1J0HzJLcn2m0zMdRio/
	 K84SpEOIQdb8b8nIQgKgI7vn0Yu2CQifVzHP4u7RJj2b/QhjIamXoOUDuuFUmaiCEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IVJY9Flo;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF94E606A686
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF94E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IVJY9Flo
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so8669425e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966140; x=1798570940; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=IVJY9FlopDQcQIN4uesFkqDsHRSCPXXXZMGrx19T5ifsRMqMoyF5oyJKeT5MUG62SP
         8suIqpkh9k6xPE6Khy8OMaUq6uGTfFGnU04z1nUFQ0iZ9MyEy7CBgmPZryM9/Ernhto2
         8SukInaw1bsBJyGeI1J2q7x82RZ12TywqPyTA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966140; x=1798570940;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=LoQ9kY5Qo5V/YDZ/+ldqyp55gMqPYiCY5Y60G/pSMoPTIpwwyVQTaaKrjC1tJPZjF4
         J3b5WP8NmX8kJANDl2zMdusqsZ+TC6WQbbqJqPenlySZfbakCVVZhO+ssH0fpS0tK8bO
         8g8gZzgxV47cSFPjHUeM/iWw8fyZdalT29rHMQmOoPb6Siu0Ix43J4R9ujtpprutpzcu
         ynIVyTTd3MYuFMrnxIXLrvdl8nwTt+J5ByWsp7yOFNLAocTYH7p5Cdm+3Fn3Q28WIPz2
         WooshUI22kxNTSK3k8Zcxr/cRio9suTZ+vZbPlpobAbha5WTzIaBjnOhSyovMcZRnhqE
         9Pkw==
X-Forwarded-Encrypted: i=1; AL+hErFCGQJswbZXUNEhaAWsjK4fE273GhxiDgZ7+QqqoOtdZm2GXK9k91BqBj/fTNUPJKXXDOOFjiv2A87ALgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdEFGPYgR4ek8aqud8n/FCNQhws0UhI4bR7WM/lbDyQTCJVWKM
	d+s9MkskQyPAA/AQqNhvPT3YEqIxTte3/i6aA4xp3TSHkM12i3ohQNunvbKb7w+aTjY=
X-Gm-Gg: AZFdTZe5y0rCYMTrihnWk3sFGeGvJRSb9dDfw0cNcMVnpzcG89Horo48q783TFT3pee
	jhz4/HtMdfXFUaOJAwLwXqSD+caDE3jbsaAcDMCKXibOcm1z/5PrgQwB7CpP2RMruqi5SHqMRfv
	KsyAQR9eqUXi406+6l07f3rDGc1R4xiwKu0swLnH15qyXm0CpkUJiddgaiHZbg2CtFlJh0C/5cS
	licmKy5F8xa4zRM2unOYf7FOWLm6G53Q4ZpgnJT/LnURPmi0y1Nj3mKnClqka6fP5p6cBn0Lh/H
	Ms4BV3vvgeSoDQroU9JVJZQ7s4is66N3YiTAF8Aa8Eutt0SjyPM9tLrP0KVLqIsOD/dx5C7Cs5K
	2gqE96rc/T5V8vMTceheINRKTWSp0Jl0WeiiIm0A4du4nR4I+kwYbaKSfEemO+l8v6rCHmM6ILx
	QnQFIvJuFjR63I7Q/AMEGgZkfRjZ/uwhEXM+OltN3sHEJeHQT82CqXArhNtw8lw19mMhwy1l+3V
	ZgQh82SvL6XHGiu5yzx31czamE3DXWGu3FSUA2qreOvxvV5Xmmw+B8t7psNzcBTVcPeKPePi1+S
	12IdWAmHyyXm82uNcP6jbFFt+dc5JmCEZh8o+s3Hpomii5g+3ArQYvB0UT5N021hsHhV2WfMMhq
	GQlbmkEmjihWF6zUZ+7/cHlWEoJrfJoUoBg/2V9BIT4jA5VuDt1qKLMiSUtdjMa3WzjxU1C2cFY
	IlUS7gIFz62I0qB7YvX+qNn4E4HYIdmnBTwtAfctLpHY9pcwcREYg1hAjVd2UsNsILOR8uXJe5M
	F76iyC2/+fQ
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58192185e9.13.1797966140419;
        Tue, 22 Dec 2026 11:02:20 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21550164f8f.38.2026.12.22.11.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:19 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:17 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <ayrJOT_-Dg1dhoeH@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.13591868302091065676.b4-review@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894484.2551658.13591868302091065676.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Sounds like we are spilling some implementation details, perhaps:

Thanks! That certainly reads better.

>We also have: early_init_dt_check_kho() and add_kho() that can fail and
>leave state as "none", we should add a helper to set failed states there
>as well.

Good catch, I missed those. I'll add a helper for them in v4.

>I would call from kho_init().

Sounds good, I guess then it will nevertheless have to go before the
kho_enable check, since kho/incoming/ should still report the handover when
this kernel has KHO disabled, but that should work fine.

Thanks!

Chris
