Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852833;
	b=ElCFxxuRTD7ya3yBUOBZnHRWUmcdNFAGQIk9ur/Zfw+XvnQmBrQWqE5wpFuu6vjXVu4/
	 KL+yC7T+vjfRJMFR7vosGAdObP8BjU3nciCuy2x9LGdwkhX0AnzMudGOk+IqziySb0BQe
	 P/dwTeUCMbXoHAp02rBmPVdjFWymvc7EK95r7Oldyr1kpxnAPNnHYVjs0xVqg5wjBOrWz
	 xpn2R+8t16oHoRSfcFX85OOK1RTbwlWf3j2OFQj7WeWwaQ09BVLlZfw2qh5XehOUiX7eT
	 Z+YW9Y/KNFCz6LhLvn44E/ZLigoMwLyCH1h78xheyzm1wqK2vhlzUTyT4olU0c4gwMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852833;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
	b=jYLjT7471/zo4WaLjt0E7sAFHwgTcwGMyEnC5ZXZYk5m9ih4zk960QgQCwpQnczPRr8n
	 XOuRaEpcwQ0W6JGBk1DACw4TtrDosgM/bWyTu8+vnUjLeNpqh/axGDtDep+mLMWYvY1GR
	 VTbeDpwKN+tVZXygvu0m+NjXDa08hZoMPDykp+RxnH6pbBG70/iAN5Ce5CJs46h2+LH7m
	 Fg9RvMSEISTFGWuB//jlp4n+D4RmIRZxP3CgP4fNwzb7G5E7w7KeyTvO586gmWa14k2yc
	 X1x/OFtKykNg+H9x45IszYBtue8xMl7Ean/cV2N9bb15sk08cFMEcFGB1Nex/TmOW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P2dADfON;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E9C606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E9C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P2dADfON
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso757986a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:33:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852832; x=1798457632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
        b=CnOT//oo7iDxiMlvIRQvVSPlUeBSF+xqpyLangCA0dziOYoBZ4W6RrL8juD6Yjxfbz
         U52CmRoFHSMyjz1c8CLey2TsmgbGZWukW6quVqOtdMUh9x1h3ECRxGGnCnqTlTAvMhwE
         efRnINIn+9ce1t85slQSYvsNBiPqwCuc1c4r/UZkelPOheLqxTIVOOa2BQmJ/Ri5r42J
         OUkvLDhym5Xwg/1YeXvw6FEDYK+RZuIYaNj0F0XiL+qgG/4BHVQW7b4RJanurRjY3/Kl
         8qdAqThgaqXmqXx2l8MB5dNhP4TJ2OIP0NPbCOdKzo3x5o6meq9UKZG/eCrFPQrtI6mz
         2neQ==
X-Forwarded-Encrypted: i=1; AL+hErEtwuXnaBY/gnwpAf82zFmjrmQ2SjPapB2ZwYSj8f0TKwAGkm+rousdyPxHm7osEZDsSEh27qkBkbSMf3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEicBjTDkKVcxzeJQFWc5m5zrfNYaNrjwYKZPks9H7f3T6AzP7O
	FnBlCyTQEBVqLGjc0MPKqOoBOEpyTx5NRR+/WmK1kHkExfngv8QWOY6RvdydG7yd8oc6b/n+cLI
	v8/EUtYhtkGewqIkMvq6EZzuGnhFXsN3MLLYH55FfVBb5rKeHou2hAyNJgQ3+lbWmjNx6NQgoNa
	FCVPHEShFUQxFi9PEFVMMx74MGdUBD73GanTxrM3gs5pVmn0KYky/2i1gYmFfVSVGW2YCje9Izk
	WDHlq91r9bIYqN6DiHRyhekhg==
X-Gm-Gg: AZFdTZfRid4rh7M3l8DNuYqc2bRF+uGjMip9PGHc5mMfcXIrrKYrZ6wSj+m/+NRKkML
	wtNarfb2MqPklsJOQF8zDRIFoFVG2J5RsUVDKMzNbeOV65SOsccomdTIMz0418I3vmOw1wVqTz8
	8bTDeGKzxvmDnrtIP4QGF1tsPh2s8qm068r3tCqehulA/NV65mC7JNL32xpnKv/Pd+cIpKy/Qjr
	oAhPBeRjCc3c5RIAos715dnK7PSfHpjYHDwyWH6gFMd1zeRU3fRisX5vfJ+AHVkNUaPu+5BBR44
	PWQ2exz8mN3Sk3T23SLEBQM59qHZLNw3RgvLMOr0XQMw68OU3+07yLWQ/7e3YufYLGsShponqix
	cb/hFvmJHIURqlC+W1RdyozYJxY9mDzYRUpw2zzodP0eCviPKjHMUywhLsdwjmUl9p30dFH9xRz
	w4iJWCrtvqNrD9dMKu8fdBCTXney2n48qAgb3nFTeqpu89kpkM2PM6
X-Received: by 2002:a17:90b:5887:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b9b41e89b5mr5375602a91.12.1797852832205;
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb730ad631sm2872676a91.0.2026.12.21.03.33.51
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:33:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so689292585a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797852831; x=1798457631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTlEAavOxFFfFz8GZ7/kKR4KpVaHm8n+7lNeDowEWaE=;
        b=P2dADfON9m4Rd1r3EcJfWJmusJ0o/j1vDb5k8YdOwUPHj4frnQiVN0ra/mxqPK0+Ou
         i+6ZxAMxprH2nXOD7tKP7Hu5CM+/M1Gn4+r+WGhYYXv3t2twCl2E8ugET2FHoUrgsJmh
         WEShi+b9TeNfOscY1Sk0BEiv29SaDiiJAKFYI=
X-Forwarded-Encrypted: i=1; AL+hErEWX0jivA/6kOKwOQ/pu3XrC5Xo2/vhISJ7Ckr1kqs48agDNPRoCqHptcD3ZI0gp/CRFukAIozDlKic7HA=@vger.kernel.org
X-Received: by 2002:a05:620a:4448:b0:954:9838:2257 with SMTP id af79cd13be357-9549838297cmr273113785a.30.1797852830937;
        Mon, 21 Dec 2026 03:33:50 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:954:9838:2257 with SMTP id af79cd13be357-9549838297cmr273109585a.30.1797852830358;
        Mon, 21 Dec 2026 03:33:50 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm530054285a.18.2026.12.21.03.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:33:49 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Andre Eikmeyer <dev@deq.rocks>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	michael.reeves077@gmail.com,
	marcan@marcan.st,
	j@jannau.net,
	asahi@lists.linux.dev,
	sebastian.reichel@collabora.com,
	Soeren Coremans <sorencoremans@gmail.com>,
	Yossef Osman <Yossef.Osman@proton.me>
Subject: Re: [PATCH wireless-next v3 2/5] wifi: brcmfmac: pcie: skip the host ready doorbell at init on the BCM4364
Date: Mon, 21 Dec 2026 12:33:42 +0100
Message-ID: <20261221113346.3527575-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127173549.29335-3-dev@deq.rocks>
References: <20261127173549.29335-3-dev@deq.rocks>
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

On Fri, 27 Nov 2026 18:35:46 +0100, Andre Eikmeyer wrote:
> With host ready in the host capabilities, the BCM4364 firmware halts
> on this doorbell.

Thanks for the follow-up noting that this also halted BCM4355 firmware. Please
send the corrected v4 logic restricting the special case to BCM4377 as you
described.

Regards,
Arend
