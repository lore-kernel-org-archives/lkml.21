Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715904;
	b=gYQUe2P2g+gYODlThl4/gkg0/2KLM2JHhLFP5T1+sh8yVOykCINlxdUqUfcUPQvKQEsa
	 4ato4w+T0Br7BIK6n7OEMAizNK72cEdA5W/KH1w9UM+2p6Figsq8G2Z7fif5QGs3+qjrl
	 vkz6PU+OniQg70ff6TjJj4ltTQx88Y2LsqyieOJ/wuM6n1Mx51nR2utgLRwupjkDc28rR
	 4Wahrjd0muhLnUkYwyiviD0P+gYEItLfynz1JtEhLSOcqwk5Wtv2PckdSRMtt/y5cXSj1
	 Y4VQN0mxA1cR3oGICq7gsVdoqi4c3IifPhHkzGhust+VIhyi6c5vlqR1IDelsmNdHaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mCJ/Rwzi2PAYsweS9Ndn+6XkCw4rhdC3/IYgyt5Tz5w=;
	b=gtqCc4e87YawOJeUT6zionVGStNmhckyVToBUni9Zr6SnUOueSZVrtQcAbjP5sdH5p+g
	 2jInqgQH3GQ8XUGGkPFnfT9VT3VN24zKfv6WS0ke9EsQXT3InsK0KJH5AcEW7x900+YDN
	 dAwIfP1Pl+JXlnshmYeUScRULLLdQ53bpI6SvH6ryCCKS+BZME8R4Owc8Yt56P4h5i7fC
	 FBeCeGOnSpzVlmNo9fAr54mv5oZzueMFIZhr59T+YsdoOxWXWFYt9ZK1vKhlQdWEhOi9A
	 /+DCXtC0oXFiXG92yNqpTCWgdR4knH5DgwcTDp/GXkxJt/MEm2vIxoFGPZVnoHhlapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ck7rFaF8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A52D606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 07:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A52D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ck7rFaF8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2499696f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 23:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796715903; x=1797320703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mCJ/Rwzi2PAYsweS9Ndn+6XkCw4rhdC3/IYgyt5Tz5w=;
        b=Ck7rFaF8LDXsGXLMrufByloOEDWlrhFHOBW3QeIGydXLaxKyZw/S47457iHVyMC2KK
         WFDI++yXyN/bd51cPHpsji/VZANiFW34F42LgyKht4oqqDFFajKsfFolZ/fhgbB3W45g
         XvLnVO5ks8TkZ8dYvHsDvE8+Cj+BroDNc3b8IlvPUig1MYoxvZDNqDZDIR3cZgBm2zPZ
         Rm49WmY8sB5jZsElL0iRYSQPG491HYKPZbU5+D52Ae0BY1sZwCvYZOdcToqCe+/nBxj+
         EX7vCr6836i8DZGB7nMhT7B8dDXql/+epx19/U+FkBNfjV2FlxX0r3XToeZ9H5i8oEn0
         CLaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715903; x=1797320703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mCJ/Rwzi2PAYsweS9Ndn+6XkCw4rhdC3/IYgyt5Tz5w=;
        b=qk26XsVc7FyEflWUpSH89DVu1E286gIwBGKIsf7rf2OAAhovYxM/rEblhyGt6ESFvA
         DjfLl9ABEctu9/W1LDkD86YSxcqCVSBN7my97YUBA5WAebLimDEX9qHcoTAf0E8lu0Lb
         FxfPEYb7E7b6rZEAl74c4oENIX+oCCQACPYeRFXswV1srSiUGrl+X+YseBDE4KLXVFIP
         nLnAHmno57gg9AXVZpvk2EBSY1xWY0WNCzjcIJ2yxqSgh9S67QHz6KgGILgejQEAyGtz
         /AINcsNMEV3DXOHddEFDB/2d/oRr5LqLrxbtyM6nMLKbzZXkwfhch8x99sgetpD4mzSn
         dAug==
X-Forwarded-Encrypted: i=1; AL+hErH0lW7J8HGl1qxO24YIBb/6F3IWASZwP3zkQxnaux51xbj3gRd3pprh6BnvDPsMLqIk5h0adv+AcBoagxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uExRNn9t9l93eAOtOgGPwNSLTlhcm3F7muPmzngDkpSoqIcgv30
	xOnMW352Mli01nz+jJFF+Dd11Q7Ony6dCWH0Bgd0wvEPjpHfy6rddgKJkjL133erpxA=
X-Gm-Gg: AZFdTZcImBxF7tIrQFuxq3hBxqz3CAueDcNsBFup4xlgaKYMKTRwIoAalwlIeqwCZA1
	tZl1aYaV5Mlu1b2mZmk1SJMbGlrxadhoMRgO+k8E81MFHyBxjhDxSlqcfJsxEdNnat2IF3dpTFa
	0aAM0QXFo4+/4BbJd/aMzEozH3hBtKWsldjF78mCArg6Gty9dYUlrfhNFQqIxpClG9WqFqDlk4Z
	kNFDH+zGB3UyTGrf27KkukO3FbL6aCvifoJG7GN0lRRq32I1EUXF0DoJeR7a1E5b/FbcVIzKLQQ
	VSrcg3iSx5gzteF4xBg3c27txtPkBVs3QktK4I4ZcQunJ/5L3WAxn3FA+cu050OFroj5k7AKOPB
	11Q0AX3cV+D9uUsu2KgV5M+t8IZdlgZXHL9tEiII9QR4UabY7PD4ekhF+VhDz5In9zwDz2y8ag8
	jmdUrBGeSn8BSRfSqsF9Iy796yJUivMNAeaEJIlPgcMLPOe9d0oZ2FSll/wt2S8lFtkHAhjfE63
	2zcs4JCx5YyNVamohyhkyNLjVUzpDiQz1RAe/IeoNqtaVQd0y9fLaNJw9Z5UZ5YXEiH54YedJG1
	BhDZ4FUpdYl/9xFR6EpPDU+TPilGGScbeXH4tVwWvByZNA4USFYPpa9vQl1AVergpdSWKzTS3Sh
	eEXK7IuU=
X-Received: by 2002:a5d:5d08:0:b0:492:b5d9:feb9 with SMTP id ffacd0b85a97d-4d1eae449demr26329905f8f.30.1796715902533;
        Mon, 07 Dec 2026 23:45:02 -0800 (PST)
Received: from ?IPV6:2001:a61:2b1a:7901:c8c3:4c9:2070:2c6e? ([2001:a61:2b1a:7901:c8c3:4c9:2070:2c6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm37584376f8f.9.2026.12.07.23.45.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:45:02 -0800 (PST)
Message-ID: <fe59cd22-f416-4b27-80b2-6076af7114a9@suse.com>
Date: Tue, 8 Dec 2026 08:45:01 +0100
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
Subject: Re: [PATCH] scsi: aic79xx: Free critical_sections in ahd_free()
To: Alex Guo <alexguo1023@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179665825342.1185873.10052911793548071294@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.com>
In-Reply-To: <179665825342.1185873.10052911793548071294@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/7/26 4:44 PM, Alex Guo wrote:
> ahd_loadseq() duplicates the critical section table into
> ahd->critical_sections with kmemdup() whenever the sequencer program has
> critical sections. ahd_free(), the teardown routine, frees the name, the
> SEEPROM config, the saved stack and the softc itself, but never
> ahd->critical_sections. The only pointer to the buffer is lost with the
> softc.
> 
> The buffer is therefore leaked on every controller removal or module
> unload, and on a failed attach that reaches ahd_free() after the
> sequencer was loaded.
> 
> Free ahd->critical_sections in ahd_free() next to the other per-softc
> buffers, as done for a similar missing kfree() in commit f305a7b6ca21
> ("scsi: mpi3mr: Fix throttle_groups memory leak").
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
>      
> Similar fixes:
> - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing kfree of a driver array in the free path)
> - d1ec20a55f6c scsi: aic7xxx: Remove unnecessary NULL checks before kfree (shows the plain kfree() style used in ahd_free/ahc_free)
> 
>   drivers/scsi/aic7xxx/aic79xx_core.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/scsi/aic7xxx/aic79xx_core.c b/drivers/scsi/aic7xxx/aic79xx_core.c
> index 4abc7948187f..b0265ced36a3 100644
> --- a/drivers/scsi/aic7xxx/aic79xx_core.c
> +++ b/drivers/scsi/aic7xxx/aic79xx_core.c
> @@ -6166,6 +6166,7 @@ ahd_free(struct ahd_softc *ahd)
>   #endif
>   	kfree(ahd->name);
>   	kfree(ahd->seep_config);
> +	kfree(ahd->critical_sections);
>   	kfree(ahd->saved_stack);
>   	kfree(ahd);
>   	return;

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.com                               +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
