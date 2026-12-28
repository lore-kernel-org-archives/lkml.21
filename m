Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499481;
	b=YzP7kguCUwthCigS7TjATUHz/vKFB6oq+iswajqFdfiYiJ3/usX6oHw4LyyQURdUQRiY
	 yxoJZRdPldnmInThaGDV8GWHUChCfapPOwt3iqQeUMQ6aNYgT4oxMU6NYjDsYeXMaKqkl
	 4kL7ohxeW4ENtrzv3vHnt9KLsSmsynaYbT7n3rKLNRB4HgIZR4aduv/Nbum6Cjaw8LsLm
	 atLVm9VE1E7sDNQvJeE8sk+WtV+4/zd3Xay78sMBkiWgKpYddRxmXXEmNHSmHIM3IKol5
	 AJeaVTJyCd50SIzqAEbcV6SvtwgaXFMJA+oCIfgHEe/E2UkGkytp9P80Xmf2Ttq/YdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499481;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=ZcVXC1BOG/lO+ba0LAsmOmjzSn6JwIr24nLSYbg9ICA=;
	b=y+dLHEPwvB2+efV69V050d7YqWYZiwZwPcTP7poWTRS+dC7qTcbFFb2DIXKOgog+KjnQ
	 r1FLik3tSnaNiaJIRAi8erZ5TCCVDBMf9grbpVTb6bMBV5s8Ukx0MtRVdHIab946wypup
	 80JFN0gBGdvv8nO/R9g+SADz2j/BJpQs7qoE08D/vkDxUQIBC0mPDYYPxBBD6Np9mZJ/M
	 KcyxgKiYSiNFfZ9Ey8cWGa/cxOExv8i1jLK709oE6x1PPYexbtpWrU4zoARLV3SIu7WbW
	 USlGMUeYOwhfIQA3/A80GgLxaLtw4PBS129FHyHQ0TW/H48ILeFQkU6lRJKwATCLD2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=YFPPRdPV;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60060606A31F;
	Mon, 28 Dec 2026 23:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=YFPPRdPV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=ZcVXC1BOG/lO+ba0LAsmOmjzSn6JwIr24nLSYbg9ICA=;
	t=1798499481; x=1799709081; b=YFPPRdPV9OZAoXcNbFCc4gUaXkk2/XKJdqtVdG/brOtyOqU
	d/SHCcSFlPwwDXdIx/NyAif0dMqPm8a5OwHXeAiU0j/1+FxUPpXELQDRncjKcihFDDVRS+5vxx97u
	OQekmn2CLGVySwfN0+0ydCsO2NESlEMa3tegx5Pg3T2Dx/bo1/d8e0gTQvG0BRpSlvVuGzXV6gY2I
	/Hh+K3c+HBbZLv2GqIOtg+LPaOpashO3LMqPNBKIWLUkPNfIZtAaojn10yUShz196ulhdzT38BjoV
	TSuT7+lWScwgUX/hC2koTZKQYHDEXsZR4n59zn70wWvEqbuFjzWKzU3RbywqYwvg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiJs5-0000000Ft6C-3XX7;
	Tue, 29 Dec 2026 00:11:18 +0100
Message-ID: <f78c482daf701625157249c47859ffdf2b3c778e.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 11/19] wifi: nl80211/cfg80211: define
 API to notify ST Drain completion
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:11:16 +0100
In-Reply-To: <20261202-smd-v5-11-1b020be65c7c@oss.qualcomm.com> (sfid-20261202_112931_498423_FD8F04BE)
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-11-1b020be65c7c@oss.qualcomm.com>
	 (sfid-20261202_112931_498423_FD8F04BE)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Wed, 2026-12-02 at 15:58 +0530, Pooventhiran G wrote:
> =20
> +/*
> + * cfg80211_notify_st_drain_completion - notify userspace about downlink=
 drain
> + *	early termination.
> + * @wdev: wireless device corresponding to the AP MLD
> + * @sta_addr: non-AP MLD address for which DL draining is being terminat=
ed
> + */
> +void cfg80211_notify_st_drain_completion(struct wireless_dev *wdev,
> +					 const u8 *sta_addr);

missing kernel-doc tag.
