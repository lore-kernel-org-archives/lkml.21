Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079089;
	b=2VZ744k2w1pc8CZwoRvQMFUcoHdjxXuJuqZK6ISKe/chT7zWnVmmVkWBgEjUvxQjC94W
	 R999vhlNExRj18tC1eVY5ytJMP6lIxtqzwrRQ1QMm1heAS/Khmqd1iHVg/RJcNxkQ1/W7
	 cV5cajBxFNCvV8ULELOtwVMuxgbikdvsGmW24a3OWKw6k63RXfhLO0OoBNx41biSaltv5
	 EJTtUK5FD2IbNdzmnc6XuiPLgzeydeJbpF0YFJ0KAG1BlSKGtdgjTYtNbYqTx5NCJOzx4
	 I148reVeoArMO4pyPe0dhtgGIJEr+oqdRaGir5YU1fvS4sPySkqtIrWXzj+Itw+4xLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FKacYSG+1C4lLkc6e6s7IdKZOnTp/D8NOkl+ke1vqCA=;
	b=ycuqkW1SgOj8XZCIBubEecGV9yNFQzbga4NoTkk2HHVXeDldeG06+ZA9DxqQZ7ipRCOQ
	 R55w1BpvCJazUEwtMYUui2uCXIsDjbnaOMYZdjQBAQXBYwJG+krEc9BQDsTfmc8QUajAo
	 kQ+tbB2b/D6nCy1YNPNk8PzM3OQRzrraEo1GJRgEUTt1i8X3Mz+j+Fvd0FPWG2NeeH7Aa
	 z1+K9rziyCPwv5QbQtfl06Mu2d7WxKciuv+KpEcBjHCdhDKWFOmlOKuAWfWI6NUcM/7Oo
	 1AwW+JOZf0ShBo7u1E1MFphzuBe/st7Be6BkYrTGC02CLDEe78cgzqX5UBpUcEsscIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z+WlUks7;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34764606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34764606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z+WlUks7
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0213202fdso56840255ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796079083; x=1796683883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FKacYSG+1C4lLkc6e6s7IdKZOnTp/D8NOkl+ke1vqCA=;
        b=Z+WlUks7/mKWoG6gW9TqXERqj/pszpWtU1nCLl82p1kGM9QpsrhGP9h74KRAfrPPa1
         KLTyeu52pdGFkKwHP5oKE5CGU+I17pirpbndkLJOnD5LJTE8u01TBm2Q4toewI9D+OGP
         vc9tS7ncw14Y9XKBSPbLcc318kIbO1TPlWLzo2Br1DMB+XwvS7qLUsfKtL2pXdMmxD72
         p/TQJoJ+RXZlILVvbI7lnuhqWqDSZS97Q1VFNLQk42j4iSNcR6fxAmj8M+30WJlVShW5
         6O4xui+Eswshe/OglNHBNDlXPrhpg1WxImBkshQs68QqR+OKe+U9OvbcVLZce555nmpE
         7Vmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079083; x=1796683883;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKacYSG+1C4lLkc6e6s7IdKZOnTp/D8NOkl+ke1vqCA=;
        b=e3poM8Kwq4d0MlA9NFEdzD2mFuLJH2vt3RX1mtN3dnZIAtpgmy7KlkN3qITxFsPWX9
         FFSD996PpWNmeD2qadSzs5IWzSnu2GMjvh+8psno56ZjuuHqSLrei7pbY6Xxx0yaaUWP
         AVXmcakpeuHtRuthjDLOLov8gHDw7wH/Ku99m0I2p947eIy2DieptO/tUeJw6TCYof/2
         Ke68vbLwYpGQCxmoe1Ifp0h1OC83W62Eea9PaIW4K6VYLM74GVcSB6n+85WDHyek9Iwb
         rTv1BtbH+Uz1W1Ckq1k0knwLn6kUlrrsNL71zA+4DqP5AqoQOxC73uI8SeQ9Pn6AiRLU
         jkUQ==
X-Gm-Message-State: APuU4Z94aRNBEZWAgJDnIu6IsHPIavQLJn1JZ6ZqIHqqPzcEJZJITq4E
	0E0aEihvpuKRcn31EHMI6q9WyeUUyps9bCY1PhAr0JczB0kVmEIJapjjegmOnEWE8Kv/fAJhcrj
	JFeE3cC4=
X-Gm-Gg: AZFdTZeq3kR4V4Fetp933NrVPwlVnLgK2IV3xdjffeysjdIpjxXuViMC1Tbw/Sd+Sse
	+zeqSwAJXQh+T80pWQV9HL9J/b+0pRPqwqCnjLh8EcDPC6z9Odx8EuuHN75ksWdqoWbrgeLYAG9
	D/+pqpNiSx4LtBZxUjE/OuFb4TlOuLi0M1wA2rKUCsRhGC+tXK+QmLO8NKuLXHgy2mEknHqJePt
	hU/K96fkTId6/6DDeG+vYZwg3BLNYTQ5zZHln0xl76qiAh3JfpUnrpu5Q800qsbpBnw7oUpuSz6
	SQRCjk6EaJvl6ephJjkNY5MiwpHIT2h8Oznk6b5+VkWky55qvpzeVQLODUoJqeNbKkNti4xuGUG
	LVxho9/vxpixO6dW3xJkuZoeTLsyIYBC2WSKxa/HecuqQSwzkiIDRzimtO057F29U8EAxELye2T
	Vyk/vaFx0V1RlnH2Sf6LsmUQLfMC3KLEXNCUS+6h8+wBmjfLI1KDXqUjSnRz00I/hO90VWSQnsZ
	MjoLRQsR/vojaAPOEKXchktinQU/bYDXlkc1tJhulk8bXwvItwQekvGtnV0uTsv9gc/Oy7EmTmn
	SgvTACXa/HJbdcbrmexlrROj80nf+Psh/o5MKTS7UVcF6QQwqa35QphNHxWLtcXlDLEVAh3DhCd
	Z3dy9NwVrmj3ZSbY+0LjccGgyooAsnc/DN6Vf76klKz9nbee+IOrFtDPZdwK35iEBvdHT/A==
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr361366445ad.3.1796079083566;
        Mon, 30 Nov 2026 14:51:23 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm172113305ad.64.2026.11.30.14.51.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:51:23 -0800 (PST)
Message-ID: <9f381374-d15f-4d6e-95a5-94f42d22ebd5@kernel.dk>
Date: Mon, 30 Nov 2026 15:51:22 -0700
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
Subject: Re: Missing signoff in the block tree
To: Bart Van Assche <bvanassche@acm.org>, Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
References: <aw2P96WO6h2OxKj7@sirena.org.uk>
 <ab85e3a6-712f-418b-b4e7-2d83dda1d61e@kernel.dk>
 <ce5b35db-83bb-47f0-8297-9d64bf70da32@acm.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ce5b35db-83bb-47f0-8297-9d64bf70da32@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/30/26 3:50 PM, Bart Van Assche wrote:
> On 11/30/26 1:31 PM, Jens Axboe wrote:
>> On 11/30/26 8:02 AM, Mark Brown wrote:
>>> Commits
>>>
>>>    a4e944437cc9c ("mtip32xx: abort commands in flight on surprise removal")
>>>    6e6abd40417af ("mtip32xx: don't mark the disk dead in the irq handler")
>>>
>>> are missing a Signed-off-by from their authors
>>
>> I've dropped them, Bart do you want to resend these properly?
> 
> Sure. I will resend these commits with a proper Signed-off-by.

Great, thanks Bart.

-- 
Jens Axboe

