Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062217;
	b=fGus7G8VWJp2vJgbY+w7ac5m3JZ6BrVcUuDzbE7QfrWxLTFDVYxLFmsVAvHGiWAOg5JU
	 7z917MKHWxAP5qjHK0a6KmG5T/XI3/kUe3ATBuJufZvtC5qzg57rB2qysxMYxmKssu6By
	 9g4pI/FFGgTkffFkFYh6xNCB3++qtT0xbEWM1R3VOGjdWwNgXoMQxGCcd6cefxaClko+Z
	 0/1QXPrUKHeCOHnrt/Rv6sCbLPcxyu0TtIJfsq/VUyNIov6lFNHh1xFfq8wQ7zFl7gA2W
	 4Rf/OdaxWgeoRMoJV8x94gomfBJ/8rpLtz9cScJWInWZ4zNuJckGUtZrb2jAJUHsHPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062217;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Go5yu7pYPkv1OF0elac/5siCEnQad3DwUJYohvG3/Xk=;
	b=m0dGfGct0VLckMuk+9YDbarWJkSl1DmJNlk1Irr7+CDm+ChfbQxg25DOogzGwdf0uSjW
	 me0HQSO5jpY79SuuZ9OESUzQwmNL2SrIvGN/O4TlpEdBLGhjiMmPrYem/iGGlAUbfJ91e
	 9QpNhfUkkCofWpsB8/5AJ1+d7tdkq9alhXWfq5FfQCxf5J3B2POPKDYAZpmbgAfbGr5NS
	 rXOm0nVx8X18NRCNIJhHtJ5lOEKWxZa9ktW4TxLqrz8lgZoRUxy5B1DkHA9pLAItpvh/Z
	 P/SQ7fHTr1ICLsGKQROLBYjqfbULg2UMXo/xuoSGtwQZYnIvbfMQ5ND7O6WcqUOI20Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I6sQvsjg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="tbC/f0SU";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321BE606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 321BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I6sQvsjg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tbC/f0SU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796062216;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Go5yu7pYPkv1OF0elac/5siCEnQad3DwUJYohvG3/Xk=;
	b=I6sQvsjgorMM4TarIrGUFSCOEpSkH9wDE1qs3/fZ3tBpLb/2dJokYWJtGzzKya5kKOoY2i
	GS8gBL92QETphBWCiZ0gyRA77cjCWZqBW43yI0KZZV9DfLRpCbV3NlvaJBy2JRERTLmlbq
	jOJVtU6wU5PGzdoDbThkR7U92UMEF1Y=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-70-BreE0z67P_qDCXSCzYsmfQ-1; Mon, 30 Nov 2026 18:10:13 +0000
X-MC-Unique: BreE0z67P_qDCXSCzYsmfQ-1
X-Mimecast-MFC-AGG-ID: BreE0z67P_qDCXSCzYsmfQ_1796062213
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so4309657f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796062212; x=1796667012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Go5yu7pYPkv1OF0elac/5siCEnQad3DwUJYohvG3/Xk=;
        b=tbC/f0SU6Hy0MP/p0kG5ufH/QiqOyEZjQfTV4iMzOHV3Z3xLViOrckNWRZycqbJI7H
         EOd22EUEdgiYIWlzZOeQGyh+PJNwn7aidtEW/uWUZX5pT4R7ZoDMHhxnzzsF0Kj6Nf6h
         ekEO6c1884UqGdB7lkqkIDHtEWnX9XNo6Xyboki+dCiipVuQ0LDPkK+/588MRvAfp2qe
         gxnAbT60DkDeDLRgyYMG2lFgqhkc26alO6G2jwnLWD593JAqbv/hXgH2G5jAL3i0i9ed
         7FGcOYqh7nFeWQVAEJWJL7+GqR8P5kUrPDJsQ6SwkW2Cqg/yu6A9IMAyqKrMNrbugRNA
         OG+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062212; x=1796667012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Go5yu7pYPkv1OF0elac/5siCEnQad3DwUJYohvG3/Xk=;
        b=fLnMcaDImQ3TmMZEMVuHuqxn77aF7sBSOv7enPgdw6zRsK6LAH6dFhowkFwj4S/Pk4
         9NDHPKfLi3CqlRqq0GCVMXcgaHsr4LahK1S3wuJEIftzZEaEfsshmibjOLdkc6g5ab7p
         WZGqdLfbCDWM9RUP/+ZNCNhqSeUz0OgOMFtUBOfbj7XDRwiZhqLzxehtFN/4kMxxxLzc
         JGKkzkndGSlOtM9qxOB2yIihpDwC4O8KxtL2w+3y9TeeSWWKCV65fIhhGrT5BLRWi/Ir
         JvCzjfmHXPDsfLEyNifhpg3dSyqkigFDzMa0QY/lGp9cqB78W5UXi+A6ATUyF0m7hJb7
         vmPA==
X-Forwarded-Encrypted: i=1; AL+hErE3l7DsCwWFw4NjeJ8K9HqJagq366tqzHTEV6SjQSIlL2h/Jlm4IuzcIcFyc0vyWSO1/OSjYJYsCloIAd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dENUjuwSnkW00uJ4+HoWCk/AuD0rpjCn4inVH1wnPzIixsHpO
	Hx73R8CHdn0G/f/C1ZapNfYZgaiEU47z+sORt4iuQe03unvsGuvuoU4iP6w4/dOp+IcciBjv7i1
	7Uqqt1FzP0raHJc6PG37Erh7tOSkIjgCfCvwqOarwgG08X9YWUQyACwdy6HJGKtNz6FKy4EysYw
	==
X-Gm-Gg: AZFdTZfFOGE1rrBOySPp2HixE0DzMZepCZG5Sr6f2juA5q3fzWKTH5327GapAdn7OD/
	S+9xEjgZB4dOK+95CsyaYzGzXQb01tELPk3AT9c0jfKA+UQ8B8jwOo02/ljxURzP9W11gX7A+a7
	MRObVK+kjCIwLYuX1TCVczXegJ/5Zdw+UYTqeUutSbtDrHyQ4fX/if6CuvN0VAtOkYcFFh3gZWb
	qtM4yTSkLwfdnGEJ/g93ke8rlVaxggxNNlowukW2ettdcvu0f8pfrCnEsURO0spF6dg71BDEo6c
	1J9Y9QQ0mv2bSmzPeTkk/wmnfZmAdLFWEyAp145aub3UI9s2bjEkLN/hxWpojJUOAQY00ICCUNp
	6h3HmFTzHlKQ4J6LcSC4fikjzsJl1S2bH+++DgvqD4LgFAJdEoDuOLdn+CFoaLweIgKWD/Uzmfl
	7cBpn2J2JHMhNS6BBU33rhk5qU5Sjjzcrx9VUjAzfrZP6Z
X-Received: by 2002:a05:6000:290d:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4abaac57d04mr75523606f8f.7.1796062212583;
        Mon, 30 Nov 2026 10:10:12 -0800 (PST)
X-Received: by 2002:a05:6000:290d:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4abaac57d04mr75523556f8f.7.1796062212094;
        Mon, 30 Nov 2026 10:10:12 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm65687994f8f.1.2026.11.30.10.10.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:10:11 -0800 (PST)
Message-ID: <be6e2fd6-3bd5-4f26-8a16-91a6472e9a88@redhat.com>
Date: Mon, 30 Nov 2026 19:10:10 +0100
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
Subject: Re: [PATCH net] rxrpc: Fix overread of short key descriptions
To: Lin Ma <linma@zju.edu.cn>, David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>
Cc: netdev@vger.kernel.org, linux-afs@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261123011302.4032262-1-linma@zju.edu.cn>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261123011302.4032262-1-linma@zju.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 02:13, Lin Ma wrote:
> rxrpc_read() checks whether the key description starts with "afs@" by
> calling memcmp() with a length of 4.  The description is an arbitrary
> NUL-terminated string supplied when the key is created and is only
> required to be non-empty, so it can be as short as one character.  In
> that case memcmp() reads up to two bytes past the end of the
> kmemdup()'d description (which is strlen(description) + 1 bytes long).
> 
> The result of the comparison is not affected because the NUL terminator
> is reached within the first four bytes, and the overread is normally
> confined to the slab object, but it is still an out-of-bounds read.
> 
> Use str_has_prefix(), which stops at the NUL terminator.
> 
> Fixes: ed6dd18b5aceb ("RxRPC: Allow RxRPC keys to be read")
> Signed-off-by: Lin Ma <linma@zju.edu.cn>
Not 'net' worthy. Possibly not even mailing list worthy, but we
can still take it if David acks it.

/P
