Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825304;
	b=CSxRwnnnBbaX8SpfSeka8qMKtfhx/dZ+ox9SZslEhODicSv/07gqhTfNYepjdz/dzBJj
	 GEroFLfuhEG7w0mnixp3Hc+LSc99F04EQCkbVpEtZ3KoLHCT01P11+ZjMd/VYOx/0e8Ri
	 BSCGOgovX148EymwoiUJVtTp0bz2dK9Ttz8eFyDJfLji6ZmB/JvOdZLyU/cv8Y3SwOeaC
	 4nT8kFGUBooG0EVgGwkKriQOwj7HW4CRDRBgK+vYfBxYBLNcqmt3ENgefjNjQuJ9wplfr
	 ZtmYd69tfKLgSeknKgCFsKSQJMrfIJRflF4n0vGDeFkzQrDmr671xb7luYYPlVKnmvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825304;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a7u6xScn2Wl4xsXCl7tjjhhR+NbzZdNn/WluUCAtooU=;
	b=veRWZs5ED19bcdcG20+yRBLS/8FzI4UIV8IrXzKp1fz4XXhUIl0vYfB23It7SbxVg19W
	 OQjK8XtKRhEW4al/d74TE0Bd6QnYZ2eBrp48ogzeWiJKGnYzGpajetdfdE11+uvk8rzT2
	 MRwWyrKMs+PnMCY9SKG3Ae7TuArha6B2GtTKzjcQki4uhz9+HHnS3llgOMCEGikmLRQyd
	 MtCvUZJgyzgjirbzw1V6sXAgTdGQilVt5VLOR4wMoqRuc+C5PyZeblZeAgDCKldTGkLLx
	 gzBBPScoAz41nchIwbCKwPW1kPoHH8QknpV4lfFBnRZ4w9qCHGq5rlQgJtvl/hoygnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TN/RYowS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4122606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TN/RYowS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909211F00A10;
	Wed,  9 Dec 2026 14:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825303;
	bh=a7u6xScn2Wl4xsXCl7tjjhhR+NbzZdNn/WluUCAtooU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TN/RYowSy3gt/MY1WyB+0ILwkMPfGw1dnlSzOIPoamWu1M9SsZy55cr/I3k7WK25f
	 CsxVAm2fIOAmzUONBz+4gvGvt2wHszURgI1DgGK+PfnZaEugoafFqlJ9jdNHzSyGwB
	 8Bp0h/fYiLvs5TAWqvWItsb5UFVBhaRoGo3VpiJFdVEBqZJTnZU8xWxCDQeFf/n+r9
	 26jsF93taKTJOElwOJiV8X6vrMadQDuHaRZwsZIDYjwhqNfR97BanO4vrtMaVKwZLS
	 SwPGJNSZrTqDUNPKTj/QPFNBXrN4KEFEgwztmoeEKBiGhEitEz3VAUHmYsnN2c6jUb
	 friNe0ydaJTxQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 44EAF1980052;
	Wed,  9 Dec 2026 09:08:21 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-02.internal (MEProxy); Wed, 09 Dec 2026 09:08:21 -0500
X-ME-Sender: <xms:1GAZazboGy-x46ye7W4bXzZ9MPLm5XWJ-Vtjamfjpbd9Z5zucHaCFA>
    <xme:1GAZa58y3F1e0a_QHZyTEs1OGxGUGDopi9lDlIM9nbdg6a4zNXiDx1YJkZ4-y-mGe
    LvC_sns74-sQRnUZqJmt4hGIH-DqxNLjWIxI93wxKjxW3Li1mAM5-7c>
X-ME-Received: <xmr:1GAZa1lye3MHgoR7sjMBy5DMppPUtvML3bLdN24fDqaTo-xf2kNNqDcNog4Fv_CfSIvZkQ>
X-ME-Proxy-Cause: dmFkZTFORSxzMWMEj9wbamGGbJoSjO03lrkozHvuzhazxJ+qA9dIFMPHvZtES0kWDnc6D3
    jrfHxbS7Bgde8u2X2VByPXvRDzfQFHycW5h5HHJDa/ZYGufnSlGkj2h4KYYRzNkVKr2QV7
    7AKZ46KoTHdIo/YnPrI91GTIau6CeuJAuAcXItmpo8adTTqSVjodSW1DPx+Gr/6Dssridd
    Rtt0EmeuqMUAHT7ZteAbWxYUh9rJs5OMMnf74O7IpAMRJcOlQaCvnwzTHBIqBcopfmQV8d
    HX+BDvix5Voo1sZOW8CLGho39yttFiT6+7J3bcq2VDJLlfmduu6FPx7gGxx5pU7ImRvOrE
    WL5GWpapjGrCGFYR79GISKsj9l8qUZvI18u0fY+3zCMUahU8JhgOm37oyK+kP+cMdaEbAW
    7N+uua5FHV+ucfwXXRKptB0LHgkPqP5SSGyAufk6PRiG53/k0+JV+nN70gfoS1cn60VUoe
    Uf7IHpqNJaj3Uf56iZcWtyqweXjN/cMko/PC3pA2mTzmE/ahrOTXAEs4W8oT6Tw2nfrZpf
    hbUgMHFuxa/3hus+MU4yORDv+2vJQMkCKyvD0YX+rIugtm2XcCW7araKLZ5fi+EIcjvacf
    BmbC/c3uWNiCbebvkSdbMCZBG6HPfOTG0oD02FC0KV3/m01vvogzoTIIlGmg
X-ME-Proxy: <xmx:1WAZa2YFC2DDjGtubypsXz20NLSPvz50mbrS7dW6H-j3yGmzJ4lzLA>
    <xmx:1WAZa1N45E2ZiJgslqN0ph-C2BZxkNodgalBn-3IbYagpnLvJXHrNA>
    <xmx:1WAZa2cLbDS93zpaMH8LzGHlUZTp4IR5kcpMst8zo70jRhscZ1Ni9g>
    <xmx:1WAZa7GAL6_lggMlsViwbhMjdex8bYum0eADLUixFQEArna2uxixeQ>
    <xmx:1WAZaxsdazfeCoROQPvSyAe8zlGNeazO9m6B1u2Vjzkmoj_1anhY3BN_>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 09:08:17 -0500 (EST)
Message-ID: <19c091c0-cd08-4591-93ae-12b1167ea36e@kernel.org>
Date: Wed, 9 Dec 2026 15:08:17 +0100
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
Subject: Re: [PATCH v3 2/2] rust: const_eval: add `#[const_only]` attribute
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Gary Guo <gary@garyguo.net>, Eliot Courtney <ecourtney@nvidia.com>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
 <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
 <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 2:21 PM, Miguel Ojeda wrote:
> Greg/Rafael/Danilo/Johan: could you please give a quick Acked-by for
> the diff chunk above?
Replied to the series.

Thanks,
Danilo
