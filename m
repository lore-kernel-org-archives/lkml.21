Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785307;
	b=JBedRfj/KbwbrGukoC3rcRsqv7it0E2hCFPQLx1EzZ982uksG9ZRgiWPOI1yzyqc9r3a
	 Dh+NaUHamLifj9xjfViwtlQUng81R8qUGx9PpTuZfxSLWDiSkLFbwdHUgHeBdIQyAQuoY
	 P8ZvSJ8h6GTdqFYfYRM2B9EaoE7BsGVgTMRDCshkMW9VkGfk/Ma2QiUbVhbOb7duTchlF
	 ai1pJoZ5dRAhMUNvZeskydADdVdcw9b1+ASSp14vZwib/JNRj/XAE/K87rEhb81X+E/O1
	 0Bqv/PJq/v00ExPG+vcnAvOlUknRR8aLZyS6lK4qdH/hiZi/jTG+EADZbGSRmyKO3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x3/5TVXoxSJFOsGCD0zL8GWJKVkjFzfwA2f4hm6wUqI=;
	b=DRDtiNxRBYeZq5goyHPPMDnDZGMNfCFQ+JK9X9Sz4uB8uY3n88hRFUxEiZFY6fp153Ll
	 p7VJ/6sBsv8h7QOS8fbl/6Qgjv0kljbIfAsZm86h3rUmvaf2Bc6XIEvc+MmvG/hdwHKgI
	 zveCo2VISGRyVwNrCxzREgQ1O3U932JFA4zJFI5KZPLdjqCfuD3uBThr2tAioullPv0nL
	 k6M3j5RF2CxnnMzn4JMjTUAzB40whX9acDwiNWafXanDqlXFWqwgQp787BzjhznLm1lsK
	 MaXLyxpQjikTW36W5s1JBYFTkDEPOukAVjrPVBUH25FUqnimdE5veBDK80+OLP7KdXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=io+MTdf8;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9C3606A689
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 06:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9C3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=io+MTdf8
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so13730066eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798785306; x=1799390106; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x3/5TVXoxSJFOsGCD0zL8GWJKVkjFzfwA2f4hm6wUqI=;
        b=io+MTdf8zuPYxzY2nFvNZt5oC8CwesSpNWqFjEs2dSCZNKQ6X/1QTmxF/4MiNb2nYz
         DSXOIYQXvRSu0UdUND6FUlUBbSD8UlPUDTbldDb9qZ3QvNFvaRZ9GjHMoOgb02tlXorV
         CgDMVjgGqwW4Hd5hHH2JoxzLJSkr0kR5uof4VHQF7KMDBxulGKrKxB35s95FaBZT9QdR
         OsbxdWQC6PoCpUlOyt+YrxeVfdnJgSao6MP7IhJ1TGY0FMLhaCoFFXr/p5N8jX/lD6AU
         4Wcu7rtlYUkKlZ02pyCDm7DgAHEcKH158i6X8JR+0M214XIpkgg4ktjcwU4oNRTnG7OV
         CSrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785306; x=1799390106;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3/5TVXoxSJFOsGCD0zL8GWJKVkjFzfwA2f4hm6wUqI=;
        b=EJ7SgmpUX7UBJvDCFQWM8ngtxlY4HtIbHbVHKMJnZT1syZiYtdLKvZz9Tv3X4h+8Y9
         C1pq2h3T73u+4TeF2GVN/nsm7HpzG4d52jGLVD1hqaSMm2rLiDX7EUQUQ8Z+qcU1dDyu
         8zQ7uqzVOzqyPxHAdGrwOHAsXSskraKb9yeAbwTHGDCwEVm8Y+MvycoIeXyw8YpBoWux
         cpQ5UFQ/8DTe9BrKdFJwn0fw72STQdPu8+CMx5utzcAkOW9a/5l8m3T8xoYFdKwCxkYu
         r5zZF4JvAgkj6XEmgAihPFPSeTWWm9Bq7DK1dzyWTV1I9g4K9+PDxM6N19OeDCG/7a65
         ZcdQ==
X-Forwarded-Encrypted: i=1; AL+hErGKlUFsdOSTsPqscu6vO18w5WeVNHzu3tSrpqhA4nTNiwrfymN+PtxRiD+6tcRqZO4aM0hldG5j70xdkMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4qAJ6AL48+/w/FCGWt/sxuXOkJODxMckDvNqnqjN/XeeAtzdS
	YOI+be6HdmTLvWUZsZvy4q+YClmvNPpIUlrqvkijY9aVND9uMHQSFo5G
X-Gm-Gg: AZFdTZcH15FwUuuW5p+607x0vy4FKCbgBeoXBqY+hQqWSbv1pYvkJFTmumvH7bmhNRR
	8/U0A3x0kebyWXibDckJwAKs1hIdhPc84mSiA4WfFU768Pf4e0EHaKnAnn+S1u6w9b/57XmuI3D
	xVdNdEVWDz1F9lY6ijsYsM0VuplfJA6k75NdoRcUiwZJfuWti80jIL0pGRmsV2wSefc7Y0nHDkn
	nXPEe6R6PoHdaGRg/q2zWT7W1O9VDy95KjbZX/+oXhjKY8RIWCMywhfFDQzzYkw1EWSr+Pg9lXm
	CgxZBH39foqtswaUUKFuZfNFAWbh5gKOk4K9hMfIVJptuwySt+sAfTHGEaXnz/nfZm2dfXfSCRH
	HIjjNYqEP1dUGUogVFWTFf9xiaun6Rc/C6/I4+efwgff2s6LTwLEJT1MLlzfz4RROyRQ0T8g/+t
	aS9ZgRvi6T2xrd/HnwHLp4LyqGDfVlqPJZVEmk5j7Xu+hslun/rax5QMtAozM5/EpYpiXQtt4Hv
	getddB6nWvGfjgfOre4+9j8bHCI6D7FsAzMg8gT9EnKPnK31kKptIFNWt5qd2uVm+2tf7m0IyDO
	BD1K3fW/cmqeccwvCs7h5/6+VuqguxvdGQgdBPz2SwIV3zbpUZRWGM6aIhl4wLxfLbNyPwKbKvP
	MCAmDNEZdSGALFDTAVQ==
X-Received: by 2002:a05:7300:818d:b0:369:5583:bf4c with SMTP id 5a478bee46e88-38b278fca2fmr53848400eec.28.1798785306135;
        Thu, 31 Dec 2026 22:35:06 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1b41:9285:a955:108a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm83259766eec.25.2026.12.31.22.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:35:05 -0800 (PST)
Date: Thu, 31 Dec 2026 22:35:02 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Anthony Picos <anthony15picos@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - add support for LeadJoy controllers
Message-ID: <azdJE203tSpqyGf1@google.com>
References: <20261231222811.180522-1-anthony15picos@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231222811.180522-1-anthony15picos@gmail.com>

On Thu, Dec 31, 2026 at 05:28:11PM -0500, Anthony Picos wrote:
> Add the USB ID 4131:3519 used by LeadJoy controllers. The device
> exposes a standard Xbox 360 interface (ff/5d/01) but is not bound
> by xpad because the vendor ID is missing from the table.
> 
> Tested on a LeadJoy Saber Plus by binding the ID to xpad through new_id.
> 
> Claude (claude-opus-5-6) was used to diagnose the problem and to
> help write this patch and changelog.
> 
> Signed-off-by: Anthony Picos <anthony15picos@gmail.com>

Applied, thank you.

-- 
Dmitry
