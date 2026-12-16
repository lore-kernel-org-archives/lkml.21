Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432578;
	b=Huqi2YZp+Zst75IowL0exDHqHphflcEzGxZUu3mJtUfyuo77tMFZ9GMQaMqsNMvytm+w
	 a/9jaILxevfoQwfNRNSPLOHaL5hCxQHkIQ2CEwJZ0L9bF390pjYBs+tipdjQjkMUX3rSm
	 kjIEXLS8N27t49G22nMQxTyQrASlatOwKlJBboWnE2t6c8NR5XzUOy2IZsDI9Z2NKfxL4
	 bVYY5o1GNNw+EcTqyRv/OtU3rReZZG+eEtNiw/u7eCSH5XCI+Izsaog5UqnMpfpHAtxRz
	 rdvlEyehzSBZNde8dmgAmtpS4TsCpeoAfimRsknm2v1l7JQeymSjcwdRzRsof11fQXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
	b=DhM0lc0kQmp3W2Pm00j40I12MEV9bK8Kqnpm00N8pORgmYH8PpaIdxqHV9KC2nFnSb0D
	 qEmk9bVIq6YZZddM4LeeAD84cVNV3T7FXKHp6TIenxLUM/sFTJ0/6RTX7dw4HaODWpEdy
	 yZEJrmC8iwodhX69kFFgJ4f6erInO7f8jh2Squ7DFBWpsf1KEjWD+fG37FdsPeBe0OA0K
	 eqWk+GQQmGGhHD6mLR5KGWtEVgg5woRWqluni0blBCy+5AeEL7RIAXG5stuwtJUXFU707
	 T0TXHscDMbMXZUAjhMTlabgWUpJYjjbIXQyIn27e3ylY4gjKrsGmn59X14iMoIFfZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/62NxDX";
	arc=none smtp.remote-ip=74.125.230.194
Received: from mail-qk2-f2.google.com (mail-qk2-f2.google.com [74.125.230.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBCE606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBCE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/62NxDX
Received: by mail-qk2-f2.google.com with SMTP id d75a77b69052e-55dca649a63so10698061cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432577; x=1798037377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=d/62NxDXsGAS2ihgpwkJsd19RLVGGHHsEAl02XyNXv53pRwbGWNW34nZJnQPkWE4UT
         kTFw1J1yhlAeJ5384fi9TpVueCtyZWozPgKM5yleCggpgGYg9z/ImpstrIZYDTCF3WkF
         rpjKf9snAxAdj/T5B8VCB2G/6oo57DRZckpvKn+LxFxTlA/cHF/zhyepgUSll1aEbWsq
         CLHBKOTvSieV5r3sy6q2gFt0JDd6/TgkvA6s38lApday2WQjXOk1SinyGaPK5230/AaN
         576itnmNxQtYhogBT/ktF1vVlfpPGrX1yB4NBrn84QxPASLuaWMvcvGvcfORBigSsePu
         pIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432577; x=1798037377;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCOTLQW+7KwYIc4cnHnn7YHFyrCGaUvC2mBxR/xP2hc=;
        b=z2dHdm5A5Ii6LmtKVbN+O5ySAo0PasuICuyDapQdK0N+Sgs6PfUnnUfXjo/0VygwJ/
         QrGuvDK9zrbuu+0dEINjuSQOzqpKdiuh2RXv4UNYuARBIphNlCtYJVJSbbXV04Cjf3WD
         p5I6R4FkTrOhvQ0eIJErErIlDCBXYIr5b0+9dyR5HqI7F8brRjL/bWm/AIeV+XFI3PMD
         nhxy1k1jtX4JxPEZcSyj4n+6es6oYONT60PyeRD2RuQcDMM4k756StVJ/MuJxH4Mx4VJ
         gZSqCQVZB+AINcaC/FGDLvgyeGqomykmkbn5NuQWWWQre2yq3IoLGwkEVLspxaj03Cv4
         p+iA==
X-Forwarded-Encrypted: i=1; AL+hErGJQMBki4Hh0LCNA5SoBILy0Wm9c/U5CvpfPkcoXakBtx77HFJ6Qjg2xZoGC3woH6xAxGnsMWFitwUR1DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnJI+Qnd5zzazSLNI6HdY9yemaJTTHqTmnZlNGz754y6fxUGsE
	PEHOgKQjtx1XHKcBdST6ddJtfmluIl0HJIf01pWu7XMdT8LBGkGYEoK3
X-Gm-Gg: AZFdTZcPnRIqvpI+WhqTU4VTfFB8oiqI8YFAF71ukxjHxHhNu3TAs9UPCS3layTSWdx
	Gbk91T8BjyBwSNt0DSssqn5d2JlUKAMVnHJPPm1LHP4DGG5GbnI0lgXAgrZ5ss14/owbI/SfSR5
	kOzUZP9NGBbIkkj7FuiFd2IvDzSmhtXlj9sDY9aEapItt1Lzhmc9fN20MGvuXRdtRIY0m33oQUp
	YXzE1nsPaCFS91Wp/oDH0kvHWMtvqeqiSpa5LcsckLMk5e9SFt4VuSSBrbjY3wf5iJbua3RwMyK
	stJJJZeZHooRnewuRy05mxlzVdRCJZsgrKCTEbsJhHn+RlqNw3UevIw0+KxCXyKuxea6Eb4XqtG
	SKyXPpF/fV1mF0sA5183aapMPA4nz/tsKbmqHRQhF/0uN1a4c0PA2APPbkjGfTeL28/8xNUm1pG
	Oi7selVMDgiZ/zfLgJfDoCqP5q6JB2Ao9B4/0hGwBuXJgtO/g5bZ1BUTyxh3yIcG/BNCEGHQrP4
	p0hXV31nidhiy7Kk4REkXn57EtSqkd8RomDhFEb4LmBdqbFE7cfwJB3XwWHeKv8EMRCaI9yaoup
	5fzGRkNcvXdbvrcTwCTpfWaq55m6I2mKIU+vt53ZApp1XFeykjR/oXlE3A==
X-Received: by 2002:a05:622a:4d8a:b0:532:caba:3ade with SMTP id d75a77b69052e-5603dc94a7dmr54118761cf.28.1797432577022;
        Wed, 16 Dec 2026 06:49:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08703asm20550361cf.5.2026.12.16.06.49.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:49:36 -0800 (PST)
Message-ID: <88fbfe02-9089-4bc4-a811-cb62c9cdcbc4@gmail.com>
Date: Wed, 16 Dec 2026 09:49:35 -0500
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
Subject: Re: [PATCH v9 01/11] nvme-auth: modify nvme_auth_transform_key() to
 return status
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-1-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> In preparation for converting the DH-HMAC-CHAP code to use the
> kernel keyring modify nvme_auth_transform_key() to return a status
> and provide the transformed data as argument on the command line as
> raw data.

Nit: this is a function argument, not the command line.

Otherwise looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
