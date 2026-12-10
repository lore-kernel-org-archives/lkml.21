Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916974;
	b=Tk2l0XcBtmYI0oAnzUZZr/rFhIW2DnTGREMAwo7xT3tOYjKyj3KDABJrZAcwg98hufNx
	 6e1MSSnEAGi28cxxa95Djfe1UIB9TGoHn1VpZmrtBfwdEiDnRqFSIuWiftvfDUXfF8Q+U
	 IX2Nq/2WgExAkJGwwMsoCBOASvHz9oFex8lM+Qd/WBjTXC1kDAXoMVadfwqgBaTGWkpvI
	 U13szHvWVUbLdCxNJE4IOCXPol2Zs3Hu2DKTI6ySdJFPCqXMtMSd98eELECm2wUY1LxFB
	 aPJu+EBFJgxKgqXFJHX9lJ+uTFxy5FK+4pT7iVKSuhJqZIq0HZz1q9holfNMY+UoWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
	b=5J2CNyE2h0AIch47HCmmFtOcmZgC/a1cGN343DSeM1agXEwf71+0ryGmgOzNC4Dlh+Pa
	 +jmJcIUHtoGwPUpv9hCRDe7tkkF5+WklC3buu/i45ey89Q4f/xcpbhNie0pE1qUhqnnYH
	 gkz2CW9B5sSK6XZxlvtVJbcgRoEgkenTAc+BR7j1sv+vHYJ2L5MuLRpvLjG8/c9vjcsJ9
	 lUPbhZgc4fOwiLGVjUzI+muau6/nUh46U0na6/Ap4JJo9i6XyrIL9dn4E0TmphBZ+wLsh
	 mDPx1abJqVWtxOQAnoue8HFwijKXhX0xwCGR1dSv33nm2Jc+V1xDEogb4Z4oGPIC0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnT53Nzp;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5606E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5606E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UnT53Nzp
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385c497bf94so4939993eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796916972; x=1797521772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
        b=UnT53Nzp1pYqSTDfegv0VmXCSKy/kL9lzOXyDOu4Qs8NEV8GJxfI05c6QzfRPASI7T
         OdDzGj45f3AaSRZTuYPFUcruCU0CDWXWXcsFacJG38U/8eWQYIr1bd60yrm7ZTJdgNfz
         Y9eZ4IQdz1vzK+ZTQKByr1LhlUvC32RNwp0R6Px0E8Z3XSURw7g6Ym9m5jeH4CMKE5MG
         IFX3YP5JG7H0C6sGB4+Ezh29+ZRhZ9V2XIUyswr1YjUvXhtk8BB5b45kcLTbpdH5GqX4
         rjlx6WLRG1EznG6Plg+JkBzcHpyvKvO8klKnlEF/EMyNFzC3A3OVaFoNExQZiZpyE3Ir
         3low==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916972; x=1797521772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GtebHNPq02LxHVs1+pq+rrmtrK1pytrk1BTDdOxtHo=;
        b=ukfSnIg4fBAEoZUG1cD8ItOY+MR1PeBxF8eiTrS3yZEhsEtgF5grjlLwNapZBkE70Z
         7wlnjsivOwZ65da3ywFFg3Gn3bcFGVD0kMsSy2jItXkmMfWl+Lx0BiEBecA57sUa/Kp3
         GbCzVNGY+CQB9VBYAT/sQjCFsMCccJLPFUEvw1XLjWUnrSoVAJyVbY/yqWKKQbjgHcI2
         /N0QSrTiHDBVWRKZ5nHVjf39/wTbqZCqG5uPS/8e1JFiY4bi4V5I7SSuq5ElCUFvPF7B
         N09pxXW4cxDKb6rzapVt2lziDczSrkzHMyqbm/SN39M37brBduMxyEJUX06Mu2ZTDfjV
         ROdg==
X-Forwarded-Encrypted: i=1; AL+hErFp0evXCGWQZqPX54EsvoTQxR3QkARqDxAcnCy95Bnoo5o4pj/qW1jclZmvFsWRFXg0YlBEKFeEnDyxy4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS3K23B2MdbPHZfioCJB1hfehjy9PbQPpNzKjwQ/4yqmaP0l7d
	bSMaAQ/olN8N5W49gy/1Nm7oMgi0b3qr1WCl9IhKqcHPSEUP65HsDQPqjpBwjutLhF8=
X-Gm-Gg: AZFdTZcSpTDttdrbqsQO8iLozQnMft6Fo6Qr285TTh5bJb5UbVkq6eb3zqcHDy0tTEY
	QFBojqvkLqI8/4cf7h+weG+gaOmBIhv61tMm2zukerpxDxEbMKBe/WRIBTgBzTTOeS68No+zxpD
	WeOmakvblZDIwLa6CgC0ItkxTmyZgJKrLydKwzItTbHFoYu7gJez+4c49WREStZitB+HV7fCdvp
	z/q4ZwAKQRM2X4Bb//c51rkqQq6oW+DTMsXvcuLoynRw2f+2ZQby+FrqDUQ3NGRbxstAyW5a8fS
	FEwkQRjuLqIrbYNkdhTfUL3ecmFNkVKkusMka5VSp+3WKFi/IRAHyicYjCMGvYxjmxZTNX6KyHa
	/NQzjOF+gllDv4e8scMNMMp01odSGCKo6C8G5CeI17XBkfj2xNM1ghpNhfsat6oLpLkVEu8wLjv
	JkUI5tJ2REQ2f+6NNAU2MgDWN4XHzGP5R0RVK7RXzvECezxqXbOlBU+o7abSBMIEdORF0VT1gWq
	5hOnvlXKFRFHWIaEzNBfY4zZQ9gmDiqBNkwZ3HcWr65NYa7Uxm/HCmZrpW4F4Y7Dhg+WY6yRwhL
	qA+mhuFp8Rbvy6U9zghpiEDYGablz8Y9/arsHxQqBxK0JWHEE4R4V5lgqoZCpKnkX2OIwwFxOIR
	aHtlZRtwuDQtCLThMy//TuVlZmJwLnCio5YL8k3JBNBIcV/Dv
X-Received: by 2002:a05:7301:1b:b0:35d:4185:5395 with SMTP id 5a478bee46e88-389bc52324cmr6299447eec.16.1796916972412;
        Thu, 10 Dec 2026 07:36:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm21491037eec.18.2026.12.10.07.36.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:36:11 -0800 (PST)
Message-ID: <a662917a-e566-46b8-bb5b-33a6ceab3d43@kernel.dk>
Date: Thu, 10 Dec 2026 08:36:11 -0700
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
Subject: Re: [PATCH] drbd: keep discarded packet size unsigned
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Weiming Shi <bestswngs@gmail.com>,
 Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>
Cc: drbd-dev@lists.linbit.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, co+4618907cccdeffa@bugs.sh,
 Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
References: <20260927142033.297349-2-bestswngs@gmail.com>
 <DNH56771HJG4.YXR5FS827LTF@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <DNH56771HJG4.YXR5FS827LTF@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/10/26 8:01 AM, Christoph Böhmwalder wrote:
> On Sun Sep 27, 2026 at 4:20 PM CEST, Weiming Shi wrote:
>> Packet lengths are decoded into an unsigned int, but
>> ignore_remaining_packet() stores pi->size in an int.  Values above
>> INT_MAX therefore become negative; min_t(int, ...) preserves the negative
>> value and drbd_recv() converts it to size_t, allowing the receive to
>> overrun the 4 KiB rbuf.
>>
>> Keep the remaining size unsigned and clamp it as an unsigned value so that
>> each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.
>>
>> A KASAN reproducer reported:
>>
>>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter
>>   Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
>>   Call Trace:
>>    _copy_to_iter lib/iov_iter.c:197
>>    simple_copy_to_iter net/core/datagram.c:521
>>    __skb_datagram_iter net/core/datagram.c:435
>>    skb_copy_datagram_iter net/core/datagram.c:537
>>    tcp_recvmsg_locked net/ipv4/tcp.c:2846
>>    tcp_recvmsg net/ipv4/tcp.c:2949
>>    inet_recvmsg net/ipv4/af_inet.c:896
>>    sock_recvmsg net/socket.c:1159
>>    drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
>>    drbd_recv drivers/block/drbd/drbd_receiver.c:331
>>    config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
>>    receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
>>    drbd_receiver drivers/block/drbd/drbd_receiver.c:5366
>>
>> Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to device in the receive handlers")
>> Cc: stable@vger.kernel.org
>> Reported-by: <co+4618907cccdeffa@bugs.sh>
>> Assisted-by: LLM
>> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>> ---
> 
> Looks correct, thanks.
> 
> Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

For this and others, I suggest you just pick them up and send them
to me. As it stands, we're throwing conflicts with changes headed
to 7.5 and the for-7.5/drbd branch.

-- 
Jens Axboe

