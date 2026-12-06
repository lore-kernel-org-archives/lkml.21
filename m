Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564538;
	b=5rBq0CjgdwWT98YmIhQUl0qYGG1X5Jjl43J9SwzWt6YV3DalyvaBf23m3kINkxzGJB0o
	 ocobK0jwEHkB9ilDU3jMGDLV+9TRmOiLZIwp+cSlsx49eVeu9TJfp5LNexqLqbWsFO3nh
	 amYH/8XDUr2UReFGb1mDhGBeCtH9mAolvycWJgxyX3U78t8UV3YSQY0ZLQtdXYQmKHO1i
	 zfCVIa+bcG4yM6JRA20n2zVD8iklRU8az/nIvFapt98w8OoOVmwlroT2pi+qIn7ENIvaJ
	 NWZGk4CXuEbiAqwVCvn0e4pBum4k6SIl6iXjomcZTWJDHw8EtyLwrkv0dG+9JMjnMaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wMJ1/b7DHpzr8amAmRoZwvn1abAobI4hDn6IyM+XD04=;
	b=fdyAchGJlSbvGetFN2VTn+PcVc3QtnaWluvnou8KDd8GjzTmMDGMoWEAMDyHW+yVOt1m
	 FVJBVniZY6wC8cD4Zbtq8y+e2IJlQFmoxHEq/WCaKwpEVSsq616bsonOOgE12hKcpv+1p
	 OMLdEKU7bPdz/99QsganuzP0Hr1kH5ByfHwlK/gUOuHOHYffptDtJTOn0xZVIAgKqBgfy
	 OZZsNUgcdEr6P43DoQ42d18iUdz4zFq25La9g0FGTUbW3dKfQAyr9ClZV+9tJmkc+BYdm
	 mGt/wWc6ojB2hOiJyWC4Rk+nEDhF17KrG/iQDW1BXkfhRAhmias98m+YKaf0BxF1ZnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=SzcUlp99;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A10606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=SzcUlp99
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8253bc5a613so1737664a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796564537; x=1797169337; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wMJ1/b7DHpzr8amAmRoZwvn1abAobI4hDn6IyM+XD04=;
        b=SzcUlp99v6mjfyVsVzY4yUZy3VABcKlhfAC4H2jimoTwgNkDndocj2klSviEeQCQXY
         C0BVvS74jXKyV8CrTM3Eq2wH5+QGrhszl5ehFZ1sn+alySDErs79quWB10FxR9nOahT0
         TMavLQaT2C5RG2TlzMYFaf7G52GJj6jQsihsjlzSwYUsql12LqOl1vCmvt4EnixeN45I
         6JJtI0YCbMbPawbl+iSem1wWlMA+GnQ90aIt3FrBwqqmIGJK4qZBChbPcwo7mlgeMxfb
         5K5cH744hxHb9uQT3cJO+fEghDY38j27YX21/yTaXi/oTSobIDSAzX55OqOv/gNBUqrw
         MLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564537; x=1797169337;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMJ1/b7DHpzr8amAmRoZwvn1abAobI4hDn6IyM+XD04=;
        b=JiWdpUyNmEya6ytGwi/XNeS/XS82w1Jwd22S1boIv4xH4nxxPD6wKF/xE/k0uILsNG
         jrTU0HeqwHPiJqOfrEt44J56Lgj4iRuC8bUS9sL0PYHv4JDeCUCuwVm0t+OULYm1TGEg
         vDtYtvxShlZMuRkCob+kYzB4B/WceNBGwahi1DD0eer528UT7jfGHWzp160eG0C8zY6G
         s65fPZKD1lbmf6e0WrC213aX0BJeMX1bBBXs1h9qzF+cwXt9w7XrLiDXe/V4d17OrLYt
         DIcSb6dSdYfzcBaf8b2FVvDNN1unGD1h85mLQ57qF9eUWNBFfjtKU7DKXi9D5THEqTaB
         2D5g==
X-Forwarded-Encrypted: i=1; AL+hErHwBETY02gnspZw+K7bKKUQZqMP+8GFYBF0CtAfdrQf5n72QelJPLK/wmw0+c34/OaPEJatONHnWHz4Nbo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7w41roa9Rz6v6lMu9bVUwF1Yi+U13ceQsCHe2Ef57U2fl2Dc9
	xVVwuT4edYgLRSytRCvj4OnCqmtUt3kBr1Nc78n90ytbbn+tTuRrCQ+2gSSixACj5Zs=
X-Gm-Gg: AZFdTZfOzUdHE1T9xyB6nglYjcD8kS9sqELmmScH4buGxXhWLooKEGUGebBa8hTSFL0
	0NNvHc9gR3f1950QGPl8vXM4SV2akqfZ99j/lzpb9pePmvLtNOFEiKBiUcDRnto0wVDpFnn6HyL
	2uAIm7j6f+d7sYisr2D5th0yK4mfRCXH2/bo6E3Mqjuv1vFnRsFOTLv1nH9eOURwMtY8lu4lgz0
	PyaC40HlfxpiquLxP8fyHx1lxTDsKNyFSEEzwP/v6B7/xQDxu+HjkwgYIitTSEZaxR3oMmJd36H
	OLVc4rFakK37687aRDsBHud2QzF5+jOW4PnQVJh/VZKOSjrDNQebQNgEG6zdBVmUaWtV0ZCjPzC
	YkzGGlt5R1qpaD1muFKERWvUWfvtwI8nq0R7+NeFR4VIjiX6OyD7NjxGaN9iTlqK2UlosE5AKqe
	imYXZFpTAo1bSuz1D3vwW9QspgYA5SHs4MRaDHXZR+MOT7IXY9ektNAFfRUhlhYmqMkatunkzXy
	DxDK/XGSvEPm4riD6MJtrj1TBgAGbuSD+CZMf0ZaFq0d2SNgfCfgytgHriNEnylY1lPydbOcHeF
	k+/Q3RxRbraJYZt5ZHRS8RitdJqZdOb20KClK62TVuRN1ymoR+f5cW2EZJbzBFoNOFKOK6r6wg3
	BXvYbayUYqvQha01bFpJk/tuRQrMz3iuHmuymwdVwyrdi8q8Z
X-Received: by 2002:a05:6808:1490:b0:4c4:8ace:cce8 with SMTP id 5614622812f47-57f203d919emr6502207b6e.8.1796564536962;
        Sun, 06 Dec 2026 05:42:16 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:e12b:df64:db65:69b3])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750ed2sm5665908b6e.15.2026.12.06.05.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:42:15 -0800 (PST)
Date: Sun, 6 Dec 2026 07:42:10 -0600
From: Corey Minyard <corey@minyard.net>
To: weidongw@illinois.edu
Cc: Andrew Manley <andrew.manley@sealingtech.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ipmi: ipmb: Limit received direct messages to the rsp
 buffer
Message-ID: <axVmMqo65nW89x47@mail.minyard.net>
Reply-To: corey@minyard.net
References: <20261205-kbug-l2241-v1-1-34998f379a33@illinois.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-kbug-l2241-v1-1-34998f379a33@illinois.edu>

On Sat, Dec 05, 2026 at 10:43:00PM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> ipmi_ipmb_check_msg_done() copies a received IPMB_DIRECT message, a
> command or a response to a direct request, into imsg->rsp + 1 with
> length rcvlen - 4, and rcvlen can be up to IPMI_MAX_MSG_LENGTH + 5. A
> checksum-valid frame of 276 or more bytes writes past the end of the
> 272-byte rsp[], into the done callback pointer that follows it, and
> sets rsp_size beyond the array. Ignore such frames.

This looks correct.  Queued for next release.

Thanks,

-corey

> 
> Found by a static analysis tool.
> 
> Fixes: 63c4eb347164 ("ipmi:ipmb: Add initial support for IPMI over IPMB")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/char/ipmi/ipmi_ipmb.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/char/ipmi/ipmi_ipmb.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/char/ipmi/ipmi_ipmb.c b/drivers/char/ipmi/ipmi_ipmb.c
> index 1f1e5718f082..421b9f9f2981 100644
> --- a/drivers/char/ipmi/ipmi_ipmb.c
> +++ b/drivers/char/ipmi/ipmi_ipmb.c
> @@ -97,6 +97,12 @@ static bool valid_ipmb(struct ipmi_ipmb_dev *iidev)
>  	return true;
>  }
>  
> +/* A direct message stores rcvlen - 3 bytes in rsp. */
> +static bool direct_msg_fits(struct ipmi_ipmb_dev *iidev)
> +{
> +	return iidev->rcvlen - 3 <= IPMI_MAX_MSG_LENGTH;
> +}
> +
>  static void ipmi_ipmb_check_msg_done(struct ipmi_ipmb_dev *iidev)
>  {
>  	struct ipmi_smi_msg *imsg = NULL;
> @@ -115,6 +121,8 @@ static void ipmi_ipmb_check_msg_done(struct ipmi_ipmb_dev *iidev)
>  		/* Ignore commands until we are up. */
>  		if (!iidev->ready)
>  			goto done;
> +		if (!direct_msg_fits(iidev))
> +			goto done;
>  
>  		/* It's a command, allocate a message for it. */
>  		imsg = ipmi_alloc_smi_msg();
> @@ -132,9 +140,13 @@ static void ipmi_ipmb_check_msg_done(struct ipmi_ipmb_dev *iidev)
>  			 * Responses should carry the sequence we sent
>  			 * them with.  If it's a transmitted response,
>  			 * ignore it.  And if the message hasn't been
> -			 * transmitted, ignore it.
> +			 * transmitted, ignore it.  Ignore a direct
> +			 * response that does not fit in rsp.
>  			 */
> -			if (!xmit_rsp && seq == iidev->curr_seq) {
> +			if (!xmit_rsp && seq == iidev->curr_seq &&
> +			    (iidev->working_msg->type !=
> +			     IPMI_SMI_MSG_TYPE_IPMB_DIRECT ||
> +			     direct_msg_fits(iidev))) {
>  				iidev->curr_seq = (iidev->curr_seq + 1) & 0x3f;
>  
>  				imsg = iidev->working_msg;
> 
> ---
> base-commit: 551bbbed906516e04956e4de0896fb8c1317ea86
> change-id: 20261205-kbug-l2241-4eb8abfe6a75
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 
