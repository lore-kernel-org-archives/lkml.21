Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289296;
	b=IjL2yxFADhsVjSv2Ccw3OjYoEbEgAbeAGVp6ByfuhlMQ83N1o0bvxPha0r3OyQ4zSNTd
	 psuhheQSXF5JqU1bUo1iWQZ6N9/k++Q/75pXwT7vINauIsRziR+GiHdCQ4NpO4/iQhXFn
	 fBF0tpze+FHnVF7uSgJTqorXa5flx4ZlSbotuJX6ahQdMmpMLMC/yctYWB2OnMiFxel20
	 bmaYpY2Ck5iyFTfO5HaZuVmStLR7E1L8gPPmCl1BKL0CThiNwmUsjDCqLb82ETlnT9bej
	 6xAgKl+exN1YAf72RTpdDfHhr5Wm2C5WOHsy9sBopvGn1omPeRZpQ7yJhaHLTHJVqvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289296;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
	b=qYALzgZ8pI8DW8h52Y+F1ZRFkvoq6YO0BMZnbZz697a6dIPPh9zyTFH0Pe0a0kzptj6C
	 EBuAsOPjTYAoNxEpUQIiUImVxe/5OsK0rbSHRD9+PbO90vxn6EnZjKMKPE1iV9ehrcpW6
	 LjT/O7jJUc4V6pYT4X9mqq+7b9IEuZWF5owtbWLxLuV/7gvA7GcVzZtkrIkTRT6y5gu6k
	 HlR4MemGLZBO9ABvOqHiPqMusCxqGQWfi3+cLFakX7jAa14FtK1JEDq7Kl8+8lSZ5iahm
	 Ve9mcCEFBhTZE1I7ICA0pEh6YQZ0c09o2M4zehKBdById9OvOe9RUZf6rMQX3Yl4E8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Ee/P+83u";
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F82606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F82606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ee/P+83u
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-3866a784546so19452569eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:14:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289295; x=1796894095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
        b=tiPIDZ6e3WRhzqNKqtCBl5IEri9uSbd8U7LVcDcdHqN4Kd7mARLFf879QO10exTnv9
         SkSx/qxBhOgIfBbBZfq7H1ENhEG668y8Bqn9j8SJOxK8+1LWSsAKGgWBwfSiy97crS3n
         dm82qrGa9EWRqBAifacUJdxu15eXjHSlTtR4zjPjg6e/tOd5F1gsyeE1SESGd24L66jL
         HPVI2aGq1LjlbYESYeLwUa5d8qsu4/WfLTfAT6RlyjVMHzVo9lI1IRB5ULHrZHKsLeBo
         VOr4U7IoiRMKwjdOAn04a0vaVvYrY4BuVt4dJ+67z9L1nFEDm9EtJVPovM+kLSTJNwGn
         zjfg==
X-Forwarded-Encrypted: i=1; AL+hErHmmp4QqkwmS/puQu5+azzKCtH3hHps56yum0h/9o0ZEYl+dFyLVnShKj8vYOYUo4yXY8VLJD+tmXmU3A4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eNi2VbueWQ6056ZZLKt6MJ9hRdjfWQDZTl4Yt2L0h/tok0KEY
	M32kATDJ4QxJGURaSid5udGA3HTpsGt3NaVSx3W1j06y/xEF4DrYBT2yYlLiKsZ4XbXWqENPBEv
	wvj4Rh4UvZ1NI8xDS3JUOfvbgPqtgkufhx+aVv03Pouc6d5nzzT9sgSE6ovqV8oXtN0cVvtzkPo
	3+knh9tcyZay6wv88e+rApc9+REUTEjEihVlqCdhRWqLi5QazzqFSx5L7LKjmkHcgvJuZWx3t07
	0JWZX3tv416k6clBRA5i69CqA==
X-Gm-Gg: AZFdTZfNkKHWIuj3j7rN4PzDubn7dv0RfKmI3SgGfpGALP38luQx+EApcaV5/YZ5wwk
	iHbw+xdkj01ykpLeMm/e6Bghy+7DkFj3K0Eh0tOQLfKjrDECuNQuAx1fQQMuXPv2A44Zg6agsYF
	PPim4Tql1BOneBu8bxlZtphEFGv294/ZpE/bGax+gmBhCawCTfNzsFwV7HFNQnINR4CDAxcgG1k
	VK+5Z3PHqr7E3DuKTYkJcBduV35kiY/7RLqK3NBSZBLn1NcKDgDBCMxywKaLoC9egvQd9E8Aizj
	YuPPqnY5pbNEVyIn2IhuC1/65ciatrrBEHTv4Zn0Og5ollWYdFJpdaSGVU/obPZZ9Fy/YPES9/i
	akjVNOd7LQGX4hTjfYlrC5rSKgptFMwT593VtAcgIzr0bi+DkbU1PfQeBOdnMFD3AtUlQVhZOTf
	t2F3dN2xxWkuAGoNe9fmpW72KB4z9ACwtVnfi9U2QIOw==
X-Received: by 2002:a05:7301:923:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38732481990mr4836145eec.4.1796289294847;
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3871614c4b4sm2083011eec.27.2026.12.03.01.14.54
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:14:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso214851831cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796289293; x=1796894093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haQPql7Ehfu14fxZ7L5kxUxF4B4xkWu/k7XHqLRcrRs=;
        b=Ee/P+83uizjhUzM2DwhQZQMVD0K3iBQH1GcJWOsoe+3aeu1P2Tc0BSygW0g3fktqyf
         cmOJbaK/+/b3wOpe/70HIXGIm9I5n0M4WLPDxnM5sHxLauHbjfBGO8eimbWOl2RQkW/g
         fHRyiX/WioR7lcjUUc5OTfqlN0ZTPgItvHs7Q=
X-Forwarded-Encrypted: i=1; AL+hErEnnsOjOGICWg7YI665sYurYnL4myfkDXryMtl1+QdkJlvCr5R/ouMeGFmrypI/du1Ow1NiMRMJGTA+ljE=@vger.kernel.org
X-Received: by 2002:a05:622a:549:b0:533:983b:e53f with SMTP id d75a77b69052e-55d76a5e027mr861701291cf.59.1796289293659;
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
X-Received: by 2002:a05:622a:549:b0:533:983b:e53f with SMTP id d75a77b69052e-55d76a5e027mr861701071cf.59.1796289293241;
        Thu, 03 Dec 2026 01:14:53 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm356148441cf.3.2026.12.03.01.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:51 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Ragul Balaji <ragulbaby@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 01/11] wifi: brcmsmac: make d11.h self-contained
Date: Thu,  3 Dec 2026 10:14:36 +0100
Message-ID: <20261203091446.3360602-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261127061147.506129-2-ragulbaby@gmail.com>
References: <20261127061147.506129-2-ragulbaby@gmail.com>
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

On Fri, 27 Nov 2026 14:11:31 +0800, Ragul Balaji <ragulbaby@gmail.com> wrote:
> d11.h includes pub.h and dma.h, but it needs only the two DMA register
> layouts from dma.h for struct d11regs and nothing from pub.h. Move
> struct dma32diag and struct dma64regs into d11.h next to the register
> map that embeds them, and drop both includes.
>
> The TXFID_* masks describe the TxFrameID field of struct d11txh.
> Define them in d11.h next to the header that carries the field,
> so that it can be shared with other code.
>
> pub.h and d11.h both define the PHY types of the PhyVersion register,
> with the same values. Add the ones that only pub.h has, PHY_TYPE_A,
> PHY_TYPE_G, PHY_TYPE_LP and PHY_TYPE_HT, to d11.h, and drop the list
> in pub.h.
>
> This prepares d11.h for use outside brcmsmac. No functional change.
>
> Signed-off-by: Ragul Balaji <ragulbaby@gmail.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../broadcom/brcm80211/brcmsmac/ampdu.c       |  1 +
>  .../broadcom/brcm80211/brcmsmac/d11.h         | 43 ++++++++++++++++++-
>  .../broadcom/brcm80211/brcmsmac/dma.h         | 27 ------------
>  .../broadcom/brcm80211/brcmsmac/main.h        | 11 +----
>  .../broadcom/brcm80211/brcmsmac/phy/phy_hal.h |  1 +
>  .../broadcom/brcm80211/brcmsmac/pub.h         | 10 -----
>  .../broadcom/brcm80211/brcmsmac/rate.h        |  1 +
>  7 files changed, 45 insertions(+), 49 deletions(-)

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
