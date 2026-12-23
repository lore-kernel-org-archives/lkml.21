Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014089;
	b=L3GB9g8EIvuoJTUyYK80bUT3NZSCSNqGry+5ph7KpaIOj/U8uvgsLFVGQVkYeRwmFyg+
	 8ob0fXZX+OYON+YK+Z1o5nRnIuZ9L0ni9tsklK0oAwK4MkEVgEHuLu/rCDbh0Tc5v0xoE
	 ptyhYMMAaJdjbMcS0Kb0KSu4xuOYcVdtr2eCBj8CcSbYFqC7o4WAh9Y7Hsbc7tEovbjjb
	 hUQBSo4t3vtN9cY8MiQE4GvQFSLK0XSzAoPJjDt3FxM+eBc/J6pkFnq/F9EprgeZcWqeq
	 GG7OxZF0trVjKKV+aCd1saQC6FWvg8+BxCK4A1YjLPepbDaQuihRGudnOH4CdSIuP4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014089;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4DQwj2Z7SV3DC6ijKyTYP/nOQ/sNnzIMpsWxoT1K5c4=;
	b=i3iOddXPNmsafq8Lbd9cNae2gUcI8EGL/9IN7ryWbRzvadn7TPoURRm3FOUc/Qx040rf
	 7OTAkTMfDNcURshLX3AJccFeB+1ueUpa2mvHf5Cw5BIwFy4TWKN/vtgjlfiLJTCamoqKq
	 2bGt6HmGjRqmVPCLH+5O0yuUcYwQEMbXX/oVsXfK2THh44dkrLb10Q+1q7/i6BUpHJDdT
	 m7R95DiOgjC8nForLmEpB3ksNtaIY7XSlsItFMiWC+g8vhukDqmf+t+WTxxZYeQlslW5/
	 jodBpQKar07C5lV183oQpveIHZeFo4QhKN/5g+f/ZBy2M4Tl2EwWSe0KX4ShSs1CTJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQun2HE4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B29B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQun2HE4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 506B11F000D9;
	Wed, 23 Dec 2026 08:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014089;
	bh=4DQwj2Z7SV3DC6ijKyTYP/nOQ/sNnzIMpsWxoT1K5c4=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=OQun2HE4+SQUqPn1vPdL/wdqNyNpqjkg3QzT+WHcdxAlQsDOumI0EmsWSFNTljVob
	 DlwY12Viw76meBTeD/Gbrwj59HlYUCbNQeMo17oC0XXO+pdULigIX92MCFU9zhC2HP
	 E4BEQQ8UAW9s5Tv+neTZHPGJwcwJGWGEeqISJHVIJMkTKTrN9AHAcH0rbXRX9fxXnV
	 e8gK8Gi4blXJGTkeZmFS5Ql3f3z8dTxcnxLlJ+LV3u+xYGSh/0arLwwKMgOIWcAVmU
	 MT+py4JFbi2fdmJQAInN9m4pIEzpYtAUUVm+QhcDd7YeOiY1BgNSnbdBPwn0fczsyo
	 3HCQXArx9m+nQ==
Message-ID: <808a48a5-7262-4027-99b8-95a6e6ee9dba@kernel.org>
Date: Wed, 23 Dec 2026 16:21:26 +0800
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
 linux-kernel@vger.kernel.org, pdaejun@gmail.com
Subject: Re: [PATCH] f2fs: fix the maximum iostat period
To: daejun7.park@samsung.com, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261223-f2fs-iostat-period-v1-1-6da0da21fc90@samsung.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261223-f2fs-iostat-period-v1-1-6da0da21fc90@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 15:06, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> The comment above MAX_IOSTAT_PERIOD_MS says that the maximum is 1 day,
> but the value is 8640000 ms, which is 2.4 hours. Writing a longer period
> to iostat_period_ms fails with -EINVAL.
> 
> Add the missing zero.
> 

Cc: stable@vger.kernel.org

> Fixes: 2bc4bea33848 ("f2fs: add tracepoint for f2fs iostat")
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
