Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289317;
	b=XLIFKNXeLLUOgA9nJrGCwbSaYEGu9E9SSDwdyTNfOyRxaB2fxfxUjJl43e9+pTp47fpt
	 e3xPbl+3QJPPV/Sfdmnkj7y+3621aqe5HkW1On/8gCD17w772pSrH6gX7yHxIuSdBoQXd
	 /Ix36FeuCwgz1OUDTvZWs8VQ2lArTmUFtJOMgP7uvHODKhwa4+rZPjqE5p6Obq5QES3Qp
	 oJNTGAUHhfwxXtscHYfjcsfyEtYKOVWCZtFHdfc6pjiVZGx3lfGiU3/B7O1FQdmBtyQhP
	 o1Wyn2OnF6y37Burh2/1elb9tDbThI2Ie6eEDX89FgjDwEv2V4evjCAnjVzPRBNTW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289317;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
	b=LXxDjKH9JIvOztsxW/bj7917XIEf2hBb9sphSyfH+Yr7ndcTkkD6kqCVX7dMYJdgp6O5
	 7RphtKKIZyfB0qvV8UreYlhZavWr0Z0W6DAJNAOzyuOy24hUsW3Tc6znXrQwTh66hrCQo
	 nCTVy2tZjW/g4wBTYsn/mw9h+Pr/a4n4xML+7TIqzYL0vcMFtTa+qo6rJYr95tsbNNYUE
	 LOmEZ/ZIXkfPWr5qyh/AIr2FEHNLJIKLisF2Y8TSn69W2KsSo7ScdDoE+5DM1Bly04OYx
	 OYfWG8B9m3PzCFqEvdrILafwZqa75IwUnHJfcUIyLhOa9FJsBWxh1n3vCbKuqnRssWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GGGE8gr8;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AB4606A693
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AB4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=GGGE8gr8
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so5182391a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289316; x=1796894116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
        b=r9XIQCrHz6COCTYoLaN+jyPeYgDaucya2hs+HIaEigKXAZeQykWfEqu9W0He8TmkDl
         jnBengwboknkggHAW/SWsxOuOrvk1xAB5y0FvY1kzTibVwYZ0Y7SoDXwOPy/9PmxQnRX
         Nqx+tk6HhB2xKa/WyX9ARPSjvqTlAaITelW0dejMyb0E/64ZcUdOizTE0sNzu9/muObR
         Y2N5EZb0qwsZs94Fa1SXP7tdd14l7bVWTTWHtZMviqGCPmB8yqz55MDOmM5nPTMPFfHw
         7cfEA3ALxaYeW/oPTYySPDCUn7LFgUkCc2aN6YyiyKZ9MAZJY3rVdgeyIQCy0b5uA/th
         h3Aw==
X-Forwarded-Encrypted: i=1; AL+hErFAWKwx1rZcx850Gsqd/aRBqsxz7qhdrswJQcq8lLp5x986ebnELBbAaL2UKTvxLMoBdrPP/UdRJHU8wwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8odNbdyWHOAtDEUi4es/05Ac0NR97tEsLQJi43QAj+Vr/N3axI
	GCTB3nr23fPM/YVI4qaUlDvgOA4mQ+7lbvx2mxXIPMZwu4s9zPc50BOOiPrZYaGAGIcBDgD48KZ
	gg6oTSW6GWlJOF1q6QxjKcfTpOSROsQpKV+/GkAOGMxYN+wgHFKL2jEBZDNxR/gGBH1Q4EudaW1
	gj7ZJfjLRRkAP+cYaVKinevgyBHYGxwGHGRBIRbrpNnG7ikNtoKKGCvZwFpp+VUZtRI3PxnpQvT
	Vs6B8yiuqz5TMthjwc4plX/Yw==
X-Gm-Gg: AZFdTZcz41Ki1kyPue69loAaMZfafsx5oIgLZFmHS0N89fr4002TYIc3skze3oW54fj
	KEhYC17zimaG7Kea528wgZLn5Oz4zfsgXmMlxyIb1fPgWRwJ2bcTvUphe83gOZFfrpj8tFBzmV0
	0ADKySUBbDc9CkjHGYXPZ/EhRogX7kWkeyaTa4JLUMJItjK2m86JL6r5fQNCb2TBcmckP84tem8
	JqlvhKdUjU87BMbsuAdgLCj29kORVr73VvUQfKT3aQzuEAzdjXGqbpLALoTpcBrBwoWIS+72z2i
	2HsQz9WAUlZcta0dZW2pdZdeX/Kvlg/vqyY7IuHdmU6ZMOY9be2Z0agWfRKwOLZOJ89ogtcJDFo
	U/JPvldJjnJn0mShrCyx2gkixtFncqy+NOZi9Ozy/bQfVg9xGFYOLE4+JJ1BB3bVrnZNRwPkpfQ
	7ZKV+xlPOpFsIgtjPS8oxBuZE6qXrSbKgc0Uq0x/RODA==
X-Received: by 2002:a17:90b:4ec4:b0:3b3:bf8f:9ccb with SMTP id 98e67ed59e1d1-3b41c8ffa94mr39117774a91.18.1796289316036;
        Thu, 03 Dec 2026 01:15:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c783c75asm1425858a91.5.2026.12.03.01.15.15
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:15:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d7544d113so282921291cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289315; x=1796894115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YbC90fVmfnrG64h1+GicKQ0whdM+vzdlhoLUOjZ5Y4=;
        b=GGGE8gr8cTfs0sqcX3Q69XebadYzxWwwogfOXcRz6MghBDZgizXkIsw4Gygjsu0Jsh
         CHOfTvBLtlDl23fFTgtxkV9b/5+YeaGWc2H2nBCW4K6VIKsFx+oue2whYnclFXXAnCN8
         s59Y56hJRVnkuYjF785WAr3UcM1e6k2z7+0jo=
X-Forwarded-Encrypted: i=1; AL+hErEtFA9SjQ7RxWbY/cX+uxAfJ+rBPfPXtBnWOKZOTefJc+kqBujW35Cys16RXB209IUXOthuxqI8RGG2v9c=@vger.kernel.org
X-Received: by 2002:a05:622a:e3c5:20b0:55d:81ee:539 with SMTP id d75a77b69052e-55d81ee0731mr605640741cf.10.1796289314780;
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
X-Received: by 2002:a05:622a:e3c5:20b0:55d:81ee:539 with SMTP id d75a77b69052e-55d81ee0731mr605640521cf.10.1796289314418;
        Thu, 03 Dec 2026 01:15:14 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:13 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 11/11] wifi: brcm80211: move the USB bootloader definitions to a shared header
Date: Thu,  3 Dec 2026 10:14:46 +0100
Message-ID: <20261203091446.3360602-12-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-12-ragulbaby@gmail.com>
References: <20261127061147.506129-12-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:41 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> The Broadcom USB bootloader downloads firmware the same way for other
> USB chips than the FullMAC ones of brcmfmac.  Move its commands, states,
> firmware header and response layouts from brcmfmac's usb.c to a header
> in the shared include directory, so that other drivers can use them.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/usb.c         | 68 +---------------
>  .../broadcom/brcm80211/include/brcm_usb_rdl.h | 78 +++++++++++++++++++
>  2 files changed, 79 insertions(+), 67 deletions(-)
>  create mode 100644 drivers/net/wireless/broadcom/brcm80211/include/brcm_usb_rdl.h

Thanks for combining this with the other shared-code preparation.

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
