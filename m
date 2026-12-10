Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916204;
	b=sGkXr+YNz8zsR7rHc04U51KDkc8YCd5d5VPl+/ZIv7/VC/23bzBzvF9F+i0eqgcisihp
	 XG2MH0rBjwBoo38CJAMp6zZ5uciCj5HwCa2dDeEe0jmjUQfSi7DTgwPMpbGp1/hJwqhGH
	 DI9uhX+K7dgJL61PSkCu2LJMEsZ5wrTZDZScDB7918yhepUpQmiJbUrXbgXX+xMTVkhU7
	 vRG2qwo3bthAE/pfKb32DBsFIiQ6pEqZpt0zo6/YCrRm4waQ5R/nUq4cCvdgtuXIfmCXW
	 HjWgS4WYEy/HLxFOe+afT2kVbE8bcGj3+LLRTP92l0fylaYFubLWFx62cWaVBF3L0Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=aO0Fb5yUeqkNo1ZKbXA3wQCT0ugXD+Nb6ZHONFV+s9YZ/JeIJsQNVRrxChCeh1YNRCmv
	 5F/HXN1/HNlegfYvuZfVc0271xgxZM7DMWpAFqLWJp5BJ8VirRxWspimwcJsaugucbc6S
	 3wLZ9dTKvybuqoBfh141fEEEU57N2fQhkxyo8W51ZctsW5UH2XVmBqGQBFRudhN6hQ1wC
	 gjy4Xya+TVXUMQR6GepOK3YrQ4sYUP7HaP6Rjp4A8PzMasxWjrzUBJinemzX7W/IUw1U0
	 3DOrbtzxo6YB5z7S/yjHL3S+XhMTpXrj357SwyE3H56XUlvuoHDHyKKjl+4QmGmvGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgxZNNg3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF48606A31D;
	Thu, 10 Dec 2026 15:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgxZNNg3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9A61F0092B;
	Thu, 10 Dec 2026 15:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916204;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hgxZNNg3kdhL0loWMBStdAyLOqspUEo2oegXL+FxxuVf/oD2FvsE2bhu/ArMwJw2W
	 DeNV0tKA/fKz81lqNBGwRieeE9kwMVX+HFvm9mchM1aT2WoTpIND0n2bKRUsRPv+17
	 tUHPw7a216tBZ4nbHNvkJ8dDKWflTTaOihy2S/B7PHuu8sgiX85lVb+KHGdqRw6NLN
	 uWwTNTJTHp9TaSRYlh0AIBjaC88KTDkY4VxeKONOWsot7iVIoArImJ1qBkc4RDnCU2
	 hfhE2AjdzDAL3RPXFjhCFI/FYeh6R+oVy15vqRUpM7nDXx6LmW7kxNCONBNzHze0el
	 TMT0UPJo9Q7ng==
From: netdev-bot+sinfo@kernel.org
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alice.michael@intel.com,
 piotr.marczak@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net] i40e: Fix potential VSI array leak during recovery setup
Date: Thu, 10 Dec 2026 15:23:23 +0000
Message-ID: <179691620306.3307.8227071228187050775@kernel.org>
In-Reply-To: <20261210151730.429354-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210151730.429354-1-liguangshuo@mail.sdu.edu.cn>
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
