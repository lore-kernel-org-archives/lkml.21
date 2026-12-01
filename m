Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160993;
	b=uKj+G7UEM9mqtxogmCq04/0WwC9KvlMu47/RP9lwngvOZ3NlMSpFum1gp9K7/7mS39KP
	 U2TYzspsZdpc1DrJPEbbAPAq51/18IinCXTGAAROr25zeEWQS/5gHOFQ74rnbKer6yA3V
	 /01BGPhwRiFzrkIYzrHK8xdmmXfVyPwCcjr5gpCZ2MnWKNrru/aiunIrHSp/K44P7Gv9T
	 Cw1Gtr77nYHBYhCiWBwLPRs+yAlnYreee3mMZfzHpGgyC5XMknHJ+TyrqC159tewoTsrq
	 rdQ1zRKPI6SJoUXAU50xjdQav7hgdbFD9bHFTJfaiCeinRKB+QWKjXdWxyz9Oe01/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=phLpiRDpp6txpTeDv9s3TpiZ6SIRxLqZj4JqGQg0d1k=;
	b=rliy1bsX1u8bqcCzmgKJ1MEw4d+2WBqUfQsacxe8l3sKoP3w91wAj+L9NPZGQ5SvF0sm
	 LJs15wxtsJHHAQuO9QXwxJFwOMMzye3q+MbjD8BvuuuvBtC/Yl8NtOHlcVZw+F22s7XcZ
	 GXf+ugb8ZWg2gmgB2/ibHIdiQrUbt0zTmPBX8/E/saJbfYGeV3MaY2/APEtjFhKq+oCtb
	 9IN+mNkOn6aokRyYwXTc17b9ABkTUs8N81KMQnJq4na0SjnhPfMg2mFGGC9yeoutacAyL
	 51LbBvXR26Cxo/B496aPkXy30wpanvjaDXIcBA5a061ZBatte1UdasHmDBJoVQX0Haw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mknqkPpO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFAD606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFAD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mknqkPpO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so7133830f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160992; x=1796765792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phLpiRDpp6txpTeDv9s3TpiZ6SIRxLqZj4JqGQg0d1k=;
        b=mknqkPpOLKvzlUPTuB0I3e8rgd8jzuf692jrGMmL3h/if4IUn9YpE8EYgBHTptHMB4
         S4bJ6PNEjiQSQRrNtivdSFTxM9zWUnVBeQX2xgm4i4gAgmoKQb2+6BKqZ3c/jytCbfVl
         jyPuSl/aer5dZLJwbyRVNjW+meJaeQgM1fVme9BtK8p47xf4QL84BDLpHVuJlPM7VTCc
         s9ErTmv+POdn0Z8iCe8RkBopdFxBw10IlesDv3foJ49WGRI0TCgMjQEOgmf3r4zCZ7hp
         B0BnzUetLTxkntY8kRnS0rjqLanfwGUoEjgI9AVmkn3doRd3gq0VmZEK+fhEfrgMsGzn
         hEHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160992; x=1796765792;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=phLpiRDpp6txpTeDv9s3TpiZ6SIRxLqZj4JqGQg0d1k=;
        b=CnnbJbQd/wK7Yiuj5ZjhzOk8k7qh6vFSpFTXUCwTKBJTfrxmt6kQOqR3YnVoit6LA6
         ZjGLW3hWDi6gVKp6o+vHJ0Kbz2Lz0pAydGNTCytmT22oxU4wpvoZGDZ+1AD7+t/L4yMF
         bgX6Pt87XHcd4tjJaRx8vJISCSXjP1RMbdZcfCBchuvahFTcmOkVQ9fPIX6J9DjrEiyn
         8WDJV1rzEqkuxwN/bEur0M63z42SQCGYOXIfa0daOEbjKnPMnjck3RuA18M8lMe/YOSF
         ZHom1+6WdPDY9WK2RnBt5hjPN1QxHqcTASMVKVMTUjTqVRunXrn1WgdWitK291upFJ94
         +56A==
X-Forwarded-Encrypted: i=1; AL+hErEJAk1W7UozDiunZXsExKaDzNBx3O/pkBX4DPXpHa0QDtGhNd7X1r2OaZlkMp8gdehYRz1srxcr0BVoVQ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+i2oynIiCWULvlpy/03t8iSHQCZMWDU5NYMRpgwS5lT16gex8
	wQM6WpGIFrlMj1UMf+KJZyx93mPx769ZcXJuEE1T/v7FtnLS+o9avyvG
X-Gm-Gg: AZFdTZfPVUmgDoBg60IaURVqxCi36OWnQVmpFO5YjAUucIVbwaUW3uZcU+hOEZoTkCL
	hDDOPJNQQCnOhiccTHiRuAVkHZJPcjjfBrWLVZLnms65uxidQ/3IdM2XSikhIRJPkCJyVXydo9F
	X3ZAJk1ETBMLdfKdkOjx4l3WNzraG7ozXqAZqcoJKtN+xNeoavLSAXbM7ZKnfZYohrhZAxB4lMY
	fjd6SoaTytDOHs/ghFYB19KL0qmTc3GSLEB5Oi5LR6+Rpi+MY4FQ+C1ENWJdnCuCgmHBeuHgbxX
	CbF0yiy8dKqsnukciUFDfDICLjQBDXIn2QiRMXxBjrDwGFgJm3+3EaAekmUqugUee0pN3WFMwM4
	309r/C7hHmCNCi8a3qmw7PboO9aYqCmrkoIB89aD5/yfUFEYin3RmRRYVeXIFVzk2Q8CxEboSxN
	kECHEYJPvGqT26LC+m0WQkVsXYsVIebsg/oz/IyUVM44WDmKStG1ufHnppivIG/pfamftVXPr2v
	MDzaI93GZ25dpftVZEyyZVKb0W7hK+xpdKoJZEnKrgfa8l9f4TFJytBI+AIfcEHqbdbeI1zoC3W
	5AQELwYi9Gxqt7CyoJ3FJTSSbuP0gUVulQWjdbbd9B1btuY7dh8aynYleGZMfOptRqb/qg98WT+
	lu4V/+TRUUF+FqNgF9e4=
X-Received: by 2002:a05:6000:2085:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4abacfea524mr74549707f8f.6.1796160991751;
        Tue, 01 Dec 2026 13:36:31 -0800 (PST)
Received: from ?IPV6:2a02:2f00:10d:8e00:f464:a44a:1989:c4a1? ([2a02:2f00:10d:8e00:f464:a44a:1989:c4a1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d55sm72398481f8f.5.2026.12.01.13.36.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:36:31 -0800 (PST)
Message-ID: <148781f6-ebff-42a8-9f3c-61e08fb0f609@gmail.com>
Date: Tue, 1 Dec 2026 23:36:28 +0200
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
Subject: Re: [PATCH 1/3] ASoC: wm8962: implement GPIO .get callback
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127170039.663-1-laurentiumihalcea111@gmail.com>
 <20261127170039.663-2-laurentiumihalcea111@gmail.com>
 <aw1bjp6Dx90N8Zk7@opensource.cirrus.com>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <aw1bjp6Dx90N8Zk7@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hey Charles,

On 11/30/2026 1:18 PM, Charles Keepax wrote:
> On Fri, Nov 27, 2026 at 07:00:37PM +0200, Laurentiu Mihalcea wrote:
>> +	/*
>> +	 * only GPIO5/GPIO6 can be used as inputs! Note the difference between the GPIO
>> +	 * index and the register offset.
>> +	 */
>> +	if (offset != 4 && offset != 5) {
>> +		dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
>> +		return -EINVAL;
>> +	}
> I feel like it would be better to add a direction_input callback
> and fail there for the other GPIOs. Better to not allow setting
> the GPIO to an input than to error out whilst reading it.


Yeah, I think this makes sense. To be addressed in V2. Thanks!

