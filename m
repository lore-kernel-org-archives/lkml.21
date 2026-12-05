Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466947;
	b=RwNhDe+zLmlHxTD7eNVooux+XJ/XzpC/wMhU2xMxAmN3+BD7TO8/4+CAnLVKCXUA/nGR
	 45Id8JLWiF1FSCzE2iQUSjI/++5e0NL9/h1DpwmHhnRO0ESXKKIbzib4kukyBqMiaOYBn
	 0z2CbbcDiDxBjIsLxmzT5PgthKUN5NLJNLGZVRdXsRCV+oZsZJSw2kBCJUsS7ezavYujo
	 CDZNNa77laJK3Vq1ue0EbKe6lDuoPHAP/3PQCelsyvvQkwbqLCW91zZnsdgHjvmZfKinf
	 /fP85VNBtNFdr9EiUSGRCRnw6e9tZnwC/FkZxAxx5UdVJfQWFa88YHJHGGP87HSfkKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ruxRqtgdRXJhEuNaXAYGFQ9f7yYVzjHz1hc2WW3kyi8=;
	b=JFTOSm95VJYBaeYjAWvsbhZHuFuNQDxXJRqiKE4AwcvFeHpRGF39Gjg2enTJWjPYnMGz
	 jq93LT/DvArpD1wqruIx3360/giItIkXgnK0wAH37EaOVriP5G1mQBKaEDhCQ41K9mTz4
	 A/0ocD38aylF8wxLbx9vU5ORFBvgTdzfMbMdM9EFtphnuyL0/fPzWZhx9ANfyyi/w8Leh
	 NEuhYKShUWYjMV1UdsOHIxxQ3gunOb5YInrkTiWCJ2mROm6eWXSt1agyUfDJlAlkRPTaO
	 DnXF4ezqJimE0r+prRqhY4T0s4P4vvkDjeAmCzv4pey4UZLLbpnaxJeC6fKeEmatHdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avTAEQFf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746BC606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avTAEQFf
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so926394b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:35:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466947; cv=none;
        d=google.com; s=arc-20260327;
        b=cjhmegKNHZkCJBBtPaUtDpXryUkJhsUVS0vLbGNfJix5xKzg9bf9e0Enm4J3UZxOlL
         KfPkc9KMXYcBcBMlJgVwg76m11JWxXHEydHlt89qfIeWrKr3sOTwmx34fpWAOwzcOcqE
         YthczqFTxQHHnuGdz7U/Xk9wZfmUiI4tJoDAx1Iy9WoD1Lwh/92qN84mtHYSp9DVoBDc
         ofWnd/5K/bM5u+xbW1mjdMY/FsisVFwF9djd6yhM0dBAXcPi8NB5lgxYg1l2SvTUb+x4
         cPGuVUcfc+PvDDMjjX5ThoeCgIHWgpX6iyBLay9NcGMCrrI104Q/n3Iy+SWL2WJggUNu
         MAjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ruxRqtgdRXJhEuNaXAYGFQ9f7yYVzjHz1hc2WW3kyi8=;
        fh=cejb0unhYvQRnh2UQuFbbW2mbJAQj09SFrgsBdFvGZQ=;
        b=DXbGlpBhkvTpfqXvu6UY30DIyw7YKxG62WTa+ZTkjUJ0ROKYg8ztKtietl++6rNVWR
         Ovrwf00oxxF8l0sdx/6zg0ss7NolbuI4zWitTk4DBmaq0cE2xGnzs9cShIRY7KvDLhj2
         lVClyNCXA8JZKZZ6WankyN8NYmC+8Khl/R4AYj3GkH/ftiGbwjtEN3ScTd6BVrm/WYBd
         zThUFLkSoidJY9TVY9a+52JvDInkPlZh+9ab9FmAQSH5VFx6YyyoXC6FXRZ9tNIuzoDW
         mt2VgSKVIc7ekGJE1A3+WEjy7UBue7EDniVDa9U97c4NX4SYXURJxe7LwKv3sR00vPVo
         +r2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466947; x=1797071747; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruxRqtgdRXJhEuNaXAYGFQ9f7yYVzjHz1hc2WW3kyi8=;
        b=avTAEQFfCsWCPlTOUHauapTxuVQBRlcmxCUcfJLol9cOvheJhpo5h67k157afjgmNe
         gFQKwYQ2+pqYUs/qmBTBV6qPdu7CqcDzRkp7OP43LQjI7WFElOKMM0zdsLjS9/5kRDg6
         wPAjAVR6XTSGOLzoTHTHSRxQnU8YnwKyhxW85l2F93KNNoZK0RwYiR4sOo3Zc2BDruGz
         Hio5sJAFOM+Jstufb2eYT/BTlmEy3MFvA9lNW5HlbdfjdCokqNnod7Tr3hAmhs1UIcD0
         Ipmr+looz0IE8Rtb+/Y1ds4WZcGsE1bKkNrOSBzWg/Q5p7JEk8quF6jjDlhlZDZV+L7h
         qGSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466947; x=1797071747;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ruxRqtgdRXJhEuNaXAYGFQ9f7yYVzjHz1hc2WW3kyi8=;
        b=WBikpqETicTPpHsLiAPmUhyL/eBSUxwcBW4l2MvNhdRkq3dwU5T6qmpTYFyEtntmmH
         UXOET4WqFgPIHrVUuy/vYUdyckJtZ1Ohjaf1YVfR3D1CsurgGr0bK3Uh9qi2HbSG2uJk
         RO34IzOrC+2ZLDrZN3zxUTGGCtzzwjRL3X4W0lp+OVu6Z07HkLnYdONxekGPwJsuz0u5
         F1eDVyUin5XE+ZSCbnvFEQJu4vNn41/LZ7/AZ6LkIJUe6N4AxT7WH57g6yL0Abz+EsWf
         K2mYcP99dsYoMGEeoiJTeAR2/5ifbCWTrTNK1OiAusEBEcHbQP4NzzJoUDDjfNBd88QM
         lfeA==
X-Forwarded-Encrypted: i=1; AL+hErHcBSgsqB6fCVkVoVJqVivYtJp6fncyNuKFDkznyJ6Hyz6EnmpzRU/NSHkbUVgWp9DhFWIrb6U9UGD6zlk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9URhJ2ErXEEJhq5LPEE5NRePUY2lSN15LzLeyCCciR6v8cBBiL
	ABRkkMZv9OW9BCUmGP+1Lefaa5jStsdhsBHHCAMnBn3LXomf7ndtoZ/q5gNBbg7z6aDTJAZNxuf
	VFvrCgncIH+U6y5FUpc2cizhnAkeEUa0=
X-Gm-Gg: AZFdTZeV7312kmmxZY8KQEioVQ80Ytp/MWqGSRnnITc5Gh0xO3nxPUF5aEZPcpGqx9X
	Zdpk9UjzjiBUrY8z0/mFUMNV3g9Tp5zzDOwV6GnybHMJYg64682hZna6rQO5glttMLXH0TQo9Us
	EYwf5tjE79ELBSjPY/Hn1d2mxqJg6XTsMe0JpU0UVJSTXC5gwLrv2wCr4DA5kCd2aCgclNsY36U
	ET6OvoTsvXJvXeuOieBKABlDbKQg/kIpYMKJwuZpBCkN4S6WoNZBVKoBmP8B+DjEJlq7goPKOH1
	kllVO/HBklcic4gwR8gbQ4rVR+6pjRe6s/J6IlojpAn3/uHvqWxjiZHunXQPPYIX5yOkIAJktry
	DIARuX2YvShEXnPoX5dL8ZZfsVWlnBuZ50fkVf0c2rRkQDcGzZ14klo9dSQxOf6Eg2kvj9JSk5J
	qvvGwaS1hk5kV14TrXXZHeaQM43Wi7HHO5BQS/B+FsBTHU+Qh3Ck2MQVmojGu2OWkfpevfzQUMN
	Q==
X-Received: by 2002:a05:6a00:3005:b0:8a0:f375:d1c0 with SMTP id
 d2e1a72fcca58-8de2dd04a4bmr3400395b3a.33.1796466946822; Sat, 05 Dec 2026
 02:35:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111644.63432-1-phucduc.bui@gmail.com> <22187d85-6d93-4ed6-ae57-93690688de50@amd.com>
In-Reply-To: <22187d85-6d93-4ed6-ae57-93690688de50@amd.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Sat, 5 Dec 2026 17:35:35 +0700
X-Gm-Features: Aa3M54pB5Mx0FnTP-I46Vz8HJTZXcwiUICyYop7sIFGi33jfBOP2jhTqyFB_GdM
Message-ID: <CAABR9nFR-HK=CvxKHGtY-3gUnJWf6WDcy9RkjrSj79jVhW=gJw@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] ASoC: amd: Use devm_pm_runtime_enable()
To: Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Mark Brown <broonie@kernel.org>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, wangdicheng <wangdicheng@kylinos.cn>, 
	Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Syed,

> Please address the comments from Sashiko and post a new revision.
> We'll revision the updated patch from the AMD side.

Thanks, I'll go through the Sashiko comments carefully and send a new
revision.

Best regards,
Phuc
