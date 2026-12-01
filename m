Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157908;
	b=lp/tAkI3cB6+qR27st7DzJiudfvM8PU4OJf6B/WMJxLfkE2sqQT6Y/hvmPX//qP7/Rj5
	 93dQgzScm7PrkHLo7I7KHIurMKPvGkTwOWmP6mp21Zfe/An7u6rjXvvv2fxsK4EGvqF6I
	 DhXbxLfo6nLNmygH1vcLkzcOzNIYabpk5+QvSaru5OwrHt1e8MBOVq/tdAdRx+gVlCSah
	 f/5MLtre7ucIm+XmzlNNhs9Xb1JZxV0raSDiGAs5erIh+08j788kMV9ik1Nkp3Y86iHYF
	 Qu4L6+wFLFbrT2erwewlwN/sUawBj90O0FSEW9vK3Hra4l7FQt1YECjIxEhQnysrkWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157908;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vPuvgeJ1g0iM7B+NbJ5olHn8bawpqsWaGjpdIJyKA98=;
	b=VrDWacaiJS1lGeSMrqq4mMkDym5GNo0eCq1e3a3Sn9Qa9e2qMwXvupG9XeD6Qyt6vrWj
	 sY45cYDbk0NQ9fXukWzuOx4HJlcB6NXqq/8BiXSEiYzqRx+5M+ndeMCR0VQq94Vxiwbew
	 gjLLThGo7U8coPnNuA2E1seMQx5YpW+SCORmwQ0dVUuNe4m24ODleNml5rLrSVX4qtrn1
	 NDseNjuQ82DMDODM5om7Ib6/OanmJ27DoZnztVACKACi35aYRG9jp8GLNknVnmbiGPRNk
	 go8/LIKskFd238KUH2OJslSBA8pW/43/WJlSaqoihVgub0UhZtzprkdGXxPgtX7cwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=EGiVwNF2;
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B28F606A31A;
	Tue,  1 Dec 2026 20:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B28F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=EGiVwNF2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796157902; x=1796417102;
	bh=vPuvgeJ1g0iM7B+NbJ5olHn8bawpqsWaGjpdIJyKA98=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=EGiVwNF2prHgcK2MHTtEmdVFT2g2TCQj/GBIFQqWeI0A0s/7nVUWiCGmlnj22VsmC
	 MjQx+BItVhGTyK0fGvEgyNqPFKFFGQ2VfIs6kf9r1g4E9V7b9njkiVXBWqP1XtPZ7M
	 Cwnn14BxdG4MCTJWoZlOkqAFKsLQ5dLREmW0dOQwPY2L27FY5q7TNEyiCT4MoV62/g
	 10F6FTKXYP9W+VYznE+gJSV0c2Bq6UwHjCVYgUgUOfue0xQoaEJHKcVSdzR2Jif5UV
	 bqr8bT4WPK7Wif5zOLPjaYSlJ+2Blc9H8Nu0hi1T21B3UTPbNHphxjly6XE5A4iqDc
	 O2sAW8Jsbzcog==
Date: Tue, 01 Dec 2026 20:44:55 +0000
To: martin@rfdeck.de
From: Ahmet Zeren <niko3x@proton.me>
Cc: Luka Gejak <luka.gejak@linux.dev>, Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count and NO_ACK of injected frames
Message-ID: <-RKOZlishhO6gG57mhaFLSgPTjmn_0O7YttBfVOiUO97-bH5BXEztFwPYHGXXhJsSEMaPomUhd00yt_5eO2IRgkd0ama4DWb5dNo8DiW2oc=@proton.me>
In-Reply-To: <20261201200157.Horde.pys6lNB6v7JanBQ-2MHPLkc@mail.your-server.de>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me> <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev> <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me> <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev> <20261201200157.Horde.pys6lNB6v7JanBQ-2MHPLkc@mail.your-server.de>
Feedback-ID: 201311995:user:proton
X-Pm-Message-ID: beea517831b472c7eec9085c354bd960d2071a6f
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

Hi Martin,

Thanks a lot for all the testing today.

Your --retries 1 and retry limit 0 runs earlier show that the 80 MHz
problem was that one run rather than a retry limit of 0, so I'd leave
v3 as it is there.

> - Its V1 reports look like "0f 08 4N 00 00 RR CC 00 SS 40": N is the
>    retry limit from the descriptor, RR the requested rate (04 for
>    6 Mbit/s, 34 for VHT 1SS MCS8, 47 for VHT 3SS MCS7), CC a small
>    count (1-2, 5-10 with a retry limit of 3), SS the sequence number,
>    and the status is 0x40 for every frame.

That also confirms that an unacked frame comes back as retry drop
(0x40) in the V1 report, which v3 had only taken from the format.

> So on this chip neither the status nor the rate in the report shows
> whether a frame was on the air.

As far as I can tell the report only says what the MAC did, so the
driver can't tell more from it. The silent state also happens with the
stock modules, so I'd treat it as a separate bug. Ping-Ke, have you
seen the 8814A or 8812A stop transmitting on 5 GHz after the monitor
interface is set up again on the same channel?

Thanks,
Ahmet



Sent with Proton Mail secure email.
