Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271293;
	b=qbx2wM2AqCddgQwOAwwqz73asDfZ+c7X3NtB4AlRIv2YqqKYybV0yEgI66OWnu33M8mN
	 d870qx/4PZJK5tYgCCqEEQEYP93qKoW0K6s+sm8s+6m4OrGBWISL0rDsz5RawesOHRdyu
	 7wAELApv6TrM+7GTUnQxLWNxhu72mVMn+oLUxWpMq0eX0ij0GtCnNgLBt6d+pWGml30tY
	 5UasDYZylbgjZmA7YvST13sRPa29dvBSgL5QFU7r/aM1zweQYfi0NOo3c/QG4Ot+FH87V
	 2nStdi+LtexxSNz+gVTzgkrPUmI2d+6DhVY14n8ahIFrjun/+UgX7VTjaN9ZHqYuRtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r0nQk13k0ocFlwSF0dd8tcJUdLGYrFOBSGkAsnGnA7c=;
	b=hEB1JVvDzWQDfI8E4MJ8gyyXwF/3klsNrDyF8S3Wg/4ebZ1QLPEKVhqM0tT+/Uo7mBha
	 cQpMBio7ZgUF7UKfINC8vQpgo0XNvB75iQ0armC+BQXnOql/zPt68viiU53oxN8zHUPhd
	 e7Vbm5UaXo67mNVE5OP0xkwrZ89sJ83wGoI4RhOuJl/rSheOkCTy7l32h0uJ+k13wIKy7
	 pAU20RHRdzsqoon870/X+frX98tgRnnm7LCP1PWpfYyvpufqHoJaud+CubXf0B7MUG3So
	 oZyzBUb//spdNI5lm6hR5gaMWgal+ff58BjFu4rFwAUfbL3ioYdB9++q1IdoL6K7hMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hxKGXlPO;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3A8606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hxKGXlPO
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jp7KS0xbnz1XM30n;
	Mon, 14 Dec 2026 18:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797271290; x=1799863291; bh=r0nQk13k0ocFlwSF0dd8tcJU
	dLGYrFOBSGkAsnGnA7c=; b=hxKGXlPOm+5RgueWaSuKixaTeMRgHyjwWWgTZpoN
	Yp+BxLaKS7kiUzzNL9cQtRFB2grC/TRu/zJpo+xko8SCmzt4AaYkBoVXuwmtW/BD
	QkRjE1XByuv/KORPO6omSxiXtrZ1tj83qRG3Po5lrEMf83Taok5sTDyutxueFmSw
	1iM5CZvWvsa53VrfYiFdKLyPprZaVUc2kHDJpxEVp2AL2vV9wlI9Q6dM7XTp7NMt
	97uJlMjGrPvry47tHBvPgopjxHLB9OGiO6o4iFBvcyOoolhcMO5zMCYgLcBLQ/Z2
	VCMuC8pjcRPo6uup8X5zHpw0DIu+b2MKuObmo6yhOGKaHg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 06sxAg3So_rD; Mon, 14 Dec 2026 18:01:30 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:ba2b:b9c8:cf31:b683] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jp7KQ4zl1z1XM0nl;
	Mon, 14 Dec 2026 18:01:30 +0000 (UTC)
Message-ID: <1dcb2c8a-2f29-44f8-b7b7-e8391a6f6f73@acm.org>
Date: Mon, 14 Dec 2026 10:01:30 -0800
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
Subject: Re: [PATCH 00/10] Make checkpatch faster
To: Joe Perches <joe@perches.com>, Andy Whitcroft <apw@canonical.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
References: <cover.1796165270.git.bvanassche@acm.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <cover.1796165270.git.bvanassche@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 2:53 PM, Bart Van Assche wrote:
>  [ ... ]
Hi Joe,

So far only patches 1/10 and 2/10 from this series have been reviewed.
Do you plan to review the rest of this series?

Thanks,

Bart.

