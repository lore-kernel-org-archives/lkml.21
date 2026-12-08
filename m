Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767046;
	b=YKB78JziyisXc9agxJv7AUMyEx53EHqEV2nyXCyrIrcegpAs/fMHoCPrLejR4bWKOVGJ
	 99pm8jEawYUP0HIU/TTVwdUjuVizBRHwSlj+t+dTUux0+FY6BWM2RLjSSXcEizdZc2zRo
	 wTSTREg/LXiFDgL/4C92eM7ufMpIumeecGHDy1ProX8rdDKBdHGTKQAlKVsGsf+i7967Z
	 EtLrdTWLi98usCkDwDaQf9rGRIzXxX7tyBigY1f4RYJfTgNlN64/jflxARwBBR6fWrMtr
	 v/vQnE73ryzbzleYhhOlaVZttQmnZD/lUkH+XJnc1lqjfIxuhOOvPzz2JMZr23WcPGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767046;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HCnZnTyojW1F8Afxt9+8yhz7USzTA3uaawVnjoRBqZI=;
	b=RJ9B1IWmgDDiJAaXSSGWsgrha8xPKiKbobga04EODD4Ev22ZvXuZLfn/4O9WDqe6ypYt
	 I7ZHeRrYjpbmO6NzxZkbEMVJE8WVcSsYFVS/5JcMBqCZFNkmOxCids3RKzZFnMX4ZVu1o
	 SKSS1jGvTdcD9aFlbxoqgK+Upma0q2UxGopKZrEoIGPe3z4Frfq82TDjOJsPdde+XxQXq
	 cvHB1WabPol2yXIDCYhB/Qlxr2UKtQUdHcVVFaFbIdzKdvgpC39f/fQxjQ8a889U//SDu
	 7R8GBmIes2LRVbPB6LL8wzroLX4iWtWXOCfRNtcAhBniRqWojIbCvjIV7iMMmmvk3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dawidwrobel.com;
	spf=pass smtp.mailfrom=dawidwrobel.com;
	dkim=pass header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=i7aCrHru;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B850606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B850606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=i7aCrHru
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1796767037; x=1797026237;
	bh=HCnZnTyojW1F8Afxt9+8yhz7USzTA3uaawVnjoRBqZI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=i7aCrHruadqKWu5JuepLcWvSB3OmaB4W6bn5Ha9jvbEZACHfsEWfvSb2l4Q+8b+GQ
	 OjMOPYaQMX8GRFnXbeWl0ehlElZ6t6vMq5YCKlI0xjmnNuzmpXhcjyOojHRKsVkQb+
	 YZJqCEQUc1N7WHBRCIyA9utC1vfuLCfxDIQDHx6G4mSYZP0W9fdFhSzCD3GvZmPkpp
	 jd6ekpc2pxVZBv+8+STKd7K8OBd6YKqdi9KW8pPU2ZMO+B79m9/G8iN1GHqS9/wznS
	 pq3QiFkWXareW+cyTLZLRBI9+Ne+/m8YPZcdySmfGBFKOfOp13oy0n44AkJbPQFMJQ
	 XbIZDeuQx2BSQ==
Date: Tue, 08 Dec 2026 21:57:12 +0000
To: Andre Eikmeyer <dev@deq.rocks>, arend.vanspriel@broadcom.com
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, brcm80211-dev-list.pdl@broadcom.com, linux-kernel@vger.kernel.org, Sasha Finkelstein <k@chaosmail.tech>, Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Aditya Garg <aditya.garg@linux.dev>
Subject: Re: [PATCH wireless-next v4 0/6] wifi: brcmfmac: AWDL for AirDrop on Apple T2 Macs
Message-ID: <2b3824f9-94b2-4c1b-b99e-a368b274a5aa@dawidwrobel.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: f1c65ba8e4996cf86064d632e13babcc60ec1422
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 8.12.2026 13:28, Andre Eikmeyer wrote:
> This series adds AWDL support to brcmfmac, so Linux on the Apple T2 Macs
> can send and receive files over AirDrop with Apple and latest Google or
> Samsung devices.

Hi Andre,

I tested your v4 on my MacBook Air (M1, 2020; MacBookAir10,1) with the
BCM4378/3, firmware 18.20.383.15.7.8.150 (FWID 01-b37727a5), built on
top of the Fedora Asahi 7.3.4 kernel. Apart from benign context
conflicts with the Asahi brcmfmac, the series applied unchanged. With
t2-drop, sending to and receiving from an iPhone both work, with WiFi on
5 GHz.

However, it's not without issues: only the first AWDL_START after
loading brcmfmac works. After AWDL_STOP, every later start fails because
the firmware answers slot_bss with BCME_ERROR, also for the second
slot_bss after "awdl 1" when the first failure is ignored. Consecutive
retries do not recover and only a rmmod/modprobe cycle does. I also
tried setting awdl_config to 0 before interface_remove, to no avail.
Lastly, tried adding BCM4378 to AWDL_NO_SDB as well, but with that it
fails to start at all.

I don't know whether this is specific to the BCM4378 or to this
particular firmware, which is *intentionally* not the latest, to say the
least, as Asahi uses a 2023-05-13 firmware from macOS 13.5 restore
image.

However, from what I found, on macOS awdl0 stays for the whole boot,
"ifconfig awdl0 down" only takes it down. If that's true, keeping the
firmware interface across STOP and START might avoid this issue
altogether?

Happy to test any fixes and offer a Tested-by if it works.


--=20
With Kind Regards,
Dawid Wrobel

