Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248497;
	b=cajH5QTHu1B6xdy/UJBK0Nl0NXGfrLOPsWRZeEpB8Il03geQ5DGh9ZHmIalS4JR4WAEW
	 tRzm4u8ydVfYpM97FyY7sFIdcYjy1tPg7P0qZ1wGO1QvcP6r247yHDukuU+CqTdanYoza
	 BSBGPd5FA5MNtKQPvKria2mBUw31KEO7ZDYfhoio8ntvATZ8QxbSbShz10VOsXSxoWgo8
	 QWthkWdbO+96C3QjFiMd5ryig6kN7i2cb7KCgd4XgHJr1a2/no+txzGc1n+CqrHwMrOUI
	 eF7qugyMNMDI1zxf3ABEnmeN2Sd6458TxVsTyWNaKjYUVfoEp40eJohSLuZPc2hXLtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248497;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8KbhQlCctCXxDv0NDIsxqKxDVwA5fmKylUgARPZUvzA=;
	b=H2qV6CSjMUs4B1JueIAPufbmny5FlgjfC2Ydhel0ASlmF2HjhziWzoSpUSJFhdt070Og
	 rpb6UoVNoDCqKiw077CgewiCj4D/Rxgdo/4dgYQqHf+p0j1TLimdqsPSnACfkm/S/fMwz
	 oCutrDpcdHlVWRhtQcp4mQOyS/fW3Q4FrTylVs83SFbYlNxVBm3/z9yJxaeGM67S2B0Kw
	 GRxNCNvHKvbUwkv8Ey/QruiovF4Z2GFUuBOQ2EIFIpfuAzLHckYvh+W4hOBztQSbij1UK
	 xzzszynxFNgM6KQ8oRYf8JZZa5LFHLXpwWI6/cVrgARlUY6ttBzSS5/oRJT+z3tUz4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAEUtBNo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7241E60A3829
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAEUtBNo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF90D1F0281A;
	Wed,  2 Dec 2026 21:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248496;
	bh=8KbhQlCctCXxDv0NDIsxqKxDVwA5fmKylUgARPZUvzA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FAEUtBNoRW4OUdKInVJ8hDVDrOP+MSNoNZai2bSdoKKxNWWktzlheAlz9PSJWn+Ky
	 tqmhkpTXw5UaJbqcXvnM2xvqiR2jBLRZy78AK6Mcco53QYLbBCarv621As3VOyJK99
	 f9+4H7uYVFwSeOx2u6lqwKXeWa1PwetvTqgGZCFUd4BXBJJ2ktM/cU+s/Ss6WURKmm
	 JW9JjrwmTEuu7ThkZpasavk5gNQ8iWCjhAtp0ly7nbOhE1yf0uuzX8f+cn/9uytHxV
	 Tmnjtt0Wb9/OQEWDBD7/u0G1wuExh0x6rINNwg97GJ76JpcWFsokHme+njxiK16UnB
	 ujnGzvePKzw2w==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3DFDC198003A;
	Wed,  2 Dec 2026 16:54:53 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 16:54:53 -0500
X-ME-Sender: <xms:rJMQa-TGU-nB2m0fpTjzy0swDxU-fUGCmS9wjRHFHuiCdVxbOf624w>
    <xme:rJMQa7s9g7P2ek4t6muWGWO5PzPd6b1KSsBIRMMUyEk6yfTT8nUweTX2Derh_Fcrm
    1kBtimD9W1c28HqwQdlSClDrOFCcY-8RuWEhrLXwZuMVoSPHIsdFgc>
X-ME-Received: <xmr:rJMQazBUYYC1TOk-xlPMDgE-jBmy5GhmqMEkfIBhVszd_smVLuXe99ceT3JbIAyTAtod>
X-ME-Proxy-Cause: dmFkZTEK8S1rAz1y/t62U12VZ/TmwdPd1tzNWwYoOeyDkfFZ/qKVWEmIMpTfMt09zarEQA
    te/8c1F6Bas1ltvYNVUbAKKiPM6v7zv67hjm0+DYGZogq094bFXWHdA6JvbcABdK2KrNuP
    QF8CCF1zkqpqB8yI7j598W+xq20WIFl+Lb9eAxIvwEyps7cafHu7W5Oi0eiywxM1kZtcP2
    r4CZrNeFoweVaevhWf2Tht5n/xSDhplYnLKCecm1pPGtd74eFd6A8mV0Cbada/h9+Mmax4
    +7reXiC2ITTXZNdW0vwjhK8tS5de8/dwLEUCpSNeOMdQ1vujTMsIs7TyKWPWsJ4vtcaYaR
    vccRvjGCbA4OZ/OHgJw5I5PsXbKzrAWPrTCGul5RElp8i5ma8nZyEQCLlOLMfQII2ei2ra
    QkLX5GC55iT//8YGoOqLCiUBkGXqoDkivxX1TRIfF+5tltUbxH4jDLdbiUJcCJH69VhbvD
    h66UVShzt63sd5jGUPDzgTLNqZrnWVzWBAB2NVH6Ot8llE2QjPmjWo1IMt6bv5+Hgj1CIT
    Y3TCoOkD030aN8/QN+mz4AZ4xnki5g/CnxVoL0bO+wGbJysz8USLnVxcMGSNQODq4wjrx3
    y4IUBCwtNlz9F6wNJu1ahuXa+bX7YvGGU5RRi17u23aekqlD6W0X2AGfiC2A
X-ME-Proxy: <xmx:rZMQawdWN2wcNio4ykT-q0OzUS58lM8WCVysdTVVUQQcTuUYWwmnYQ>
    <xmx:rZMQazo9Pd3wyZ4q2HwL5RnnNKL_TfzY4BIjv-8OHTajOz7EJvxHsA>
    <xmx:rZMQa85lQxq-Q3OJwJP2dzjGqkQxhqWdz92KMqxIVZUHFZsKkGebQw>
    <xmx:rZMQazBhcFQQcJm_caWSolgg8r_NDzxF1t_mCX4Pwx3F4ym9UleXOg>
    <xmx:rZMQa-ZYPKCd-C_Iep3HdOlBwvlDGXonfgI9To4ESxLlnylSmEc3tLh8>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 16:54:49 -0500 (EST)
Message-ID: <f6a22ced-2505-49f7-935b-18cca1358df5@kernel.org>
Date: Wed, 2 Dec 2026 22:54:48 +0100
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
Subject: Re: [PATCH 4/4] rust: io: convert to use `#[macro_export_scoped]`
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Breno Leitao <leitao@debian.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev
References: <20260811-macro_export_scoped-v1-0-e7782b102819@garyguo.net>
 <20260811-macro_export_scoped-v1-4-e7782b102819@garyguo.net>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20260811-macro_export_scoped-v1-4-e7782b102819@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 8/11/26 2:25 PM, Gary Guo wrote:
> Convert I/O macros that use `#[macro_export]` + `#[doc(hidden)]` trick to
> use the `#[macro_export_scoped]` macro.
> 
> Signed-off-by: Gary Guo <gary@garyguo.net>
Acked-by: Danilo Krummrich <dakr@kernel.org>
