Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310348;
	b=A1HPYzMpUc0xcrpV05JQDwSI/0bWkpumDxHtM3e5FpvEJVC1a5DDgPCFLA9hD8Onx53V
	 3fVByUtRYmSMzxpViLHLQrv5pfcnFQkffFTU4irHVZ/GaHyxkA0BfCYrOQcu2+h5ba5a+
	 QDmOzX2ikjlRQ0uWaB/3teYpVJNBzgm6DcKmLR3WGn/+6FPysO9Znkm1pmQkW3iC+VKSb
	 j+r1DDj+8uXSX+btDf90YtPeKtFypPsz/oz8Jz0g7htqnJcj/iTaAYDTaouz/JUWadzZm
	 tyaPHoOuELNpMOj5mKGMFc9XIwbFbJtqealsC13+R/oo+6dcbS18Iy6jATfaUCShHTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310348;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fo1UTmdWJYNgNu+c3nvqRBBXC5uJExwJbjxpILHyd4U=;
	b=YOInMNcTu1GoMzvymbSY1ByXabylr54PpFIYLXPunTTkC36OAXks/alcvtzFMqeE4ClE
	 nIrhWBQCzyPhk2NTn1tqi0NevmdHd0K38jFNq/3Uu3thh9PTuJMSyBLjgA0Y7kqoqjSgy
	 FOO8CKjJG514JhJqEyV98RXoXvrC6Kjiy6K1W9JZNhaLhW43y7c+hK/p1yWEchHCDzCUa
	 JDXhIcm35l9IcihwlvvMP2EMOMZP+9o/9X13/+/3ZKNnBsA8VHrFVzIiGap1blddW/J9y
	 Ou1k6nn2IGHDj8g5Gy6lvqrk7Pms4xzwgyPp138MlLRTqfgoocBxxxczpTqVuqv00UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dUx29P/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5A7606A32F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUx29P/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA571F01571;
	Tue, 15 Dec 2026 04:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310348;
	bh=fo1UTmdWJYNgNu+c3nvqRBBXC5uJExwJbjxpILHyd4U=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=dUx29P/ExCnuar7kFpdEcP8eSDI1t120y3HiHoxGS8fR5xBaWARt2nx/jlPBP+gGj
	 q+czxEuFtciaLqqVWHZP7W/2Obk7F5PWH4LGCciAUvEf3oP6gm9GODskW7f9dtAK0I
	 fW0NlHHjToS38dbXHYqFwn1h2a7O3uwfoRbTsCEnTdL0ikSZd2Vqa1UF+Vg+/nHiCf
	 P4rTvgeBewu5XPrMzu+tW0RzyRDLSJddMYqSC3hWvb2Nh8my0QVvkj7COMk7MAX53n
	 EPnugnny6g2cUSG5AdzspC3zaQkDWPveO65Pavp8RLELqtsccaPB0MMLlD0GiF7ES3
	 GO1i0oNuQJyMw==
Message-ID: <05c29d51-6752-435a-9dca-813f25dd8b2f@kernel.org>
Date: Tue, 15 Dec 2026 12:52:24 +0800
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
Cc: chao@kernel.org, ebiggers@kernel.org, krisman@kernel.org,
 andrealmeid@igalia.com, qkrwngud825@gmail.com,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 zhanxusheng@xiaomi.com
Subject: Re: [PATCH v2] f2fs: fold casefolded names of F2FS_NAME_LEN bytes or
 more
To: Zhan Xusheng <zhanxusheng1024@gmail.com>, jaegeuk@kernel.org
References: <20261117063959.2925223-1-zhanxusheng1024@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261117063959.2925223-1-zhanxusheng1024@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/17/26 14:39, Zhan Xusheng wrote:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> f2fs_init_casefolded_name() folds into an F2FS_NAME_LEN byte buffer,
> but utf8_casefold() also writes a terminating NUL, and canonical
> decomposition can make a name up to three times longer.  A name that
> folds to F2FS_NAME_LEN bytes or more is therefore not folded, and is
> hashed and compared as given.  In a casefolded directory, creating
> 'A' x 255 fails with EINVAL under utf8:strict.  Without strict, after
> creating 'A' x 255, stat of 'a' x 255 returns ENOENT and creating it
> adds a second entry, and 'Å' x 127 (254 bytes) cannot be found as
> 'å' x 127.
> 
> Fold into 3 * F2FS_NAME_LEN + 1 bytes.  Entries created before this
> for such names are hashed by the name as given, so search linearly
> for them before concluding that the name is absent.
> 

Cc: stable@vger.kernel.org

> Fixes: 43c780ba2624 ("f2fs: rework filename handling")
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
