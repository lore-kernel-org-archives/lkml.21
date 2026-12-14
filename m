Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280503;
	b=CvQlPEpKEcm72q2/PdE8MYlY5OVnbeqsl6fS6FaH+/ULRKT1wXNYIbTgfDs7FQ3nYCMr
	 TeV/izxp4s2DPBPXyZCbzMDULkWf3lufFW5rn2eDAsdZ1NjO/jtP6bXIPEkkObKFX/eM+
	 wikypppjA9uoKaOC7iYp70Z3fTO1zZ8snld/rqECT3P3TSZJWjA9g45CEqf+mgxbHA0gW
	 ux4tPTG4AHgWY8sQlFVcagxcZYLB4/2EIuWZEd7QylH5kDG02cGmIyn7JwzG5OdmUWRqD
	 SWh9EOjdC0K4kQBAMgQj2qHQcEwKP4/O5NMTSEFuC9o7nAI1ZBPYFS6TqLFWDQgolXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=;
	b=0JjzI4dOiB70mpcEqK9rUs8bBWjX9WhsLousKIJNM7a9/ZSFMtMApNEca1JlGvvbk7Bx
	 0zw5Gi+dPBaM/XTxppAzm9IBHDGc7p4dUr/ON+LzgWhDsjQAOEysiUTYgYwDL+wX4poPQ
	 NUG+UVbK9FmnHnpAXJbLuX+XRdnMgTBmdpvT/2fBCa3BU6cmduyoQpLob4a3SlKoC+FUS
	 rGRMqbl+XpX79/DHIffyeiAY9mIgV95MMcxbPk7TchT7ZGagYhnSnyzjnRgrDUD8XVEWt
	 xoRnuQ/o54cxUMmOtoN5l+PpW0/2Mhlw1+R+mObholVEkDVwxNILjf7RrBwOc0dfLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b="ir73RfV/";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5145C606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5145C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=ir73RfV/
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so453075e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280502; x=1797885302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=;
        b=ir73RfV/jIiZs1ThWPyduO5F9MXX1/1aWl/fmPKSrzld/+8v17V3dbnO4YDmVGx3qi
         uubRRxZ6UQHbxVJHkz0WQikV1ViENm9bbQVVEX6PqRBMhgL8KtEXeXEytwcMvE1rh/Kq
         /fpUtWYD+teAg4FmSedL0nMwmLqz6uVfM65L6SeN4Yj/YGPqqorH6OpkJ6jMXJYTRUQs
         7na1XbTByQz59rIM6W3XWAJkPdaDvMNjLOYIZp956RTBEhlUmSdSi50YEO0ElOq2VI5a
         w5FEoyW6YiBD5Z/2KU+LhBZTDAANZsthhz54qCXcSNLlW+lSpG0ZdrHcdkXbm7wTVeuo
         qW/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280502; x=1797885302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5IbcbIEtBI8jJsYAbe6JCqzQcMGDidU7lL5uG1exjDo=;
        b=hykv9E+D/+ANRUG3mfIDuRoD2RkP7Bz7WUu9ctlSoyoEOoKKTP7YY//bzbe2zQ1GtR
         w/Hl1DsXz83Z5S5tSRmT4DfSplGHBUr/w75wfMkiAFHClXFOwuBask9RK11OBYWxesF7
         b3UbRAZl6+4tcGantTCOaGnKOJy4n/uLS72maWadREHMSzQdq72ppmgitDohode+3p8j
         EwAWtQnZ2t6T6OZZFiY6uat71GwX7LNMYcghetJA1D5AE7DkbWBlfNCiHbBfyx+FEhfV
         pmaZiW63usd0jcnFrZhr8/TozSdDl7uIUKePT0Y/YpV6wVPkqn2upYpU8aiN31DD4ygq
         KYQw==
X-Forwarded-Encrypted: i=1; AL+hErGHrAcYqX6IysBUsaGCKa2zYQa/4QMziTbX1geHVfmnWlXhJB8FeaoZR1KWWddRPuy2sfo/+r8coCE+0sM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8+lv79HOTByhPbwl5dLGw2NsqE/cz+gCZzsoA2BbfnZ7WvVSF
	s3FiTQB0MN2/BnfxNoL4NfampWB516zkKDKB8kng1UQ4l53czAgiq/zqIFcOlq93440=
X-Gm-Gg: AZFdTZeOnS5/cZKpim9i7tRpZL+aREEmI+uz2ZEz+twmPKulxRvK1Gri0PVhxK7SR0g
	YeWfmGKhKvmm7KIyBpHYgA0ijBmo88AMUqqw8OEk/PmoEstCahybicyobAPP26V8/trjTSh5SCQ
	duu7q0nvpnyajAhHFpOeY15R7bGPyeFu/KX2zbx2IhrSUPs/l+03fKysNB2KGYVWY3F6LiX7ddg
	wQ0jeThLiuPFRjFFtTfb3s93vL8iAVZf4rxGV00jL1ASgxhiVMNaXkUx99WHzhJARSbkC9RJkOF
	42dnuoLnIQOgEaiCnNAXeY14ihPK42+5a+xBTjumbnVbdBz4ojmf5koG5MbNbiY4s870FB2KtmC
	ytsrnB5ok2kZ0iSBQKf1RnW14gkpE7pM/Xy/27i7rvRCxCdmk4dGJXDDfYwScfrsSeqzcP9uqyG
	Oe2XTTKbe9hrLPLa7e/pp4voRgug/mOrAzDvXoxQH4mVuvYaj/g58n9tdnMQ8OlIjvMwclMyxrj
	dQB/xt8CWa91HFxXArWPlLGeHFsWglLOlq2aQAT7NnBLZW5YkhcrD0/LIGkGlznNPcxymfnJtXm
	UWU807W9uMqCDd9d4cUtEDeuIC8YCm646qegSw==
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bc36816e4amr146553375e9.1.1797280501373;
        Mon, 14 Dec 2026 12:35:01 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm23871185e9.11.2026.12.14.12.35.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:00 -0800 (PST)
Message-ID: <9e21cafb-6a27-417a-a110-fa6a857d0bfb@tuxon.dev>
Date: Mon, 14 Dec 2026 22:34:59 +0200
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
Subject: Re: [PATCH v5 15/16] ARM: dts: microchip: sam9x60_curiosity: Enable
 OTP Controller
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-16-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-16-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 11:15, Alexander Dahl wrote:
> Allows to access the OTP memory and Product UID now.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
