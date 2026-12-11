Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001117;
	b=rP32Q/uAILlb54glg5mauZbDMGQz1WtUUmTWULaIaVsmYoY80sEeTRC2QJonCxuoXP/3
	 NBRZqlBpTm76PSutSR6+78V2DA6M7jWrP5jvBJTMRa2F7IIlGWY6c/So+bUqEP1yLdhsZ
	 woc1CdMNxWiMedBjr3+LCXdzDcjyDN0jWemNOTdKYH3hxx9CoKpq8ARcZ0nLf0n2mErBQ
	 evykQHYDhR9cHLIMSDWkDnVUB287FK702UYEYDN9odoSsGwsxw9UkSMSVNVqlLNp1RKMk
	 Y5pMFrora8Dg6YqjECmkmSjtDVycnuZcJRxVVvmXOGhpOZwwxGypUy6aUVA5dQaYSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001117;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QIopJhgp26d0teRLpWuw/nGvLfyu8J8psMsMcZEf75o=;
	b=Ydqvn1sUiQ0E04OPUSzwsA/PMSW6HHuuB++Ffv1/Q0NUEfaYoHE1cudLEOYhJF8HHIRS
	 AHhML9DWPmHV8yA6DZwhIc5+fyLAdhmWqY5nE2JAIT1DzNvO70CGf51ATXYhhUR/mK0gQ
	 11kgsHQqoKf6pSnCGtqt/VLMjJ/sko3+fXcyGsfxmF6ez/TMrj/bCREE6Ghog8+5GbsBa
	 mVr45ikZxVA5+5WYb72aZHtVOZIoMYc7Od2B/xcGT/58WYTu9cyX3E0eu+08BX0yrElmM
	 agzaJ+fjvxbE+IIFDq5/ro63sheuvjZGhTozVh8GbZMFPJ7UvL08OXRie4KhtGeTTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtHZbLwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CD6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtHZbLwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE611F0156A;
	Fri, 11 Dec 2026 14:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001117;
	bh=QIopJhgp26d0teRLpWuw/nGvLfyu8J8psMsMcZEf75o=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TtHZbLwha97ZN/zyCjK7ln4fBKuqiO3CMNXCC+OPjm/Z8rqYB9jNJUDP2Su52x/Wa
	 ry2BKDudZUMTLBbtDmVg5Pp2KjJVJU4+xcOt/7e8Ku+qOi3EeNf6J3s9F42pVeCf2y
	 wRPRFM5sWkFt+F3lApRxRVaMqm7KcAzT5YM5OMiOwDeDUiNsxlhOQ3Fu/OcdKH1bd6
	 esIPgQ7qj/GwoicUixotJBQAS25OJbqS6wJpM5VbaOt3DnJxZ64wlbLW5XR2Jdmy55
	 7729K8JTCgHwtZlOG+p0E45CBXuvmnvFdAW+xDSLiDXuy9c7oN8UBwtcvh74DIWWqU
	 gkJKoTbdVvWOQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 29881780043;
	Fri, 11 Dec 2026 09:58:36 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 09:58:36 -0500
X-ME-Sender: <xms:mw8ca5tDvsQ01RLERc-nC0dBawn7ycFFIxckBqyc8VHgbcK8JL6FYg>
    <xme:mw8ca9TeMk5fSHLBa0F8_ZvcR08eOcjUviHtCUklnCZITFPgfz85D5aKn_ZiRI_HE
    CdXjUazkQ0OYFi34XIuIHxffhXGh8b3pTg9EXw6d4rWnqQJz43qO6aU>
X-ME-Proxy-Cause: dmFkZTGWVUE9Rkk6XJv6TWOtZo5CzYIjjC9LDPKTtX0nJQbPMLUWmQS5yY5x4rQWDIap0l
    1OLE4LjLx/T5PkndRpnfHtsGgA5riIRFkm8TKckbMTUlma6JBwKPSmqbaudvuXuhl2IyuS
    ZzsfndMSWDN1IsRPTwW4HqSsZDz5Q0aJcHTU8Bex9qQm7/ldpS54fCDU5F+DJKhYi6sR8P
    blh6vceXwqDgPP/FxrRVuSVmUMMYR84MqVAK1jApOvKmFffCtMOH9tsZ70sqlHgwR3mlz5
    QOFlKhnqQ57x1qO3UjxV+0ZjbqwrVU73elupNe/gjhmW7uXQ1kZeBJaFUOnMVQIjcDrSPK
    fMmWB7MzyAnIYnugwVWVzW9Zcu/FlkWB1zyy3IsxZGPS5apdMgvZ3LhmSUqtlOSos3wCe/
    A7lY8zjdZ3VlVUpk27Zt8KXY+lyGMyB+BjZ7gGhik2aDCludJ4V6NYA7F2TvXtNeN5BDJs
    1rp/NGcj1OUVTgDq2hEvYJXoKUYPEF0vLWV03FXelO6yVECSKaOq061KZfIC5UoMgKP/Yh
    bg5RVItMoRQBeU0xajjLnqM76wYMOBi0n6HbxkLyZ5qe4E9Oo4UiUinl3K7jEwCAnLDC5p
    fZIKPiun/zoX+8ROc29xv7npG+bEaQ/LDbqAB2Ebc1hVoHOFn4oDCqJQCGog
X-ME-Proxy: <xmx:nA8ca-5K55ystwg5m9nAfWt8gVpCy6G_-Ydcv7UBTYY87wHjzXKPLA>
    <xmx:nA8ca94yN-ySO-AlXxUHTb8vEPj6uJYG4k-oeDqeg6ydeqhUJYhURQ>
    <xmx:nA8ca4SFnCcM4Bq3cfq18agMivFlmQsXiRIDqwCunLK4ylHJ1oetgw>
    <xmx:nA8ca9-Bu81xGb9A-JAra8CNLbySHNsBTacQBFZjTOWin7cv5Qwnhg>
    <xmx:nA8caxZok7QTfkela2FipaMkLqAmI9v7lKx-z03u0p06xod0TnGA_dpf>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id C4D6FF60088; Fri, 11 Dec 2026 09:58:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AnsYoT6QckK7
Date: Fri, 11 Dec 2026 09:58:15 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Hannes Reinecke" <hare@suse.de>
Cc: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, "David Hildenbrand" <david@kernel.org>,
 "Josef Bacik" <josef@bacik.io>, "Hannes Reinecke" <hare@kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <1796985641.1.4438.0@kernel.org>
In-Reply-To: <35bdba92-fa55-4196-8fda-1398a37e205d@suse.de>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-2-mason@kernel.org>
 <35bdba92-fa55-4196-8fda-1398a37e205d@suse.de>
Subject: Re: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 5:31 AM, Hannes Reinecke wrote:
> On 12/10/26 8:43 PM, Chris Mason wrote:
>> -		if (!sendpages_ok(page, len, offset))
>> +		if (copy || !sendpages_ok(page, len, offset))
>>   			msg.msg_flags &= ~MSG_SPLICE_PAGES;

[ ... ]

>>   		ret = sock_sendmsg(queue->sock, &msg);
>> +		if (unlikely(ret == -EFAULT && !copy)) {
>> +			/* TCP can't take a page reference, so copy the data */
>> +			copy = true;
>> +			continue;
>> +		}
>
> I'm not sure if that's correct; it assumes that the pdu only
> spans one folio. Technically a pdu can span several folios.
> We should rather convert the loop to count folios, then we
> can have the 'copy' parameter set inside the loop and it would
> be reset on each new folio.

It looks like it works with several folios too.  If TCP stops part way
through, we get a short send instead of -EFAULT, so the copying starts
at the folio that failed.

You're right that copy then stays set, so we might copy folios that we
could have spliced.  But that's only for the rest of this PDU, and only
after a folio has hit the refcount limit, so I kept it simple.

The bots tested this by failing single pages in the middle of 64 page
writes, and the data on disk was correct.

-chris
