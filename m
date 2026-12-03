Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325193;
	b=RWXMoDD5IlCn950GJIP7T7/1J9Ho/OWyG6YnNcHmGqV/JWNI6YbsyXl3UtgATYVRFR9i
	 sKrXd8UrpRT7FGM1CsQ1lax1avxkXRf5iCj9lEHFqPjQihWrpQ44nBwMnGbJHHhTD9OLv
	 eFe8p/ccWAZetiFTC5cdJolTXfQLdqe/fPTVxAMTMdyfPzb2eqSbbstUwPkOBtX90giH6
	 XQL38+J5Lw34PG+RmOvvSKjQM56/Hh+p3gFd1n3ALwFgJAcl+YGLWrf9nJVcJzIov7N+o
	 jR3N9//ETjv+3hPCM1Jd7mdvuJntFQlW/ZKzvbGPN/mb56bS7Ijzsfo9la1HQ58yZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325193;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=42wTZ5fraF+lQQJX0i1wVd2x0DneMBQXw8tnuSci45I=;
	b=QoSfY5LEW8xGakGXrg3HBCP68R+VaUt6FY0tY3/PWUp+oWYAhCpRWiaM+CNHBL4BFIxE
	 iAX+K6UCFxlZ2ACARKzAc//3c18O3WKwYgjE13i3pPQMZSd1sKvnNOKLde7X0wrXfhaZY
	 ETgbq1Pf7zcHIUFAolhjrO1tVw5nYxwyuIdUl0sM1bojfNOy7t+S4moJssQ5/0HV6MDjG
	 AGNk/hVNXFo8cnl7z5zOzZVBUhdnDfVRRSWcB3ZAE3lHxJ4bWnIQZ7bQwdSGssTJJlAfT
	 S/tM7oYExdRELlhDleGljYdw340S9vfS7eRdukILf/bOHPNFCwtUaLuAVUeUfe8u2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=l8yfO9us;
	arc=none smtp.remote-ip=95.215.58.85
Received: from mta1.migadu.com (out-85.mta1.migadu.com [95.215.58.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C518C606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C518C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=l8yfO9us
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/u95vgmYtqJAsWw49KWpMYHFY0dRLZ8JoyvtZjA3zIE=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796325191; v=1; x=1796929991;
 b=l8yfO9usXgwkeUIyYt0/TkgvPAVzwSAAErwCp5Fg2cT+zu9wvzNNQwuxUq0frlKob5SIWept
 fj45ZWZhXc3yS9w7kQQJ3GCnaJxog9fUdv7i5d78GyjwigfsZZ8yIt/dxrPDWIFoq3OzaDrvBv+
 VvAkluo7YGqEpFAyAq2uUv8TrR7igsppV8WQIguOeP9dmtcjILQIbxNtt1mho61iibPXh+wIUHV
 wd3WtpEdhDLsFfJwD75mNIvjGXEkAOyXjR3lyxYe/oq6t8Xf4bUlLo2B7G35dQKDTCpkj/S5Xiz
 sskG4UG1Mn60HIjwUnvrlESdoA/DQx2UMjqGKAgDQnV7w==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e1f8da651f0c695;
	Thu, 03 Dec 2026 19:13:10 +0000
X-Mizu-Trace-ID: 9e1f8da651f0c695
X-Migadu-Flow: FLOW_OUT
Message-ID: <63257343-2b13-4c16-8dbb-eb9850ada94f@nura.eco>
Date: Thu, 3 Dec 2026 12:13:07 -0700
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
Subject: Re: [PATCH v8 4/4] leds: aw2013: Add AW2027 support
To: Lee Jones <lee@kernel.org>, sajattack@postmarketos.org
Cc: Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nikita Travkin <nikitos.tr@gmail.com>,
 Alexey Min <alexeymin@minlexx.ru>, David Heidelberg <david@ixit.cz>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Nikita Travkin <nikita@trvn.ru>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht
References: <20261126-aw2013-aw20xx-rename-v8-0-b6960baa102c@postmarketos.org>
 <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>
 <179622740097.84330.8400831410006108725@kernel.org>
Content-Language: en-US
From: Paul Sajna <sajattack@nura.eco>
In-Reply-To: <179622740097.84330.8400831410006108725@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 9:50 AM, Lee Jones wrote:

> I very much dislike abstraction for the sake of it.
>
> Just use regmap_update_bits() directly from the call-site.

Sure, can do. An earlier rev of this that wasn't submitted was slightly more complex than the single call.
Now that I've reduced it I can eliminate it entirely if you prefer.

-- 
Hal: They're going for the kernel!
Margo: Colonel Who?

