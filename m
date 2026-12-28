Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452964;
	b=qxvxLOpRKr+XGbar0m0liWDMCkMz4lwA/yoPU4VeKlZ09GpuZqYBAp+8tqaHEHhPMD+H
	 O0l43Xi7HhkKDcb/Wf0d3wDy2XOW33KTR3+UhUTnL/ws2lANnFHjLNkQbBgWGTyWKsPqt
	 TLdyuVayFxaevs3GblbueEfurVi+80xK3khQ2NWQe7ot/WOjJ3RLJXoYpXN5DEijew0tv
	 eoE9O6KLx4d0LC9itC/hSkObGKcpa6gMWPaO+JaFc70ixx4zQAUCK3+0rOD2MbL6N4wBE
	 GwhYWSEuzkD9Iih7Tip34kgEVW4p5F5GutVf3ZTWhvs7ImC9TCgcsLv20ygaEeQFIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452964;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=YnjIHvptVCBELo4iO3wZ7fSI23ZROPzTneW/lc51vQQ=;
	b=P3s1eVwL6uPz0dpO4lDsFh3Wg50pJURBBBGo91WOsElPCW7wPZZ1vHnVNyP0+DllK0dF
	 f6tCosfv4Y5cwOuDx8Vzr8rVWqg+gRnzW0wNC5W2m35C0QQRmHhP6S9xwLajGKi2msEwY
	 RPHC9HWTHcP4rRkFOlmissR36BRWfYrQwEp7jDpSgWSV7HAw+CWn4mIY9f6WZ1apajlEF
	 TOtnR/F0KfTsFS8/uCpf0C0G8q4kllC5yHZXO2BZ27CVJgUXDT4KWPkeGId2oafxbwzo8
	 M9h9rO2eAVedHFQv2kdOJfM94cfxYwe8OLiRIEjwSDylU7yWUAwNGpMc+4pg1j0iSCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Zh0ZO1gt;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7711606A684;
	Mon, 28 Dec 2026 10:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Zh0ZO1gt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=YnjIHvptVCBELo4iO3wZ7fSI23ZROPzTneW/lc51vQQ=;
	t=1798452963; x=1799662563; b=Zh0ZO1gtyx+PtttovT3DwIQ9/FQxSMOiOz1BAchRFkeOP0X
	q0sb1Ypn9n+gHSjSKZ4BKIh2abt+k4kkIc8OIQ+0huWaPwM2MNqEktpgmABzIOLW06hix0PPPK31i
	ETxGVGthtfCrmDz9kR7lSFkNKqbYy2R4jzZLznjPSlVjP1aDOll3WJl8Me8d/748skmjOxr//L986
	libOAUCYCPwVx71WHOUh0/oiePiJCcOyiEQ5iYOzDjuL75hO/aOGiV27HcRvVi+CqkwY7i5wOm7Id
	ZWdypFilkXUhsOAub2oPaAozyWg3y+Pu5e3Kq6Fx4I4VNlPciy6e2h+TeB9yVJiA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xi7lh-00000009KVU-3paS;
	Mon, 28 Dec 2026 11:15:54 +0100
Message-ID: <24f93fe6bdc50bcdc901afe9f014d6dddad22621.camel@sipsolutions.net>
Subject: Re: [PATCH v2 1/7] wifi: cfg80211: gate DFS multi-channel
 combinations by opt-in
From: Johannes Berg <johannes@sipsolutions.net>
To: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 11:15:52 +0100
In-Reply-To: <20261223070339.2177493-2-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
	 <20261223070339.2177493-2-hangtian.zhu@oss.qualcomm.com>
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

On Wed, 2026-12-23 at 15:03 +0800, Hangtian Zhu wrote:
> wiphy_verify_iface_combinations() unconditionally rejects combinations
> that advertise radar_detect_widths with num_different_channels > 1,
> even when a driver intentionally supports multi-channel operation
> involving DFS (for example, DFS + non-DFS AP).

I don't understand how it *can* support this?

I _think_ you probably want to tell a story here about multi-radio
wiphy, or so, but ... then you need to have that story and also put it
into the code.

johannes
