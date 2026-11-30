Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077042;
	b=t9iHSXjBI7QSQiEJN82cmgM5POKhd5g58u1YSabzIkuSvwcSHqra7+GsawDFiYj4L8h0
	 KeSCdxTiGicDJavkPaZRZNiVfSl4HP3jM3Aiv8b+Uhjevo9aYsJU1eVoMw1BsDtO+1B1O
	 COnFYegxBRcYWxot//3TeqQk9QLh+o+HugD0sDE8afUtYNAu+WE/fKr+xg+2+t24yw+YF
	 7YiYj/3b4FsUbxNxCzVSoCcjKYjdaTDmW7RfYbJZlTf6N83VWr72S4Bwx0JaI3s+z6FAf
	 D1gbN6YUXYgLDMBNY1UYmgQbzJ2rFaU1J/UFBIVdqmGpWB2Px9P3Biv+/cHTegxBjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KRItho8xRWTog0gpNjBHuXVJ18nqpFnuOjdwA4hDVtk=;
	b=4Wos41AA/5to4DCgisN2pejaLdz/1ON8Ew0TobjpXFR3b6E+vDGvZ/tYhDJgSVK8UFNj
	 KKk0tiavAc2KAPEYpmMm5PZ5CTM9fkFs68ADHymT9UuEDF7MRC34sZ0ox6qu/sKmMecMB
	 lMJu75rTfLtiZJz3CgbsiBmeChEMdICAi3Ka9oGKDXO27/Jocui8QASno31iQ8KB/HwLh
	 tz1cQyELY2TVRTNFv7r2Cl8xI/Jvbr+K1KFYpg6KzSMx2U9rxtJ6YGysn2qg+bzeLmPyV
	 w+LELbPBe+WmZFl2mKoIygR04B+N3W76EEp+cJXxl8iapFKlheNtxyTF5gkwNh3HI+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QJVr+qxS;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEDA606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AEDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QJVr+qxS
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so51753645e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796077040; x=1796681840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KRItho8xRWTog0gpNjBHuXVJ18nqpFnuOjdwA4hDVtk=;
        b=QJVr+qxSwRUDHf3Jvx5sn4TaJM/TGj03cFIE982ywPYKd8VQvo3iM+9jafc1lXUNiw
         WZd6D2Ywwt1BguC3M3T83uSFSHCBiIUBMKza0BjstWrdlUjXi41S5wTjDCGucGujstG3
         BQ5DhJsOyNEyWlxF5Tfk7kiLqeRJn6ptiKZwS2wfhfEWrwyXQ+OhsfhOoSqLc2Xfy62S
         7+/5+7xrEohoVcf2ooJdZm06+6RRFjdHBdJpBRLVsFUmAwU4boBseY/xislgbsxcxqUA
         obh7CTa0hW3sbPMt7aZ+XKppuv5XNPVRD9DBxrXMK7YQDmc7bis0KL45i1g2LyIVp3R3
         mSkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077040; x=1796681840;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KRItho8xRWTog0gpNjBHuXVJ18nqpFnuOjdwA4hDVtk=;
        b=C6t6Kd4/rBkpjTHoJQw6KWCzxODssx3mttG51WxOPwgPntXr0eokEi+V7o4YGLAg1a
         aAIXlxnLtSuyl6SqyyeWUuacGfuqEfyawEvsZsh8+sUi/3XIX2IKjkjKYtaj6ACNT2Jv
         3lDKVL5CNpPEQ+4FbnW46BLi8yaBIK01hxNiINxv1uCJ3YxiNOO/U+FI0ISxFpHr35f5
         Wuu/GoMWfNxKm6czHfwMeo56plKbfpxHGu3IxCGgdKTuKKte6IO3yWaNyY2o+q6+uBbE
         auIvKtjRgHJBGicAJ/r6qL33NsC01lQzux6tUxnueyUvrFPph+zbQmGJrrtHqa3spLPq
         vFdw==
X-Forwarded-Encrypted: i=1; AL+hErHCDhpBWB6VCuHmvpzQQWtdarFklLdQ82XuWM+/TjqTkFJ8tc4fHyfN3GHBPl85fHAUEZjsZrcdqGts//0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/riTdtie8wC21IbQrYA7SixQrMrrIdjkfG0aAM/PxpWnTxLYKR
	m+bYLUcfVjOyU4CFLYh1feJTRWgUVl3sGzPt8BOyKMLd1fdgsw93E7KsCZHKuT3Bs/E=
X-Gm-Gg: AZFdTZfrbGxlo8nkqnog4DBvp9dk6S0a5a0MhBi1CUnwHp7EPgmXghwxKJbxvXKOm6e
	bdGp01beliPj1Mj9+mj4YUoXmUrCE3va0boUGKaaG8CXlR90DRODp2KLG4ZDIzrgAGcdVdwgYaX
	2LPUCsJ1NWYDMWD8iJwm0KPQQp9AiEgkwwWiHjKUvzq5leDS3qJkG0c7PcFRF+Pu9yUKYE3kx7C
	DuCJGJdfLT2Zc6/YeaabBgi3mDiSqbsT34U37DuyGl1GEzHZwnXR+D+ZkREoPwJpp7JWqfQbD6q
	xQEnJuhU0ygJ/ZK/4nMpk1iov8OSAU6yNlRA7IdjbGQ8wc+HoCrPA1NrIjrOAJ+yHWBTz8aTNyM
	m9j7okX3/JMM4UVAaSUC/jJ7xQ9yJ/45nZbti63ZrOmIGfneg/7k7Jn/Nvi9ZfVZ+cQjFWWFy/f
	JeozlU7q5Ab6S7949Vdla13yy51Vle9/lLoxn1WOjQR8ewFSuSvSk/dTnkssw9+TFUN3AK4YXxA
	FSK1noA6ttBSb+ukfVWtgd/Zxz+i9AFXSsgoaP3OVAa8etibRtoTjoVrAAy+8rJRPPwXo4IxkBO
	Y7o+VITyTi/rWIZ9SvDAEg2UzZcYI8I=
X-Received: by 2002:a05:600c:1d2a:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bb88814031mr838376285e9.28.1796077040402;
        Mon, 30 Nov 2026 14:17:20 -0800 (PST)
Received: from [192.168.0.20] ([212.21.133.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm982237555e9.5.2026.11.30.14.17.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:17:20 -0800 (PST)
Message-ID: <b7206c40-f81c-4c2d-9f61-4eaedb1cb375@suse.com>
Date: Tue, 1 Dec 2026 00:17:18 +0200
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
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
To: Dave Hansen <dave.hansen@intel.com>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, bp@alien8.de, hpa@zytor.com,
 kas@kernel.org, linux-kernel@vger.kernel.org, mingo@redhat.com,
 tglx@kernel.org, x86@kernel.org, chao.gao@intel.com, yan.y.zhao@intel.com,
 yilun.xu@intel.com
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
 <5e0136bc-43c9-4f7d-8689-b58515a55992@suse.com>
 <4f12ddd9-3a63-4028-af36-002a5c80d757@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 xsFNBGcrpvIBEAD5cAR5+qu30GnmPrK9veWX5RVzzbgtkk9C/EESHy9Yz0+HWgCVRoNyRQsZ
 7DW7vE1KhioDLXjDmeu8/0A8u5nFMqv6d1Gt1lb7XzSAYw7uSWXLPEjFBtz9+fBJJLgbYU7G
 OpTKy6gRr6GaItZze+r04PGWjeyVUuHZuncTO7B2huxcwIk9tFtRX21gVSOOC96HcxSVVA7X
 N/LLM2EOL7kg4/yDWEhAdLQDChswhmdpHkp5g6ytj9TM8bNlq9I41hl/3cBEeAkxtb/eS5YR
 88LBb/2FkcGnhxkGJPNB+4Siku7K8Mk2Y6elnkOctJcDvk29DajYbQnnW4nhfelZuLNupb1O
 M0912EvzOVI0dIVgR+xtosp66bYTOpX4Xb0fylED9kYGiuEAeoQZaDQ2eICDcHPiaLzh+6cc
 pkVTB0sXkWHUsPamtPum6/PgWLE9vGI5s+FaqBaqBYDKyvtJfLK4BdZng0Uc3ijycPs3bpbQ
 bOnK9LD8TYmYaeTenoNILQ7Ut54CCEXkP446skUMKrEo/HabvkykyWqWiIE/UlAYAx9+Ckho
 TT1d2QsmsAiYYWwjU8igXBecIbC0uRtF/cTfelNGrQwbICUT6kJjcOTpQDaVyIgRSlUMrlNZ
 XPVEQ6Zq3/aENA8ObhFxE5PLJPizJH6SC89BMKF3zg6SKx0qzQARAQABzSZOaWtvbGF5IEJv
 cmlzb3YgPG5pay5ib3Jpc292QHN1c2UuY29tPsLBkQQTAQoAOxYhBDuWB8EJLBUZCPjT3SRn
 XZEnyhfsBQJnK6byAhsDBQsJCAcCAiICBhUKCQgLAgQWAgMBAh4HAheAAAoJECRnXZEnyhfs
 XbIQAJxuUnelGdXbSbtovBNm+HF3LtT0XnZ0+DoR0DemUGuA1bZAlaOXGr5mvVbTgaoGUQIJ
 3Ejx3UBEG7ZSJcfJobB34w1qHEDO0pN9orGIFT9Bic3lqhawD2r85QMcWwjsZH5FhyRx7P2o
 DTuUClLMO95GuHYQngBF2rHHl8QMJPVKsR18w4IWAhALpEApxa3luyV7pAAqKllfCNt7tmed
 uKmclf/Sz6qoP75CvEtRbfAOqYgG1Uk9A62C51iAPe35neMre3WGLsdgyMj4/15jPYi+tOUX
 Tc7AAWgc95LXyPJo8069MOU73htZmgH4OYy+S7f+ArXD7h8lTLT1niff2bCPi6eiAQq6b5CJ
 Ka4/27IiZo8tm1XjLYmoBmaCovqx5y5Xt2koibIWG3ZGD2I+qRwZ0UohKRH6kKVHGcrmCv0J
 YO8yIprxgoYmA7gq21BpTqw3D4+8xujn/6LgndLKmGESM1FuY3ymXgj5983eqaxicKpT9iq8
 /a1j31tms4azR7+6Dt8H4SagfN6VbJ0luPzobrrNFxUgpjR4ZyQQ++G7oSRdwjfIh1wuCF6/
 mDUNcb6/kA0JS9otiC3omfht47yQnvod+MxFk1lTNUu3hePJUwg1vT1te3vO5oln8lkUo9BU
 knlYpQ7QA2rDEKs+YWqUstr4pDtHzwQ6mo0rqP+zzsFNBGcrpvIBEADGYTFkNVttZkt6e7yA
 LNkv3Q39zQCt8qe7qkPdlj3CqygVXfw+h7GlcT9fuc4kd7YxFys4/Wd9icj9ZatGMwffONmi
 LnUotIq2N7+xvc4Xu76wv+QJpiuGEfCDB+VdZOmOzUPlmMkcJc/EDSH4qGogIYRu72uweKEq
 VfBI43PZIGpGJ7TjS3THX5WVI2YNSmuwqxnQF/iVqDtD2N72ObkBwIf9GnrOgxEyJ/SQq2R0
 g7hd6IYk7SOKt1a8ZGCN6hXXKzmM6gHRC8fyWeTqJcK4BKSdX8PzEuYmAJjSfx4w6DoxdK5/
 9sVrNzaVgDHS0ThH/5kNkZ65KNR7K2nk45LT5Crjbg7w5/kKDY6/XiXDx7v/BOR/a+Ryo+lM
 MffN3XSnAex8cmIhNINl5Z8CAvDLUtItLcbDOv7hdXt6DSyb65CdyY8JwOt6CWno1tdjyDEG
 5ANwVPYY878IFkOJLRTJuUd5ltybaSWjKIwjYJfIXuoyzE7OL63856MC/Os8PcLfY7vYY2LB
 cvKH1qOcs+an86DWX17+dkcKD/YLrpzwvRMur5+kTgVfXcC0TAl39N4YtaCKM/3ugAaVS1Mw
 MrbyGnGqVMqlCpjnpYREzapSk8XxbO2kYRsZQd8J9ei98OSqgPf8xM7NCULd/xaZLJUydql1
 JdSREId2C15jut21aQARAQABwsF2BBgBCgAgFiEEO5YHwQksFRkI+NPdJGddkSfKF+wFAmcr
 pvICGwwACgkQJGddkSfKF+xuuxAA4F9iQc61wvAOAidktv4Rztn4QKy8TAyGN3M8zYf/A5Zx
 VcGgX4J4MhRUoPQNrzmVlrrtE2KILHxQZx5eQyPgixPXri42oG5ePEXZoLU5GFRYSPjjTYmP
 ypyTPN7uoWLfw4TxJqWCGRLsjnkwvyN3R4161Dty4Uhzqp1IkNhl3ifTDYEvbnmHaNvlvvna
 7+9jjEBDEFYDMuO/CA8UtoVQXjy5gtOhZZkEsptfwQYc+E9U99yxGofDul7xH41VdXGpIhUj
 4wjd3IbgaCiHxxj/M9eM99ybu5asvHyMo3EFPkyWxZsBlUN/riFXGspG4sT0cwOUhG2ZnExv
 XXhOGKs/y3VGhjZeCDWZ+0ZQHPCL3HUebLxW49wwLxvXU6sLNfYnTJxdqn58Aq4sBXW5Un0Q
 vfbd9VFV/bKFfvUscYk2UKPi9vgn1hY38IfmsnoS8b0uwDq75IBvup9pYFyNyPf5SutxhFfP
 JDjakbdjBoYDWVoaPbp5KAQ2VQRiR54lir/inyqGX+dwzPX/F4OHfB5RTiAFLJliCxniKFsM
 d8eHe88jWjm6/ilx4IlLl9/MdVUGjLpBi18X7ejLz3U2quYD8DBAGzCjy49wJ4Di4qQjblb2
 pTXoEyM2L6E604NbDu0VDvHg7EXh1WwmijEu28c/hEB6DwtzslLpBSsJV0s1/jE=
In-Reply-To: <4f12ddd9-3a63-4028-af36-002a5c80d757@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 30.11.26 г. 22:42 ч., Dave Hansen wrote:
> 
> Approximately all of these TDX patch series are too big. They're too big
> to review effectively and too big to merge quickly. DPAMT support makes
> them even bigger. So, if we have the opportunity to split a series into
> two pieces: one ignoring DPAMT, and a later one not ignoring it, I'm all
> for it.


Sure, however, right now there is DPAMT code which seems to add noise to 
the existing series. I'm now in the process of looking at the TDX 
connect stuff and in it there are patches which specifically deal with 
DPAMT. If it's going to be optional for the time being then why bother 
having the code there as well ? Specifically I'm referring to :

coco/tdx-host: Enable trusted DMA on IOMMUs on device connect


