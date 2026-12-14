Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219210;
	b=p7KJV+OuM0C7mRxXbrpSbEOEDvQcBuENmnZCmf7kp4mrn2Rt/gxGh5BVCteyt1sNl22B
	 0pOQdoeXRqlNf5o3ApD4Jsc3SxkeiEVwLpIZpyz/AukgQ41ufXXp8nQNLDv0bUjx64mE3
	 A3MFzmUsTLFWivcWjKOlS+uR6/oYWiOA/bl5otJDvE7P0Zt5xfTTpkGukcgIWCJQluNAO
	 eyk0ML2jkeOLOT1Ahka4umpk69gmFWDkhDu2Yw8EG+jrnLJ4GXyM5yWqJSmssgdqY1HPQ
	 nQYf9XqbCVl8tuTfHAo/F99OIRoNfQdX4uYjYmwOT7iCWoe5P9tI+zvOAZz+VMPY1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=oZMg7F2g9HSI+wiX7YwLnhZiIhNWgqjnG7ZLJ136om2c6/LEKRtW2HAC9mBM7IYZj3JM
	 yi/S3cjIhi+09+o/WcF3mjljfiXBH3pwwoZ6HmjVZm0JRGsX62fp2Q5LL9lrtESFv8GkT
	 RPiCRGXh8ysmehxgX6W1WlPhyOgZUhboWlE9yAy2gVfERb/2X+2r9VbjhAAR3L3JS50O4
	 qfWWSRPKiLkI0gYXYlLt2b2FyL2eAX7CKjdiedAtVgm348mXmymAjIEw/PbSwYOsd06fA
	 liSdMwtQ8LG22LFANVk8xR3lU/gYso2SqspHpeNZI+0IxcbKqxtjwGwtHCxCgwj/Jfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZa1+zt5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD78606A31D;
	Mon, 14 Dec 2026 03:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZa1+zt5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DF0B1F00936;
	Mon, 14 Dec 2026 03:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219210;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZZa1+zt5534C86dEY5VZpmveBU/xWN8ecsEN+tnF2dlOP15pBUz0bcxluGHYA0q1S
	 ckbw+rs5wxiScm+rqE4EsO3gvJPJJY23duYOSmYdKQrlSBLO0M+vI4+ehm0wOvnUf4
	 4pQqk8n/GHJwyWzaT5iDBloSQ9q/y0ISHqKPgrf89lT4AvF5J4TkAcyqTdfPEreETq
	 kFyF3dDk2eOq1aN0xm8/ZDrfQBQW6ed8h91eMIFct8QfYAInJjJuGXFMFoRX+5ZegG
	 rEzmsrrQJYdsEIuwhasvLCSdRmIbcgupa5efWBASSZhNM0CeZif9DGSy7fCnC3/Plb
	 Hrjs5ZnQRBfnA==
From: netdev-bot+sinfo@kernel.org
To: lite luna <NicoleBarnes6102@outlook.com>
Cc: "olteanv@gmail.com" <olteanv@gmail.com>,
 "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: 
 Re: [PATCH net] lib: packing: fix buffer underflow in calculate_box_addr()
Date: Mon, 14 Dec 2026 03:33:29 +0000
Message-ID: <179721920966.3294.14638439074189553106@kernel.org>
In-Reply-To: =?utf-8?q?=3CDM5PR20MB21340A3FCEB78116EFA7341CD2502=40DM5PR20MB?=
 =?utf-8?q?2134=2Enamprd20=2Eprod=2Eoutlook=2Ecom=3E?=
References: =?utf-8?q?=3CDM5PR20MB21340A3FCEB78116EFA7341CD2502=40DM5PR20MB2?=
 =?utf-8?q?134=2Enamprd20=2Eprod=2Eoutlook=2Ecom=3E?=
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
