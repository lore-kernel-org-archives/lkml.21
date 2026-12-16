Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417797;
	b=OuZsxD7glmYNI5tc1n11hAnRX65YKD8yn50vHdDa5Z9vcBzI+HUb/RexrTZJdXcUGv5Z
	 gK7I5txGtjEP7YvytayZikIbT4O4Wq9QCex1Pp8aubCMwyo8YelywcFow/U0ecbcP4WAg
	 XwAbVGVcB27Dvk4LcpCiXxYHsQpz8bVMNqRCBqVlBPQO1odeH7pUh7WmCrbPgVlLjZBou
	 3S1MAHR7xb08sVnne8iR0gOvqc+2TXlN0ivMiVyv6e6x45CzSzJpsDrWk1EZT+HExioqa
	 MVu20IyR6aW35AX/3LLiU86rx5F/hHw1Q9VcP4MLCucRM2u5P60MWXSNXCf2rD0nHCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417797;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=YQ+vRE73VZjFSfb66KtzuTi/jHU7XiLVrvta4pQ2lI0=;
	b=CcmPhQfXBLAxd6Z4Cd3LehKXP8igVT7SfoklAusssWUsaOcZwUAWF3hsYpS8j4p6elNx
	 VC4yvr7nrMrRr7mEZbJE5BeokmjLsyA3auxBPeA4GS827gTbQs3pnVZKknCphjs93tLEF
	 uETkyhQfqdxO9876zYcMCRJ7fA2QBNXn8WivEMDlCIRcXqBqMs3NZxIMmVl+AWtX4XuMj
	 p6CUZB47y+fikUCkSXPbCZmwkrmbpzDRgoyM9ygFdmVYLt0AeFUi55IJo6OPutexv1yCG
	 m8tpf82JFlFalwNKNfYfDaqHVO4xZyQ8snnMTwLjp+jQ3gWEuOjuje9CaiK2COQkN+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ftIEIw2E;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF19606A324;
	Wed, 16 Dec 2026 10:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=ftIEIw2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=YQ+vRE73VZjFSfb66KtzuTi/jHU7XiLVrvta4pQ2lI0=;
	t=1797417796; x=1798627396; b=ftIEIw2EcIAlnSVyS7z+fk/NX3nuZ+dCWJ471eQ/lNhQVUy
	xGLUpLa4avqUPjytYne1AJdXtFhUHec+mpl35rsloIQVovc8ba3mc3NREMuHrjcQJ0jmFhqZqJAPR
	JjKxC7V94uH/ZB4aMYGQzH2qaFCKkS4LuPgqlyjcO27AF1iC1KKU3LtBVS9iaNgqzUyp1QweOK0z/
	bMK1EeVWy0VpFx8KoKe9Zt50ZwNYOrs7EXhrPP6ix2AioSIReUN9HPWlmEESOc7mXEUkUGuPPljAV
	3h/t5tBfCCI3xLLVXoEIJkOgQq16X9v9+11mjEDsY6lLcH0U9KAc2BhKJGLTPElw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdmTY-00000001mwG-3LaQ;
	Wed, 16 Dec 2026 11:43:13 +0100
Message-ID: <06f3c89779ba647d1d2f5e7c3a0e0c74b70a884a.camel@sipsolutions.net>
Subject: Re: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations
 by opt-in
From: Johannes Berg <johannes@sipsolutions.net>
To: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 11:43:09 +0100
In-Reply-To: <20261216052718.796129-2-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
	 <20261216052718.796129-2-hangtian.zhu@oss.qualcomm.com>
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

On Wed, 2026-12-16 at 13:27 +0800, Hangtian Zhu wrote:
> wiphy_verify_iface_combinations() unconditionally rejects combinations
> that advertise radar_detect_widths with num_different_channels > 1,
> even when a driver intentionally supports multi-channel operation
> involving DFS (for example, DFS + non-DFS AP). This blocks
> registration of such valid combinations.
>=20

You make that sound like it should be obviously ("valid combinations")
but I don't think it is.

Cf ETSI EN 301 893 V2.2.1:

4.2.6.2.4 In-service monitoring
4.2.6.2.4.1 Definition
In-service monitoring is the process by which an RLAN device monitors
each operating channel for the presence of
radar signals.
4.2.6.2.4.2 Limits
In-service monitoring shall be used to monitor each operating channel.
In-service monitoring shall start immediately after the RLAN device has
started transmissions on a channel.
During in-service monitoring, the RLAN device shall be capable of
detecting any of the radar test signals that fall
within the ranges given by table D.4 with a level above the radar
detection threshold defined in table D.2.
The RLAN device shall conform to the minimum detection probability
associated with a given radar test signal as
defined in table D.5.

johannes
