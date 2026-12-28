Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483368;
	b=NoEugJcxLUvBXw+2JjfuoRjCLJpTMHedfo/sQ6dnJsiY9Mx8Pug1KbhiLlgS6qGZA1hx
	 PyffvgxJw+5NQ74abqwYP2LwjgU2fuMwd3+UXfN6tIllscmfw1UJau6xIjt1VzPyuQEEt
	 6hlVAZMScADYyxFWpEHLhN5CFVn+utVEXOHkQAvkVlxBKsuvue90aFyE1doNuWbBFSbbq
	 8GTFINorCqrgQSaufUTw3c1jrwYGbP2a1twfnk/Ny/yww1ZEqt0ICM6TEqo/I58JJxIJh
	 sxqhSP1eNGzjSQW9Vj3dvlV1+fxOchXLdTdzXdcbDeFDJ4oPEC6kJqNPlfUpGg1/i0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5dcGej3uXjrNIwsFOhAsDdpWSnPTWB7T4J7H+ayw1Nk=;
	b=iRd1Wbpj+QyluYpl1gCJr9NGhGxfaclw1SDkQ9CJ+ixU+fgoHDgRWj16u1u37WmJV81+
	 c8/Ckj5yKxviWW657CUQuC8nqyuD/QAuD0yLMwVX/9tTaLKxD/EoxbBA82n7HUHKPgDR/
	 8qR/OGjKIGIOwsnb37OgQcXXmFJmOp8zFSbhckuKbGnvn+UTI5ByUDQrmmQoqMzsXVFfB
	 W4Lfa35DUKbgE8Vx74gkxCCcFDQh7TbRNHfi7a5Gn9Twzhi45Re2toVZVlqncNsUQpLcN
	 9DjFMRUZ8PwzvEeUU620J89gNTvVOCr6prYKViHS/d08wF+uMx8KS7GZCfgI+4tHIjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1sPAOmF;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02BE606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02BE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1sPAOmF
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso3615479f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483366; x=1799088166; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dcGej3uXjrNIwsFOhAsDdpWSnPTWB7T4J7H+ayw1Nk=;
        b=a1sPAOmFvX4We4NYtMcHTC4Y/wIZ943OD1Sm5C18bQAS3RyKGsx9keEQK55bliAJ3g
         HABlSdcVA1I3Vg/lpmgl0Xh3S8qLGzsllDg4YX+wV5MAt6bpL4aUVpruYe6LAl6Tq/en
         ylAqmFu2QuW7v6cGzlVkvhdxV3XMNAtKiyz31YFvUKA3wFEAX7iAdn+b2qAR2AQnsoHk
         VtwwN3c5kE+Z9jrXahV9yMmEHCnGMEIBS7BRoVJWZXX14lA23bLfYPOj9ij9LPHcN7hP
         4Z3JzkkJba6KJrcxRnNg4xIij3wBVinjBhIDznKxghuezWQSMeJay/Ri6EoQX8s3RjQT
         dVRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483366; x=1799088166;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dcGej3uXjrNIwsFOhAsDdpWSnPTWB7T4J7H+ayw1Nk=;
        b=F4ahn4OnWAl24VwGfGqI7NFVUbssZLy8+W4RAUQGhNDUe9+sedW+z3wWtbKtc1k9uk
         4i2S3uDlFjgNyvrDeFVskorSXbfZNyUQ+MbObWsUIAipKpQWb2le0NYfYrwrJvBjih4v
         QMU0jwB249vfX7I1PlzHvt1q1lvIRLGlF6EV5vQfkbkdQJAO6lELDYG6nNF9rfF1o+Yb
         vmVfQyJFZHlJvWu9419R7ezgkgklM23wfIXSoaJDU0Ki5nadEfa3KEfivOJfjdoSEd1z
         yh/VYoPd3ve4RXjU1XOTR3pFW3RIZTp09osW3rm2lK0vzWUwXp2kXWlcSQqD6mIWd0+9
         sNPQ==
X-Forwarded-Encrypted: i=1; AL+hErEVKR4+D7LN4DhPk8Q1Y/gUwCcE7Q95734LfOhuzsI/75+RH4/GHGlQwpzNlcokzTKB5vmP/Enb/J0THbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKPOp2CT9Lh2HirsE6Q6Epf4ME8HPcFp0ehz6vCCxLwBcla7Qm
	0b/p2cmi0AIE0B55xvr07VflT3acNKhUmQTi7Zkssg3zr6usrvFjOGBO
X-Gm-Gg: AZFdTZfNFhKBNt6agoMf0U/JlrPwCw/THMwmCXpx4j89VBCMlrySzJHika5mmZuYNML
	HljzSEvJyc5eLwqXRV6kSHLoT96wd6CYCckj+1NpiqRRVzNZdL+ousEK4+x1ayj20V+79W243Yi
	2RBjOqcjH0oiUBzriy8fqlbUQaGrtfgVvAArP3Ft0vRpCgvLw4JqkL1s/1D6I+uISh1/YbAbMYb
	tvLz7xqUBeLCPA91yEt2+LKv1PHb5CIMupfpbOJZm2LONzCQphnOMI1PEbYByhduYbhPAS8zopd
	D88UFFp9ts8KPP3Oo4prct2tHt1R/1AGiVVqWxw8klfN6OOSq6B9A1WrAGfk9w+OiFUYz1/ZM2c
	v1gZ5wW6PU2uEgmGk2s6dB977G1lG4dI57iyFK8nw6TnHbtIu5F9NHRielfdtwWy78X2Gg+553W
	JRIjqVViyZrGJl7FZEHeNrtrcE6Ob7/fG7pY/ImBZ1UvArlK1ByE6ovCsT3GgIpGuJbGYbovmM2
	J6iZyil05jzbMTO8HNKcnIX6aqhnfrjbcG2eTY5ppwwbJlrF+cdZZYCT1Zv+Qzsa9RtHAtw9PqC
	IYBgBYg01nUis6B3ozNgpLfmDf0uhJdaHiJC0NL8v/qus2MINm9k3PK7
X-Received: by 2002:a05:6000:609:b0:4f1:68e0:a469 with SMTP id ffacd0b85a97d-4f168e0a58dmr8208696f8f.48.1798483365947;
        Mon, 28 Dec 2026 10:42:45 -0800 (PST)
Received: from [192.168.8.101] ([109.183.19.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm53947261f8f.24.2026.12.28.10.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 10:42:45 -0800 (PST)
Message-ID: <05af0ce5-395c-4b14-be3d-25ecab54400b@gmail.com>
Date: Mon, 28 Dec 2026 19:42:44 +0100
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
Subject: Re: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and
 elephant
To: Laveesh Bansal <laveeshb@laveeshbansal.com>,
 Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: Ignat Korchagin <ignat@linux.win>, Eric Biggers <ebiggers@kernel.org>,
 Yu Junzhe <junzheyu1@gmail.com>, dm-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/27/26 8:01 AM, Laveesh Bansal wrote:
> Reading from an eboiv or elephant device with no_read_workqueue triggers
> "sleeping function called from invalid context" and can panic with an
> asynchronous cipher. With the flag, reads are decrypted in atomic context.
> The IV generator cannot run there as it allocates with GFP_NOIO and waits
> for its cipher.

Running IV generator through async API was never optimal.
It is one block, it should be always synchronous...

> With cbc(aes) the IV is one AES block. Use the AES library to make it for
> reads and writes since the library does not sleep. With other ciphers
> decrypt reads in the workqueue.

Elephant and eboiv were intended to provide compatibility with AES-CBC BitLocker.
No other mode than CBC (and perhaps even no other cipher than AES) should be used with it.

I think we can limit it to this if needed.

...

> diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
> index 010a720208031..539b18555e7b2 100644
> --- a/drivers/md/dm-crypt.c
> +++ b/drivers/md/dm-crypt.c
> @@ -180,6 +180,7 @@ struct crypt_config {
>   		struct iv_tcw_private tcw;
>   		struct iv_elephant_private elephant;
>   	} iv_gen_private;
> +	struct aes_enckey *eboiv_key;

This is private for IV, it should not be here in the global context.

>   	u64 iv_offset;
>   	unsigned int iv_size;
>   	unsigned int sector_size;
> @@ -321,6 +322,11 @@ static struct crypto_aead *any_tfm_aead(struct crypt_config *cc)
>   	return cc->cipher_tfm.tfms_aead[0];
>   }


Milan

