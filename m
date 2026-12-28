Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500203;
	b=J7nbl9C64dqK9mSnMUqyDns1DJS3KCm+eIUMDKOGtn1OtVUnscM4Ilo25gTqoxqydJ4v
	 vSgQXW8Vh9viqfoaxJunmfPHWW5LiMy8lzTTzsMQ6xOEMsQk702wfgU7RIMMJEDk8plkG
	 Ey7Qu87DKS6h3k2hJeEEaSOX1vG/4GPsm15G8Z8Kln/ECQ6yxGq3P2gRcGce/I+gzXP5L
	 o/APVk9MwwKhP9gmlhft73zk4vDfqMVDZyZI0dmEyS8Hvzn0hOpm4dr49PDHcKzmlmVKF
	 hfaf/CgFCov7hPdzD4PrNMlXlS7Jqj/O+skOMm8WCU2p2lpis3Umxkd2poIpd/qhOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500203;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=syxr3HN5vQHWCh9kPeXqSdB/dTRKBw7SPM0v+qz7+x0=;
	b=sQG7RwoN8gTFACTDXv/E7kgFzsh4yZi4us55P6FH6sOGJJB8BuNl9J4w+88fA9+RK4T8
	 M58CcaEfRR0/l46rQSb56/ECgFlHNx0rnxAKjMg6MvvTDgFenzznGhx0XeE8MM8N01LPG
	 5wLXEwXtk6xIv/O8S4zkgaZFiWa2i1TldWY4KF4mexUhD4dedDCKuSEFhw6+ipcZL9hFD
	 9TGgjoCYRg0UZQ9IGAQmAfoititmIcQ7tA1DzWggRrZlCAXJSueWIvQk1fsbv0EmIFW7e
	 zmX6Alh9wk1oZb/qUETgqehceWr4vSru6IvRzkGd9htJH/nShmepPfH/gKIWx2eVJpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=l3pRj4Wi;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3B5606A31F;
	Mon, 28 Dec 2026 23:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=l3pRj4Wi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=syxr3HN5vQHWCh9kPeXqSdB/dTRKBw7SPM0v+qz7+x0=;
	t=1798500202; x=1799709802; b=l3pRj4Wilhm1UjlQglQBGdOeFZijJsV2kaUdcUr5axQPdgH
	IKosMjgQo56AmP2WdNYRy6nYKl/r6uh0SAyrN7jV9IuGuQn29Vw2t7zuM4Z1E4J1CzE5FeoVwxeDU
	BXxdLb6t7FVCclIqOVv/GpkQAnDsy7IpXIHMsZ6bax1lJdCEyYtpTlCxeP/Ht2eQNrT4k39N3fa/l
	v/wDsUe0QyeBSGJli05Pfy2tJgCcJ63aoAwoE4a/4K3eptFo+s8pYBaVajjnG2U6SWjtSuB3R7TOF
	MC1gJIk99wEOHFYcFHl8w1qQM7x+WxoTyaEcY9X5+D1EDWECG5kwM08EJJAVzGMA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiK3c-0000000Fy7c-1iCa;
	Tue, 29 Dec 2026 00:23:15 +0100
Message-ID: <30e704d7315ff9d40c5287452044bdc0bfd04eca.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 03/19] wifi: nl80211: add ST sub-state
 STA flags for non-AP MLD
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:22:55 +0100
In-Reply-To: <20261202-smd-v5-3-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-3-1b020be65c7c@oss.qualcomm.com>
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

On Wed, 2026-12-02 at 15:57 +0530, Pooventhiran G wrote:
>=20
> +++ b/include/uapi/linux/nl80211.h
> @@ -418,6 +418,17 @@
>   *
>   * Userspace indicate that the non-AP MLD has negotiated SMD with the AP=
 MLD
>   * by setting %NL80211_ATTR_SMD in %NL80211_CMD_NEW_STATION.
> + *
> + * When a non-AP MLD undergoes ST, userspace can indicate the current st=
ate of
> + * ST at the current AP MLD and target AP MLD using the STA flags
> + * %NL80211_STA_FLAG_ST_PREPARED, %NL80211_STA_FLAG_ST_EXECUTING, and
> + * %NL80211_STA_FLAG_ST_DL_DRAIN.
> + *	%NL80211_STA_FLAG_ST_PREPARED can be set in %NL80211_CMD_NEW_STATION
> + *	on the target AP MLD while creating the station entry. Drivers must
> + *	keep these links in powersave at this point until successful
> + *	ST Execution.
> + *	%NL80211_STA_FLAG_ST_{EXECUTING,DL_DRAIN}, on the other hand, can be
> + *	set using %NL80211_CMD_SET_STATION on the current AP MLD.
>   */
>=20

what happened to the formatting here?
