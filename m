Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916214;
	b=pSoN3bEKI0X+BCRzkcv7lua01u2If/dwPGjqfj1TRWiGX1Bi1VB759NORyFGNqSvO1x/
	 +ynUf0OlXymDyUAJE8Kq2m32o5dGQI/8uIPBc7X2OWeBA8iH5bD0gRvkRP7IA9IIm548h
	 1qKeAvE6sgZSeLeM81KQ+BRuc8g/hBZ2rR2DcYpNilRGGOeMVWVVdRBfoS51lLjNaapCj
	 FWUHfZ7FWuY/0+6jX3GxgB25ElPSe7durX7DFYwO875ynQZHvVXInu6/J09JM2KtZLu7g
	 CX3Lcq4yuHwmds6KrOuQLp7OkJpsYNvOe5n0XMKaiBhXkN5EUNauoFBWQUrX1KqlrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=BuHWwpBwNSRU9qWKNkkTRsUq7N0jDZXcYdrHge4SXmHUs5Hrep/AhIyPsOpLepvfrhYC
	 RsfVovOD39xUB6uKn2+2nnysQNlO0byTUONdyB48olqJTcjN8c2o6+H62kdfSxZdFt9Uc
	 fl54qRThB8J0qJn79BoTu8SwtuZssRYAC0k6VKQU6HS6cAgQNHij5TxG8gTJykYKLR26x
	 FIQ32rx0gsgWSD92pk0bR6jcW5jbrvBogIFWeXIVyJLNHfMISOcTZuuKJnqJPWOZj61n2
	 2pOKD9RVpwWzzSrUPyk8gAaZ6VvsC2R+A/st1xIlnhnHcDcVb1qUYCX4uYAsKKM5e3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmGpDVOk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD362606A325;
	Thu, 10 Dec 2026 15:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmGpDVOk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40611F0092B;
	Thu, 10 Dec 2026 15:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916214;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OmGpDVOkiTgGsQr8W6f8YtFn/+TBTIObrrKRX6CgXGxDrjEsAp3caAKc1e1CEyJGA
	 fh4VSE7zK/oxm2FSO3dGNRYBJ14ZD6tiUsCAaBbgNpRqe1ArNxsKXXmRyLEClLfZtQ
	 wEsI3JGDYUAhh+cdOy4Br4qYlaj1uXKfWFJdXhAA8b4B94Zam6VRAfzX2p41KwSo8h
	 czr+/S6t1S985yAgQFDcPuTCFqoRBKlaDPIKCP7SaMMm+adRG4MgzLa6lbfijmZww9
	 eh4qVEm7i/rj2x63WVdFs9GshbJWC4E+/38h19//wQ3ftEGZ6az8yC/EMcHvOMvJ4X
	 B5bCRdSGW+fvQ==
From: netdev-bot+sinfo@kernel.org
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: sgoutham@marvell.com, rkannoth@marvell.com, gakula@marvell.com,
 sbhatta@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, jerinj@marvell.com,
 george.cherian@marvell.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: octeontx2-af: Fix potential NULL access during
 reporter cleanup
Date: Thu, 10 Dec 2026 15:23:33 +0000
Message-ID: <179691621335.3307.1394058022378807545@kernel.org>
In-Reply-To: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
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
