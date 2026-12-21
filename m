Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829796;
	b=rHlfQyVF0mrP7CRCbRpJ3fFQbnN3uN9DPdx/hbK0D5P8bc/5xskQMNeyFzJMUA0iM6xA
	 6+FHbEHSvf9dd07Y6s9+o0Hhvy0yHtTqXJ5VL/qAExSXxQLZ3RvmF8gcOwrxdxJjW7sea
	 wDn5iXasnBwXiLr+AqKjmULcm4Oo9svIrd5Rqke7EMB9ZoTbdu7+4sfdegJoc7nPBRRRo
	 GqEd4YGaim0qhjOHsUgoIP77MJ4+xHTbBqowvN0NhwV1ESNmXkkYjvE7VKtdAJ+L8/Kho
	 f2myak03giAp08ePR5GOS1HnaU2gVIyMkjtgpwgiZSNHV50p88mNRYVlTfXD65ZVqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=ez7YncSdLJApJw8xv4NYpjEkgZOEM3H94M8ddktuULLJEgpkbN0fcIVOMYPJLnlYPlWG
	 gIM9Lan7TEU4BMfeacN1TR6JvKWo3S5DsWQ5Id0rUgj9vazTPFPujwJCUl7V79ynQSsfN
	 HXPFQVw8FdAuQPlQJK5f8xkYNnYmbEyH6yzYyN9f5ERT35h2eoRuOAwxTZOLOKmQ9Fz6Q
	 F1fZusyWUPkhy4RA+JKJ1JSBTD2WKkcfEhsRUekmn2YR7VOhGCWn9dOC0IVHZSdGs8mgl
	 G+IMNQ5fNbD8aqOMtQbNE9mzPw+WZBZyphc1RNmRjjP7KsJsZmYhDlEYofFFfMHoVkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3wX3LiV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833EE606A332;
	Mon, 21 Dec 2026 05:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3wX3LiV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAAD1F000D9;
	Mon, 21 Dec 2026 05:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829796;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d3wX3LiVCcmPJ0+PvwzjuxqdVFNZWRDp92rqHm6H+ymKm5ERty1ai1t8tVooRTxoc
	 jfGWUKYMsZ9d8M5A1SVy/O+JFS2+4j/2luwj9+J6oDHPm49GGrYK813FWBSVLSb4Lw
	 5RLsm/6eaE5u8H601WZs9szbP/DlHc+tDNCyp3LfRYb9Eq5NiYi+2qZev161W/IuLB
	 0plPtY/MBGFd1JLQ7lhwtO7RzbJoU2VKoGAHtZMe4AXdW231MBbEidAPPsx50NRv13
	 jC9VkmuPYvXrnREoPi5miKaKINEzM8LispCFWs4m5FKv1TGhT4NLLMjUhc47f9szsZ
	 nGomGIPg/UlZw==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Francois Romieu <romieu@fr.zoreil.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: sis190: replace smp_rmb() with
 smp_mb__after_atomic() in sis190_start_xmit()
Date: Mon, 21 Dec 2026 05:09:55 +0000
Message-ID: <179782979555.382735.16230525747504869884@kernel.org>
In-Reply-To: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
References: <179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn>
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
