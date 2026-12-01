Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149370;
	b=cTOojS5OroFvXwDySBLQgaxWnEPTOYsiVCAx9BrmR6/mTu0qpAiyVihWw7RzXWLki7RH
	 TJJDEbK0zkAkO9FcjsdetKDzwIyFnQyTjqnsZs5ILLy/98bwg5+LfLO/EoQ5vRSfAHgzV
	 rs4VkQcyILhw4BUugfIRzjK4ASzFKoFA/BsaoD+JrNogV38ef2AELEgCEC5erS/HbcVSq
	 nnoSvEvJ70JTr1lqazmH10vsUCWnq+DMltRTaiyn4t4pwW0+/QvOVL8rfWkODev/pLoU8
	 YTcf7OxcDuTuEWMGn1eEx6Dj69ZqHfW1ts39UOA8dtQ2ZFdH7RdkgByrdd/g5uh2XTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
	b=zBJeQPWbueX8k4JC6RFUXkxdbLbkXn3PtdzXJEnv2Lfib8mckNSsjxnbloxsfOajrrxk
	 50bl4EHJzHF5sJRU78x951IUBgBVTSK7qgHy+HP8ybe3F+7BydgpW4p1tbTwyPKUn7mQj
	 /E2ma78spz4oCUu2D6swzYraZwj3qesXgy4iJOyGlWYQcqLjlJ0nVg3DzRuUsMGGdSVhn
	 xXwE33HMpa4eova//3hv95xxQQAOFIXjSzoSVhYS+CLphvNiAHpVOP3qIgYul7vcIB3i7
	 79JoounKR2Pey/Ztvsso8UneV0szgUGzDIc6yZsB1pLKI39nKHsyJl2M8bX8SACnUzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaoHUMq5;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF0C606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF0C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaoHUMq5
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5364d86f7f0so127155251cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149369; x=1796754169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
        b=SaoHUMq58wJqWTvqEsWFDsiBvsZNHI/WNuxQzdGa38GG84rDEZdsZMkzmXxtsTH7hL
         JYzGQxG8qks3JK4GgtF86s0NE5Uf2cKXl7E1lB4RsKdLin99ev3TbkMy3ZIcIqSl5e4m
         bV0apXjOu6slJUAeUpv9UhC5ayTSYMoKP5kRWyE+HvwPvAdXOOyTsrUORH/D69WlRohV
         vHaqXp877eKzAd9YwBe8C9NNO3ZO4+8US2Lho97UDes8WfmlZZToysw+QhMdC17Vo9QD
         gnVTnKINUz7OfyT+X868uMYHCkUpNgmPpEFOdX2JRalqM8FI5WeFrNA2ij87Xkj3OFyy
         4alA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149369; x=1796754169;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8yVRCPxlHsrqgDQgn6ohlQRylxun4pmvvIbjU21eyU=;
        b=jOs397Aoyx7PHKaj2s4P+dhksr1IwVBTnEwlY/kJti5cYKhnE7RBBDg26/KWRYnU84
         F0mgmVVf2NiXZUVf38FHlKCdH5eDsGJ4DgNmyx1k2XggLt/1ZinR/CVXjyXlgvhQ9EIz
         BtBwKQedCVAkbtZZrRAExYxwpLYKraqPPApRD4Of/cJ+zLesad7qKNYneB0LVtldVxaN
         /nyC8whrmSuK9tOlDn8uf9eFCaJKaoJKQfaYGiQSil8FpxYC2hPMbu5y+Fxh3GZnxycZ
         BINdNeve6ATAVwGiNvWcw0+gnmj4Uiyzyml5n0jCLzVAsQfJ7yqmEmA03Os4LVtIsTCi
         xcxA==
X-Forwarded-Encrypted: i=1; AL+hErF5VxXKgKNYG6oEuRH27YSlMU4ctFcPLWaFir2nAroZEw81yeGQLY1Iv3H3M+02xqfIdv/89SCGQVaS+8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HYmdlkkLSX1Xz6dSI2lbuk0bN6WT/W3zYzfh3UJQXr2jGmUym
	8WGk9NUEafIK8ZBJ3faQOxZuuaKbALClfYzzYSo1HqcuQmu+PBtWLsDU
X-Gm-Gg: AZFdTZeK+2OQc/m5IFRW5hOSk/BPrQAbnUZwtb2dCxj+6vJKgD5/ox1Ab35QJN/LGBh
	XtZc7as9PBaSYDM6MTMJ+VdZcoqr2Fe6HNZrudGHyyn0HMqEHSnGyw9Mfiy6GZ4QUomCboMtogT
	nfm8592OKV4m5p7r0H8w+t2Ce5fuiCvZmR1j/dK5sJS6zKf8t/rqenhuqukuEAMBdBXrjiMmvXQ
	zXTDJn/Njoh6C+5jfvMEfeU7fR7oEOrOjXuVRM+6oRLjkSqW7/J72ixIS8D08jlrqOahm4bs9Yc
	GQTqP8IOnFmPH+sLn+ZCYUCP3/9cDuxefjq4jY4D1jOCr6T/NnkE2PQX0A5w1oAxULPE5T8giQ4
	AzD/aeOItPR22oU53qdJy40DMtms/wn5Lr14X9ieW6gJdrxX7A8BwZme/wMSeOWGwLWKDbvwRu4
	ZMSAVwgMnoQIx/1v+qw2o3EfxltIct8hXsjtqG2AVuCJy/iFXw5+6h3hL6cn8LWG8ouGrb6zUQU
	mOiY/MU8e/GNQp3kxic3KtrMcr4lx2j78dWag4R5zMUp1a925a+ZJD2PLEh3ha8s4zJPpeSFWo2
	AEOUn/1QLLKtZj/L0Vin17BQksvWHBY/s7wWZ/6exiJl4drP2Y8Ib3xbwmho53FmQi2Iq1zzF4V
	fe/fR2qBwzSYLvKZXZv0yPLScVib2wgNiTMcMJNANUQhVP3rrs8U=
X-Received: by 2002:a05:622a:2609:b0:55d:6ac2:ceef with SMTP id d75a77b69052e-55d768a3013mr717896641cf.2.1796149369213;
        Tue, 01 Dec 2026 10:22:49 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm316128391cf.9.2026.12.01.10.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:22:48 -0800 (PST)
Message-ID: <9fb61775-edd9-4571-a09b-65d7345e9cf2@gmail.com>
Date: Tue, 1 Dec 2026 13:22:47 -0500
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
Subject: Re: [PATCH RFC] bus: mhi: host: pci_generic: Add MBIM-mode config for
 generic SDX65
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, daleyo@gmail.com
References: <20261011-mhi-sdx65-mbim-rfc-v1-1-8089b4d33d5b@gmail.com>
 <179614425365.121678.10359650275079684909.b4-reply@b4>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <179614425365.121678.10359650275079684909.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 11:57 AM, Manivannan Sadhasivam wrote:
> On 2026-10-11 22:35 -0400, Haipeng Lin wrote:
>> The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
>> generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
>> firmware it ships with for Windows.

[...]

>>
> 
> We've seen similar issues with Quectel modems [1] [2] as the FW advertises
> generic Qcom IDs but implement the vendor specific config. I'm curious which
> OEM modem you've got on this machine.
> 
> But anyhow, since we started seeing these issues more often now and the OEMs are
> not willing to update the firmware, I'm reluctantly willing to have one more
> matching table for these weirdos. But that matching table should be based on
> DMI, not devicetree. Since almost all laptops are supporting DMI, a DMI match
> table would benefit both DT and ACPI host machines.
> 
> Please let me know if you can spin up a patch for that, otherwise I'll do it
> myself.
> 
> - Mani
> 
> [1] https://lore.kernel.org/mhi/ywase3lkm5iimrzyin5grb3hr36zedsvzs3p2z6z2q6532g3cq@25ibqnpmanvo
> [2] https://lore.kernel.org/mhi/20240708082132.GA5745@thinkpad

Hi Mani,

Thank you for your comment. I can make a v4 using DMI match (I did a
quick test and it could work on my Surface Pro 11 5G).

The BHI OEM PK hash on my device is
  349f6c9a 166f99e7 8b26bbd5 da9c77c4 8f9c9041 cc86e4b2
  baddb71a a8ee3be3 9ed8e04c a85789cb c14d8227 b725ee07

It is the built-in module of the Microsoft Surface Pro 11 (Snapdragon)
5G. Not sure if the Intel variants use the same modem so I will leave
those out of the DMI match patch.

Windows ships and updates the modem firmware (260519-DE-2268f6b-00197)
and over MBIM it reports manufacturer "generic" and model "0".

Thanks,
Haipeng
