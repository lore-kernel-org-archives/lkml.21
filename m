Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175703;
	b=YqLJZgK47GvX9l9kjL2/KXfQ2OPgcWYFL8x9VksDnBwXN84eZcM8CnEkUT5DUIbnkuhI
	 o0+AeN+iHmDH39T3iWaAKDkeQ17ri13tj8MC5B7UnZz7pUSUx3bThRkB72QJtvnR85xzY
	 ecStiAOkPl6QI9bKrmvbVY7nIcXk+M4nnEcE0mPqzxhHx1fhSyldEwV2EhwbRybBLazAy
	 A639Dwv0mfm00rOhkDt52irDRRZK89n7g5rI2NEOY/6kcGJPZqPJ03gvB5WBL0KGQK6kL
	 X/mOivDKcaoIUjudb9mQ7x1/7tmKSt0M9anrWVvM+Q1iZF8fELMRnnqK8kvJAeFkr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=V4AxkktINZCnv+zL2UuOFapTBaWH5Sy2/SIsNsy9iGI=;
	b=U9WtTtoghK3YILephtBPvuxF8FIgDUxAg6QcfxtLNSh3sHIxQ2XcB9mCxPGjNP/NrE4K
	 eXj8K6pA0IxdWxg0rK66sN8ndl+zXx9TxMRNDE3n/ZokjXThOHhquz0WrYSuf/HxfcHPP
	 l8jP4oe3l+t0b82gseBmAKuTA2lRpzVhSfk+2yPljIbo+KWqYakEBp3gWRLrzOG/hxYH6
	 ZDcC0t10o2O1v60TMBbEBOT5I9/LUlAIfea311viAouxC7Vd6FqQ2yCW+enPLlTyLWzx/
	 iIhDCcuUQF93G+ayYvJHcwrvzj/ZFjrur8oRTW2+0Zy8hrsJ6UuELo46YfJlbv/nfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0iThfPW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34F5606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0iThfPW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1411094f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175701; x=1797780501; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V4AxkktINZCnv+zL2UuOFapTBaWH5Sy2/SIsNsy9iGI=;
        b=J0iThfPWDa7s1oJaeDxLtK/KEGWfgufftc0JPv+7n/v9fZvWO1dRbPwdOSX3tPcTlv
         LMyXHFEnioaM0IBlGGdn0Udmav+DZD5LN/vSPfSqGhEA3m7D5/wRVXH+GnB3+AosZsuW
         9cd0oCI+513Fs3KuuCyKVVkAXXKTQXIE0YfIO6bGLKrh/pCuvTpgvm2HaxPY/UsKVcQ7
         ZTV/vx4nnlTqFqlf1NvDM9WkiUBtkM4XZKhThNRChhJy6s4+ZqEknTSSgSx5G6qGdfft
         SwNNKvgKf4WZIsP1b+QCCwI8RDDisMqLBgolBeil+F8uiasmi6SwK/d+csEiABaey+9p
         5Msw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175701; x=1797780501;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4AxkktINZCnv+zL2UuOFapTBaWH5Sy2/SIsNsy9iGI=;
        b=cjzKqr8hRayT0X89Sg+HGDKds3qEO88ilZONAQuxJr0aUHO+7JB3oNoykSyQ6vQluU
         CMbPsCDVX3GqQRSLw3Hwm4NpBW2dp/fWa9z89yMRf+SD7Aig2UEU7o9gdKM5zebcelsj
         ZNQB5r36JRFaWZhCIVnoRWhto9mUln3vfrmbNTDqC3oLrPcrpuGdaNDCOlF7WW3+tgqv
         8zEGsYlL2qoO+kOzR4LYji7/FA0i0vLUjSQTzz40ruUMi3uXVP47mMXcPWjg7rXggnfI
         QMP9Up1tpMKtiBXfTFgj978A1dJBvlpqSRYEOtIWulv0LWXiV5jH3sZlO6s6cskW0a7U
         6iKQ==
X-Forwarded-Encrypted: i=1; AL+hErE7h+r8ONpF+YJoDtloOyGmAqYZiX9JqGTROSrYMsklpgtc9pgaISZEEuiNAqncjBZlGGfHmK0C9nIuQ4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNA1aiKdd0OWfdCUslnP6Sg0aQ+GyVAYDjBMbh7yyL86XAA00T
	ZwPuUuHeVxxboFYB3c3awsi1cdFB3sqFsEMMXfttAhgfWzz+A6n+t86A
X-Gm-Gg: AZFdTZdEp5SHN5dF8X7l3RzJRHktPpv8pr15NZH8zfgX50hoIkNAOmvlUOLZaY0bDdY
	FuoFT4QeBImsaDGoyy/aDtca8r2MWVNB1Q/eLBfwqjB3qOke/POTxGwXzgFBsvKj8wD9yT5VKJs
	ToLW6No8jBINKqx+s4mTBqHoNOUFZtORcZubo//W+gt81evZWlAluy3uiDoOItAGR2gpUfXBEA/
	3oyQu8yIvx9fSqH6ljaWbBSrqinlISsRk2bU4a3YepMzpigedBDdFStDH1rV1m5EDm+nhvDwD91
	qA4Wr5GxlDAIXsJy0rNMa5M2XjtlCQCe9933uYGT8ZITp9BcTiyv8PMqYvG3Lk5mbdMLaqYkgtu
	Vt4+vIg7Dtd1JPBvFUYbc0wYblfdv1yfxr+MTu1NM7b7LBfDDjCF8zI9JP+AiaRjh5OD/U3syfC
	jGtCBPPni0I2EzuuthsScmVmiX6B3BW8z2k4V6okXgd+RfG59zk7R2SUFE6NG3wcNgM1MQ3bL9i
	A5iKRgdnXtAKJrKKG10hfoARyybMtyOaXtnEMo45nPAJMVamrS3rzzk1686b85WHYv7dMjQqzf4
	o/JASPuLBgHlE7k9ATOYwVyFmUucAQPvNw+x
X-Received: by 2002:a05:6000:184d:b0:487:b50:101c with SMTP id ffacd0b85a97d-4e555145bc1mr5249601f8f.5.1797175701260;
        Sun, 13 Dec 2026 07:28:21 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209450sm4190493f8f.17.2026.12.13.07.28.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:28:20 -0800 (PST)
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v6 1/2] net/sched: cbs: use signed 64-bit math for
 BYTES_PER_KBIT conversions
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <179716596537.3136.4026353927045629898@kernel.org>
Date: Sun, 13 Dec 2026 23:28:02 +0800
Cc: netdev@vger.kernel.org,
 andriy.shevchenko@linux.intel.com,
 davem@davemloft.net,
 david.laight.linux@gmail.com,
 edumazet@google.com,
 esalomatkina@ispras.ru,
 horms@kernel.org,
 jesus.sanchez-palencia@intel.com,
 jhs@mojatatu.com,
 jiri@resnulli.us,
 kuba@kernel.org,
 linux-kernel@vger.kernel.org,
 pabeni@redhat.com,
 victor@mojatatu.com,
 vinicius.gomes@intel.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <57D5A616-4BEF-4478-BCA1-4FC731FA20F9@gmail.com>
References: <20261209121301.66308-2-163wangjack@gmail.com>
 <179716596537.3136.4026353927045629898@kernel.org>
To: netdev-bot+sashiko@kernel.org
X-Mailer: Apple Mail (2.3864.600.51.1.1)


> - [Medium] This patch does not finish making software CBS correct on
>  ILP32.
>=20

Noted in the cover letter, Mohamed Dawod is doing this fix.

> Pre-existing issues:
> - [High] cbs_change() in net/sched/sch_cbs.c (lines 406-409) stores =
the
>  user-supplied idleslope, sendslope, locredit and hicredit from=E2=80=A6=


Jamal already pointed this out before, as noted in cover letter, I'll do =
this in a separate patch

Thanks,
JW
