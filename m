Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908081;
	b=JEsQhvsNjb+nfOJoqQyVApUSShD3d1ccmcN2y9ExGDlXnz3japHC1n455gGPKkdbsxBK
	 gAvM1CIgm/rJ7yYuY1ybY0OEayvNkZzWImb/wsFRYS6t0FxOzOw8vcpFA71ZLDnCc7PAt
	 3CchViJxnY7Bg3NEJ75yuVsf8i4+7m48Bi2Sx6OHwjp+BasH5cXY4qTW19arCD/Y/ABcK
	 ik3+9HHPuSEhIMgBscdfP4OcIIdtWrRsBg2g7Ws/kVI4xliEgGqDr8Xs7ag0FeaBDVB3X
	 jPIFrM43LGgEUX3UNUTwrn0aSV2E0EDFgXx72reWP3ZoNP72sTfs2r1mFZ9EzuYImgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908081;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OgZQjPoQWSPJzGxF43KohZyaIFxpSNJjlj7n4c1eu0M=;
	b=OB3qRmGwPNO7zfXtplN/nWu6nN4TeV6b2Tw3SQkVhLkhTmPcYLq8oUwTrsX6YMx66TDQ
	 PfLBXS7lwDAQwLkFQJMreSpYZWzIxjkFAglgvcpPjsFB4Ll1LQ5n2h+csWQ0nidFeG6n0
	 eqdP4bJfbvSeh6t4QcsJAiAvnU9DU3H1XUjMA+5aO4sdl3Cl8DdniJKqsD/BmVZ4WfEM0
	 k5iRAG6doHnPZleYGhhyQ62GDvKeaSxTgrzuA/VMCbE8U2huiX/cg0MoNXcoESaRpnZKZ
	 x5BHBo1fWD3Mj/j8Lao4xvoSxKFfFAiGyM1sLYNJImLXMfWqxp3hE45Ow/MPyC1gtTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CMwMM4HL;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DC8606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DC8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CMwMM4HL
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ST7jdhqTUtqPpJa5QQ7cSMyNH6ZMU6jE34mRRS55nrw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796908079; v=1; x=1797512879;
 b=CMwMM4HLU5dv5SiT6IiqcDlitapuA61ALJuef5pBKX94oBvshcAH7AManKPSPfvJ3mElXkIs
 lVZvaOF3Jzsl/iYj9XAhdx0rxg5/rfFepOMTW1FRcJpsWMYUbwyZkPVWrVbf5jHkFRgnSN0vRkv
 662zDq4JWrwcrm1q5WVlz/vU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id deb5605b6f23ed99;
	Thu, 10 Dec 2026 13:07:59 +0000
X-Mizu-Trace-ID: deb5605b6f23ed99
X-Migadu-Flow: FLOW_OUT
Message-ID: <57e1a836-ce34-4d4f-9ec5-9b97cf440cd0@linux.dev>
Date: Thu, 10 Dec 2026 21:07:51 +0800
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
Cc: cui.tao@linux.dev, josef@toxicopanda.com, axboe@kernel.dk,
 ast@kernel.org, alexei.starovoitov@gmail.com, cgroups@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com,
 daniel@iogearbox.net, linux-kselftest@vger.kernel.org, cuitao@kylinos.cn,
 ameryhung@gmail.com
Subject: Re: [PATCH v15 0/4] blk-iocost: BPF struct_ops cost model
To: Tejun Heo <tj@kernel.org>
References: <20261203150338.2625598-1-cui.tao@linux.dev>
 <da5360172da991a2944d15e5a677f2f8@kernel.org>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <da5360172da991a2944d15e5a677f2f8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Tejun,

在 2026/12/9 14:04, Tejun Heo 写道:
> Hello, Tao.
> 
> On Thu, Dec 03, 2026 at 11:03:34PM +0800, Tao Cui wrote:
>> This series lets a BPF program take over the cost model of one
>> device. The BPF model provides calc_cost() for charged IOs plus two
>> transfer coefficients for the completion-time sizing, io.cost.model
>> selects between the attached model and the builtin one, and enabling
>> and disabling the controller stays with io.cost.qos.
> 
> I think this is a useful feature, but I don't think developing it through
> review like this works. This is the fifteenth version and each round of
> rework still brings new bugs into the basic attach, detach and switch
> paths, which then get caught by the bots or in review, and the next
> version repeats the same. I'm out on this series.
> 

That's fair. I should have worked out the design and made sure the basic paths were sound before submission, rather than through repeated rounds of review. Sorry for taking up so much of your time and keeping the bots busy.

I'll stop respinning this series and go back over the attach, detach and switch paths and validate them more thoroughly on my side.

Thanks again to you and Alexei for all the reviews.

Thanks,
Tao

> Thanks.
> 
> --
> tejun

