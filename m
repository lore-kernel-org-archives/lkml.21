Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533658;
	b=dJ7ZzT6aRBFDWwiW92IIPaHO0Mgc4rqJfeolbXJDCvfl91AMj7G2Wcy1jT+Buu+9ezDa
	 auMGPBJPbO4ExcpgujXmte9ANy1GRSsDFAEgfnMqvtqbrq3/db5AwnZoNqtArRNOIbA7N
	 iEu+70sNSrq+kOcfyh857QQ+cxFP3wWxslONrLbTcTGARDLj0vS+wdtWsYbLf/uaBY7+p
	 94WqXnE8PgpZ7GdT2ieKeaPJzMcZgMWGtXAgPni8RkFRAfW4rHteKUyoIDmfGyoLZuetK
	 gnJ6l5e9idHq7JW1pNxAhVvDwzHGMkcvamrMnheGu9O4gMOLgdPu4RGH9oL3XVy30nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
	b=0ewSjG4nfT+Entgnd7XIE4/6ORyvf/a6ezYeOhZF90cfxhd+vwa5OOVL5X8rV1r8BeTN
	 XyIFv1xd6kw+dRw8sSPdDQrd3aCbmh5EJ8a6ZGMouz7z2W7fTVqWp6xseUzCDKt432gtM
	 DpPaUpabooeE7+j5cR/4vB1hyXZk7kg9ofdsM4qpofwk4XeOV1DvmEFWWZWqMomaDhwSY
	 DponPRPWxEpHFpVp1uOwwjOed8HynfIQjDF4eEnhiZaBCNpTJxrn6bOwI1P+m/ot2gTCh
	 KddcWgLXp4h5KqCW4IPHV3y12xesyIQiFzDcn5n2lzibgV6NHJmmswfinbuagl4iXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlqes8bj;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A93606C996
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A93606C996
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlqes8bj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so1298328eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533657; x=1798138457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
        b=Vlqes8bjv+KglgVGMTpcvVZ1mBHe+1aJyRuXN0D6t3LoJvn7Ys0tnCAn9YnKGX78Je
         C4Bd5swRvxujXjcr9XeRAM8IwsE71G9Gee34cz6nb1la++ycKGR9djjpkX8gZEaqW+c9
         IP9EF6jL5qRZyZ4xQJ9APOqs9JCJiPztFAdQ5YenZkJkCf4eIM0Wpr9xmtT7ZJ5wgQwm
         knj1bN2nqa10frvf4IbE5iWvVhEXJaLSVpF4aQY4DxSzm0xoeI3J7fyBtqfKVse8DbSV
         ra1Vhp25JobCTDJ/ScJxZ4cmpEUXL11qUxo9RGL4FE4zJ7TeIJV6wfYWhZhTVYo6zO9p
         Hd7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533657; x=1798138457;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
        b=gBb8WPx4fn7csOnGZ9bW7DbNkcvLbvS40XZT+tgnPB3YAlrzzDUkPnZthlAEqyMMfJ
         EhsVKgXNH9AVDPqaEYHeim6ghY1Lqu7C7aq8RS662Cg4JeQ6qMWr5Xga40Tyjfu2t7UT
         LQ9gryh5C4lAQREy5m5cwclCsS8sKyBagFQh5I6Ci1FCFpDuv4rILEBiu1ZDO/X0MZJ9
         bDf/gnmOUmBs1ZRoI5njG9fNC0NS3oCCqXZR25ONA9DOf84oTARk2Tdwq7Z0R3QTttEW
         fB2QMMjydxboqyCQ/VLKGomFgSXIG+nbSHJibma5ZZgUboiK6sAQZEUmX+QtbmZZmHlX
         svjQ==
X-Forwarded-Encrypted: i=1; AL+hErH7sKMYbKga/8XILTJLOtfTAxtafFD8DZuaOkicdK43m/X++4V9Ai5eN/iUAl1olWQ5de8p7EB2HUDml70=@vger.kernel.org
X-Gm-Message-State: AB4q+uFex5LunFJ7dlQK4MdkkW8aHVlOBC0Eghj25gCDFwIZlI+/CJva
	y1MS0ZKZeJc2IOXq6CyIzx1lBB/oknGl3yY0dje2+xIITaKEWzvH6hkf
X-Gm-Gg: AZFdTZeobYPP774uJ6uQT/YlWp0KNcCHF5z7GQrsb5r4kn0Gr4R8S3P3aKzbvqqT7xC
	lnqC/0Y0+5BTH3PozrNR0yIWeXQY27kWTrBF6gQOhON1/p4JZPPQ0yCyRLGB29ZbptdtCzpaXOt
	kDIgmkRof504i7ODjtj8ttiI54wi4RnQDCSj7CF+byjV9uw/0gZKU1OHFzas5Zq2WyKADRfZKPN
	UxW24x3xEPuu5EtCWX8V9UGLguBs0xFLxe2oWe8x06URv3caPKVe0wvKRSekuTZah2dlhTEMFl1
	+NryxBTZhodSGas60WzPq5hFBCGLeQy8C6lfDbCOLcizG4PfovRIMd+sjb/aDk4PLul98Ku2d5O
	sNdaWD2ZkNRROBtIUf+LXmxmYn2vpUJ12jvvgXMlGmLitOG2KnsV6mQ33rwwvj/8t8bn70voK0H
	+IVG8Oy/jiVJUNcDlxRznD9BALo6H3mV9HAG/RWWbbPb3d3oSncgnd5G/2jwLsrVTA1eYNSY9nZ
	E76um0oKl9MtegTqW+3qFQRzqIMAm1IbCCRUUvTALpBhps/ic1fCVQvc1e9wmMiomDJ+5XbPT90
	yBcNm4hLtXUZZmOYVcQA32P+FlQFsMLWKnqoYd/eBQUHozu7CzuaUKI2YN0L4bFDhjQfSWbxLLm
	mYVnrPvi8sTUWXenDqPLjYCJzrEwrkOtjqQ7lpY8TqLKgcSTa0G+gTGlX/MqhP/i0
X-Received: by 2002:a05:7300:80d2:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a725d1881mr3424802eec.14.1797533657291;
        Thu, 17 Dec 2026 10:54:17 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm21246165eec.7.2026.12.17.10.54.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:54:16 -0800 (PST)
Message-ID: <bb5650e4-015f-47e5-b314-3ec783b3e1cb@gmail.com>
Date: Thu, 17 Dec 2026 10:54:16 -0800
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
Subject: Re: [PATCH net-next v3 04/11] selftests: drv-net: tc_flower_police:
 Test the policed rate and its scope
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-5-mohsin.bashr@gmail.com>
 <179751860853.3147.3273120040919427816@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860853.3147.3273120040919427816@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

>> +def _dst_ip_rule(cfg):
>> +    dst = _add_secondary_addr(cfg)
>> +    return f"protocol ipv6 flower dst_ip {dst}", dst
>> +
>> +
>>   def offload_flags(cfg):
>>       """
>>       Check that a skip_sw police rule is offloaded and reported in_hw, and
> 
> [Severity: Low]
> If the iperf3 server has not exited within 5 seconds,
> server.process() raises subprocess.TimeoutExpired out of this finally
> block. Looking at cmd._process_terminate() in lib/py/utils.py, when
> communicate() times out the child is neither killed nor reaped, and
> proc.stdout and proc.stderr are never closed.
> 
> Nothing registers a defer() for the server either. The iperf3 -s -1
> process can therefore outlive the test case. Since ksft_run() catches
> the exception and moves on, police_rate and police_isolation would run
> with a stray server and its pipes still around. The server could also
> still be bound to an address that the deferred cleanup has already
> removed.
> 
> On the error path, where done is False, the TimeoutExpired from the
> finally block also replaces the KsftFailEx raised for the client
> failure. The iperf3 client error then only shows up as implicit
> exception context instead of being the reported failure.
> 
> Could you catch TimeoutExpired here and kill and reap the server,
> similar to what kperf.py does? Or do you think this is better handled
> generically in cmd.process(), so that other background users get the
> same cleanup?
> 

The server runs with -1, so technically, it should only timeout if 
iperf3 itself hangs. I believe this should be a separate fix in 
cmd.process() instead of a test specific handling.

