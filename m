Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259931;
	b=O1xI4e+D5TRc+jOiUT/C/sfFRP9CU0xTwxuYXB81JbgEd6A32/fieJlCRB/5uhqzzY4b
	 Ru1VOZzJYNCuJdMDgAKxCfJICs0ouN9XsdW6q2Ot3wp8vRdcnumWI5y2idVA/5u4wEahV
	 i1Dezb5DsVoeVC5a+c13QmkYu6yk1BwM9uLkd9Zf3Aa3pLnvRapK/wM8Ppj14ssG1MDs9
	 YsntG2+t2iLANrDkcFs2J+y3oUM0g1C/nIy4LVfjTYSdybfEtAQ9U/bUq2sx4gbQ9J4ra
	 gZq6ZyMLS4GCwR91ASUASimXTAW5YqNGRVBJ6E5MzdIu06BqLDXumaQOKT026kfhyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=dTKn52Hg394Cz2TiQVDuwwYnz5Of4ABIEfGkpLZWQTiufcIohDynqc22XhDITlvUwj75
	 fuP7UtKHh6XVvcjhn+W6t35saV5eqsBKwl+esA47pJ5fTuk5f0NSKFs56lLKULZ8l6O3S
	 QIPGNibDUmuQXoNpxtN9vqXDAGn8B24ZlZBZ/Llial9CpKplq3bD0IH8uk9hji7siPqQD
	 TaIGfB37A9PeyHV1+1PBjeSb1s0Q2/6TvEqKyYya98TKtff72iXzkC7t625b56Ld7fK/F
	 48GwnByH6IAo+OWNd1+ThtUP4WcG6wGFYm+4GWI3LXOxWvCbV+T2wFCsspkUYNv/dbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdkMoLmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E13606A32F;
	Mon, 14 Dec 2026 14:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdkMoLmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B9A1F00936;
	Mon, 14 Dec 2026 14:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259931;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MdkMoLmjK8LPR4Ct+nmOa607z/nFJfbHbWl2fbf4gCjQzJEiGBgANXrlDUV/wISrG
	 MQ0NJfOnrYbWsuCASSUhPATnwZI2qLsJs4zf7NdDpYjPrwM6PVB1sTC0yr+ov7ZSNh
	 0CKD7sruC8HqihsDtwFRv+1Q3DXZHUV+Xkcx5dJafr3kU5x2PtpLuqgklKRTdERqqU
	 8PVQ0fQsvlstKR8nDpCBcbm1uFkuhU7HogSbqALZ2WoQwKrvzk8atK0GNp/3nNnXKf
	 AohQnxPGI22aQcllhhyAmsUyeLT5WmihvI4HBxbCRCdygIsnjG12KLLnQtm0Zlljif
	 JQ4Nio8OLg1vg==
From: netdev-bot+sinfo@kernel.org
To: Srinivas Neeli <srinivas.neeli@amd.com>
Cc: radhey.shyam.pandey@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com,
 horms@kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 git@amd.com
Subject: Re: [PATCH net-next v3] net: xilinx: axienet: Derive RX frame length
 from residue in dmaengine path
Date: Mon, 14 Dec 2026 14:52:10 +0000
Message-ID: <179725993010.3294.10975552717332215223@kernel.org>
In-Reply-To: <20261214144754.501532-1-srinivas.neeli@amd.com>
References: <20261214144754.501532-1-srinivas.neeli@amd.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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
