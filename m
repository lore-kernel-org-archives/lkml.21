Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479584;
	b=NDJqLm1wmpIaroTLKO4oU73ZN59fa8ouUZL9U6OBn+mciqiaD+M0fXVT4MCXpzGTd6dQ
	 ZmK22G7A0gcVeY25VGn8a9dATA1FLk47mQQxpAZXIhnaMmGVm824x+LORKSba1jx0UaY2
	 PlC2TPdHlcHzNFNFPzIi83MlvBlvc0dAPrvFfvuYlniYzwwopktxCSIWKyDW/AOZGjKnV
	 4jhIinJSbB04j3ClK2wvA3H9+UheJ79MrTAHkHN5UdrPvzn0czn8owA3H+tw2lsP+gJpg
	 Uk70r4EWuLD5CDhHhJK53+NPNSv/Ds4xzB+OrmF5x5RvPOSxpY/0zwlUMH38f53mBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
	b=IMzg6CjIfZj/ajRUa8RDd9UPQBJ6qbM3EWKfFlkU600owUXZod5BsZLqy6y0dapk0VOw
	 lcRoYatQroE9xidOCoxspjlduXSG6LBsj41ruY4gaThZxByuIjXJys89y7ZXgk2dHYTyM
	 2jSIbV8L8JjTWi1i1hYYg+evYHXknk1Sct08sDdmauV6+DS29aZ493nruvCPcCjys5l6Q
	 /86pIok6t7lt8RRzzU/dnRCFdSa1EUQBYEo489wJ023MPHo0W5+PUqum3BtI9OiTEZNyy
	 e7gBYPfws9a0/jdB4j80SJtdqSwgwIHpK/3NxFepfLrRfFM7vfkg37xAmKzl2i7fUnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="o/E1sHVZ";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B20606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B20606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=o/E1sHVZ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso2998681eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479583; x=1797084383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
        b=o/E1sHVZI0a4mOPWQuxs2FUWVakwq3yKaP3Lo7P58+oMyL/0qsWE8iZlYkTdGo2eij
         AYhaxtRcdMKSCnAbUsCxkZg4vF30Q3tZOCjE+HicmmzyOVPhoiEufJm1EuVdpo3yIZx0
         dHRMo06fYsbCLiaBj5H0ImSHWXNsSLcNAaAeewVAtZaEwPgpzFcJmboGkceF9n4CGgh/
         +A7L/jx4Gdq+CFBRYNyh+XjDXZ8NNHQPXvhGmMaYmLz7sJi25Az2zCo5b0GWw9m7fCws
         N5bnL7agi0VKQsvcwh8KH+y9rs4LUXTR+fDnAl5TW5DBIxKssFPkfyJl+qkhbPIDvX+S
         rv2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479583; x=1797084383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
        b=GQx0CFRwtopMo8af5SiGURGS5kdfqwTsKksbXgy4avX7ScgGeJa64gdXmDAyYS7mal
         DtwtbxGvtNwAejIrjZuypbkEKXLzaW3O1DC4GyXWsNAWn+M/2uetcf337GXtp+u1AgRG
         l2nTBS28REDmJr3uz7hRz6JmaWfNkblI16is9PBXqMZIn1gsVrqntzqzwxb/xLECxkaG
         bO1iazY79XbTq3S3svEtmvvo/gt1DoT1ylzsVYvv+A8jD+p+rzE5xnaJcfPeTc45X2Vr
         M+/1iVrWoIOYz/QnsPgHcLuluBRSyo0DKALGrGe8nS/iBKt45QNSkMLagbJW/EAc2+cB
         X05A==
X-Gm-Message-State: AB4q+uFNXL2Hi1aUNEsLjsEl/MDkQMymKfw8PgXWJfOdoSpgOxzz3uJ5
	QqeuYVNAU5NN/omTCpJOB0Tp7BjDyvMw9ofQNDKFNrDbHaQa+pxVL8LSj0R37vfNJrM=
X-Gm-Gg: AZFdTZenLc0f2qEy5w23ECZyLQ5u4ObfPpkhQwTaaHsH7ZAOjLOirYxy5J5fyy3Dm8k
	RTdTiI5iLA3a2iMdkdUKogCi5k2lI5GRuokkEvJeKEAqE/9POMv8EK8GhBuVPuWVQj8BZoweORC
	22dLEp6SSL0W2FizkIcRd7KJsPPqcqHZAHyNvCCmeAQ675w9UmGIzQHIgRRtiBXnz4msQnUS19P
	rjSpL5X3JkuOSf7x2pUQxHuxWpHdrKkv9lvwUi/hDyuiXI9ZnL+ZGWCl/DBNuLqpk04CRsPxGm6
	YjJnkDOE2s/bu/UUcPM9OgY8moAmIz9t//Sik9BaDKKaO70+Pe9ZDrtLHdCNbGrodBvTDgZ9w6r
	S4vH75jPn3YjTBxi8vStbi5nRsyZHFF8HoyxPQg2sbtkqJJ6F7EyS7hy2AQwZlETBiUpTQoo5Oi
	g26m/5PzfPHb8Cyj45uVnRUuRcvJgWhLWQVeZ5IiwAWkz2dpkn6VVjlh93UC33Pa6WDmrg07QlU
	RNBWWEqVV3h1bvq2v3UAVkE+kPaBsMTiaDwvrOZKchf+gAGR7XZu0vTpBNy5gNHgx9ViVemcAjn
	pcqxQDaNKpj4bmxvAPympEykhroyz5XCnm5D06tunvatU5eVttV3mTyFLk0lX0lkqCpMoOLFdG0
	4sTAwNuV/FplTkvkUatQ2zPcF3+EyfrNp4EpcbHKZMRSD64s=
X-Received: by 2002:a05:7301:5157:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-387521cab7fmr4426687eec.27.1796479582966;
        Sat, 05 Dec 2026 06:06:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27570895eec.7.2026.12.05.06.06.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 06:06:22 -0800 (PST)
Message-ID: <a7da714a-a058-4c6e-aebb-77ed3eba2779@kernel.dk>
Date: Sat, 5 Dec 2026 07:06:21 -0700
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
Subject: Re: [PATCH 1/2] block: hold the disk while error injection delays a
 bio
To: Haris Iqbal <haris.iqbal@linux.dev>, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261205125510.29717-1-haris.iqbal@linux.dev>
 <20261205125510.29717-3-haris.iqbal@linux.dev>
 <f974c5a6-bdd0-4818-9e36-1071d825aedd@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <f974c5a6-bdd0-4818-9e36-1071d825aedd@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/5/26 5:59 AM, Haris Iqbal wrote:
> Ugh. Apologies for the mixup.
> 
> Please drop the patches marked */2 (this one, and another one), as
> they were an older batch and they got sent because I mistakenly used
> "send-email 000*"

Please just resend a prpoer series, this situation is enough of a mess
as it is without potentially having more screwups.

-- 
Jens Axboe
