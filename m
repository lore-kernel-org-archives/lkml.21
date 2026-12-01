Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169212;
	b=o9nUkxKPPqHyAOCXuGcwDvpMmeG7rqCHTdhlhaazEv4deYubRseju1QrEeYmCSANxPSj
	 +mtBD0PJpZI4uAy/CYf/IC2yQnabayMBE+oXYB9YZs6WoB6P7T8Pyjs+cX/o7Amb5MEwS
	 ohFEsrqBrmFMXtXAmsQ0bb5xVzBQcItja5TzlzI2EUfvfxeDOXbwrY+sh/D6iYeiGZ/v2
	 95ww3fupjAa/soGAK+F4yLlmdtNeKH5X7PRLnkEuQdAebGq4CeMhb5pAren0+FEgfMVko
	 JSOW3jywpKoInZ8q5ACL2FdzfqeSLjJvoMG2f3v5fl6ABwArS4BE2TE9tvTruy/iWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfT5JaLO4Q7ojIGpUwkK+OXbz+mUzgRDbSo50MCHjn8=;
	b=vF40CcR3KMSJjfyJDatSomXBWEAU33FnXYeRKoYqnnQHXdAdwBs3S0GmR19voL50M46q
	 8UAZ4yzm1quBDHc8gPKzjVj1hGjY+VXjbBx4hyYfvUhzuE+XFHqE+GPulsCxWsYkGkjpR
	 4zUwJQYrm9w3psXpy4Or3o1izpgs+YGrzgp7lSIbeZOKl0g7VjBrx3JiQWohrGO/ZEDRm
	 /dmmbZzEt1FMXiDrpGUi4hxE0NqaThpxoGPbEVikTPhFi1HFrT3QmHW/E0dDKgaUvfZLm
	 0/6sdwlk/eGK9UDB+i5vK2FgJNBQPqpAtfhUsctuKaSMDVVfbqshwEIdz+pDwzPSE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=bKpCF+So;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B377B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B377B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=bKpCF+So
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jfHlb1pWZz1XMG49;
	Tue,  1 Dec 2026 23:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796169209; x=1798761210; bh=IfT5JaLO4Q7ojIGpUwkK+OXb
	z+mUzgRDbSo50MCHjn8=; b=bKpCF+So0e+aVy45X80k8XynMpDh7G/oGhjyroBn
	N4JUcSeZeevcPRmD2nIw8ZuDshXLUpasbdINr/qTeajoNGm47i/T1+v4a1IC+29L
	7EL4mifd4SxdMyYtT71BRLTARupomK8DIJHG6qeL9tc0nQAzv2h4x5cn2PLbz+JD
	cz2yiNDgoTxGWKaruMjhO4sf7ljQX02ABJ5HSjZMFF0z6f+3Y0hnDT3SU9b+Ajz3
	dy2Ozwzs5qo8nv532b4I3e1bKGeCy7++1abGygMO5tWCq1jZMAdXy9pdiyNrRdUf
	RY+OY8LL3Vw4sylwMzHvtwzKsPgrk1Gl2TO84itJAr9hjg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id aQBM2etfF7DQ; Tue,  1 Dec 2026 23:53:29 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:21a4:39ea:b1:d9da] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jfHlY3Fw9z1XLwX5;
	Tue,  1 Dec 2026 23:53:29 +0000 (UTC)
Message-ID: <0d056548-b695-4991-b894-e5b9a557974b@acm.org>
Date: Tue, 1 Dec 2026 15:53:27 -0800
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
 <b48558113d26d124b0a9f71349d79b907034ac5a.camel@perches.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <b48558113d26d124b0a9f71349d79b907034ac5a.camel@perches.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 3:26 PM, Joe Perches wrote:
> On Tue, 2026-12-01 at 14:53 -0800, Bart Van Assche wrote:
>> LLMs tend to run checkpatch often. This patch series makes checkpatch about
>> twice as fast and prevents that it slows down LLM-based workflows
>> significantly. All then patches have been generated by an LLM.
> 
> All these?

There is a spelling error in what I wrote: I meant "all ten" instead of
"all then".

>>    50 recent commits, tree mode:     11.1 s -> 2.4 s
>>    checkpatch -f kernel/sched/core.c:  8.1 s -> 4.1 s
>>    checkpatch -f fs/btrfs/inode.c:     8.7 s -> 4.2 s
>>    checkpatch -f ufs/core/ufshcd.c:    8.7 s -> 4.3 s
> 
> Nice.
> 
> Give me a bit to read all the patches but all the
> caching seems good and useful.
Thanks!

Bart.
