Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350624;
	b=3JvJUQOj/qoRRAPdatkSfIPUCMlRIG9eneIpEPLmRkvs0iSejLAS2rnCUDH8AqlTkTV2
	 nQarPCJCFjT8EpMKtiYxpLXCGfwAd/UBI1zwOqNmTKgx+2FM/XOH+gvL7G0rlXsPCKfIO
	 vuEQAcXQ7BRmzn6yjRL/Bf7UWFOOTQP8ywawybDK8MWPB25Tg7NeiqP6vt1NJnCjOmKiV
	 QaVi7ETGoXtvwvCkIxJKOSm3xTgz5Z71ZVONTF+lrUG4soSlmHGBH5ylAutEo89vu47u1
	 rlmgYJRWwDCs8+87lTtnAPCbJnoQvJWMFZD3OHPVp5fTa/HsUYulD8oDSGy63yC87BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KsG83rPhUNU1RzTHZhqYLZeD6SLlREk8FpXSt20FFDo=;
	b=FS8TK/LQqF2zwrP110ToRexwUnichG7JZ4qV5PbVKESxI8fw0wnsvqPGbUkQhYi72BD4
	 sDQK+ZnHVe0wijSEYgy/sWkdveK7fL5uKmtwrk+PMh1Of3YtukDyU/hrVCOGjy5P0fKRU
	 JX6igtVrhZtary2o9uQMOgYkMJpce36BKqTkTjWVoT1hMZXIAcvj93oaqiEPWk1iFPGVP
	 00SsiAt+QiL8btTfqHtYFJJem1yN3KFXLFnw14bZlN9/o1u12PRkNBpgzKCKi2Fk8jM2y
	 CQouXKIDAY7JxmdK4Xhy7FNC8kxJ0x8BHzSDtOQK4VoHnwb2chc5MiZzF83IUHPpUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmrPY1e3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D22606A322;
	Fri,  4 Dec 2026 02:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmrPY1e3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1981F000C2;
	Fri,  4 Dec 2026 02:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350624;
	bh=KsG83rPhUNU1RzTHZhqYLZeD6SLlREk8FpXSt20FFDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dmrPY1e3gvQh//hbHR5ZkehQGPrXWu8mtwUXHwkQYOhhR+UNXCvQHhAINalTsltXd
	 wBxFR3LSYcnFml3+PHrwqMtkJK6J3IPq0nmsBRCCAEzdy4DnDqOqThhXaHYljvgkJd
	 GQ22vC74biAZhjhmUo5P8lwZvTM9FvpVyHby3lb/cD85RMllNXGNFwOcdklHBZ+JT3
	 rNfEUtAg44irAlcBLf6eVaelRBoPqtuqVl1Rb0ks6vZ5tbYDMcpNhbSGDq2KDjP1rT
	 Qcx09LO9bOtxsY5ugeW5pjREjD3ndZRcs94J6D9boItVfvYlvApwLttvrH0D8/qt5d
	 cxeLwST12y6vA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Miriam Rachel Korenblit <miriam.rachel.korenblit@intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the iwlwifi-next tree
Date: Thu,  3 Dec 2026 21:17:02 -0500
Message-ID: <20261204021702.2012800-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axGhb9oiaKhU9kui@sirena.org.uk>
References: <axGhb9oiaKhU9kui@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 05:05:51PM +0000, Mark Brown wrote:
> /tmp/next/build/drivers/net/wireless/intel/iwlwifi/mld/sta.c:918:24: error: unused variable 'vif' [-Werror,-Wunused-variable]
>   918 |         struct ieee80211_vif *vif = mld_sta->vif;
>       |                               ^~~
>
> Caused by commit
>
>    6ed3bee0066bb (wifi: mac80211: use sta->active_links in for_each_sta_active_link())

There is a fix for this on the list:

  https://lore.kernel.org/all/20261203133432.3922118-1-sashal@kernel.org/

6ed3bee0066bb only stopped passing 'vif' to the iterator. The variable
was still used by the iwl_mld_remove_ap_keys() call in the loop until
ebcebe390b9c ("wifi: iwlwifi: mld: request per-STA GTKs for the AP")
removed that, so the build breaks from ebcebe390b9c on.

-- 
Thanks,
Sasha
