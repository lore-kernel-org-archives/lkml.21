Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420015;
	b=bVBZyiKHVgdFvVJGhr9iICo6bemf0wxvdxZ+gx9hWAibYbXU7M1tNXQ8hiTDANz4cdD9
	 BVFR6ic7lk2CwYiZ7vaWDbZOBCaRhTdyKJClpzvjcxV3IiFO2PcEVOvdIuaaJF5uc9oLI
	 lCVafPY0DBjjKLPvG0YAstKiyC55EREtEDZ6oB9fZX8Q2xYGYwN+klCV514jOOZuPbOW9
	 zpS7YOPw4n55GS7t1I3u1fQLtUPwTjHLmiKndL7xoYn6gyM0zgTH1WQhvEKYozH64VSrj
	 eLTip3AOrhSt0H8rl6PDBFainFYASaVZjnyLtV8kNEhI4Ci3imJ5BXjCdAqZ+qSPNSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
	b=QTbzMcuYJSjjUkiwseQF+EjMd9F3tJhq21Lb395UGJfitaHFSrPmL3miXWI9HC9MFbh9
	 zlRw489RFrr+Wb4x8RQGZ5FeuyeTf3mqZKWvuzumbOVaA3++tTecctBdvvQTE4NMAzRYo
	 RHOuEwn1aHruIeZyBfeDjlVymT5x+MHoami0xcqrFU/wgcWv9aB3bM19FRWfSUuUmdavn
	 nl9QfHp62eXTP4rHt8bePxg+YTIlTEmczPN0rln3RwKIpCqwJopstvCHdPa2Xjdns8Tb4
	 0lnQIyfJdVFVL+uFBVS/34QsvFYu5Vu4mqxcHtqWKYawWla5393ZM0XIeoWVe6AOQzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XUzA8WYG;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B077F606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B077F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XUzA8WYG
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso968340a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:20:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420014; x=1798024814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
        b=NnEkbearQ139k9duKt8XDM3BsUWc9R7fhunw2kk03WX2c/A4cOC1Ca8qykWNifHMHG
         ySzyLnIHk32+wgpqRsXYrwKf1Mjj2Eb7v/aoM4r1L5YEJp5wrnS2L24o+l61YWX3Jxgd
         NGVyd9NDE7q3PvbcIl6PgOTXMVuV2jkkpDIeeb5N8Xff1+l7MsEYAH+/njB3nBEFDg+U
         8d4X2vcD+UKS0IL4LuOz4VsvNa2Wone9xG3U2ZdXinZa5yE9rwI8SfuM/N/WwDJU1EIL
         wQlnD5t/+XT1RF7geOgROkFxRxWXzs9WVLV7sWhCtm9ZEUHAz/MhfrF4rmDFOGN9pDTO
         MUZw==
X-Forwarded-Encrypted: i=1; AL+hErEcStlDm7sq9nsGu0HpIrJG+uJ47JDXFLY7ocEei2o4k7JnopBSFU06WnGnlU/GnFtsOmACDOPAV3r9VhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7w0A9Z7dMSc5f4+a5Lf1mIPxnkjgrnte/qE6GSecD/XmjPWnf
	EZNqHf2SDai9EvI7gIMmuLRMpv/dMXctYnWemfgwhkxRFxuVU/LGeKHjU1uMwz8Yq7+cmJaJwas
	UeyMyVQuZsq/pPqxYwtWGcD6Dwi7G5JfSvtarmtqT7d1KW1hbQBKdc9LTP3VMZ6proEzzxo/O9o
	OANtrv02jdnF0K9V5Kab9abHG8el5qlSEw2nI5tavV4ouIktRRk6jMariS6WzFue3PNljNuMbf8
	wWKYPY2MsZaa0SaFwkizCSq7A==
X-Gm-Gg: AZFdTZfXibZjZ8VEfA4AOiUuwoRDEjmv+ocIoU9jf8Tl708gzIl9K9VLVHKzQWcPi2x
	5Kg4+NABtH458yMM6S59X371E5ca0Mafh/xX1zEZ4tA4a8rF2fGK6OOwTCfkEEKWz1Pu4c36JsV
	7MJrjpP3RzP7vDPz+GUp1xtzJSEUZ/mHhMIJhxJUSRU8i/UDmaq74JGNx9sweg888ykNAs+vaEZ
	5xMgYxNzRaT0IhX0/5NErlosJjDkJxme+NxSo2SnRyGZ5F7j0EwGDXQEtboLGdDTDG4hSnCIv5F
	6szizEFBRRKATyXS6cSccM1fIwDmrTm8ORi6s3bVuEqZ9vSP7LURpuoo0N9FGYjo7UWT+h3FLhu
	Ct65GpjwYIC19zCvSWa26O2VCFJdnoKN3fWEMjHWvkUtkGo50EUd/XVw9JYnSUcDVASGrR74Gth
	PA2wOQKrWRiLjdAqqNcWgBgmkKm9K8MrMYb9dbQkYPhS7rdb+yfQ==
X-Received: by 2002:a17:90a:e18d:b0:3b9:4d19:9f49 with SMTP id 98e67ed59e1d1-3b94d19b15amr1428595a91.24.1797420014056;
        Wed, 16 Dec 2026 03:20:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b934b93434sm1982027a91.3.2026.12.16.03.20.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:20:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so2714664eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420012; x=1798024812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvG1VX3aLOVD1tRgJU4YKqga4x9qO7+gTs2kUBVSzR0=;
        b=XUzA8WYGDJ+1KO2TwvY7qd3+BMG/AsdX/OlvmMdat9PI1MXRzXKlrDUC0GuAGP1fXj
         dPtg1TEBNUG3o+M/Nqx/QjEP8eyy4+QnWAZ8qka+29FXDPnzFGwwjlsCp+na0JoVE5Xh
         e1gSfnPJrAntv8LB7ryT59teodAw5UFtvlU5M=
X-Forwarded-Encrypted: i=1; AL+hErGkyaDzWHnZqlAcL1BHzB7htgmfMZEF1/nMDOV2ILAupAtYarlakw3ifeF8sP6nilNpD0AWVmPq21hqZFw=@vger.kernel.org
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr3423238eec.11.1797420012171;
        Wed, 16 Dec 2026 03:20:12 -0800 (PST)
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr3423182eec.11.1797420011321;
        Wed, 16 Dec 2026 03:20:11 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm13231396eec.8.2026.12.16.03.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:20:10 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: attach P2P before wiphy_register()
Date: Wed, 16 Dec 2026 12:20:06 +0100
Message-ID: <20261216112006.1978118-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
References: <11597277-F0D7-4A75-92F0-6C4867FE4DAE@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 22:48:34 +0800, Yuanfu Xie wrote:
> Move brcmf_p2p_attach() in front of wiphy_register(), so that P2P is set
> up before the driver's ops become reachable through nl80211.  Because
> P2P is now attached at that point, the three failure paths after
> wiphy_register() (wiphy_register() itself, brcmf_setup_wiphybands() and
> brcmf_fweh_activate_events()) get a brcmf_p2p_detach() call, and a
> failure of brcmf_p2p_attach() goes to priv_out, since the wiphy is not
> registered yet.

[...]

> Fixes: 9f440b7bc786 ("brcmfmac: add peer-to-peer group discovery support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/wireless/broadcom/...cmfmac/cfg80211.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)

This is a long-standing race rather than a current-cycle regression, so it
should go through wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
