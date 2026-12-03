Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289304;
	b=uNpwdGb2OOViEpS16E243b5XCy4KJBvSpoF9jEAgClOlKvplvoRtIfnlPq9SKoRNOTs1
	 7TtioCjVqeGh7lIV3uxLb8Lk2e2guT+yHd1u8e3xcNjmkxNLqtbocoLEfoF+j/Ekv6BVx
	 +zNrzvy023aSSgngM2zmPKY70udl39uUv05Vf5pXnueV5SQKhaBWsnP87Wh6cJfyR/vmG
	 VqVTU9Rga9YBUPSiRkEsZgqGUJPAUy+TTQ4okMwewPlnRuniHKpVFv1U8qQ3UN+/YdsBC
	 WAjtvIRBcq98F7zpZl+PPfbTuuWiBrwu1T5Fw1xOz1/UKkNEDSWc3GugohOQ6TMsD0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289304;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
	b=aJeGT2w2MHd1HIuZ+bJbrYEVOBopMT2ahMz4434RvDwp3c4Nsl3KWtIqFOMXr8X2YnpS
	 f+3MKcqmubJJxWe7JSJ2ADScY/xrhah+FwQh88Ja0TROQruXN31K+3jNZ3x2tOX3C0BVz
	 JZrru45wU63mmGPScahpdewB0HJfG0EvxAQGfGNWTpZ2kmwbjAsOGXOapiTBOQyo8Xs3E
	 G6N/GQaJsD6/X/6TH1zAzEzjO8zc2KmkQV/DHwrEDjNqNxS0QrfjHEHlaqSsBch7NbTWI
	 +qo9eFQJVkonyLVVIWgp72EZ6dFVApM5vmWejmbFhotM+cQV7Fh6p7lumPr3khZPVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SVhNtYSj;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA17D606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA17D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SVhNtYSj
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cdb2893531bso7618375a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289303; x=1796894103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
        b=Hsy/fnyNQ+OW6TJzTr/+X+ihP6bz6xt4MxbQerppsUvm2WdaWldzXgsTUR6g3B91VK
         lykUULKBRLy8kyKm4QzhykyoMXceMNBW3e3z/TWbkT1oedBCAh9oqLKQN4c9f6yDqJuR
         pUltAqq91WGQkoS2C1hwYv60eP8z+MCODtkhHKz4+rhXx2av0rHut9i5BFTAo6npv6Tx
         iLDCX/o2LDCgdgFX+7fCXc6nOUS5pVGwVS0Ws1nXyLQQaIH2yWZCRCw6liWmv+8XKQK5
         Ne6DRAmEHewcwkwKcMbcuHKFpgU3mm/I2jay1gL4UkuK3BJZyJSpOJFX8GE4VFdfUQse
         p0zw==
X-Forwarded-Encrypted: i=1; AL+hErE3xzzO3rYOL33yvhx7ALqcprrbckAKIuDESHSafbD6Ew1FurQUAFU412CXFBxVYkm7QETanOgT9fIREj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jQwG6jw0o4roIf2lmtAbfU2WyKTvFuQRVmpgn05xGLvNYnrHZ
	5jFieCByyBBG0huA1lPtXfS2m4JqcTBWmfp5wkmMUv4rSZWiupNeS421ZTUpyt+hyl5dgZsQw2x
	WCs7lJiAqZ01F7DsG3L7nfWEPQYfDzFN7WZ1DTm9J/nGO7cT/7Y13MSu16uMpK0G7rx70dCn1BJ
	M647g/grUQa4QobUH7Fa1Shjgz5jQbeQLzDE/v/tn1llCDbD9Wlow5uVoAc9NB/cmuc4MZYli1z
	DC2Rf/Y+0P1fILnzQq5rijoBA==
X-Gm-Gg: AZFdTZckFj2sDvzM5ISQkERxBDPJdFsnfI5bvz5LdbmGybdZ7ofl6cFuB3Y8q2xohXu
	/IdH6BURYlAvGnR0rzQZjLen+VPHjS8GJZFDpxh56hHgX3QkN6XoxxWeNbHFmDpk0PFRxXrVdwZ
	a3hMhalFEiD/QKZM7vlfhgAjl8tvF/FmX62bD6uhyb22vmWyFfcL5zUYXCq34t3biEyihbYQO4L
	iei9eg3MwhaLbGO1WYFkVRVqZVANdZyP3yfT3rchUQa3O2Hx49YpVhFkPJNbS0JeW5HSyeaMbLQ
	0s6BVA85QpHCfPXyUkn8jpRJGb1En7li/ayr6NTl3YvhQU7uhXLtge8WdmkP9usiYSxSGcsWsOa
	lqK2n1lc6KRqTaZvqSIvXniXEXPTgTZJLTSUlRoOKuLhLrZZEirlrKTwCQOmL3q6ybZYKRbf5SU
	ClghKC3RCwNosQOw3Vh7FOME9ucx7MwQdHovotKm/taw==
X-Received: by 2002:a17:90b:2c87:b0:3b0:9e42:b67c with SMTP id 98e67ed59e1d1-3b41c96ed40mr42282123a91.61.1796289302753;
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c783c75asm1425408a91.5.2026.12.03.01.15.01
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-544019b1831so260827691cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289301; x=1796894101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RCQnkYmtfRu9NzMcqDjFA91XTDz/kQ2CHJB4iVLCCyg=;
        b=SVhNtYSj3XHjDBIM5fzyZtnHovwUeB3K1L2iZHYWFAmsHA/NEV5j3IFtU0plImzyq8
         rK7To1JkVG13Bx5Sm/R+bp0G3dV/tnkhjc438tlQ9KMk2iI2TxTObF1hC+E7VAy5V2iC
         2AuPqqX3J6RFAw+QSIbo/qpuikFfQr/6EeRd8=
X-Forwarded-Encrypted: i=1; AL+hErGwYI8WdiSln1gPxpUQ1+nOv1NsefM6kBN8rSCFyKS/qTNFPhg4hcaCaTFwinYVxdPXHFYV+9Q03Q6egn8=@vger.kernel.org
X-Received: by 2002:a05:622a:2b4b:b0:55e:296a:d6e5 with SMTP id d75a77b69052e-55e296adad5mr20820971cf.51.1796289301083;
        Thu, 03 Dec 2026 01:15:01 -0800 (PST)
X-Received: by 2002:a05:622a:2b4b:b0:55e:296a:d6e5 with SMTP id d75a77b69052e-55e296adad5mr20820671cf.51.1796289300674;
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:00 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 04/11] wifi: brcmsmac: give the rate tables and helpers a brcmu_ prefix
Date: Thu,  3 Dec 2026 10:14:39 +0100
Message-ID: <20261203091446.3360602-5-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-5-ragulbaby@gmail.com>
References: <20261127061147.506129-5-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:34 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> Prepare rate.c for move to brcmutil, which exports them.
> Rename brcms_c_ to brcmu_.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/main.c        | 87 +++++++++---------
>  .../broadcom/brcm80211/brcmsmac/rate.c        | 88 +++++++++----------
>  .../broadcom/brcm80211/brcmsmac/rate.h        | 68 +++++++-------
>  3 files changed, 121 insertions(+), 122 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
