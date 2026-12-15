Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303494;
	b=Oy8scYDupSy8vjp0SUcf3iP2JJ3cFYJALir43xAjpv124zWJ8CO2pR6YiJT8l5EbLXsm
	 +IK1B09J0TX+mzuwaeXLAoWjz2/8h5GtWo6NQvAgdyGxfHgKUeRG6Rh9xIP4cqWqJpOKL
	 iQGHfTD06LlTM1SIuRCA9EpERKVjkt7IVOMyeYNcvwGBupby/36J+tZOCYlxuo2KaUIW3
	 jkEAG5uA1ayEKXLAJdGR4p3ZpWxqlIyzMMwmivXJmK2FV5WZkIZDYUXWl2xWUD5IuHYJ/
	 khUE8JYsKIf7QcQ9BzYN8Mh9FF4t9ngi+/cX2NUGcR1490lAWG1Qh+j7HGRh0mBTwzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
	b=LMlI8QxL+zm+67n0HnnA2ExeGFZj7B599qqZacR1LNB/tjbV7wSR9cA3cKEJwbzv9826
	 I6NUKONO/jDs246knj8HKOrMnQnyzvsvRHIso2o/ANk+mVaI1RZvIUt+7az4XnEznHMwQ
	 co841NzWuNlUgw63P9/tr2rzW2TY6BY77r4bXYWZDhdasdmVnHPCuxbFElDLwsKoUVq1T
	 XKFBx9oJhrrsrz4lp+m67cwtYPzodUevYeNX0KPJxvfUIlSlCVkHY1YTGqRhE0TCeyxD5
	 iwGKH8jci1JvvoNag9Ea3o8JgXCrOi1CuMx53acemLLJhSlWgUf2X36NzMmxnsPt+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YHOoeqTF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0B2606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0B2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YHOoeqTF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so314758eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797303493; x=1797908293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
        b=YHOoeqTF+plURXlEpP1pCHpIclImdid9+sMJAGc0vZbEHAZ6zXefeuK7d3ZJM245oc
         VObZWae8CTTvVf0DHwq5IRYoIVSUNdEYwGbfyBgSatB5ErQUWhT5yn8BUgWmBs5i9rXR
         HICtpWbH5mRtJf1KtfLwuftUULMW1rbZXHq1kQDOc7GHGDbUX1WLJOZU+//ewCnOVn+l
         E0tNscLo2uzqN3yE1N/BsGZrAgFk1yWINUmPd2w+QSXtSl4GlZyYqkw74A21isPrUXx0
         RycT/5Y3LBl9Xtl1WKtuaMNJ/UEIGTeDlJzb7iNknVPfzvApf2pREG+l4pNsdt8uD6bf
         0eCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303493; x=1797908293;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
        b=nC6jYy9y2gPrX9NyLoEsjnLHMf3q1jFzbHAi196xWhddZ2ereEJaZ/r4REzUi0WH/d
         Rk86bOUDXRvhPfRAabFJcwnIg+iWKnie3U5HSe2ywTqHFj9pNGgW4CF1Qer94+NofnVp
         j5xvAWABMQoEvXw9WvDa9lAUXKhBjyZmwSqcYi6WXDZ0jhjGzgKaxA6MCTBeKCyalced
         eROukmtU6sjbK8+Zvcti65jf6yUIKglOm71/JgFHYyQTRHoE/xlFVZC7ahWr9pttbo+U
         XjLcx0KOcTYKp2c8dqQjXRkpP38JWhUlMl9z2YrBIxJa3iQ8yRj5ARQD6ih+KngqOX2a
         qAlA==
X-Forwarded-Encrypted: i=1; AL+hErFIBGYfFoAXOY20qvx9zB+/U9M6OPcyQuavgbMnzXxinRkcXQLVKKcQxu2g4RdKrUM72bCCYd33mS8s150=@vger.kernel.org
X-Gm-Message-State: AB4q+uHibBPyoNFmLmRxC+Ey3oX8fPAteIPDFRyYcYSKElLVM9II2IBy
	NbpnaNz11IaNZ8DubcszXgIohbqWvWmEcYE6H51hrbkpEsheBxwgDxRdaTjAuaX3scc=
X-Gm-Gg: AZFdTZcO9p9ZKKuldPj9ECp3BVq+b6bXVj6uLYhYRwHHZx6Hj2KLxGNHeRXdRLsSrbm
	WDABBsYmmnUAMoOqNmBlzT30nILZDOstD503xodqZIjfXw+c0ARrMkhCa6YPnXJQj2tsKMatccT
	7RG9gwdgYUaLe6v1wl7++Fv2E+fPo6o1G2masQ86BuuBDcHyGdjsd3bIh4QwDeGiMc0b2I22qoG
	NjFrpUjrGWsE9a26MyHFUro0BfaGtymFyEPbjtKNJBg+ljToHk2ZBZBhc7xxSiQajMy7kT7OVrE
	12QLQjURnQChllajC18t1SXmeuByuGQiGTFnYX6C/mc6xojBZU+F/tAtSk7wXxktJb/3MJvsGiC
	IbgEJRoc9RwLzYLAdQYJ3LLEx4hOsN02iVsbCo0+f6jg+6GU3nzdhpVvmpCGYFt7oS8oVC0xTpH
	48rPNNqFfbxiEDxonWJL9AEWRJzuKS5OO9OjFRSSFBS9+LUmaevbGxdSWb5BiUseYyCL96YVnYY
	ygtdC+9vraccTBIeZZANqZYT5F8kmq3XlEQlW6bPzHx57PiEJ5vkXU9MLEcRnLWnUv8Kg/i4Gzz
	Flr/vowbAU48gxo68JW9LPqBEtYl4J6JR7BozdzFRv5UpG44sNJjklsRxRX5EsWA1WcFQjZ5FZT
	ir3bSE6m6LJ4petOnHnTfdgjbzCmWssnyzviNoTN43hxPDx+Tig==
X-Received: by 2002:a05:7300:a54c:b0:36f:4981:da16 with SMTP id 5a478bee46e88-389fc962701mr9675935eec.25.1797303493007;
        Mon, 14 Dec 2026 18:58:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm1304354eec.26.2026.12.14.18.58.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:12 -0800 (PST)
Message-ID: <bb353742-4340-4b35-815b-60673ba7edae@kernel.dk>
Date: Mon, 14 Dec 2026 19:58:11 -0700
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
Subject: Re: [PATCH] block: warn about and reject a sub-sector discard
 granularity
To: tongzhiwei <tongzhiwei@cmss.chinamobile.com>,
 Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>
Cc: Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>,
 Christoph Hellwig <hch@infradead.org>, dm-devel@lists.linux.dev,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
From: Jens Axboe <axboe@kernel.dk>
Content-Language: en-US
In-Reply-To: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 7:52 PM, tongzhiwei wrote:
> NOTE: this commit is reviewed and worked by LLM and human.
> 
> NOTE: verified statically only (git apply, checkpatch.pl on top of
> v7.4-rc6); not built or runtime tested.

Ask your LLM (or tell it, rather) what a good commit message looks like.
Both in terms of this kind of stuff, which clearly belongs below the
'---' line, and also in being concise in the commit message.

-- 
Jens Axboe
