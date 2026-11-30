Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079017;
	b=HGnhHL6cNCpVfuQvVuAIyNEhxlAOlPsD+tJ28ouJP/4NDwNRJWc1/m9xIga72nbiB+FD
	 LsnW/lmjRGhGpEHiyFWWS16PoEa8fOwVdgB9FP3ePyTCKqJFAs/pl7DT5Pi1XlfsdC0xw
	 /FPRSSdyto+gGIYH3rKJUCSmpKlo6GgRAhi6KTH7cEkflFBErUnS7aL118PQdMtNSkacr
	 HKJaZPqXfDWfM6h5PiDJVBTGBoC+yMQ7f+mr8A9FMqVl+QAeoWRELnJr0ASPWhR5nUG/w
	 J8+kSBbYLh+WfJcvpcBoJLLF66jk3fPl+l2qezOFEqww5V0iQidyNBgd6O2YSoJbTNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RmKOv2pW3SvjdnloxzqVAh1vIbY59QQkvHTyIvxFv3s=;
	b=C0Mc30PafXNvUjCMzxcFvkmi3EZPOagPLW4k09szyRqVK1PEzkATudh34i1m4gmQfL4Z
	 L0vNxtAT4uVVBgzHQ+76anxLxQc0CMkBBepIvT4aFrGQbICwoQ5OccWaCexoFHhyVaOup
	 7t5Vox0OtwgL2mqldGrFvXJa8M6EqWnPeFus9r7kl+goibPOrF5G7mb/H/QCIy+L6m3lN
	 7Zf4VQP2rxMQBcvQ2JW05p1iT85e9BAqkhqgOAaII2hdirrCAe0y/7viv81qt3d+XgB8l
	 DG4Mw2UY2+a/EnwV+0PbWfjRjOhXWsRy5grtYX7gpPfwMIQHyT6B7l2lFeQLGuhaH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gX9ZyhyK;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C969606A31A;
	Mon, 30 Nov 2026 22:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C969606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gX9ZyhyK
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jdfP40q5Lz1XLwXS;
	Mon, 30 Nov 2026 22:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796079015; x=1798671016; bh=RmKOv2pW3SvjdnloxzqVAh1v
	IbY59QQkvHTyIvxFv3s=; b=gX9ZyhyK/W96rTBZaZx9UnUjl+chDyT5shIOjOTJ
	vA9jYlGweoLk2JLIsZDRzUepymH2BUDDNh01ojN1R3cDOKWz/E0FVtO9EhVlak2Y
	XyHi2bAaQQXvzeZXwILTfllr8ZeiPF7j7qflzizdwlc06Xg8O00bNDbykAPPSovU
	kbvRrZId/Lk31V/kMYSClSjWqtL+W4pHKWn14163+jMWOiPk6K0YDtSmK3zrzGoV
	m5E6hyAbjIYHrX+ILSP5J4I+XNwhXTKyWjIyOPtg45v0UiR6dPzrQVBLcadMzCFT
	nwYQdMULVwr3brByyRIT0JN8ebGZFCANgFnhV0d7yyM1Ig==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id VEySGenxhpKA; Mon, 30 Nov 2026 22:50:15 +0000 (UTC)
Received: from [100.86.177.251] (unknown [104.133.214.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jdfP26ssNz1XLyhn;
	Mon, 30 Nov 2026 22:50:14 +0000 (UTC)
Message-ID: <ce5b35db-83bb-47f0-8297-9d64bf70da32@acm.org>
Date: Mon, 30 Nov 2026 14:50:13 -0800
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
To: Jens Axboe <axboe@kernel.dk>, Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
References: <aw2P96WO6h2OxKj7@sirena.org.uk>
 <ab85e3a6-712f-418b-b4e7-2d83dda1d61e@kernel.dk>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <ab85e3a6-712f-418b-b4e7-2d83dda1d61e@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 1:31 PM, Jens Axboe wrote:
> On 11/30/26 8:02 AM, Mark Brown wrote:
>> Commits
>>
>>    a4e944437cc9c ("mtip32xx: abort commands in flight on surprise removal")
>>    6e6abd40417af ("mtip32xx: don't mark the disk dead in the irq handler")
>>
>> are missing a Signed-off-by from their authors
> 
> I've dropped them, Bart do you want to resend these properly?

Sure. I will resend these commits with a proper Signed-off-by.

Bart.


