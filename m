Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415961;
	b=0XasRJObzI8XUsXtIUsyVrwpvU9CE+df/v4SsEGeiAKRjbKf0jNWpxpEzkCNWjokNFVk
	 40WR1d41aD/svo9k3butX3ZtwodI0IaWeDqlOBI9yd64I9xaePgEgGWRfE2Qs5zOZ/4Xn
	 HVUSNurpLOgfTPMyRnCb8ILG67Rru7blA2kByndF/8HFu/7HW6lfPM5Irpd7lZ+2QzXjh
	 vGRdoNDKBw8PN4/EGesDxS2pDzyq3WqvTHWUccJW8sLMki9eUv9zJbjSlN5fdnrv0nzD6
	 Gt63WGgZa2mY5dG/1sl4Sb+9hI1sWavuBB51Z+QelYs1lmmF8n01A7omryOOvxX0vOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415961;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
	b=0nsBnXi3hgfe8unQXhCedUx7OsOWSvCAPjWViMgN4HMxJvuo1BYWzx0k7Kb3P2B3m1Oz
	 PbAtkAGGcXG1OlnKRW1v0yDhxvBYJNjaVxUyoiTEfhx42S/K/cKYgcD2s+fRkZVEYssrS
	 5zpQepDozybcgnDZ8kKjkjGaf9F/RbkV6H70hTrahO2pAbRmp3tTk32/f0gulTHd+vyZr
	 Ch/l4p6H/YCNpEG5T9T5eQfja/7sG6BrkswcnZJ/5i2Gn5RRjXfDdSV9+ukwcxWWgJ0+F
	 p6AEaw2nO9t3Fo0h7zUeIsLLLmpDv7aQHlNzy8J8kZ3zK/nMGmVWlEf29PyqoSdwNWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=N2RbzYBr;
	arc=none smtp.remote-ip=209.85.160.98
Received: from mail-oa1-f98.google.com (mail-oa1-f98.google.com [209.85.160.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4A1606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E4A1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=N2RbzYBr
Received: by mail-oa1-f98.google.com with SMTP id 586e51a60fabf-502576c8b06so750918fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:12:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415960; x=1798020760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
        b=oSes3vLkZeonVQkmPMVLT8SurpeuBOEdWsr0etwWQrcqywJRhXZs4Vu4bSqLhkcDAs
         XTcbDd68vnGlVxK+TRdAm2Tt6+TG6yB0g/XvuPa5UgDUiflfKtrnK5ppLx3iZehCoSF4
         mSIpmBxp9qPUoECOirk619IsG1wky2v+UDKXv4rp9Ydw7Xq6+fqKWn7QqZlnMkzNULRR
         Upxxz4Mb5krDVlTTu9m909rGzWvsEzU9BNthSe1Wl0PmQty4mjk4M4cRK/Ieu5FjAvJo
         K4WeLSXUJMUDqmBssAdoT+nQttUkcOuLwvbCZD7SuTE7QPlkDomlPDut5SO9oxGGnAEB
         A8qw==
X-Forwarded-Encrypted: i=1; AL+hErHdnd0ZkjeeCsMbOyzeJzjWmGhpfmZivjo3pFNC6WHAmmPHjjoXKSbWr8pJdE3eKrxK0yHz1RvlwNWcO4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTONvpZbpKL2ukUAvJ44b+aq7DPjbNubv/el90DWlKqvAjiMtY
	/rF29GAo9Yx6WRDv3oer1Is5/+T3uHDmzW1k2GKGUbA/DueWfIRWx1wx7ztDCAbb2nf8QE9M6iM
	G9IbJHShx2jdrKC7XY6hvGKiTP7iIzOIvUTL5aJr+9vAEvQWSngelKAxw+9nNRmhX2MKmnw23N2
	Li2wtBxtIkgVAqcKOEYmuTb+vxBdFIfFUYB/yoXmK24mk7N68WUA3+mU7qfKDLLMFaxlOJ9MK9Q
	e1E3If/MHQZ5wtDENmjDO7Utg==
X-Gm-Gg: AZFdTZcnP8DjL2p5apt0QUGLtvGdOvPfUO8pF408YK0p8727cRkn5yByiOn+yl6k+Tj
	Emn+IyvG5TBDas2C9ZLA4l8Dd3/OOUdie+oOY3HHSMc7Hawgigp5tEugCB92HXJktLjXBhJS498
	8tRkjSJNFq+mbD5Ru6yUn4TcMPnFNQWKT2kS3Ve63Y89jGOUS/BesLLW3ixoNAOqrpaSizOH3D/
	maf4q8YDiL5zvh6cz0SjvITHEA3+8blbNDSGWnFDSwFnBbC8UvpsFlBePZRhrcHugnmta1TDTFb
	jufam8SaGmi099JBssqrF/gyhGrQ2LmTnenF0sDakWll8UZ7iBtuWeTUtFSCflJVM9wuoyT4tsU
	nt8x6vr5lT5U51fQNSUf7uPs+WPKi1o4z7dhikoldR4MPtc4qiXJD5JxbPVCpZER18t7mnG/ytg
	==
X-Received: by 2002:a05:6871:c318:b0:4a6:9884:df32 with SMTP id 586e51a60fabf-50926d3a57cmr1549860fac.30.1797415960221;
        Wed, 16 Dec 2026 02:12:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-506b62e4919sm132787fac.4.2026.12.16.02.12.38
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:12:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so2989278eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797415958; x=1798020758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tO0gNXqYPFrWf1PKyxULgIBPTIPNWS23bz4j6HEomoA=;
        b=N2RbzYBrp+e741PX1daG5UcBX2NGM0m4aX6TYjbWv445UrsTT8ylzJDunRmqlWbBWN
         Qbrcx7R5oe6KwWRJgTHIVvpEiY6WJkxQJSGMa7GXeh1RkyPSrw2yvpw47nhDjzzswLry
         avZsPv2ZIlJJn+ElIlLHRf2yOcqDDGwYyw6HM=
X-Forwarded-Encrypted: i=1; AL+hErEKutchDSKKmJSWh9rTts9WLHu+pACrfScQVgeoLecCzJ3SDFVuAU4zW/15tEcXVFZr+KwUMPIIbVhnkx8=@vger.kernel.org
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr1602066eec.10.1797415957713;
        Wed, 16 Dec 2026 02:12:37 -0800 (PST)
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a575fcd99mr1602023eec.10.1797415956872;
        Wed, 16 Dec 2026 02:12:36 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm10758931eec.28.2026.12.16.02.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:12:36 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v3 2/2] wifi: brcmfmac: delete the flowrings of an AP that stops or goes down
Date: Wed, 16 Dec 2026 11:12:28 +0100
Message-ID: <20261216101228.1677134-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215144412.31778-3-kudzo51@gmail.com>
References: <20261215144412.31778-3-kudzo51@gmail.com>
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

On Tue, 15 Dec 2026 15:44:12 +0100, Kordian Chmielewski wrote:
> Do the same, and delete them in brcmf_cfg80211_stop_ap() after
> BRCMF_C_DOWN: brcmf_flowring_delete_peer() without a peer now deletes
> every ring of the interface.

[...]

> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmfmac/cfg80211.c        | 15 ++++++++++++++-
>  .../broadcom/brcm80211/brcmfmac/flowring.c        |  5 +++--
>  2 files changed, 17 insertions(+), 3 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
