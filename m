Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881375;
	b=OMzklxw9ckiV0rctJeP55jciByfqrTS55OoyMppG6lHInvHfYTfmRvFWu/Sez7Pz/7KB
	 yNh5hwoX0pMdoImyoijx/Pg0P5+uUdg5/FzyVcGH/mY0qzKo04NT7hw6ePUult11NejlT
	 nnCyx2ISpOBZ/e0IUTh32DmpvGawylvsVffDeHZLL7MJIZdT6gByHOhoMHZl4GFpehFpT
	 drq1wgbkV2h2lUEmpbJazWDCbFl7q5dhGEBc0jShNT1mxaT6lm3Cn4eGmqhVJ8QO6wCT/
	 6mZTssOwJefY5+rOzVjr5HQToEGPJXwUzj65HEeLC+w/ceJFmU2CMWpC0b7VHxvATsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WO1rtJ2j9qvB2WyjCWurJigZhn9kE5N9GvWLksfzMX4=;
	b=W3NSgwZgQGVHhjSL4GeZLrk4vi4DSRtnvisZZk2adG2LIObNWWTCh+DbaHx+5qG8a3Uz
	 CTjSmPvf95jpKqx3hK3EI1Rjx6uISNwfmXXIPgOhcxmFErlItIoyDx0QHYpNPNNjANhey
	 fKvyHru3TOPixxuN/LRYpEHo53URayVBBwm6CC66pyBzu7YSA6/NO2ZnsMjh6JTBj8JKh
	 XnCNSfH+803p9QN+bxFtc/Qh9RiC2tSpFXmGX9OoHAk9Nflj8Xq4/5wYespWUb8SRak4e
	 yLtIkzy+DROciCKAUhk0g4eKT5691flUZ1szCz7cXKEzXT0DkdOxp/oiu4jtDDSzFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OD9uyFL7;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3162606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3162606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OD9uyFL7
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so535390eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797881373; x=1798486173; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WO1rtJ2j9qvB2WyjCWurJigZhn9kE5N9GvWLksfzMX4=;
        b=OD9uyFL7uXqE/Bebsb1iT6GPW6td0zT3C6ieH/9BIb6Bl9VC1twnFxQvgCm6fQy4WM
         EKha9+FN+yCNBxUFVmIrK1uEa94AticjQTqx+J7+C4ZSQ7+tkQclXHseGd1C21pAq66U
         +1sL1PVuBE6KFdtCa2rnDqeG9r9oGsSM0uKHGjpaySTiKmkUhtvgSloW57yuBLqV1sT4
         6beZyeJ4AMhd18oZ4QzrS6xLIK9hFIFT0EzGPLaWkqpJeIQKcTbuQX6zZlln+VfoFKai
         Z/buvP/YFUrkub0+w/I8GEKHa6c9aBX4B+471xxk3s6ybNs+JYYbTQBVNZNG+GdDXvNR
         dGHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881373; x=1798486173;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WO1rtJ2j9qvB2WyjCWurJigZhn9kE5N9GvWLksfzMX4=;
        b=FlvS2CYxm9yUlUtgDTYGZWKLKirzeiWNS2Abw2d5TSS0j7ZP0himLu/9cnBbNkw80Q
         2k0c+E5Tk4d3+MyJC/r/uBvVM2irrEVVq2j8mwHwMUn09h0t+z+YSnEbX9s+V/40TaGD
         43mSKzs/jDPob2ZT+GaDQ5HYmklUpdAmpgss/I8VIwsu17G1iKQGH3LNjW1cIihLVHU6
         KXk/rfqX6BKtHHoW5GGCRZavkPGEzFc6JKMqsK84D5RmZxE+RpUw6EaZVBQQ1cMkO0VW
         iGFbOjHEopR8hVdzv6BevQO+XRS2DhUV3Cu+7rELedfL2P/I0EiF8E70LYKx8PcAftho
         O6kg==
X-Gm-Message-State: AB4q+uFBdr3rNxczVk1iuXZEZYEIwnIu9Vuejg3NxjjlJNBjA5oy3o9i
	KA1klDE7bTVSBKbzun2WDmC1H6S+kTf0Ofl+s4FgeQ3O6ic3lUCsO/ZYl2hI89+PFyhKZL0spKT
	U9v+g09k=
X-Gm-Gg: AZFdTZdeunDGIlZ3eqdMwnjTSBRLmlEV+yB4H/LIoXUtCjgkVaCJz73tIzzwV9k0kcL
	3DqAOekC5qLLJbNq5vXSWUpdyJlaTf/PbUfwt1cYJGWdXMCjikYRLDWzAypCjdTlvI7D5mVUoOG
	pqpXBehgP4biybA077s/eZhbh77RWvySdfMPnK870IQCpCUlN31yMl/AcRazWA9SJo4xtTV+oUc
	vTX79jMVQXmd+WqKeuq0AzBipt3c+i+xUIVxtNq10Z9nWJ4DGsGwGZOhpxuvteBmrZn7Z1vRAkP
	kFTuksQpXyaMk89gbKYMIrsSqlbSPCa5IQiaOsNNbznzcvBKSM0l4Or6e1u58cOLTBSybfbSzUK
	Fl6GvpY8BZOTbvVkPe59Kp0HmM7IK3c9IWJQHeUs2s2m5XzM/s/KKusOpcA5+ehlrVgmey61GwJ
	Wl7I/5gtrTYmP/cwCYQMInTvo0zH0yu9AjlEsuYszTD/OHid4EF/wG7B4rBKQ/9b8IFrKjtdUni
	R5tHP3IPhmyGSsx55Onv2fT0iO948mcKRBufdCp5EeKcltmCHSydnoYmdKIA5+BiLWOXtd55Ufw
	oAwIIdQ6aXfvuQH/B8W/DP6kvIx66wjupp8ngS8cOim9RHkaM6X4zYLU68OFUDVT4vyA1Ld7Y//
	o8xSg26MCSY56LWrZgCVzYf1CpTBYFHlLh38xjdjBUKkzHtazVwDetuQ5NLUpw06dZpEANGuMlD
	bw5SOgdblM2flkTIY=
X-Received: by 2002:a05:7301:712:b0:38a:b8a7:832 with SMTP id 5a478bee46e88-38ad4a4957cmr884657eec.3.1797881373242;
        Mon, 21 Dec 2026 11:29:33 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm26343723eec.21.2026.12.21.11.29.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:29:32 -0800 (PST)
Message-ID: <12a57439-6ba1-441b-99ed-4724b43f56dd@kernel.dk>
Date: Mon, 21 Dec 2026 12:29:32 -0700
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
Subject: Re: Missing signoff in the block tree
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
References: <ayPvap44K7SVmgDO@sirena.org.uk>
 <459f02ef-cecb-461e-9ef8-1fd0cbb1cbda@sirena.org.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <459f02ef-cecb-461e-9ef8-1fd0cbb1cbda@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 10:57 AM, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 02:19:22PM +0000, Mark Brown wrote:
>> Commit
>>
>>   a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of stripe cache")
>>
>> is missing a Signed-off-by from its committer
> 
> This is still present today.

Yes, I did not rebase for this, wasn't planning on doing that.

-- 
Jens Axboe

