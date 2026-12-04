Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389641;
	b=k0iNgi22wOgNKhxgLnXp057s60YN0lh6OgM12F+Tp8CKLlQ7cafcHVR+VgWJB/BnqiAo
	 Pel/AjRBI1JT8DurDdSiGtBcD+SCkwydZphBijvG8wqms3GuxzyQFVbwubgi+mNedg2Uv
	 feaLUuPKRJzPFrnSCx44fpRU0x8DnEMWeT/4LmNM7vMb61zuOnTTtL7PNkJLJZVLlc7B8
	 JYotk/kLijVGU6OfzKqIjd1daDsfaGOzj8f0+oLstbxYp7t2mFoBfpkyJlLWwFYUsCtLE
	 akzij/6vcMQGs/DH1eyErBTprlaZEpZatiiVwWJqeD1DJwihypiI4tcUhvmWCyQnMJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=ehs9Wn/PIO06cHENh251FlebaCS4TJAMH/l+46pcRduDC5cDwVZDb9NzNGWN405yAQ2z
	 7btBvNNXI5xR0T8nQhbqSyi62RNV//WSm0HAfZIGHqmQy+LBVcqVFhUvrBtyZqFxp6/uz
	 HBtGaHLs42pCiTX3+RvhGKVeNbG2Jp/xubh+zYjYI0um6+1vCCBflZGmnovNsSgCPUxWr
	 WbT/PmBAfQZPa2LmCByjHBvZKaGOFdov6sbM+3VG9C2RuaAW/3GEu230MrFkTr/HPsHkZ
	 PdspXiYIeqFrymNlG6urJyiFfIGwY7HIBhroUcruWgHi3xRsl7FXWkkRD7Q3RtPvgSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsgekAyK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB34606A322;
	Fri,  4 Dec 2026 13:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsgekAyK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC831F00A0A;
	Fri,  4 Dec 2026 13:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389640;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WsgekAyKuHZ7hgqd4IoxYZRcilCnNm5papM6lLL3r9scGI+yZRzF/R/h9rysFW/i3
	 TGQL9ttKINnG7CohEpVsufw5HN2SLsRqD3z3TKX2fQfxmiyGzrdY8ipe666Z2kx7AX
	 pLM0RbEYfFEg07PXuIPuzK8sSLSNt59aavFvwr9imSTicrxHmtLeXNrzMOFH+ZBsWU
	 Hu3KTTy/R2rwGMB84UY/K//WSken+IHn2ErDCUXcM+H6hK7GTYbJogNLkYkELZyNNr
	 IZylyf/SNLcJhKYP8/d57a7vI8xK9+i/bw32iTl7Eyp4ouDhY6cPOciQI0sSMpty20
	 +ehtW1lQWCMUA==
From: netdev-bot+sinfo@kernel.org
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: shshaikh@marvell.com, manishc@marvell.com, gr-linux-nic-dev@marvell.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, himanshu.madhani@qlogic.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net] qlcnic: Fix potential interrupt table leak on setup failure
Date: Fri, 04 Dec 2026 13:07:19 +0000
Message-ID: <179638963962.3305.15427604240882223802@kernel.org>
In-Reply-To: <20261204130344.2418717-1-liguangshuo@mail.sdu.edu.cn>
References: <20261204130344.2418717-1-liguangshuo@mail.sdu.edu.cn>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
