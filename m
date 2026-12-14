Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218820;
	b=PMW3+Si8FGS3XUlL5nmjrsvat6+rPo09ayV5Ek76Q5am+QKL1T8A9A+N4YUNr5AomgEU
	 /Sc5a5/wabq4kCse+ZbShZNfssS2LLbKkG22VtVqfVFd9AFWVTjHgV4lAyw6TuQBgcCMB
	 nnHlHS1n38Eou9XrKtSFTZSNQ5WODRozgqnxhlo0vG06DBeqxL+tYFAHuP4itKLuu+0MM
	 Up0ejpGqMVZkuga6ddvQtT/vvXhij3AjOqWoOijbvUFYVvqiTviZD8pkw9ajoPIswgSI7
	 ZvXXkYUPnMUReN1GKyVXP/MMSgkc/cZjJpN8KbtXZDgRDv5IjurCq+N8JqI3pU8+3+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
	b=zAXqxciG2wqiEGyfzT2moXfHljfkz/guZLNo+/HgFm4qz0wC6rv9KgJ4rsxhZ01uwSDB
	 8YFYed5c9SdJTqMLtIHWcEhyqmG4zoEU6xSaukbTmGfvWBLgL1GtiC72C1kyxD1D6hfel
	 8Lwo/hQStKqcIBTCvJQaGqIr+wDBvZlAY4RyNvEP+66dZBvmE3Ay9CwYO9opKoRYaHaeQ
	 VcwCHmiBclTwce8IOfFYjGXUoo/6y+met5g60a1t0kKbIAH3/jvzzXgz2hHT5kmQsUBwL
	 2rfD5HF3h9oNrhDxc5FC4xWfZGIhPJaX/6K3W6yoLPA9lksmOE38TDyI8VbF1cpaXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbeLcNV9;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D657606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D657606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbeLcNV9
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92134c4592dso31006336d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218819; x=1797823619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
        b=kbeLcNV9ghjH7akuo8w2egt08XV5BsS4cuBt76/Nbdwa+1QVsbR45z9yGqV0J8gwRl
         PVriAVqgRNCmlKVVwdZC4ab59bxfV278WgzEA5S7XoOUQ5X3qL2JS0kiSQcAgN8NWJFm
         JOOvcjpPGSdwI2J5zxZCP1Iq4U+kUUZ1Pc0AohjEb40ThiycI7vXNpNKBonCPv2mg5Pz
         Q2KmypZH1zsVHYZjZFNZqpHVfIKjM2U8J6m3QR3iXLOc+290fmTW1FCbfKEw2/bjMYBA
         3CSOOTMYOb1k4ncy72uPKCV+wbMf3GKz3WeIfS6UQiSGCsG9ZngTdQnuru9hiZuu4ogi
         dOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218819; x=1797823619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olR8Ug2udPDUCBTP5WwFZFMDW9DOt4CFcRT7ji36C28=;
        b=kskryf026ByWEDtFe1s5Tjnkgzz4CV4B0egwtTz8V1PP8PATJBKDKm+U2CGPonUvy6
         UPTvDH9Xgxjx7As68yfBUXTTlmF+VZrxtbiZ+164L564Cjnjh88IBn/8VbyyeyfSPX6o
         Dq5JgqdQnpcf7qOpoUbrn5Ig0/ERuN6UDrV3KkUMZV8EW652YS0a9DnEAFVtVwjjhn4h
         qSCXD72dvoaVs0UxwpnW56udU7v13IUBK2buZGMQdsXU5pXmyKD8STkPshaoJ0wrZMYk
         OErexHxwTrCjy1sF+hyCDkJkwzjUcWcvvS+39Af2YycMJGP77ZF6MgliDkJr582LSMDg
         nK/A==
X-Forwarded-Encrypted: i=1; AL+hErFn23npAL0GuesL/9NleuCe89/Mdn74fWS+rQEmnmJjP7MsaFUwe+Iro/L7t9m5AwLaVq6efXO38JpV+ns=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXIrnu08zcqY9m1wqlgtE8sYWWs0Iqgo0a/f85rcipzUTrJwVQ
	Yi7QqPTa8Z7EpTy/xHWFa6vGbXqZGxoNX4HsX2pVNj/gmQQDHoNWwvQe
X-Gm-Gg: AZFdTZeTsCGiugwTaw2rnTZ4QEtWU4ibF2LDdkArY95X9lw33dMiS7P3yfgKpfsFGXH
	vNaajAP8f/fPaLdnHctiFefyLmvSZ9WhW9A8peeJObfOBzWjo0LjACQz/OvPKlJ42o3ScLDXs7W
	cMJ4uh3CERmqk9FxcvfE5u6Io4A9/BQAbGEk+dVHHEPT68vLJP8XKIFKnCklX43gSbbqom09B4X
	YJb5g2Uj3mdDDPdyX3QJscDTZpg6p4yTunasVtxM0jJnIXeqA8xSXvNp6nZZD0u+7VX7lhIKBB4
	eX8BOVJaVULSnxp5dAxVqBqvh5J5J4VvI5ANzwM2FdIszSZ4in9Ljrk37IdxkxzcYng8gQDbJJ1
	aMtwnA6H78KBSH586XYfsO0rlOpT+SjP14bbAy2ej3AfdlWG9n7dW3yAtIkKod7m5IESia9t7un
	Hr8AmcubwZPKG7UzD76eP5s0YhTaLKC99+eIVvlK1FyVXH9Rmi8zgcti7CgT1Ov0NXUTIM9LMTK
	FVRB4mSvCgSb/GiRSbGTRgN4gb23dFHjbhUUb/Zx9KQTRw0p8KViyoPxupxEMyfxTmFY0YW8FGQ
	k5r5fvyii+AH5ujgnIc5IfWr6211Bylpbwhg8V3Y4Anfjnlv/arVoKar4kAaR0Eq4OT3IKus7sz
	q6c0vvjoGjhVyW477ADfyIKADw1Mus00TeXpsMjJYf7/b2gM+pqnbanj9ua5YjOcwjrKDVCV8IQ
	==
X-Received: by 2002:ad4:5f8c:0:b0:921:bc70:229b with SMTP id 6a1803df08f44-923fc19eb87mr109979436d6.14.1797218818908;
        Sun, 13 Dec 2026 19:26:58 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c9b61fsm26270716d6.41.2026.12.13.19.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 19:26:58 -0800 (PST)
Message-ID: <59899d31-c6bc-4243-a40d-3702081bf75c@gmail.com>
Date: Sun, 13 Dec 2026 22:26:57 -0500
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
Subject: Re: [PATCH v2] spmi: mtk-pmif: Acknowledge RCS interrupts in the
 thread handler
To: venkat.yadlapati@yahoo.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 =?UTF-8?B?TsOtY29sYXMgRi4gUi4gQS4gUHJhZG8=?= <nfraprado@collabora.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 phone-devel@vger.kernel.org
References: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

Thanks for sharing the patch, I used a similar variant for porting
Moto Pad (2026) to mainline and yours work on my device as well.

On 12/12/26 11:53 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The RCS interrupt handler never acknowledges the bank of a slave whose
> interrupt it handles in the SPMI_SLV_x_EINT registers: the .irq_eoi()
> callback that does it is not called by handle_level_irq(), used for the
> child interrupts when the RCS interrupt was added, nor by
> handle_nested_irq(), used since it became a threaded nested one. The
> bank stays set after the device driver has handled and cleared its own
> interrupt, and as the RCS interrupt is level triggered, it fires again
> immediately and forever. On the OnePlus Pad (MT6983), the interrupt of
> the MT6363 PMIC fired 100000 times in the first four seconds of boot,
> until the spurious interrupt detector disabled it, taking the power key
> down with it.

[...]

> diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
> index 36329eec2bdd..1ef94ad1f58c 100644
> --- a/drivers/spmi/spmi-mtk-pmif.c
> +++ b/drivers/spmi/spmi-mtk-pmif.c
> @@ -528,6 +528,14 @@ static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
>  				continue;
>  			}
>  
> +			/*
> +			 * Acknowledge the bank before the nested handler: an RCS
> +			 * request the slave sends while it is handled is then
> +			 * latched again, instead of being cleared with this one.
> +			 * The interrupt is oneshot, so it stays masked until the
> +			 * thread returns.
> +			 */
> +			mtk_spmi_writel(arb, pbus, bank_mask, i);
[...]

The comment is a bit long, I wonder if this would read better:
/* Ack before handling to avoid losing subsequent interrupts */

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Moto Pad 2026 MT6835 + MT6377
