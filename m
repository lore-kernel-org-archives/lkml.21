Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774085;
	b=wRCZ5nsIruOCjUzF+p2sD3UnVU9grc+fKU9yg7U11dfzVFoodLFHZkeHJOCvMkE2EuIm
	 B6NyPtwjzcQZIulA2Guh0PHmRZikJEv5RRHqXxiEQ2i38JaY+CWwBJJfeyKT0WznTw0kf
	 6HJ134WJmlXAK7dMN0Zu6xp9OuajLnV0otGSbpFDUXV/hdTPz58LogWNH54Sc5U5HYnTv
	 P0LhvM041use9kBiGFHdAI06WwCoP+84iJeOifgZBdJ0CgnJy3A+yo7wkMUZyrHICEBS/
	 Jj8CGADQ1zNklE+QJFzdH2G1qFwzr25IeNIGJlJTPN9eQgRR5rM+uFV6b8aL+vqlFjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774085;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
	b=heuOpW/kDTxSo4PPbDWRTs9/BaaMBALwEqHOh2eXYwmuFbqkSFYZiiFm06/rjvd4/TT+
	 vIM+shEHijitt/C/FjHajT2cPEetnKgSQ30x/QhI6XgA+go40gr2FBTQ9xoexZJxw3G1r
	 9/LRHblQyLp6XE5uSl9CRW2JqoUkBW22JliWIOj+ROfvT7AO9xSmrBHyyeemuHGHGj03n
	 5rDHRqde0TF3w9FqRluGHYErM8XJn/wBsxwJKEtoX12C6OU8JQLuVzdzgSDBUE2pFXvRZ
	 uojDiIrP0UxFUrHuxqSBc3RNsNNJFux/Fe3BPHBE3EmW+EiRpvsCjPvWOCnoXk4WJqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z5mOsGh9;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3A4606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3A4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Z5mOsGh9
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f5a03b2257so4946725ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:41:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774084; x=1798378884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
        b=soDzg5LWpdMsli7KV9TvNt2YHzvVhj0inlrfJ30ieWvH7Admwbiu9GFEvHCShAxEIu
         3dkzG0PFqxRbysyQhM1SS2lCAaGX6pQ1ATna5N2NKfI4jnBujGZbSZ9PKvjn2gM1prAN
         Kq8ML0punwlM6SV+efNZORDtE2n+/7X4ucd3xHuYjR6WjJIcnNm5fplF/SrQvcwPKSsV
         A8DR6Xv/0NCdqRHhck3hGsVRsdsalr2fgZlveDpcb8BavjI+mojHyA/3R6lSK/7g+OoI
         KttcW2WoEdV0zdpclMFXUYj8tL4IoZrrjvu/xHjSAKBn+3YPHu5TJ2uQiUIjuEanApBp
         VFzQ==
X-Forwarded-Encrypted: i=1; AL+hErFKZc+ve6wpYY1/0T7+C85bzgzPeZMbuisBwf+qIgOLZTbD0V2Ks3xe2dqfVyHpsX+AVZ1Pclq/7Cddmbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu3vTfy3BufqXyPZXMJILXE+vWJVeXhAtg3+CJ6ySGtfV3qh3r
	rpxGy5nRfewpvNA7th1+lV6f8II71jkbYo/xJW+MeWYkpk4nbETT08bbNVO4+iS5yrq2lejxHwv
	70RlAO+8h08c90ERl2mK8FPtgmxI37SL30qa2OcEYt0MdrI02TB4A6mmzjygiDqmQY6R8WwSc24
	YCZuk4cd6U1FO0HOiThslwqmApPLIi3DWKjqTghV/M2l6v3pf7e5u9gcS4mRcXqTk93iEaygKc/
	BzQBip/f7vfteCLhWmBati6eA==
X-Gm-Gg: AZFdTZfupdkguItsw8V/121auQxIwIPlPoAIo3WN59AahHL46lv/4pYzRVF4vzDc8rk
	9+pfsBcVsUtElPYQGP/oK4jsuLJjiyEzowxk63NZHssIDN6SWiJsKKaKXafNpZnce2tUS2VbpEq
	uzfZ9LszGv+DVffsMvdNzY7VinpydHYQ25T//Z05bKdWyF/3sI4XjUgFLGV24QuE6ZRgPAebx45
	LVyRYzxamy+LIL0ZGcqVblBjU/+mryGxRKP2YPyMNB+ENJW1uA7ZvsEedRqkqjt47ox9jyLaqtM
	vRE4n4fENN2iBmKwpbLTm9cS995dPhCkDjNa1viSTuS6Pz9dcz8UyOz0ks4BR0jmFV0l0eXBUV6
	gwPrF+RxrrMGy79pnQ6ykuZKRJCBO340+zJpQvg2m4Kl56BKZnvoUrJzTtcRqkT253993uL5G6c
	55llqxlWxhKAIHYZcCO4x2sNjhHObuSgPE3qMLHNShQ42GI58=
X-Received: by 2002:a17:90b:35c7:b0:3b9:6982:78d with SMTP id 98e67ed59e1d1-3b9b436c21amr3050346a91.56.1797774083710;
        Sun, 20 Dec 2026 05:41:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb6b9960absm1638134a91.5.2026.12.20.05.41.23
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aad61c18cso2430030eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774082; x=1798378882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pje7hLJ/KFLHYyJNpS5F9qFHiWudlE6WQmaoIS23lqI=;
        b=Z5mOsGh9gNis0BvUtxg4mvQg13bRM+FkoQiC6Mc8JepJdKu2NUGdfaTO3Z+16+cxJg
         mHnQAuzDFpdb/+1pnbbDf84fMeshP7rbcfpIS4fdvKMrMQF0lL1qvmEmdu1UVnPH42wB
         zsiwhlPt4cSWZ09sGgZBSAXW+OEvBgpuY0kc4=
X-Forwarded-Encrypted: i=1; AL+hErGEZpyuMS/IB8aZuGII5QoTJTfvckYi8mveFYtSlSa0fQaMrvRoBLngeO7QCdtASO0at9Ah/CukduZBX7M=@vger.kernel.org
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr557181eec.20.1797774082188;
        Sun, 20 Dec 2026 05:41:22 -0800 (PST)
X-Received: by 2002:a05:7300:2d06:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38abcd506acmr557150eec.20.1797774081647;
        Sun, 20 Dec 2026 05:41:21 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:20 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next v2 4/4] wifi: brcmfmac: Add support for PNO version 3
Date: Sun, 20 Dec 2026 14:41:10 +0100
Message-ID: <20261220134112.1913270-2-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-4-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-4-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:20 +0000, Michael Reeves wrote:
> Recent firmware versions introduce version 3 of PNO settings and result
> events. Unlike prior versions that only provide raw channel numbers,
> version 3 provides complete chanspecs, resolving band ambiguity for
> overlapping channel numbers (e.g. 6 GHz).

The configuration path still drops every 6 GHz scheduled-scan channel because
the pfn_set channel list contains bare u16 channel numbers. Version 3 is used
for the parameter layout and result parsing, but does not enable 6 GHz PNO in
this series. Please align the commit/cover-letter rationale with that actual
behavior.

You may add my acknowledgement in v3.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
