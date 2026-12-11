Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961205;
	b=Z7ZMA2k1Lcmp+mW9ehxNnQ39wa61r1+8B7BvP3XnxNcygvPhV2ADYHJydKNnB47nBHkH
	 FdQvvWN1T9/FVNYqHQdh97sCvR1qg8/MX+8rG/knbEuoeVDffbsw+kQZPkN4L1zYZp9m8
	 ytJp4vyRHG/Ow6I+I/zVPtEi4WHVCbN3K+s/OkaqPp2gE4XWjEaLqdCkpWEoXAmZ84hW/
	 QSSMR1UIKHTJ0UUAIQBAl3OAUx72oiumV+gKmW4ElAp5GMuAUsdbFtHJ2GJqrNRXbT5sV
	 1WBjX/pxLvH140eGcuZD5Yw+/iulPDDlrQmOvCpIKtdnY64ilefVYRX6JgzTm4RQ+Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2AyCSHVx2ddnLHj40Zj2W6bM12GkdmdXLLyH5eUKs9g=;
	b=2qg5XULIwyQIStAZjF2pzXJl1jV1qJCpUMQOwhVeW0o44jaypVwkK8d1Ywc8eIRYYmNW
	 Wq3axr587q2kSqPV/EVGLb4cs4slc52YbzJxoHDxCT0aXURW5AVQrTTcH3PekgYxUrOCp
	 Gukp6dwtvJtYloBB4fWnzZtTz/5E7SL8y1tvXK+QghBisDX2lNGBOjx4gtZr8b8ADaBNk
	 KIFS2kX1f+yMd+spU0IrjizvgYuzvFstA9IIWt1Mv9KwVhw12UR7m60bYlZEbRhCGA4CE
	 vZAavp4+hLwEvyDjacRrfY2rK5fyOnwChrmY1RhhjZnrqpIlqb32tyW7LZ+EdKoZwxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7pghK2U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D606606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D606606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7pghK2U
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57f0b8669c7so205914b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:53:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796961203; cv=none;
        d=google.com; s=arc-20260327;
        b=dyrsa1+GkbyaZjN87dSnW0u4HcLqcZPU76PCrJS8vf3ESqMVmeDtmbMbWKVf3ottwL
         YuRcc2aafgsAgn91MVcqa7gTct2AtPYCKaelKMIJ5XzZJEDom9iIPtETiabf2kQ3ldL0
         5iUvpz4FZ8Hs2WyErAGFaVd+axh0ArPsJqEM1rvkKEIL3cWTm2OgEKc6s4a7JLCFgi+A
         Ezhmj5FCjuTqVO5TSGAePtKdZiJlqr1B34p6cFd5AVW8ExFfacBOf5u6nZnavLdImhBX
         AZ2ujpdRuGIJ2flp3gLfyqq+76ht5EJ050IfNH2BfdV5skE1rgC6E516NuUeQhqf8h+G
         +h1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2AyCSHVx2ddnLHj40Zj2W6bM12GkdmdXLLyH5eUKs9g=;
        fh=y5zea9z+2BEKALDHJ5u66krS81wsslZUNYEsLE3Tjko=;
        b=HjbWmEKChW6Q23dweMO5ftL1tANaxTkVb/5B+sYBkD3AiCTXp5ndD+nTcMVI3qrESa
         UvEe3wLE64vvRvk3zhQwe8Xd39N2AZHQ4azA1dFYMxbZgAgS2TUb2WfR9igIUMAqZGco
         Ig93O2MfNhTp/8em2YD63VWynvoX883iU6mkKz2y2yyga832iJ2cijspDPhMr6DCrQb8
         yurOWdGwRhxgFtyosF1OBWK/PVewlXDIHHrg9VhgeHAabxHuq1rFJbStSm6chHja6ajE
         5h6dcW9Wwl4v+2hmlZrZ6iNz+IgqMsYvgXMKvX9Lr0GzjYQSgXsUUr3jzEGm5TfnCNwx
         ad0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961203; x=1797566003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AyCSHVx2ddnLHj40Zj2W6bM12GkdmdXLLyH5eUKs9g=;
        b=W7pghK2UpYl2JTRcN3RHdYKaISXzh1k/fMVjUPGUUm9Yjif40A6SLAxWH6BhaxTjtE
         RQNSvV12hk05Zj9IRyO3wbtB/p2TPIp8fQ0Mb3XHqG7PNV6tIODRIkZvKze0iFCgGQo8
         +2o/Q/jVCKCnKF+xXM1+al6VFBpkFH2VdrgcyIwdA29jOHN0p4v7UnpzvQaxYMcNvwW2
         5eJXdNA0SQCPcuCDrHNum2fBPoKZf9utP6YHz0s86nRFbfE6pEhgynxlTRvxZ6ZyaSd1
         KUSG+y1zaAlvlh1QPg5vqDkCT7sQlqga0gNrjoIYY1gBzsCF82NZhvA1p5V5lh7laMwZ
         MQ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961203; x=1797566003;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2AyCSHVx2ddnLHj40Zj2W6bM12GkdmdXLLyH5eUKs9g=;
        b=Tii94HPMvpYRjE15u8PO48+6AGyW6rjtqaOZMXeNxSRkZnbGpyyKYYLCffXtbVUPPZ
         daEJOygM2I9Xq37YZtgnZpee0TO+7BWneM94BvufZPPa4Luv89dp2dkWdE+t5TgxlRU0
         Bh3EOAdhL2VZ2SIXHtD/aAOtlJX+wf4UlByz5Mu4+7Zh6KUFxA2Atp6uXeo27zhA3ZDh
         /U9MUnDM4IRplRAyRRyZ8pf2Eh2V6iR1M/fG5aBlZLyNUiTusVQUWF51sH4oZQalpYUn
         c8VTY4Xn2tH5Pj+PH7aQ3o4VUq4Pdw3B2SY30IqGP/2ux1Z+vP8dmvAHoxxnlR/MjUiI
         xPCQ==
X-Forwarded-Encrypted: i=1; AL+hErEaAYEK3tOS94xc1CfJ/g0YY9GyQGIyhqm8h181TXoKmo/1s6+qjoSo3CHnCbquherzhfeAOIpdLPAZ6ew=@vger.kernel.org
X-Gm-Message-State: APuU4Z83ua6/hIrKiZ5P2PZXBJiaka06WJnW+9uEjWe0cqwoAG4z6UP+
	TGBJ9oZe+DwLBkyEHZ5y6qX+GbTMh4ecQwQLNJ6cUb9rpexnvQwmpUqQF24PHR5HRuTNQuFpUQJ
	8UQk592Qfi8hb0DtqJ1iJY8bdNRLqp/Ta8a+vEWfCtw==
X-Gm-Gg: AZFdTZfCnIXSaU5kPbVw0fLZLHOxyNFhvQRfAKOn+5fGRZVFnyXtggrtXNUDAJdyuSo
	O2E1KUFCrX+HmEZ09g8TPtPN7CRoCWV4d8XmPvf5SjziU3h8ZW5o50jFTGqj2eqLd7Om1VlrAzu
	OibvKKyHm5gCdB0qS9R13F2MOZiWNHEz1Bp4SIjD6Ybg5Mi/3VyGkHWUIOfz+vi9yddOV49StQb
	PL4ijJq5syj7cjthrKhsJZ/8+7kIhRXWhh78I0Nv5+srnowspu1nmLCAz7B62ILAOji1/YKPjn/
	dAukcSkRJpPsdVPxU/Fp/DGoeHpEl+Edf5tl1gmxMQOUBUfcNEojg/IKAqZhdA3c/JTg9ROFKLL
	zXaWjxxjxQ4ZlT58PdVcf9iababKbLO2lukFNu3EdFBaVrIZUeaH30/Fq0AUXUbwFI8VTVhPTdO
	MHQMtQyl38GfMR/UWjLAtcsoJavhcLX4KoIZZC9gEjUL37mpGOjZQiOjymezcBjMYO3yg99LHBi
	A==
X-Received: by 2002:a05:6808:320c:b0:4c4:d8a0:2773 with SMTP id
 5614622812f47-57fc6307738mr1715267b6e.32.1796961203566; Thu, 10 Dec 2026
 19:53:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 19:53:12 -0800
X-Gm-Features: Aa3M54qylm0F2mrwKBBmMPS819ljcr7S8P3IOFVEdRP4MrAHY6gbeNBJy-JdxK8
Message-ID: <CAGEkeHes0BjMV=vz52Q4YXnOS06NKAfh1c-5XyC7Z9N3Hp+_BQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] usb: gadget: configfs: free ext_prop data on property removal
To: dreams200260@gmail.com, gregkh@linuxfoundation.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 22:25:07 +0900, Jaegyun Lee <dreams200260@gmail.com> wrote:
> ext_prop_data_store() allocates the property value with kmemdup() and
> stores it in ext_prop->data (freeing the previous value), but
> ext_prop_drop() only frees ext_prop->name:
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
