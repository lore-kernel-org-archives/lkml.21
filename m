Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347778;
	b=hLXIkoaJ1kxCtCzJZtedKI02mQpxbnZzrmCJA7JnCIy7AsQJXC4VIDH6984lDTcAwM5A
	 dNBXPx6Ruav6HJTFpp0vaDrPzF4vzcsSSALi7WxMlKpBppBTn+obzhBv7j6ZsLIIQcILF
	 G6XrHjRC3dL8cb14MhojYHc2iBVVdKywkFB5nYLZBaXa8ML2k02qJzCx/gJ14dinrp+tN
	 GsyIqe8KMX878IVtvQpBBr1SFp+1WwybHnkH20riqsBp0s+omWiLP1fcEDTqWrAM7+GV5
	 9MtDml2llUgJFR3SYkHTWhZL/CQ8p4+e7byl4Hy6jRYazsKrU3C3hOkjOLDvQ97S7UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=K+FpaC3VDiIdtVHu56IGrS7jfcKjUGGXJ2dfdIxFRfrRFinBesM5aQFeedKMw6nOC1eL
	 fjaHoQkBbjoJr5SmJQkniQymMBuEZE1nbhHT24zI0NmzEPZGGOTK6QRJWDLaOmmVmfyNB
	 M5nE0uTv2/ya0VflV5vOwyPIkKIwRi3hGIE+DmcuYdGRL6hKkuyXB6mLsMjTgYMjVxZEg
	 wdfHti7YAADT8T60Trydd8YmraZKaCTUvvlJOFa5tzroShq4y9j/MZr4LfYC5eyvZ2GJD
	 Nop5zZ20+mixslE7hi9XDFFZ9IaIgqN7YqZ78U2WmiFC9BaBymJOlnzzOmH6Hq78aCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm4Gd2c+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCEC606A33C;
	Tue, 15 Dec 2026 15:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm4Gd2c+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4921F00936;
	Tue, 15 Dec 2026 15:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347777;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pm4Gd2c+6uBQswmMGpZHuS0ikcMogNkmXXVnRN+c+Yk29NrVthh3vd+DCvlv2cHZL
	 BsOADs0W1gZb9u4GLqLcG0UKo5zFFNZGzNVuP2AkRisvbJ6xSsbtDgc2dW+J/MtdjZ
	 QYCsNW0tRkwBmViUiRAP4X9Ykug0UYKVDENngYVCCRRnuU+T0acbJV4D3T00W5zv9r
	 U/Yv32nb1c4UBeNkxViYbirSZLuAwvzTj7TJMOedD4Gj/49lzGWWbJKnxdBL920VXB
	 EoFQiMBIEK0sHr0dKbwb5XPoCJxT/6YXFN4X+gaHJ+tGXx7Ll7pTgCUolhnldLyXLR
	 B4vg1ebFzxB9A==
From: netdev-bot+sinfo@kernel.org
To: Jianbo Liu <jianbol@nvidia.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 herbert@gondor.apana.org.au, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 antony.antony@secunet.com, baijiaju1990@gmail.com, jjzuming@gmail.com,
 zzzccc427@gmail.com, ipsec@lists.linux.dev
Subject: 
 Re: [PATCH ipsec v3] xfrm: use cached offload ifindex when migrating an SA
Date: Tue, 15 Dec 2026 15:16:16 +0000
Message-ID: <179734777641.3294.6592317011572739043@kernel.org>
In-Reply-To: <20261215151413.1253082-1-jianbol@nvidia.com>
References: <20261215151413.1253082-1-jianbol@nvidia.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
