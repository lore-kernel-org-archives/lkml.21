Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943532;
	b=F6tgAopLz+iXfNfNGzOvfOko7kdGT55bGiucYZPh9jJ8VgVCeb8+cNVBvHj0yo9iGtYM
	 PRTmZF5zV5oj6Fw2y+FjUPqcdvhvDAq+8I+Ca2SsSvUy2R2ZYtXI+3S7wOs6Z+TVACgve
	 x2KMSWf31yuzHC+slo1cO5QdlORvc6Vt/a1Wf46OTPZ2+VhXFdZXHnSSsBo5pwdnSwhiY
	 aUH76g+n+naFjc3RDspPgpgS6aj+gLvhGrs7+T24SCH4fPyT6o3NN39D0DwRyElyR7z1q
	 NDCzqe5VlkZL9HI+BD6wBSjyw83lmApS/fS3pe0sp/eUBVOSzS/hztWcw6bn18wFtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943532;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=i3eC4Vy8le6x+9ZbIJmyLRAqXQW5daDkqqKmqlJ+M/o=;
	b=aI/ZW4V5LrOjtDEe8iaGaykf3AMmd9BbEB1w9RewvlGktO4Qi3a4me+pLU4NZSFj5L+6
	 XuOePjYOTRDK1VGHzuT8oCNE3GrYNw8x6xJ59EXyhcfi8vEqifKQ7hX0WG+3hDkWULYIN
	 NjeY34/AV+q/i861GZPeaU+/jxGjXoTZDxmd5BApGMCULo7BeeVINIgVGZfQTUWU81C4q
	 mPC0UvNWBYtRuoRICcfKntMBLN+0mEJV+1ugvo7l3Il1z+CMYsPfvdXDxD+3gLj1p96ts
	 38io4qiLXfufkuL7jH2wkAy0hOejDsOg0w3SsvivHx1yh8F/ZhuYvqshK/ZlrAd3J5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eKU9n9ya;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TZaJEzBA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD1E606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eKU9n9ya;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TZaJEzBA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797943530;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=i3eC4Vy8le6x+9ZbIJmyLRAqXQW5daDkqqKmqlJ+M/o=;
	b=eKU9n9yaLC0m4Al2W0NAvqpYHgYok86mDSx/awljQmOiKg4VFfIiP3Iin3rrjjj2sURQoP
	wgaoHhBgpx2V3iiQOADgrZCvmmceySuMTD1QhMzQ1WU1xKzqnsKDyrivN3Mm6OVk1b1rq9
	O/ptxYLEXGMZ1qigU6C0Bjadm5zjVsg=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-333-HKALb3x_PWiFShnNaM2ZxA-1; Tue, 22 Dec 2026 12:45:28 +0000
X-MC-Unique: HKALb3x_PWiFShnNaM2ZxA-1
X-Mimecast-MFC-AGG-ID: HKALb3x_PWiFShnNaM2ZxA_1797943528
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4beee84c431so457966f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797943527; x=1798548327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i3eC4Vy8le6x+9ZbIJmyLRAqXQW5daDkqqKmqlJ+M/o=;
        b=TZaJEzBA9HL9fWGif+DagkIvG2hlVUUDGVVlH51bvvmZ367kUimmimj79J4tInrvHI
         nTxPsgCsq2+tqxaeb4mdItA8U3yTY6v3MMyrEtEbZ1H1BdbN8yefmve+0Mbye2n+wMEw
         Ka/MmT/hQBXC/VKbyLrnCDdwXYJ7c6EZjyJ0V0EaaVWksH1qX3Vig8h83qA3gKhS6Lf+
         N98S2tVFVk+XXw88BynriDW0o+k6XfpHnO5f3+K3Dcsyu4+vhbl/gjMcZriYIAfn2y29
         +QLlPeOWvGPb9HDTbKO1+Ki3dGrVb5wzQnMadopQWTDTbi+4GZjzVkM/ZI+CYPA1N2Ud
         zvng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943527; x=1798548327;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3eC4Vy8le6x+9ZbIJmyLRAqXQW5daDkqqKmqlJ+M/o=;
        b=WJqwRlVNvqht8Xyy+FgJ0BNRWL2AKOlNHMgaDPxI0GbuF7Er3lmu1fHeiNAM+i2nC6
         etEWC3K8RaF7NRRqCZcrFelmhPcfK1XM4dgKhwMSDSs94CDfwvbcFa/mUPi4qwWF8zkA
         WjX93gJ40jj2vbKrasPZvP0YedQTXOSe0ViaSpY5GEoZTz4XQp6jpcI3+NZaGxUu14LH
         xYrML3oD0rMZkixEEl2Ue5gZRZA4S/nrSgmB9BgUkQ0VEFaWnlCqKG07v1AqGdXBDwpa
         ZbCAZZuEUexuJ/KowXgVzsnN4UfBXr/FJN921iMLO7HZlL+DG0BEYgGZacUaQdWKRIxL
         FSoQ==
X-Forwarded-Encrypted: i=1; AL+hErEBa88xUpVLgcK4+5cxS0IZBiajHalNmB84QrXCOL3qy081PtnW7IFV09sEKhmBgMqab4DlbJyqfuBKERc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz3vR8ZqbLBiCBmDi5aJLnZT+3IBpfdK9k31v2nJPNSXNtmlbR
	9onXNHRdt25AGmK6BloTFtvEPFQip55N4lBvkiAeJQK6ncpU8+wEN6sH7y7G1giLQXDVyMYZeV3
	BtQqVuCZ+t+Zlcdn651tLxVZzTyNBxjAuMpvBV7athN1iiyJBDU7cxvfuWqmG2EFpAQ==
X-Gm-Gg: AZFdTZdaP87WOALJ3teWZUPYwsrtr7PvPUKYlVUMGVQUt4IMU+Zh1gVpi7sjW7CQwAM
	FJxFZ2paarX4eikfpaArbqZN8eDNmjCdgfpqzJ1Q+rPr0D5RvJ6nT/5MwN6UJ1SOY2lcJS44xqL
	PYB1N0esXhWWXN2zvqySAVP+cgMQv8SmpsmJ9hc4nd9fDORQRlbd4UCuFjQL3IkxHr3Gxe3GyxZ
	j12ixRbQ3opONV+rnEyCEEDpms+Vi5AT0A8laJLFSN9SKroriDdDPrAXbkQhtPyVR7JEqriPVDg
	8ujYVtpKz+cGgFfqFoKqj1H/LaHzSR+gs9SniFbm3x6QJXggNHleOiwrhi34mCTc/0eU444c0qB
	Iq0+tDIgEHpNans8/oFjnJ+Y9ijf9zaglypv0IEwFGXxGWNtUqV77iJg5J/GoXs3c5Ml1PFSR8T
	35Doftmo0BrMC5wjiYzcGvM7fpLuI7uUIlI6MBIgC5O/o4sJvcYMS7bYA=
X-Received: by 2002:adf:e198:0:b0:4ef:f951:bb22 with SMTP id ffacd0b85a97d-4f00dc0aefbmr3995242f8f.16.1797943527467;
        Tue, 22 Dec 2026 04:45:27 -0800 (PST)
X-Received: by 2002:adf:e198:0:b0:4ef:f951:bb22 with SMTP id ffacd0b85a97d-4f00dc0aefbmr3995171f8f.16.1797943527034;
        Tue, 22 Dec 2026 04:45:27 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm2644925f8f.10.2026.12.22.04.45.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:45:26 -0800 (PST)
Message-ID: <4612a791-d403-4fa8-bb61-8e6fb14a469d@redhat.com>
Date: Tue, 22 Dec 2026 13:45:24 +0100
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
Subject: Re: [PATCH net v7 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: netdev-bot+sashiko@kernel.org, f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261215040455.33732-10-f.fainelli@gmail.com>
 <179753432981.3147.4646278788598639214@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179753432981.3147.4646278788598639214@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 20:05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] net: phy: unpaired second phy_suspend() on error in
>    phy_init_hw_and_resume()
> - [Medium] net: au1000: au1000_suspend() aborts system suspend on -EBUSY
>    from phy_suspend()
@Florian: you forgot to address the above comments. Both look relevant to me.

/P
