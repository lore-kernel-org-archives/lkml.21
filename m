Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738812;
	b=z4jiY3TeCy6+Fc6sLJ/QWA8kyDaCmYfLNBHmN8Bx6JlI9izMtDow0qgobTzScifzvxHI
	 VLNbKrfmqV59RoR2F3gpVlCsjgkCWG1oAriFTk/3SQxpOE6s0cDB8bktkRVpt802Z8UgJ
	 jUOa4H+swmYWSBMTM9E2CnU9nR6rHZXpHAxPQ0I0yv9EWCXgiwTxkcWgzYCWe/4TRBzJw
	 Hk9IuAj6SeIhEQHUknAT2D9i7PjBU/lk/JICUYq4viV1GiGfJo0L1Etotw6R1M1z5CnAS
	 ARqe7YENM0slBC93fS7PwBengwZP3HoSrLvCzbllTQUtZdb/pnJR8ydIIPRgk5QYpBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
	b=nJVL5woRperytRYwqc4p+o2S+2HkKjyML2i7/Kra0LcTP0RErhq83KU9AWqs3yVvyxWa
	 5WZHJ9M4Dn+K1cA76XmWZ34Hsz07SdDCHijLvj+WzaUAn+M0fM5fDwx6qKNfi/X4jKjkb
	 ZJ8gqp0s3UUN+5r97XnMZdYoR8rZBC6kr4NpKlEijWC4nyWOKPWmKi3pnAzRSA6njkqAy
	 3SspqPwdF4u5iBpS0slGz+TKmS+fKJIVAkHcYGsmMS8jOUMmPfrAJ9htVvSQHs5Zsvxs5
	 CXj3ebNKFFY/VoyRbX8B0cCs9LyGaOlndIrXfmkpS60MJ+kxgHTshdh/VRJHw2plq3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yPi4ottM;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EE6606A6B2
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11EE6606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yPi4ottM
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so4900780eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738810; x=1797343610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=yPi4ottMDisGlJtBh9dFP4qEDU/5bbMJXgDLXOTx3QA6/mb2q0A0uPzE/eNEC06m6t
         TYrWHexa6A0BwG5SUE7DbgaqG3s0M+/XPjX7cuFYlieLT5Azmu/VIT4iup+S8crocFxp
         tZt2CumVAirbnr2aPD4GtTIivdhqY4X2adnxZpzkyUP/s+HMm7kmJcROEJ1zf1Q0ltmZ
         b9EFvOuQn98ghYEBqvMhZfA8hKan5ot2JQ1YcQ+0NsuTMllu6MPKsD7hkupj7PHlvtS8
         o8P0mMplqdpIBN7XXuWqT4OZrfha+PcL/JKoZJHEsi7da6uXlBQu0PTREqhb8r0Mgsc+
         h+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738810; x=1797343610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=bdMV3IJzKOg23b7PBWI2h8Ovy4zyZaRqckF6uXwkzgbYUleALot4cki8GGBwfO6xoo
         rn69JV8tS2IY12GY3p3id/g89zypGlPMNKpFIFiCmz+sE+TMNdO8K3qiG/LVTZY8KZmH
         uRJsWsiqDLSK9APPgloAPf/wrsu3j3+ibd+xks1xBovPpFdGobmMVm4PrwZtmGKR8Zl1
         DXeMyRfCqhXDbqTkBOiwNuBdBzpUzXV0VFR3F11mjAPGqcwUWYpgAHNC+iQKb425Nxqd
         n9u1zOG91Yf4mex6Tumj5Z/G83IydHnGwqq3wqzx7WoQljD8JJykwadOuyV+QEOTT3uk
         7x3Q==
X-Forwarded-Encrypted: i=1; AL+hErGpjjdVQa5mplik7aN+Fi75px/RxibOmoddago+nWTLH7vHODvFRZfMSmlFcdre5RHo86IXCQA7RJy1kKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5CZ0eJ8ZQIOQIqVU0WPGJ4T0l2BEVCu+a1fZBCTDceqApse00
	y54XUPf8dqqfp8OooVezZk5ABNE+PuciKH2JfUH0NXRrix6FV48Lu+uIwu8dwRcMZbE=
X-Gm-Gg: AZFdTZeWJQXk15p+LdhTvSpUJhLLRbatlHbV31qihbo9n6VZ9ITpQfk1L9WDK/vlL4j
	mBUk1UIGrrbvzy/uXQlsQZcrl5MMw811Buh818H+uzbSzK0qaaekObwNmPCRmp0ZZcKzebuV3vj
	cV4t/yz3YnOznJ0YBOy9RcyEHOhTJ9qivA0A841b178y3Z0X9OQ0TVp8cDj6rtWd6wF1m+gdJkh
	GfvW0cVa5KR2D9PZt+NEBGgICFvHXQFgdELK3VtLE5E7tWjN1abXS0GOZF+sXTuVa2d6OOJLoNB
	gnhDnLCDnw+qxezdKivunaj+xezma3V6ipjj8EGl0UXt1lAZrVd3/xOs24de2nbE5P9ZFb8QjtU
	rREOJr+Lh2SCy7UozMb2QEfW7Pcj9Dvxgf2FZNprDRPY797RI4MIvijFGF5vp/jc96USznhuHuz
	HusOWyGPUUiVDckve5VimowJZMsoWg6X5B0NDF8WEf2yhN5LpO0n1wLnHCmhtXnKTQ+ZCjwrAyX
	zBP+5sOeXs7h7ee1LgoD3Yzc6/+j9cia5dVkiI0kZNDQo2+ViAR6xu5AesDk+8Q1wADcx+YpS8g
	TeQ4z1h49fudK/JEBiUatG75/WPDm61Wg5O1oQ6ncIzg1rNofUcUX2Y1A5aAtLlKdxJgWa8Bc2n
	ZvrFwNJC/qHfb+J0cfk69m+vi9FKDgsRvrI22HIDAG5+QR6KPhM1CwykrFBe11bm8e/h+
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr14684551eec.11.1796738809893;
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm54974293eec.5.2026.12.08.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Message-ID: <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
Date: Tue, 8 Dec 2026 07:06:48 -0700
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
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axgM71ja7qe_czQG@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:02 AM, Christoph B?hmwalder wrote:
> On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>>
>> On Mon, 07 Dec 2026 00:39:20 +0100, Christoph B?hmwalder wrote:
>>> As discussed in [0], this is the DRBD 9 rework series, for
>>> for-7.x/drbd and linux-next, and later the block tree.
>>>
>>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>>> replication, a transport abstraction with a TCP transport, the new
>>> state machine and meta-data format, and an optional DRBD 8.4
>>> compatibility layer. The patches are grouped by topic. Some of them are
>>> large, because they replace most of a file.
>>>
>>> [...]
>>
>> Applied, thanks!
>>
> 
> Thanks Jens!
> 
> Just to make sure we're on the same page on how to proceed: can I
> infer from the naming scheme (for-7.5/drbd) that you plan to include
> this in the 7.5 merge window? Originally, I think the plan was to only
> let these patches sit in -next for a while so they could get some
> exposure, but I'm obviously also fine with it landing in 7.5 ;)

You can't infer anything from where that goes, I just wanted it to get
some exposure in linux-next. No current plans on including it, I'm going
to let bug reports and you guys drive when it should land.

> Second question that ties into the first point: do you want fixes as
> follow-up patches with Fixes: tags for the above, or should I continue
> to send respins (v6+) if any findings show up?

Either way is fine, I'd probably prefer follow-up patches for issues in
the committed series, and then when you do v6 at some point we can
replace the series wholesale with you having folded in the fixes.


-- 
Jens Axboe
