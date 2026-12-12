Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072256;
	b=vUWbHiPCb7RdJ6Cx6Hi2GvwOpm7azj5RS+4ngd+Dc3CulzbocDxiAIRmGFIDdppbdF+2
	 gFJ7iGl/1A4UKWQT2FQpAGCwchy862QBPE/E6i1MqjLgrnbxHkSen8+CHiftLSRRkAP1l
	 cWgy40lRTs3QGGxA+QbZuV+8HTfKO8aMUUs8W1Bv83gMvuZJS8Mb5lpD5+YFbjyryLqxs
	 dDAWAkLmrWwjURAbBiz3r8iTgavAu4MOcB41xRWp9X8EqeenP0ldVHgo8EBJVv6g6GerR
	 /qvlDXB/Do0gtXJy10qvAYK8zuTvibfC0efw5lVvqDQtDtSB2OF0fElbnQ/Coa87dMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072256;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mlWpX54TwOlk86krsY4yGxMENUJQzgOUM0CFd2qg0rE=;
	b=hP/xdlw+AYonBSWHxg7wGhXoSIKRPixVMbUwm35Apw/f/AbXgI5QL7nTccFjV6KpM+8x
	 GOWC1rKvr2WV0/tSNu9iD2XHsXruNaGr0OnXFyLotwoH5LegVOqJk9UGnklyYVUTR/oAL
	 0Djo+l3fhWPuibDr8nisL1HTTwC6h2NMruAOh5hrLhYe75ExrxIaJzlAwqkbTcWHqlwTi
	 ZeTJtVyW51I0TngD7RHO4cpk09F8UYw6wVoUyx9FcrZf6ociY+hr2sVJkPGpELeg/4blm
	 Rc/qm5YdXue/8y9hWS31F1+nmFt3PVmkrbVE8G7dI+CpYlvpbZ9uopCQsI1kX6573ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b="LL/bO4VI";
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDE1606A327;
	Sat, 12 Dec 2026 10:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDE1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=LL/bO4VI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=mlWpX54TwOlk86krsY4yGxMENUJQzgOUM0CFd2qg0rE=; b=LL/bO4VIMNJw0ebcHWTHkcAz6+
	hugUP/ZBEFyl7Y43Y2vhWW7vf2TM5+rPjfGUVDqtC29igodDDweFaF6f/l57kGqqXTxophIvkIKhS
	hJrj+jNrPeZk1Cb8wEPnQubHtXm4vuxlQ8c+R+6XXdPWWOLniH99Zb2l/nHi9yCLILTU=;
Received: from p54a43f01.dip0.t-ipconnect.de ([84.164.63.1] helo=nf.local)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xcKa2-001jCP-1G;
	Sat, 12 Dec 2026 11:43:54 +0100
Message-ID: <022782f8-ba17-44cf-af91-40de9c970adb@nbd.name>
Date: Sat, 12 Dec 2026 11:43:53 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/10] wifi: mt76: mt7603: add MT7603U USB support
To: llamapersonaltv@gmail.com, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>, Matthias Brugger
 <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
References: <20261127-mt7603u-v1-0-369bee9846f8@gmail.com>
Content-Language: en-US
From: Felix Fietkau <nbd@nbd.name>
Autocrypt: addr=nbd@nbd.name; keydata=
 xsDiBEah5CcRBADIY7pu4LIv3jBlyQ/2u87iIZGe6f0f8pyB4UjzfJNXhJb8JylYYRzIOSxh
 ExKsdLCnJqsG1PY1mqTtoG8sONpwsHr2oJ4itjcGHfn5NJSUGTbtbbxLro13tHkGFCoCr4Z5
 Pv+XRgiANSpYlIigiMbOkide6wbggQK32tC20QxUIwCg4k6dtV/4kwEeiOUfErq00TVqIiEE
 AKcUi4taOuh/PQWx/Ujjl/P1LfJXqLKRPa8PwD4j2yjoc9l+7LptSxJThL9KSu6gtXQjcoR2
 vCK0OeYJhgO4kYMI78h1TSaxmtImEAnjFPYJYVsxrhay92jisYc7z5R/76AaELfF6RCjjGeP
 wdalulG+erWju710Bif7E1yjYVWeA/9Wd1lsOmx6uwwYgNqoFtcAunDaMKi9xVQW18FsUusM
 TdRvTZLBpoUAy+MajAL+R73TwLq3LnKpIcCwftyQXK5pEDKq57OhxJVv1Q8XkA9Dn1SBOjNB
 l25vJDFAT9ntp9THeDD2fv15yk4EKpWhu4H00/YX8KkhFsrtUs69+vZQwc0cRmVsaXggRmll
 dGthdSA8bmJkQG5iZC5uYW1lPsJgBBMRAgAgBQJGoeQnAhsjBgsJCAcDAgQVAggDBBYCAwEC
 HgECF4AACgkQ130UHQKnbvXsvgCgjsAIIOsY7xZ8VcSm7NABpi91yTMAniMMmH7FRenEAYMa
 VrwYTIThkTlQzsFNBEah5FQQCACMIep/hTzgPZ9HbCTKm9xN4bZX0JjrqjFem1Nxf3MBM5vN
 CYGBn8F4sGIzPmLhl4xFeq3k5irVg/YvxSDbQN6NJv8o+tP6zsMeWX2JjtV0P4aDIN1pK2/w
 VxcicArw0VYdv2ZCarccFBgH2a6GjswqlCqVM3gNIMI8ikzenKcso8YErGGiKYeMEZLwHaxE
 Y7mTPuOTrWL8uWWRL5mVjhZEVvDez6em/OYvzBwbkhImrryF29e3Po2cfY2n7EKjjr3/141K
 DHBBdgXlPNfDwROnA5ugjjEBjwkwBQqPpDA7AYPvpHh5vLbZnVGu5CwG7NAsrb2isRmjYoqk
 wu++3117AAMFB/9S0Sj7qFFQcD4laADVsabTpNNpaV4wAgVTRHKV/kC9luItzwDnUcsZUPdQ
 f3MueRJ3jIHU0UmRBG3uQftqbZJj3ikhnfvyLmkCNe+/hXhPu9sGvXyi2D4vszICvc1KL4RD
 aLSrOsROx22eZ26KqcW4ny7+va2FnvjsZgI8h4sDmaLzKczVRIiLITiMpLFEU/VoSv0m1F4B
 FtRgoiyjFzigWG0MsTdAN6FJzGh4mWWGIlE7o5JraNhnTd+yTUIPtw3ym6l8P+gbvfoZida0
 TspgwBWLnXQvP5EDvlZnNaKa/3oBes6z0QdaSOwZCRA3QSLHBwtgUsrT6RxRSweLrcabwkkE
 GBECAAkFAkah5FQCGwwACgkQ130UHQKnbvW2GgCeMncXpbbWNT2AtoAYICrKyX5R3iMAoMhw
 cL98efvrjdstUfTCP2pfetyN
In-Reply-To: <20261127-mt7603u-v1-0-369bee9846f8@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27.11.26 09:35, Murad Dadashev via B4 Relay wrote:
> This series adds support for MT7603U USB 2.0 dongles (0e8d:7603) to the
> mt7603 driver. It follows the layout of mt7615/mt7663u: the core code
> moves into a new mt7603-common module, and the PCIe/SoC glue and the
> new USB driver become separate modules on top of it.
> 
> Patches 1-7 prepare the shared code. Apart from the module split, the
> changes that affect MT7603E and MT76x8 are:
> 
> - patch 4 only passes the TSSI enable flag to the firmware when the
>    eFuse has a TSSI slope. The tested dongle sets the flag without any
>    TSSI calibration, and the firmware stops transmitting in AP mode
>    when TSSI is enabled.
> - patch 5 adds set_antenna with separate TX and RX masks. The tested
>    dongle loses about half of its two-stream frames on one TX chain;
>    "iw phy phyX set antenna 1 3" keeps both RX chains and uses one TX
>    stream.
> 
> Everything else that touches shared code only changes behaviour on
> non-MMIO buses: register access over USB sleeps, so WTBL updates that
> run in atomic context are deferred to work items, and PCIe-only setup
> is skipped.
> 
> Patch 8 adds the MT7603 queue mapping to mt76-usb, patch 9 adds the
> USB driver, and patch 10 adds AP mode, using an hrtimer computed from
> the TSF instead of the pre-TBTT interrupt to refill the hardware beacon
> and broadcast queues.
> 
> The device works with the existing mt7603_e2.bin firmware.
> 
> Tested on a 0e8d:7603 dongle on a Raspberry Pi 4, with the series
> backported to 6.18:
> - station mode with WPA2 on 2.4 GHz
> - AP mode with hostapd and WPA2, about 56 Mbit/s in each direction
>    with a single client at MCS 7
> 
> MT7603E and MT76x8 are build tested only, as I do not have that
> hardware.
> 
> Claude Code was used throughout development of this series, for parts
> of the code and changelogs, and for debugging. I reviewed the patches
> and tested them on real hardware as described above.
Please fix the following issues and resubmit:

- mt76/Makefile must use CONFIG_MT7603_COMMON.
- The TSSI check reads 0x076, a 5 GHz field. It may also disable TSSI on 
MT7603E and MT76x8.
- set_antenna: chainmask must follow tx_ant. mt76 uses it only for the 
TX power delta.
- AP power save on USB:
   - The deferred PS writes are not ordered against TX.
   - Filtered frames never return to psq, because USB RX always passes 
MT_RXQ_MAIN.
- Work items must synchronise with teardown:
   - pre_tbtt_work uses vif and wcid across sleeping I/O.
   - rate_list leaks at disconnect.
- mt7603u_tx_prepare_skb(): release the pktid on the pad error path.

Thanks,

- Felix
