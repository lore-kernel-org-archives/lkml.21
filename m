Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608132;
	b=ywGM9zLsK9Cp9azXOJRmTtuM++enpcATsPw7dS8XWuleNzDkGvud2Lr+Q2aDzDlUFe1/
	 TxAenJ4ulQyWLHJSH72TCjGcbKzJcIn7YooniGPiRLlM5BmGwX1EIGyE/3G3MJeaBsq09
	 8rNu/kgBjqRWlHF4cRFXH6jlfHnnGzO+bieTg0p4j5sF07aZsROvOEKKxCbPGsJ9OjZoX
	 GV7hAlYHdJCSnnYo/HhehodgvrGKGci3d17OW39ZjYl5TaGxzx04wMJpCNfVeNUbnlYsD
	 JlMg34DQ5Eb7nf7NdGj+A4tRgVei1VQgvIfEIzMacb7UCNGOGQMyH8Oduhjr0qnoqKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608132;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P6f55OEDpA0N5Kuxn+JuQW93J5lsY5eSPwx4TXQi9aM=;
	b=QRrdXqCeHJ3trn9cI/uD5txcyt4BgRCTWLdwht+llE3ZW2bUImZrvTyLxdQ6/dYLW3cn
	 vU+OSK31LNPvkcojeJmo4DXqkHR2bTjHcc5nJAvJgsJklISj+HAFc6OoIeIve8GNHYWUG
	 FIL8JrLpJqZfn5QvnfvSPA7jw5Kj9LR/VoJoVYiF6SNZvurAiTC00mknGthgGbDVQePUU
	 31davcAwpQl8tsoA9QUGEdp/pSzUvQ+TZlDRIlWX09xfnxP1cpZT7C7nP5lp0Nk53JbPb
	 glx02D5EtWTqOoAN6iHxFOPT9TS+v9rEzVj0HaGEjl1cVGTRjWged6fEibwAj1ntzPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fTRhZvHj;
	arc=none smtp.remote-ip=91.218.175.36
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932A5606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fTRhZvHj
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C7SYzz4T492d6yGSME7IoahfIGiGcp15OwNaj8JP+50=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796608129; v=1; x=1797212929;
 b=fTRhZvHjQgKMfFaYd98VTLkNZVNe+4/3foNWNg2mhZhx1W6/QcjI9knFLwS18ygR30iK0BJV
 ZjRxlPDsrlR/hjcsZGCTNI+6vw/HWcsJtvsZRDAx39Qzi3uUQrneicOz8aiimZv+voEKVeeOVmE
 TpAmgBvXH9pbNkQpdKr7zLJo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id cc9d9e36d27302c4;
	Mon, 07 Dec 2026 01:48:49 +0000
X-Mizu-Trace-ID: cc9d9e36d27302c4
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 09:48:40 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	Andrea Mayer <andrea@common-net.org>
Subject: Re: [PATCH net-next v6 5/6] selftests: seg6: verify PSP flavor on
 the installed probe route
Message-ID: <axYQeCgsB4WgckMO@fedora>
References: <20261202-srv6_flavors_endx-v6-0-4e50b828e702@kylinos.cn>
 <20261202-srv6_flavors_endx-v6-5-4e50b828e702@kylinos.cn>
 <20261205051607.b335121a042af3a6a48c8ef7@uniroma2.it>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205051607.b335121a042af3a6a48c8ef7@uniroma2.it>

On Sat, Dec 05, 2026 at 05:16:07AM +0100, Andrea Mayer wrote:
> On Wed, 02 Dec 2026 16:46:31 +0800
> Hangbin Liu <hangbin.liu@linux.dev> wrote:
> 
> > From: Hangbin Liu <liuhangbin@kylinos.cn>
> >
> > Older kernels (v6.0) can accept an End PSP route while ignoring the
> > flavor attribute. A successful route add then lets the selftest proceed,
> > and the PSP tests fail instead of being skipped.
> >
> > Read back the probe route and check that it reports the requested
> > flavor before running the tests.
> >
> > Split the probe into check_kernel_support() so the follow-up End.X
> > tests can handle probe failure independently. Keep the existing
> > kselftest skip behavior for End.
> >
> > Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
> > [snip]
> > -test_kernel_supp_or_ksft_skip()
> > +check_kernel_support()
> >  {
> > -	local flavor="$1"
> > +	local action="$1"
> > +	local flavor="$2"
> >  	local test_netns
> > +	local policy=()
> 
> Style nit: policy is assigned just below, so the "=()" is not really
> needed. Just something to consider for a v7.

I will update it. Thanks.

---
pw-bot: cr
