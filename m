Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972658;
	b=ggzwq83A50r8hfmpyPq7wWoQT9oNN2CQdcPEeEYKJDxbNMggs0j4taKjSWJsyRsEGe2q
	 pJgkWl6NCYpAvrbKxh4nbtRHlmlNT9789ZLWfQHhCv5d+7Q/RDbbjHrGsi5eiLpjbsHYL
	 IJKVNMX0HF835F7m3WP3ILcsVhT1l0HWWTmlU0S/GqNQtSHxwQF1L5njCMeeojGeW+DvK
	 oqtAcTQ5p7NK/J/WrMbSwFbrvz+rFBc31dbG+Lofc7563D1Z7SPT6h3MRQhVv5pAp62f+
	 EdMRxP90o5wLtdtg4zeZG1d8SuPoMMYcbVuGA5l6PdpsCtEMy1t8JCRf4qpxao4slTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zDg1v1FBEMQZ2JP6SN2O2cSdG9M4McU1oHvoCtf8kOs=;
	b=5WC4+payQs6Qqmx8qdVm7bvua8XvlnN8Gb44cz9582QCJ6J0qz5yg4keEj5KoJ5DEBxs
	 SYan/eT3yNWyIxqSpGbus0+Yy1Mj49d/VU5cEn1APUmdd+HBw6H+3lIqd3prjwacomDHc
	 TwC5jIgmL4MBUXDHuVZfcNy4+jiezCQXAInY7nkNiUKflddmd83KvjTizHmpfY9Lbd0Jh
	 N/kQwtH1MhRUFAVeSvuK/p53jN0IX0xq1tljHg680hU0rqDRZb8ibxs4Pj2JrBfIMoNYk
	 EYDpPCNoqu2skOS9k+yOZ13OFT37JNqbMJosQOK0Z/GOAc+ya8PSx02yZzEGqgQZDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HS+2e29T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143CE606A333;
	Tue, 22 Dec 2026 20:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HS+2e29T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 396831F000DA;
	Tue, 22 Dec 2026 20:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972657;
	bh=zDg1v1FBEMQZ2JP6SN2O2cSdG9M4McU1oHvoCtf8kOs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HS+2e29TNeQCjOTCDFPVOF7Mg0rRrUoQNa7WQN36v2wlFOBVo6GHfp2ETH5m4QDK5
	 jxQRzUAfh/MSMMHOOQt8RaCmDR4DkaAq4pK5MLmPtxbMvufUsgQMgZ0lAnf2cY3rsx
	 Dlredol1Nppg7gGVQBKGPS8vYQ2pvP8Dv14Jh4JJJRCvFnUVnjkfs4QY1X1GwgqgRh
	 HCDLjv3P5mfYD6zgxZQlVH05PHcLsbrzO5WT0SE07x0KlZxRZEQLpKvPetzL7IuOPi
	 h5Rs10uSdsSkCmwMMj/s9gC0WZNmXmeXFRwrs9XopCW9Ux3r+p1rZ1bqZywAmNIxhH
	 1Lh0PEkoYMkmQ==
Date: Tue, 22 Dec 2026 12:50:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jack Wang <163wangjack@gmail.com>
Cc: netdev@vger.kernel.org, Andy Shevchenko
 <andriy.shevchenko@linux.intel.com>, "David S. Miller"
 <davem@davemloft.net>, David Laight <david.laight.linux@gmail.com>, Eric
 Dumazet <edumazet@google.com>, Elena Salomatkina <esalomatkina@ispras.ru>,
 Simon Horman <horms@kernel.org>, Jesus Sanchez-Palencia
 <jesus.sanchez-palencia@intel.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>, linux-kernel@vger.kernel.org, Paolo Abeni
 <pabeni@redhat.com>, Victor Nogueira <victor@mojatatu.com>, Vinicius Costa
 Gomes <vinicius.gomes@intel.com>
Subject: Re: [PATCH net v6 0/2] net/sched: cbs: fix 32-bit rate conversions
 and slope tearing
Message-ID: <20261222125056.04d147c0@kernel.org>
In-Reply-To: <20261209121301.66308-1-163wangjack@gmail.com>
References: <20261209121301.66308-1-163wangjack@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 20:12:59 +0800 Jack Wang wrote:
> This series fixes two 32-bit issues in sch_cbs, found by manual code
> inspection:
> 
> 1. Perform BYTES_PER_KBIT rate/slope conversions in signed 64-bit
>    arithmetic to restore software CBS shaping on ILP32 kernels.
> 2. Convert q->idleslope and q->sendslope to atomic64_t to prevent
>    64-bit tearing between cbs_change() and cbs_dequeue_soft() on
>    32-bit SMP kernels.

Maybe others will disagree but the second patch does not feel
worth applying to me.
