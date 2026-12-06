Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554205;
	b=ynhJlYNBU1XKqFW7IdA7hk/s+aNt1dtiqwu34shRodhb/zEuzpMdxeNCoGXmPhonRNs3
	 uLgh/g2d0lMlGRn5VcdnTExQC1MZ7CE60JGDgz/cdTuIAplQ00ZPfKC0kJxct61Mb/qgK
	 63KvIhYnj9hQjlmPaqX7p55c24grPHYV8BXUzFPXda2zRN78cSvXOxEn2BF1yi1OXJ9I1
	 0dMKFxGTcR6iy45DFC8hkfs5iCrxkXc8FzJyfLgtEu4pY1fQVvXPRGCNLCRQZ0kF/WXwQ
	 Xbl/vpIuF2q1YtKuI4WU+LN6IbtP41tcqmTHfcsGOuSShBHIcVV57TJ4qcwlu+oO5NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
	b=aT//bOohD7ghj31ZihBtUTeq7FL++3H5ZtsXxspwx9RKfWsOfydkaI3/Xe58PXOn6z6m
	 znK+IiMVBmDccYqhPPGwbnPXoqDcofzFZL4u04VUjMHTP3+AbbP4tRPJoIuOIDb9ma3Cv
	 16U3ItR2TeIvZq23xDQrf1Dk6ZAJpvrmABCuFrYSbPB4jMf+yCgkHeY7qwVTOShGmyiHj
	 KK6NOFdwHXdphwPFE/0OThtV+3OW2iBxKNPFjshpV8NEfeUDVFp5xS1Y8RmhVCagChoEw
	 kNJssLjNP/itvPzgYG/sD5zdWkjn7lFc9e7JGk+UJR3SJfOcvoaP+dstDwYN/fTgCNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8awyOJY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A90A606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A90A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8awyOJY
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3683264fcso1600096e87.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796554203; cv=none;
        d=google.com; s=arc-20260327;
        b=CXl7w/Cc/gOY8G+33zy9K3UQRDcv0iJrJm7ZJHITjsS0KYycnHBDfU8IX466iAPlf1
         Rdq5NdSbZJaSFERh+1Ig+kJXiKM4ethr4dN+PbvdVe+ftCzhqN+A+xViEDnSFZnoJlPw
         Rrb5QEBgk7gkc5JHygt/zMTN2t3Gs5oDtU9Eil8zA5dSMNvEM9I5KecOoEeVER5VNStK
         zOMizrQbjJ3UH1sjdbeg2K96EsbtmXIUrCH6ZFwrTonqX+0uzlaVuitE4OEVkUUcqGwO
         r63o35L9O9IXwfmdCDL8N7A3Bud0OyyCIsQaXW9ckrt/vYgGLfpfo5E4R43G1Tit5a5a
         8jPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        fh=Q6wl8Zw/mVWxdKapgP9xo3VXboNz9n+J3XwxM/pCIWU=;
        b=H6/KW5LlH8WfJpOl58PNNBJznwIU28zpS/8JK8fY0iX0VgD/+zOwKlXxhY7gcZuMXx
         Xkq18Q6HinBOGCXp8h4EYEA/uMyqromxccrkZEpAKYCGU0AZ6lDLlYS5n/TV63odpqdy
         7TUyMBxBiYlXPGStJyy5RpZr5/jeHcs57F44ZJygpkSmo6hKFCu2qDlenC9NKF9LP/Qq
         lUNA+4GBH4UxsZOjo8U5fuAYn4nXf56X5ltzxCjuovAem2SmG1qm/igf+MW70nOqYyJ+
         zd9ZsGKfcXYsROPBfNKOGsCVwBVQ/IlarNtphxaoM9ZfhaHS8Rhii8NB4kXQQ7g5Ef1s
         W9MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554203; x=1797159003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        b=b8awyOJY0kFpt1pVj9S7Y5r2Ky7m5qWPlC7NrYlb6j8u6jhdT2dOaxYg/J6zyHcoD1
         DReVeE3aQFWnLNHHU/qiJUsUdheaCs7WPVsw6LiR2Zqcrc8FKlrArE/Q73EnckHIJF47
         5ZvOr+OpxiczTSmKlYhfhwO9Bejk6R3p5rFmuIYsxU22l7UVR/1oGNM15hGpMaUbnfe0
         5nCDFphSy/jgejE1NJtyNWaAv9x/s6TAkR42PMzPVK5Un/fe8XYY1FDodeDhnBnG9K/c
         88PvTyCZo6pirB4d4x0ERaRaRMx3UllnXAb4mLYBNVje7JQtugmo+cLUgQVgGy9zUOLR
         NRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554203; x=1797159003;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        b=hU832HLEhKP2sT90s9BN2Hb9JtPoyrn9YxHGL0xM1yKL9kevKvbuuCSlKvEZE8lw/N
         vpa09du96CHYP/U0iJGkofX0Mh7SfXhGoUFRF/Vwst2pz6+J8V2iv8lFgsaBGLo/MGxh
         C/RJee4saecc4Q9VqZoPLKrwL6qCWP80LteMZlAmtPNabWU8VttRkTsD9L82oKGQJdMV
         mVdSRBITRGQNCYkqdj8eeC3iKO7kScUmbXhWaT8daDFPoh4xJK5OFiwrZHa9wtcuKyK2
         pOH/zR+fkyz5uL+V2PFLDj0NgqoIrvCQX3lyxfaDzdZp5tk162IXhqPVsuLKXRSSoTs0
         kX7Q==
X-Forwarded-Encrypted: i=1; AL+hErG4OavWkLNNn6T4piBNOVdFbdaTGolAm46wIfVgCGBi5Xl009rfo+Bc8feEcyGhwlIstA2NXlhjAwfKCcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz+8n8/K+50EDe734fcUn/LzvRiKaT/MVkpxIkOlv7pHgYcDT9
	5pQBoHHlIhokdacGtDjZ0go1D4ZZf0sBAaTwRjZ87WbMlTpRJIgDfhEwy1t5eiBBtPh1BxgtkZ9
	QnnHMSpjoDB4e9zrLSEiBinXrgzi7kmQ=
X-Gm-Gg: AZFdTZfxJTOnCRPwthuP0G0Aih3StGvyO2DmenhvdKSjwZ4iSr/adrt+l+kuCtxXjHE
	OfyjSS5z2C+MmAdDxsLaPC7Gcp+8sbs6ydqhw6hE51E+IId1nlWBkO1tVqQ3HrJtkXhzVXYLBJm
	dJ4xdjqO1AfV9+kxmkHewYBCjAvlNer7t3sciMEQFR0s12sAF0lZmdzYWU19crDYQXomER7rJ6O
	e23YFQkWSaWHkdCE1rgnDzEmosR2X2Dl24ftlqdSj78H+1HyTVYPFeXW7vVGeq3u7yyWfFGpS/c
	uPDv7EJSOI1RcAhxvEGA3EoDoEVDN82/m1mj4IsNTsM40GA3dl0UjZAD8RWvqJXxhVd+nFGXiSP
	UxH9lh8inwEYbMrem9U3069wur+hegfAPNwZY0E4itvAMIlqsW8GVOcLNpSrRnoPOKoC9/AgLnY
	h16MeqMPUMvd9pbatc23/bwLxYOEJW/PFFZI0p/jHel7ysVb8Y7GZ72RI4VFSxJ+tHT/3MYscU1
	zQFQIfyzx9nXwHK6iaF/A==
X-Received: by 2002:a05:6512:648e:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c399f9d6ccmr254435e87.22.1796554203169; Sun, 06 Dec 2026
 02:50:03 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:50:02 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:33:37 -0500
In-Reply-To: <179645387999.3146.387259976163135946@kernel.org>
References: <20261204060656.503-4-luob87709@gmail.com> <179645387999.3146.387259976163135946@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:50:02 -0500
X-Gm-Features: Aa3M54o__H1WMiO2XkzLXnfL6S1np-VhuaHSsayJ7XH63e_6RH2YQhdh2_ORG2U
Message-ID: <CALa7h7G9BLqDiwqDrcs7P5QQKkXRxRSuPw04tYnCZ8sAVeSMCw@mail.gmail.com>
Subject: Re: [PATCH net v2 3/3] nfc: digital: stop works and drain commands
 before nfc_remove_device()
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, krzk@kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the detailed review.

The Medium issues in Patch 2/3 and Patch 3/3 are legitimate and I will
respin v3 to address them along with the Low-severity fixes:

1. In Patch 2/3 (nfcsim): I will keep dev->up = false after
   nfc_digital_unregister_device() so in-flight digital_wq_cmd() requests
   are not silently dropped without invoking cmd_cb(), and I will update
   nfcsim_link_recv_skb() to also wake on READ_ONCE(link->shutdown) so
   disable_work_sync(&dev->recv_work) cannot stall for a full receive
   timeout.

2. In Patch 3/3 (digital): I will update the drain loop in
   nfc_digital_unregister_device() to free cmd->req when !cmd->pending
   and cmd->resp when !IS_ERR_OR_NULL(cmd->resp), clarify the commit
   message regarding the in-flight cmd_complete_work UAF vs. defensive
   drain reordering, and fix the first Fixes tag to 59ee2361c924.

3. In Patch 1/3 (llcp) and across the series: I will update the first
   Fixes tag to d646960f7986 and fix the From:/Signed-off-by: author
   metadata.

4. The pre-existing issues noted in port100, pn533, and pending_sdreqs
   locking are valuable findings and will be investigated separately as
   follow-up fixes.

pw-bot: cr
