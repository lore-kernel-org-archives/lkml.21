Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140630;
	b=qmBIq61auUVNNj19oQhlqrAgntDQqxyXLc/jF0sTKe6jNFInMp9PgsoH8sW+MwTU08Hq
	 X1FLM1AN51q7CUegRHQQlVnsB3kLFRB/gR/i8MLPhNlOCLTNn8bG6TtXVUYmG4VtR4A1z
	 qC/zOy9ENzbOvuQ5wM2O1+4Ev3AMwUf/xwtZxsOfNyhfIi0FhtEbfwAei6X0hkJXYMC/9
	 x2J3fOgJZHw+ta/iTVoMnhURSUY9kgwBbxjEnTrPIF4l9z4Ekt5vSZ75TIag5wl/HurgL
	 aKk5UNulgmUzeKAE5cmyJ4dajLUjfV8O7VGslhwFR3Ip6izmu6xa/tGeu7GnHVGOr/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140630;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=2xxi8luiCrAfOdRBcExjnwTuhtBu3JXjLEnr6IqhKJY=;
	b=Uv18s4AQiK+4o5G77lpT2zHS6smhMLgnvkQXNWjPhz0ICzape/GkhWCVOHHkmn1yjvfo
	 qMpnVTxnHt92mrNq9q+0/5IBWHpHHAPloo+eZNddJnL+pQXzFpHxA5T5Hhm0XlbxoVK1+
	 MKNxgBu3Jc1tc3pLiHssrLO+uhKRdqPvMBZ+j151HpcMFbqwiuJH8VneY1YP30CHhpgnG
	 HYeCSvMJpYcxldlXtX6XnEDzxv3izuUEwpkmHAWMMtgFZCxWN/ohvTIJMxm6lWJNUYy72
	 1xrzvV2ohLQwzEHliR5JT65ax/O+ke+/o5H9GqYK31v3jYiLVxrfZLSv2rUXrYDUb9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=RYuw1bFG;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56513606A31A;
	Tue,  1 Dec 2026 15:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56513606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=RYuw1bFG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=2xxi8luiCrAfOdRBcExjnwTuhtBu3JXjLEnr6IqhKJY=; b=RYuw1b
	FGOswhoCKr6T5gJsdznfstwI3tfAowQvRo2GAYWO1Nv6F9s/r/m+BvO2fFVefI0BBMsZ77E4gdUiG
	R7yyza689/ldW6YOWVjW8SEwNDqZYeDqNLHnCC558XsJ4IlQNqJxMfYclwTuCYUVMGp+LiJ0LDinD
	VSX714zP6sIBrBgt0AqYC/dvVsq9r5ICpt/y4+KkyuKIa5s7c9OwDI721J4h/J0Ly4zEPllunI4nV
	Yu4k0kne8AzEHQgrUTYYaktyN7KdV/HffeSu8KIpY6NsNwaNYctn1AnUB8WVbS7EIxp4P9oUWaW0T
	TuF1hS/KZ8PAsWxPEYmCUf39TucQ==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xYQE6-000Pyh-2S;
	Tue, 01 Dec 2026 16:57:06 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xYQE6-000MFD-1J;
	Tue, 01 Dec 2026 16:57:06 +0100
Date: Tue, 01 Dec 2026 16:57:06 +0100
Message-ID: <20261201165706.Horde.tRjf3Meizqs8tPxFXLayOyl@mail.your-server.de>
From: martin@rfdeck.de
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, Luka
 Gejak <luka.gejak@linux.dev>, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 0/2] wifi: rtw88: honour rate, retries
 and bandwidth of injected frames
References: <20261130221610.Horde.eFHjZseA5_cEXfOmVYWbspd@mail.your-server.de>
 <qXLyqIih9VvrA-qaOl6f4MzV3V83wUjp-0OU3CmFAnCCSlS_xkyQdMikPjVKzTWF6xryglhmlvI3Sw9ifP6XECOMaK8LcQydwyin-OdiRT4=@proton.me>
 <524b527f0ee4499a8819e0f63849eebe@realtek.com>
 <LCJPoCMi1vGtMe6RVZ2q8Yx0LPEeI61iOYGX7ri_t0lvzkjnYcfv6z3vdoTFes8Iio306JO6q-GLGw9SfmjphjDt1Fxfu7TXjyzyxzIdh7Y=@proton.me>
In-Reply-To: <LCJPoCMi1vGtMe6RVZ2q8Yx0LPEeI61iOYGX7ri_t0lvzkjnYcfv6z3vdoTFes8Iio306JO6q-GLGw9SfmjphjDt1Fxfu7TXjyzyxzIdh7Y=@proton.me>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.6/28198/Tue Dec  1 07:26:42 2026)

Ahmet Zeren <niko3x@proton.me> wrote:
> Martin, if you have time, could you inject VHT MCS8 at 80 MHz with
> --retries 1 and see whether the first attempts arrive?

Done, with the same v3 modules (RTL8812AU, channel 36, 80 MHz, unicast
to an absent address, 50 frames per run, MT7921AU receiver):

- --retries 1: 71 frames for 47 of the 50 sequence numbers, at most 2
   copies each, 31 of them first attempts. --retries 2: at most 3
   copies. The retry limit is honoured exactly.
- This time a retry limit of 0 worked as well: without a retry count
   48 of 50 arrived, with --retries 0 20 of 50, and with NO_ACK 49 of
   50, all reported as NOACK_TRANSMITTED. So the zero from my last run
   did not repeat with the same modules and firmware, and I can't say
   what was different then.

To Ping-Ke's questions:
- RTL8812AU in station mode: it receives up to VHT MCS9 NSS2 at
   80 MHz. It sends 2SS only at low rates, the highest I saw was VHT
   MCS3 NSS2, and with fix_rate 0x3d-0x3f put nothing on the air.
- RTL8814AU as the injector (firmware 33.6.0, v3 modules): not a single
   frame reached the MT7921AU or the RTL8812AU, at any rate, including
   legacy 6 Mbit/s and HT MCS7, with or without retries, although the
   sender's monitor capture shows each frame with the requested rate.
   I haven't tried the RTL8814AU with the stock modules yet.

That also bears on Luka's question: the RTL8814AU's TX reports show
status 0x40 for all of these frames, which in the V1 report format is
retry drop if I read the code right, so v3 reports its NO_ACK frames
as NOACK_TRANSMITTED although no receiver saw them, even at 6 Mbit/s.

Martin

