Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113301;
	b=NxDCr1CrbIbTBbCcXWWqEPJ6PEPVWh3f8z7xbrx8AiE9heROiWca2HVCgDN85RLP4kYz
	 sLnZaTMsQxA9uUZMhJA+BKOTD01I5/1OmcX0RCUWO/R1xKXoQdzgfVWAZ2n4zPjKGzq8L
	 w/2adJSSkQ/sJlDQzh7DxKbQEETn/xUr8i+qv2/4/ubGmLEF0DqStA+kZGCxMJu6ohEm4
	 OaBSrJQBTmUloJR7wVrHJBSEWA+1vXcbdhD81o2aPxMdqPDj43HYa0wXT9/dGTNub/CoZ
	 NRAFcMd4cW9pFn8V4hVHv89ZglGdeMBWbAp3PDnrcl2B0TvSFMOTPI3xGZtgQZpan9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
	b=BHHT8AMT901cLv2FFL3/X6/nq9uNSqkhMqK3kegTOh3wKQ8zZHzKy0x/KEpAZZL3Ggna
	 SOpjs81/2eu9idM4rUZvI/fGuW6SKAO0HX43Tx5cD1yXLt4wNvISavQEEOfzBX2QbJTg1
	 fRxzedjpipw/mIlSkahxMfkOwgBuV/l+XmleZ9+TRyP3rnyoFz7STYv+/FXjc8z0+xGuU
	 4Gu8+MyazvAPqF/AMBoyiGwroRqwnxLNzsF9K++6gZ0jLajT1TUMeckw703aU5nboWMQN
	 5dEQxRadC+Z0RIc1oGCEUxR/5R/PiNKHtPY0iL18+BHCUb5Vk9rq6VwUdKetMx3bMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e09oY2u5;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56586606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56586606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e09oY2u5
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3873913c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113300; x=1798718100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
        b=e09oY2u5OSe49kR2n+SaRh+37a8hiChmzpnl78AtbJ5eKYTTjU3jln76UvV/kVqQzy
         z1mI4Jisnen7iJlvsIfWg1wNwBNzrqJnPBTBtth7E494RPIhYziD2h45V4jtDGeTgiFI
         lCmhBpfpITm5MSAwgZOqYyZu9To+GNeWJvS1+Zj/WV3IxraHg3JLxM7VjB+HEdhERe2G
         qgBI9afdJvEqsEkSzc5uSh9xKmxrHs9Wsl4aYn5O1NSE4ylo+WZSQ3J1p2Kx5taBWbQX
         kHBVNH4sTsQIPlW7yfKRJCpY6TWtaEa8kpJJI/D7Etk55rWHK+Fnemb/VIgjDvkH5htW
         djkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113300; x=1798718100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JULgjY5rr7gee/9nDmEXcy/Bo8fP6MMo/dAUjwFYzXA=;
        b=0GjX+9aq94p5996DF0KNgpzVzVd4R4F67Zu9g+jajjcifArdpABaVonEb5rAT4xinz
         1Jh5h1sFma3pjImDPnK6wDvNCE7cvnbiao/mPaZnRh4V0hAOvJE1EOoGJELvGMNWGKaG
         A5Fy5a1t4vpbDTyuHlXHOc4d/wp5t75w2rq4vtigX10bzOn1Ro1qYWIwfKzdJCxa3j/3
         TgQam2HY/lyVAqZZctC4nuZFOFD3N+mMAdPCqmE+WhAZRuWFA9J1vCLwE13VdAJvqZMV
         +ggAhSAhglj9Zs0dZldV6ew2sFl8eovI5hrV8rXhoWSB9agtdI24APnpFWq5pZMnOP8J
         kJgQ==
X-Forwarded-Encrypted: i=1; AL+hErEPH9afe4N/7tPKbWF3yPl2p2oSzB7XgPfuHTJtS4b7E3k9ZLbdjof6iBCziSQaYgFbqgTXutAMiAf6HII=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqwh6ntLs/bTd6q/FboEEluhT8Xxq74YlMy6NDJO1WM7lz1Gxf
	XFrtInl/ObPdQCzJuDdFnEPHcY+lUpBqtU4cKkj2U58IaBvaHRvNks45rpEaLP/506lVNg==
X-Gm-Gg: AZFdTZepCNLzUHWqGo9tgEpdTJzIs4GqNwymqu7HvBDK0/nfQIOba2wnLZ+kV/lhsI6
	dyUAf23dbljg6Y2wqt+61w2Bt0ThN7nu8LVpaLsXHXQ8Nzp1CpYbYYedJyRA6PM6parQPUVhJqi
	O/EIr8kF6YvwpQcgEcxusDlQh4POWNvXToC1xSdV12ureaSnJtG6O5Zm4NL1PcGSCOUvzbqvdyI
	IbrqyJ4LYoATMzfGeT5t8sGf3Pa/XaeBV5XsPXPA608MuzSSMFLz1t6qSsaB5EZgannY7OtN8Iu
	LxELNaK67mvqnaQNzLaWsSER5k9q6sIfpXOoJQpZuHbHfKKa795O/sYxaDwYJ/6rMYTG1uiufaV
	cJM4u2U8bgc+ZciuvEYzrQiVu+RD8/6Uk4OULlAx6YcnCHhdBm/jlTVRGq0l+L/tJLjcYXmjoR0
	UJYwp3RyYxDr7Nv4CtFPCW0m2xwi6JIRcJ0YbNC2cyBPtv5RQFB8V+SyQv52Te13o3J3XG4gzKP
	lG3eW1Lsy3O9ldc2VQ38FGqWOwKsFqK2Vbzb7z7TC9IMnErxktgly0TjVtQuNVHMHVp9/CsNSES
	wdB0vt8hDhoulQxjM0QzDvYsAmtmbKpCeevK6/+q0ZWBVvMlhQren+Rr
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11934357eec.8.1798113300349;
        Thu, 24 Dec 2026 03:55:00 -0800 (PST)
Received: from [172.18.0.1] ([156.229.166.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm3838219eec.27.2026.12.24.03.54.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:55:00 -0800 (PST)
Message-ID: <8d5d1997-17ed-4a21-87ce-df5f1f9f9bc0@gmail.com>
Date: Thu, 24 Dec 2026 19:54:56 +0800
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
Subject: Re: [PATCH v2 2/2] fs/ntfs3: drop the mapping pairs when a file loses
 all its clusters
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
 Richard Varone <rich.varone271@gmail.com>, ntfs3@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223-ntfs3-03-0-v2@snowrabbit.org>
 <20261223-ntfs3-03-2-v2@snowrabbit.org>
Content-Language: en-US
From: FantasyKX <fantasykx10@gmail.com>
In-Reply-To: <20261223-ntfs3-03-2-v2@snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Showta,

> When a non-resident attribute is truncated to nothing,
> attr_set_size_ex() sets evcn to -1 and leaves the old mapping pairs in
> the record.  chkdsk on Windows reports such a record as corrupt:

I found the same on-disk inconsistency on a dual-boot system using
ntfs3 on 7.3.9-1-cachyos. Windows flagged the volume as dirty, and
fsutil file queryfileid returned error 1392 for all three affected
files. On the next Linux boot, ntfs3 refused to mount the volume.

The files were in a game's CEF cache shared between Wine and Windows.
Before repair, I saved the three MFT records from the unmounted volume.
All three had an unnamed, non-resident $DATA attribute with svcn = 0,
evcn = -1 and allocated, data and initialized sizes all zero. None had
an attribute list. Each attribute was 0x48 bytes long. The mapping
pairs at run_off 0x40 were:

   Cookies-journal            41 10 d1 df f4 07 00 00
   Reporting and NEL-journal  41 10 bf ef f1 07 00 00
   QuotaManager-journal       41 10 98 cf f4 07 00 00

Each still encodes 16 clusters (64 KiB). CHKDSK reported a highest
VCN of 0x0 where it expected 0x10 for attribute 0x80, instance 3.

The last-write times fall within Linux game sessions. Two are about 9 ms
apart, just before the game exited. systemd logged a successful
unmount about 22 minutes later. Windows detected the errors the next
day. I did not trace the writes or test the patch; the volume has since
been repaired in Windows.

Thanks for including stable. I can share the full $DATA attribute
hex dumps if helpful.

An AI assistant (GPT) helped analyze the saved records and draft this
reply.
