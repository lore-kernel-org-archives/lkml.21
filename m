Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429235;
	b=rAn2GOzIgEcPw0ckWfQWRq3+d5pN8ZCuM4zz1X3loVprW2XCe2BOc/LdQZyEZKYvaKC0
	 TdXQE8QKh7zb2b+HlC+YZheMRK1USVtpM6yepeVoFY0I7inCQTHHAN4jYYxChjWk8yhA8
	 C9Y8kA3JjHMdeHKqE6McNjpXqCdDCBqfdH2ZMVAcVcaHjKnwQ234n5MNbrX4FHn6MMx9K
	 InGFA4jfuHmzyuK3NxajILaQHzmfijFlxXJ/o5/jwx6jOCPFIyjHY8XqWKKSuG5WN7eF7
	 11hflZDgADMvcBtu4Gqr+8+xsvGbZw5U1b1m+w2hbTujpPlZB2KuxjfJBq89s+VXcfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
	b=Uwz7TkWMfaqI1clzaYt2ZjF0mqaDeqzpgRW1fPJgPnWXda5gZ5eNkRSnSzDteJQ9EMaA
	 J84EV+AHeF/13rSiYZBldtQhjxSG89vUWJNEcf8Jj4TfXn1r7L/Iew5ySlrsLikc8cu5a
	 C8P37+bgRG5sblEy49NbCI6PjjQBkPrABNEwC3/k2qRKJCR9lNSZ3VWpAWIXWpIEAyZGW
	 bT8T4t+OvuPlNS3uhHZvJgyw4weUjvXR4hI/VC/BpDZfnVg8A+Yjq82ti6raJbPl+MDlS
	 AuKYmU8SrEl06592SmXvGoGrbsaDieumlAGmuFtjHAVsr9Q8oK/PZ6xAkTGI+Rx52tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i+4IBebN;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C647606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C647606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i+4IBebN
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso3604084c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797429233; x=1798034033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=i+4IBebNuF9mC9pylOxst42YWG/ohYjcTIaTsKL4zdLVIvJSyOw/TZ2kpgyJ/HjJqe
         8QcbFMkOIfcglIKM7fz3eeDLBVc5eWan3JJYhuT7XFIGvxxxM0s/BHqJIz/2ux2y4EU4
         sxTi/3fpq4sZBxBguUKdr/QqyqUscaKdi5UxCFhPsSSxmc732mrC4fHUmQHAzEcApp2q
         EbaNZ8EB9nuVs1kt5BfHN2dwO5SIk+mYkvkfqfcjIVMOPgmkySnhoIAFJ4ZmhsYkHvNE
         SQQUw3U587dmW7A9WCH5fKLyD9N/AqzDPWA3t9WHXBAOcl0R/3H3v7e3phVhI2ak7z92
         3KaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429233; x=1798034033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=K0fjwlvW2NaJJKILyQA+NRp/hGFdzXGZeAl/FAHabGge4wciKlpdVBePFeIQAficgd
         6dcd7pKwPmesb556vNvLLT6tmfJWK2f+IEG/NcOfe9lacwzfyvLiXGhwNTJTjeWiQprH
         ULPLF+PR2dVtb539ruL9ZqCVFjbZcY1s+3OgaBwe0xXx78CoEuAdJyDAZ/VeuHVSXXRm
         V/HfE/pvksu+T+eeDKP956D2FaN+r0cxLuYS2s3v66J39UhAfkJll7Lr+T/HQiHXhrGZ
         iWfzhIJPW09nxqCwu/eE7awvhIxtlMt1vn3B4RrK1l5zv09HzDwDGloVFzcFCGMLJ2e/
         8pbg==
X-Forwarded-Encrypted: i=1; AL+hErEh1ihYp4L8/MDs1TSnYcn/WNl3cRrTjm+VDPjUBzSno/fuVTtogYUrgRVHjrhvyP9VY2DcxVdLx4g+12c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9RGnKsWXyR8G2coWEwXAhwXsoNq/sNMgsUpFOn0NYhvSkpAe6
	7lUdKO+K/GvnxCVrg0/qYUc5gv3OESBN6AgpBRJIWGbCqQYDi1WY6sil2rv9tp8raQA=
X-Gm-Gg: AZFdTZf89RO84weOy3zu9AaAkdZ4ZgNdlovjf6JWc1RBWMhCs+kdsremLzX0LFe0Clk
	/KE6ajCcLMS38xs9mgdb+jqPVywutvPJWE+xMGGr3XafxPNFTnsW3gNl4l9Lc1A6bbOXE3ifNka
	9HltmcLAQNy6ogVGd3jIM/N0pT5df7RB2eu0xBC3ODc0ISOpD5mJiA+uJMT4XoVy+f4tesu5RuF
	rA3Ht3/gSDOQH9PWpgkEOm4VXJy7pz4nsLZOF+ynagJfaQ/YNgrdKI1wtYyPnvqQrq78kP+mzyO
	oilVBMcsAarpSZ/PMF29dONWdfa003PCzgUJRTKoUukFY/fNtG4yzI7Z3xu56GHJz9qA9AuDtyK
	6OdjuzkGZm6zREHpQFyi8thXtP2pTRru9ubpM9NLlAWiVyrrwE/3uP1JbE0sjWKWEqESwJPUTyb
	8okwOUVaNeVWm9DoN1Z5t9CPITcK/QVtxCNZXcD5JggSOl4u4orQOaLhfHFUyhIybgkhqO8aiXt
	B/2kwQqF1A1qvhsAkpgsh8qU1TdvqgOhhZczWrk5mwjvgFh5Zb7FBrHWLf8NiU7FM/QoXqe+Qcn
	CkZjFC19nf1BlQFiJkL3xqGyS43Tq0981aD5eyBhRbBiT9DbnakDJCYjcFPItz83zX4GNzAz1Qc
	iiHdWQmxtZBM2PwLr/iXB4tXcmPymhSYWNewBF8qrCri0XYjCmIznt6hvhHq9RNTiZCF6wg==
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr2933793c88.24.1797429233401;
        Wed, 16 Dec 2026 05:53:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm11214073c88.7.2026.12.16.05.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:53:52 -0800 (PST)
Message-ID: <f3de0730-41b5-4d61-9143-e99f032ba392@kernel.dk>
Date: Wed, 16 Dec 2026 06:53:51 -0700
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
To: Christoph Hellwig <hch@infradead.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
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
 <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
 <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 6:10 AM, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 07:06:48AM -0700, Jens Axboe wrote:
>> Either way is fine, I'd probably prefer follow-up patches for issues in
>> the committed series, and then when you do v6 at some point we can
>> replace the series wholesale with you having folded in the fixes.
> 
> Eventual wholesale patches would be very useful to get a new full Sashiko
> review.  Right now it has so many complaints that looks valid that it's
> hard to track.

Right, but we get wholesale patches start of every cycle when the new
and updated batch goes in. Mid-cycle, follow-up patches are easier to
deal with for me, and easier on the mailing list too rather than get a
new big dump of patches.

-- 
Jens Axboe
