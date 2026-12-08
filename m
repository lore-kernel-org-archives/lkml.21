Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722407;
	b=V19KPt7ajdadcxvs0cjLnftYiXOBK201lGuzZ7kyf4SISPJ23OD6J7hk7bk2nRVKIvhe
	 uXb5TE61XR61l5uWOVnDyK0irSmAuCxNxpUrjoYKM7tJuUkhoODGmusyX0BLwkIBiJV9/
	 6tFCjhtwNKoG0D8YMrNrrWXGNQaNAIC1yeW/kPr0wFMxiLJ93co7YmgNmCUAKIT1xXEC7
	 urVzcXjO5wweSif/WGohRQA3bfzcG0snWATrNENycYaoHXwYQ1If7382shvYejsDgVRiQ
	 wtcI0/t0yyjbQ9VF8lzwPRWpP9JGN7BygC0fJQo/p59IWPE0S4peIBCv60nGbn3FIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722407;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:Cc:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YgfPbu/xZJqjKZ/hXnFqcq3HLTCGlwBEWIi7yg6vBeM=;
	b=A40HAGDbauOoZfnJip3/0F/gag7BRvOG/j8S5GokgMB0asUmKEWTuRiqSX18hIJz5tqM
	 Xo0zsIUCYICBz0f5YUZoHcCjDKypEgbXawnTQIoD5f1OHq0OdH32lRq9E5wKG6FuFx3JL
	 ixtFAhP4qxOYd8jFjusnGII15L0uzBATI4vBhLJZ2g2OoPjTHOO1hW/NispXbDAGl7qPj
	 kHXz0d3hlmlya69Nt7VxldCGuhA5q4sI3bLVAqf61numsZkVWjwEBKue57Pj9laYzGvqo
	 ytQYl5D2FPdC1frGhK1+20GKb1391xBBJ+t7d5lR4l0GCx+otIk0uBkJ+UD9XpwpH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Y/Ju0wMu";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rAAC8IMt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A18606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A18606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y/Ju0wMu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rAAC8IMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796722405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YgfPbu/xZJqjKZ/hXnFqcq3HLTCGlwBEWIi7yg6vBeM=;
	b=Y/Ju0wMuPX/Iz7Xw6fkKnGeZ3EnhnzGUdgBdjLZz/jfpE/TL6FsZRK+kWwhN3vCGhw17Rl
	Jed4ujo12h0twYSGWcJls7LpzECGxiL/v/UZcRPr6pv21kxLyW7FY9PVd3ZgCWa3dgQbXs
	SXc0jwcCKShvWtViSiOUBB6k1uHGIVo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-55-OCUWmdeIPmqtCDxhsgJ8ow-1; Tue, 8 Dec 2026 09:33:24 +0000
X-MC-Unique: OCUWmdeIPmqtCDxhsgJ8ow-1
X-Mimecast-MFC-AGG-ID: OCUWmdeIPmqtCDxhsgJ8ow_1796722403
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4903fc8537aso2810585f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796722403; x=1797327203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgfPbu/xZJqjKZ/hXnFqcq3HLTCGlwBEWIi7yg6vBeM=;
        b=rAAC8IMt9keAWZixfa1Pn3ewVSTnWKPr5ZbxoIJOOm81w7cUs3Vcn54qHD5caNnJ8g
         qv8ThAnM6TmdqLQ17GlcJelOl38X/gV8tCGxVd5l/QCx1C1UcEt4CAgDZb5c4mp3QfK1
         ZQj4U3W078r1yG8OZBEEbzjFpel+yvWopaLL180EJgciBIWPyLhiLFdlxQBClEx7JrW6
         V38s6hKENOSC1I55zR9YCmEwkE/TbultH4jZYMYFCbkIDRzn88UQ7OgDzaBhLzOdlSAC
         b171ASUQBZ8b1krKly1Q6//7IwbDKF5mkmcaJLvKehK6qdEO9WqT/mNI0UUebUFj112c
         j2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722403; x=1797327203;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgfPbu/xZJqjKZ/hXnFqcq3HLTCGlwBEWIi7yg6vBeM=;
        b=bgMzzgyP5Z8L42EuQMq1CNyTF4iIsn5CxwwdE/JB5EXQVaFmZpKdabwLaCLlqdODXg
         4KEUQ8TDbcPQs048MmkocfWyJZaMC795SCdn9YBVVlfgj8T6tvkhHPHfA6V4bshG4ce3
         MVvwrYPx04VfJYJF8oYUBEnv42ycAmO4nDiPvBRHqV3aywWIXcuDzDbjlPv9h7r2qwI7
         xvtBDsf6wQhzFMomnBS+BCRHWn8ajRd62xRW6v3wNytmYO1gVdbMlDDON/dudLIyw7ie
         u1oEopU/Sbn/h5xz3d9JnOxdVzjqteAiu5Kuyh/ejpsOvQnZ+/Dca1SEzDuTvdoHgq0O
         Gt1w==
X-Forwarded-Encrypted: i=1; AL+hErERNe5YoT77hEJP66Ujvw1zNPS6bci8zFqGSfJeiUfHSpsuU0ajccFyfJVarIPUfQOdZ1pgcrnWtF/ADAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEISGAl1gWiz9KPcBogzhHn1PiToOxJXhnXSuiBHP91U7HmKY3h
	OOwQh3kcnmV9rfuQejyP/tKaD07NU1Sl9Bmo1w304123gb5OKczv/yR6OEXUUzBKO+62t+y+Bxh
	P/5cITKt2k9uTUw83QOVixxD7DmB6RI+4iXUYvf130gSUaqEM57KMI4a7OVvbtwmhMg==
X-Gm-Gg: AZFdTZfVAjQZyC1VLSxv7g8+7MkufL9Aa88ZD06dfhBdT9pvi2+AnHZqpcCVNOFPx5F
	uH2c4ZkSdpGxZJGgiXTxcvgAnjwFxoL9+l6Zx2FOzfh5rdr1xxXMQ/p1DmsrG2noco+h8e26olW
	RoG5wx4EQPRuE2ScSv8TfYYvQpoOwN3Rj2kCsfHwOPZ8lSSQwRPKjkGRAwsRVR581kiqE2DUjY8
	97kQcyjCzH1bkEDVulsJ4uItptDA2ZNc3DCIIAi4K+KGfy1w9nRYv3j2oGzFCMmVfc6F8wiEga8
	8I7cgVjpnaNlHWFxyIalG0SEtSwq9K13YaP/M+jFk0aMI7cjzZ514N82txpcZu4lpYYTM1w9rFI
	FvWGxi4Fl96c63FIczRSYfenq7H7H+pnPhtwPCIhF2Rnv8IDOCIMJJWYWwBfYKo7BLjGhxn+Zon
	oUZY2PEhhC+laz3u+Fr+FIFZT3TDkgAbxLUgF1ceXT3PE=
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr25741697f8f.9.1796722402951;
        Tue, 08 Dec 2026 01:33:22 -0800 (PST)
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr25741665f8f.9.1796722402576;
        Tue, 08 Dec 2026 01:33:22 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28740944f8f.23.2026.12.08.01.33.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:33:21 -0800 (PST)
Message-ID: <0a590691-3437-475d-99aa-205705f81370@redhat.com>
Date: Tue, 8 Dec 2026 10:33:20 +0100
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
Subject: Re: [PATCH net v7 0/4] bnxt_en: Make RING FREE more robust
To: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 selvin.xavier@broadcom.com
References: <20261202185628.847699-1-joe@dama.to>
 <axImmkblZClXc2pc@devvm20253.cco0.facebook.com>
Content-Language: en-US
Cc: netdev@vger.kernel.org, Joe Damato <joe@dama.to>, kuba@kernel.org,
 kalesh-anakkur.purayil@broadcom.com, edumazet@google.com,
 andrew+netdev@lunn.ch, horms@kernel.org, linux-kernel@vger.kernel.org,
 davem@davemloft.net
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axImmkblZClXc2pc@devvm20253.cco0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 03:34, Joe Damato wrote:
> On Wed, Dec 02, 2026 at 10:56:21AM -0800, Joe Damato wrote:
>> Greetings:
>>
>> On two production systems, I saw the following dmesg pattern:
>>
>>    NETDEV WATCHDOG: transmit queue 0 timed out 6073 ms
>>    Resp cmpl intr err msg: 0x51                  x20
>>    hwrm_ring_free type 1 failed                  x12
>>    hwrm_ring_free type 2 failed                  x8
>>    AMD-Vi: IO_PAGE_FAULT  x3
>>
>> Since v6, I searched our fleet logs and found the same pattern, a TX
>> timeout followed by RING_FREE failures, on two more hosts.
> 
> Aright, I think I replied to everything Sashiko had to say. IMHO it
> suggested some changes that are good for followups in net-next.
> 
> I suppose Broadcom can decide how to proceed here after reviewing Sashiko's
> complaints?
> 
> Making the free path more robust turned out to be much trickier than I
> originally thought it would be.
> 
> I think if this series is not acceptable, I will probably abandon this work
> and move on to other things, so I don't expect to spin a v8 on this one.
> 
> I totally understand if this is not acceptable as-is or has bigger picture
> issues (e.g. do we really wanna disable DMA if the FW misbehaves and make the
> device unusable unless it is rebound ?).
> 
> In that case though I'll prob move on to other stuff and keep my fingers
> crossed that the FW can be improved instead. Either way lmk.

@Pavan, @Michael: can you please TAL here?

FYI my take is this could be net-next material.

/P
