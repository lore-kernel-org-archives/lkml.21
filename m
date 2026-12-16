Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392664;
	b=M+R1nk24SLkOBh5zQqDmNbOjh/ypqrPoqqIGs7+TUJHruOYRKHzfMzIKzR33QOayj9+V
	 r722MNEEwnLLfzAj921jskn7kSmDj9TtuzduOnQmBQWYNE87fb+BfGBS048EYrBepPcHc
	 uA+6E2lnezYb9g2ZAclRJkmAIcFgXFqdFdLxl6QsNAK/sghptt+AmMOPxgAlpOPl1+ypP
	 wYCRvxaM6mTQqKFRYr6TxGXNgqZry6oAPab2Al8UiJFlxrQd/AR/qBxEdiWiacRp5rUHa
	 iFozx0l7cwY65cmiFQ4XDbdkNXvEZKdma/GL0TwSbgrSNLlrxUjPBw1zr4YMxlGQrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392664;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nJ9isUamEYLEZwJGR4/MBP9zvF1EfY81fWa7VIsLAPA=;
	b=lShidv41ErUcc0psNPLt/SLfly0EKa68CQEuFNOvpCtOQLgQVMNYyDgnqvU5v+gF3Vek
	 n2yStfz06oHqlQE8PQMQ0dnAPmr57mySGCk2yjhi+mZtrmZLV1xS1Bza7njP/07LgdZWg
	 krQ2PST4IH0gfQODE03Rr6j3Ad37FWsMaSDgWBkhYMGGdvtcz92AIfWk4Bz37S2RPM7oB
	 9ssErCdUup6nMlw6/f98peb6E4izeRH+fs4b+Su1+7J2Ph3gRwYYIZyGg11LDAjaK2nWM
	 bLoaJzLpN5vwNb/JeFYd/S2GjQep8IMlUtemdEoJCfEH4I276hstF6Vd5XnHOlflp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="o2/h7BFe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C540606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o2/h7BFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BDCF1F00936;
	Wed, 16 Dec 2026 03:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392664;
	bh=nJ9isUamEYLEZwJGR4/MBP9zvF1EfY81fWa7VIsLAPA=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=o2/h7BFeCgfSI/vJ2okCq18K1R6/UxUlhhL5WP5uKx7B3IgIVXLo+3QTvSZORQ0vp
	 ra6FzeEE1QsBaP89GLkNTe437mOjVXdIWuNQBRgbcvNKq32THwBE89eOaNbec2kf9r
	 9m/OR1nBC/OjZB7XQ6s+FImzZ5UVSIB3JhtVYnEyvU1W+icq88qy5ksIAqhfHCTkx+
	 IwimuOqWxztK4qODwzPK3ApUSyO7SbcVzcO00kP2GzxXoJIfWDxNcTDXNJGjnKBPb1
	 LkcMyOND75VVex545FCAdkAGqvtifjkNOb/EyA+Bu7q9/U46rbJragzwVE1mCmdNLf
	 y1wIXweo/K11Q==
Message-ID: <c6dc7b7f-1fb8-4ac7-9685-a8aad6da8440@kernel.org>
Date: Wed, 16 Dec 2026 11:44:21 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: detach remaining IPU bio on error in
 f2fs_inplace_write_data()
To: Seongjae Jeong <jsjlee1020@gmail.com>, jaegeuk@kernel.org
References: <20261012095130.17231-1-jsjlee1020@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261012095130.17231-1-jsjlee1020@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/26 17:51, Seongjae Jeong wrote:
> add_bio_entry() adds an IPU bio to bio_list and takes an additional
> reference. However, the drop_bio path in f2fs_inplace_write_data()
> only calls bio_endio() and clears *(fio->bio), without removing
> the bio_entry from bio_list or releasing the additional reference.
> 
> This leaves a completed bio on the bio_list, allowing a later
> submission path to submit it again.
> 
> Add a helper to detach the bio_entry from bio_list and release the
> caller's reference regardless of whether the entry is found.
> Call this helper in the drop_bio path and call bio_endio() only if
> the helper successfully removes the entry. If another path has already
> removed the entry for submission, leave completion to that path.
> 

Cc: stable@vger.kernel.org

> Fixes: 955772787667 ("f2fs: drop inplace IO if fs status is abnormal")
> Signed-off-by: Seongjae Jeong <jsjlee1020@gmail.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
