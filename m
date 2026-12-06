Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568196;
	b=SI5Lnmxt5Pv+OD/jF079mwHo20XhMayedM/fokoBNUPcl/8HhQy5ARsW4OXlWWUdGJ0l
	 yWqW970A+jWq+I90R9jx/XxPy32oQ+6d7vAdoMtw2zbN82vYogJCFq0cWN4gN3NtnjGZ5
	 Tun4tK0h+vJbTbVgGhA+zVyOygGFU/7IYbz4SMUUnyy27nRs4DGpkrQAocCsV0ztwRcG9
	 ZK8OXbr6Y0813ZBePosItIsLiiOU87KVm49vjndwt8lGFJ+bxu7BFY3BK/7t5iSnkf7E7
	 L4j2UFPKmAVppmWCd1bKUOEpphWyX+bCrWeVrz7t5211jbfjf0qT861/+dpWC1KWfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=ssJ/uPBf0OJ/iHQtVYpAcSAMbqhVIADYxEg9vcziDl1hX3/dAuWFMAElkcSlkbK4tuUR
	 /TPtbJqqGdYXGTypOuJOZdYmdH0iqoe/Qpgsf1Whvsi8epjvRoF2sTspc+babHuxYHDKN
	 Fp10a/Ciit8ljmMmk9/vnJO4qZTHKdum64pEaFkFh3a/D34LtL4Z8EdcLnkSaPOlnY8m8
	 vpearwbcnsJXo+djwcYmFu0O6TGlPTBYjjuVxrP429lVE0HpsBZ0sdwQOJkzPUM4MRG0C
	 qpQGH/W1IHXJSGHrR6eFnWydKFLMMAz1QhkCmqbJid+L7zrHpZSmQI8/44QCj2xYW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgxwslpI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64868606A32F;
	Sun,  6 Dec 2026 14:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgxwslpI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E88B1F0092B;
	Sun,  6 Dec 2026 14:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796568196;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NgxwslpIctB3bqbhCSSBuroobyLrW0lSvbaohTLRa8rg3tzMVNSdctTxYJiQChIdY
	 2QwY0k6dGpZLXB0AOLwx8e0MlVlhCtl0RQREbM+w3I+JOaDIkYDS1dBtU6c9xC7aW5
	 ivb0oaUPA+w6JQ/zJ3tPfnYJwMsngvIIyKLWGTu806bW6Ui5sIVnWnTMnt1VMEJPVu
	 h7v+nwVkIbC217WhaRu3NyONIHiwGHH9JkkGnI5RyPOTGLuceLqUE4v9qeFYGqKq4C
	 bVip8a/d7LKDDRyt0PG8zXBKOXmfkaUKlf0QoyEwHs99HjDr20cARQbF3kFlN88ffE
	 Msh296xytcD6A==
From: netdev-bot+sinfo@kernel.org
To: pavankumaryalagada@gmail.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com, kohei@enjuk.jp,
 aleksandr.loktionov@intel.com
Subject: 
 Re: [PATCH iwl-next v5] e100: prevent shift-out-of-bounds in EEPROM access
Date: Sun, 06 Dec 2026 14:43:14 +0000
Message-ID: <179656819488.3307.399799721157617185@kernel.org>
In-Reply-To: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
References: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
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
