Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.109.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392112;
	b=AG9gkcAk3PhJNe/UuH2C9mL+7++lTt+jScNYLbU96TvYnLQg4YWMjPyooOE0hOFzffMY
	 htP6pd5WrSN4RFBVJHP08f1HDsV7gZFHeZj4kYsXPvPDYk7DFQ4crj9+s6rHSHKG0wjkj
	 WXxIzVWv8wgdarDtak1l8WByuEQgKSdfHMHroGMmLn0+ID2V+rIM+m8Gm1VR2iKkUgXNe
	 Uvv5dAnlM45pmMxuhIfbLhfwyqEicYe6lB/BKhmf5fSdXubYYPqYhia/2UdwXyXGke8xw
	 MVNja3/GwJNwa3BkVzv/Sr8uEJnqdD/U3fuL5gh4dBOI7rbitO/tKJeibHIMw+SPz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392112;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=98Y6FHdZ2z5PuRctnxXNs8HQLJXjV6lAoCbIEgkFK3U=;
	b=K0KW3iW3WHH425k19w9SQ2SxCmCrEw9iGD/f5Aw8nXhR9efC4X/xq7/GmSHzHR2tzfK/
	 JDtg9J1CHM0sNW5ApiGGwHLNGkyDnoKdkCnUeOHgTbZyrb7LbtE7owuRigWoNxTF8Cf/l
	 u/AWh5nUpD6uwdEdwVTQ4knYOTzE9tTmmTLWuL5t68I2Z4iHj36TbQYjt1ak55Ib4lnRV
	 WmkMy+F8HG+BA/OQ08WlNcRuLEN8FBomr4B68lwqM++rBNMDiUFyJ0T+tFsoeZkYrwD5y
	 gB2/WNA8jqkqvskpVEBvQD4KDqbpHZkmZ6wLLkPziLH5DMB5NHjRyMwHLgUvrQqHbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kaod.org;
	spf=pass smtp.mailfrom=kaod.org;
	dkim=pass header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=dBALU6zm;
	arc=none smtp.remote-ip=178.33.109.252
Received: from 6.mo2.mail-out.ovh.net (6.mo2.mail-out.ovh.net [178.33.109.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16045606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16045606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kaod.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaod.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kaod.org header.i=@kaod.org header.a=rsa-sha256 header.s=ovhmo393970-selector1 header.b=dBALU6zm
Received: from director2.derp.mail-out.ovh.net (director2.derp.mail-out.ovh.net [79.137.60.36])
	by mo2.mail-out.ovh.net (Postfix) with ESMTPS id 4jy5qT3bnlz40Jq;
	Sun, 27 Dec 2026 17:21:41 +0000 (UTC)
Received: from director2.derp.mail-out.ovh.net (director2.derp.mail-out.ovh.net. [127.0.0.1])
        by director2.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <arnd@arndb.de>; Sun, 27 Dec 2026 17:21:41 +0000 (UTC)
Received: from mta10.priv.ovhmail-u2.ea.mail.ovh.net (unknown [10.110.188.126])
	by director2.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jy5qT07LYz2HKF;
	Sun, 27 Dec 2026 17:21:41 +0000 (UTC)
Received: from kaod.org (unknown [10.1.6.2])
	(Authenticated sender: clg@kaod.org)
	by mta10.priv.ovhmail-u2.ea.mail.ovh.net (Postfix) with ESMTPSA id 866E7192314E;
	Sun, 27 Dec 2026 17:21:40 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-114S008a064c03c-516f-420f-ad2f-da54b2ec32bb,
                    26372CE15C00BEB9A09112C8093782AB7AD54F4A) smtp.auth=clg@kaod.org
X-OVh-ClientIp:82.66.77.115
Message-ID: <c46187d4-934d-45e8-808a-a455c1650632@kaod.org>
Date: Sun, 27 Dec 2026 18:21:40 +0100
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
Subject: Re: [PATCH] ipmi: bt-bmc: Return 0 from a zero-length read
To: weidongw@illinois.edu, Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>, Arnd Bergmann <arnd@arndb.de>,
 Jeremy Kerr <jk@ozlabs.org>, openipmi-developer@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
References: <20261223-kbug-l2322-v1-1-de40ee971595@illinois.edu>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Content-Language: en-US, fr
Autocrypt: addr=clg@kaod.org; keydata=
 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
In-Reply-To: <20261223-kbug-l2322-v1-1-de40ee971595@illinois.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 5270618941071273020
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGPc/VZmSMqWSpXeWTHFvIc0/mAgcpAEoCYZ4MovB3WjQC6wHsOVfK7mnuMZSy/FOvcmAR2jCsnFH2P+dkFXHnhI0FVP9MK2AwzBEtq5PjjvVhMyzCFSifTmQrNKyRbQWQguILLyVp7mRlhu1D2MgdQOTeuW2WpKWixvys71I3CXhgxG8E8ixnyjVor3KSvSGC6bOqFeyeRUHZeTn4rSAsJHOnkLFY2eFCQ/7glVNuLVty7tEGclrF2pps3cX3MnsLd9J7T4gckcDQdKYlQ6IGhtLgS8ZpFoxcmjSg9aCBBGrC8JkUZRBeyKCmWsRSOGzyCeGlxgICarvOxsg6Js7UzVwyTnvw8dodW6b5UT49SM+KhtAaHhgueeCvQTi08S0Uy0KeOnPrJm/Hbdfilto+7YAWw9RYioTIOYsOqayRpYDyvJqlXEgPS5c+q1cr5/Z+Xss3MPxqJGqS7TgVooTy4CcYYBqD8ryGfvXAcwkmwLIB3jn4eTIQHKwnKKvagpzLtnGp66FGqc1Cj/LZnAxS4zwYGTeUxAGDjutavyo0dI6MP43ldiA0Lu+LmzdaEzOu7TbaWWOwi0pf64MCm+sryS+QiVhBFeg0q5Y6DL6ck+lzYitvNMcYYJ1J5hkiwkkNNmd37gv1GRdTe0LcK5uyhD/1BXsuuf/fgAudExFkQ9Q
DKIM-Signature: a=rsa-sha256; bh=98Y6FHdZ2z5PuRctnxXNs8HQLJXjV6lAoCbIEgkFK3U=;
 c=relaxed/relaxed; d=kaod.org; h=From; s=ovhmo393970-selector1;
 t=1798392102; v=1;
 b=dBALU6zmobnd4FKCxR+7KmLteRWG5wqM5VjfAi0v833U8VZKoKJQW+qxsXP4w+JcACf+ia8x
 WU01tWmCziaX0IyKSoh4oicwKgLFWDFaRNzvX2HhGkq8fUXG5CV8Zgre+5wzUAU0kGq2m9M9XDp
 R5VmRNYp+dUFqTuQh5nPn4DIxGkQJrAqj3yKudN1PJ41QrAfVRzPWy5iKjeGahwEoxvbrJ5YJHy
 W0J2c6weP/lYU8AV6/TIrPnBkkDh2NoRrKuITMyWABv5oJBcEqoSEOnQRuazIcuc2cGDcUbVdkv
 WkO3WUAHcldBeOPc5eI2PFOOe5tsRlGjdbU2K5OkWvpmA==

On 12/23/26 23:07, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> bt_bmc_read() limits the frame length to the user buffer with
> "len = count - 1", where len is a u8. For a read of 0 bytes this wraps
> to 255, so 256 bytes are copied to a user buffer of size 0. Return 0
> before waiting for a request when count is 0.
> 
> Found by a static analysis tool.
> 
> Fixes: 54f9c4d0778b ("ipmi: add an Aspeed BT IPMI BMC driver")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>    drivers/char/ipmi/bt-bmc.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>   drivers/char/ipmi/bt-bmc.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/char/ipmi/bt-bmc.c b/drivers/char/ipmi/bt-bmc.c
> index a179d4797011..b7f6cfee0fdc 100644
> --- a/drivers/char/ipmi/bt-bmc.c
> +++ b/drivers/char/ipmi/bt-bmc.c
> @@ -184,6 +184,9 @@ static ssize_t bt_bmc_read(struct file *file, char __user *buf,
>   
>   	WARN_ON(*ppos);
>   
> +	if (!count)
> +		return 0;
> +
>   	if (wait_event_interruptible(bt_bmc->queue,
>   				     bt_inb(bt_bmc, BT_CTRL) & BT_CTRL_H2B_ATN))
>   		return -ERESTARTSYS;
> 
> ---
> base-commit: eecd158fbf8ab790be161d623c0f2a963171d62a
> change-id: 20261223-kbug-l2322-9e7d39c8d65c
> 
> Best regards,
> --
> Weidong Wang <weidongw@illinois.edu>

Reviewed-by: Cédric Le Goater <clg@kaod.org>

Thanks,

C.

