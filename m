Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238265;
	b=JDSIfSCEQyeFqYOFvQ/FBOBVpq4TvusOHzYcxOHV+BAkq1UnUm/go+Y4hGaVM6u3K70f
	 5r0Svuhfq4t186rEZcojr8bGI8WJU5GfDuaAapAZM3Po1MLR6qN3YEBR5jC46u1iYzSZH
	 eYprYFc4YDKd/WJ05GxkCvyE7/zqYJEx+QTzlGcfTNFoBQphpYxyiupTAKvN1zlSaC9N9
	 ngZbqHj++38GbPuZsIjODM831SyXYLMYpjcCZz5qFqGP++GBlhAHHNMk4lzZk3qvNkxQB
	 7S+Qa4PQ/CH5uJq1Kmexwo6nGo8+RQH7acsV2LAoVJsjT36A1z21cDUKlZR6toqPZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238265;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=ixzllDO5WgJo/HGlLc6LFRCaM/xFnVnndOC0+IKqb1A=;
	b=JyMhcg6EvYxYOJUecxJThnu4eBczK0vxC9/5TOizGHdEM1hOOpNcOh5eBzaxqDpCx9iq
	 ZXlo05YjVJTdHucmS0Xo+Qa2ETkXHZwxhQIJur6z/EZbxyeYRHmF6n0CPLHWc96K/tPxC
	 2yRtFyoKwSjrqA2tTw663LCzmZ/MMbnlgOEn3ejTcjzV1pBNyDo4dOvDo2sbd4D9tylz4
	 3riMd5I6xEbt5Ujp0IPjYblYmmWWNtRRmTt8fXvbTUcmAzdBHh8fIOvjurIKV9PRuu/W5
	 2FRBNalCeMVKN0oukJ3qJfd+TUYqtbiqV/zuW43lqOWuQvz0+k4lMj6/euLLjrW00IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=aCVwdocJ;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96956606A322;
	Wed,  2 Dec 2026 19:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96956606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=aCVwdocJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=ixzllDO5WgJo/HGlLc6LFRCaM/xFnVnndOC0+IKqb1A=; b=aCVwdo
	cJ6y3qet//G4KtsZLBfljvN/wtJ30wxBNvLyO+S3WAU2nnoBaKUR3KSiaYaPQRTI3QIcqk7VbnF98
	L2JuLPz1v5bobQ+xkEcgPS/ex4gJ2kzYhijBPoAPFmHaMwJrxMs8C251Z7wuz+IP6muiWy5gOf0ix
	UmI0jB4ZhLzW+/W8n+JqoXAMQmMKTgfWV+4cphyUp63B2i0cQoQamBJzkLnZy0NhNMK2VANB9QRrC
	7wj5S2rA6PzmPoQ4m56wp7ieEUPr7ArtszszQMGxHd/4sbNxMjZ7B8KmeeDyq0rZtRr71r8t53c0D
	ALUKFU5XhsOuHqqLpMsKlQ+TqhPA==;
Received: from sslproxy05.your-server.de ([78.46.172.2])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xYpcr-000P3R-3B;
	Wed, 02 Dec 2026 20:04:22 +0100
Received: from [192.168.0.34] (helo=mail.your-server.de)
	by sslproxy05.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xYpcr-000E3I-24;
	Wed, 02 Dec 2026 20:04:21 +0100
Date: Wed, 02 Dec 2026 20:04:21 +0100
Message-ID: <20261202200421.Horde.qgST9rORkW577-FQM0YuRZU@mail.your-server.de>
From: martin@rfdeck.de
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ahmet Zeren <niko3x@proton.me>, Ping-Ke Shih <pkshih@realtek.com>,
 linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count
 and NO_ACK of injected frames
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
 <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
 <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
 <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
 <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev>
 <20261201200157.Horde.pys6lNB6v7JanBQ-2MHPLkc@mail.your-server.de>
 <-RKOZlishhO6gG57mhaFLSgPTjmn_0O7YttBfVOiUO97-bH5BXEztFwPYHGXXhJsSEMaPomUhd00yt_5eO2IRgkd0ama4DWb5dNo8DiW2oc=@proton.me>
 <179621860550.102138.11851901145907170904.rtw88-v3-monitor-followup@linux.dev>
In-Reply-To: <179621860550.102138.11851901145907170904.rtw88-v3-monitor-followup@linux.dev>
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
X-Virus-Scanned: Clear (ClamAV 1.4.6/28199/Wed Dec  2 07:27:10 2026)

Luka Gejak <luka.gejak@linux.dev> wrote:
> In the drv_config output, ch is the change mask and bit 6 (0x40) is
> the channel change. If that bit is missing after the second start, we
> could try forcing the channel configuration at open.

It is missing. Stock modules (Ubuntu 7.0.0-43), tracefs, the monitor
as the only interface on the phy; RTL8814AU, the RTL8812AU gives the
same sequence:

   #1 down/up, set freq 5180 80 5210   (1143 beacons in 30 s)
      drv_start
      drv_config ch:0xffffffbd  2412 MHz
      drv_config ch:0x40        2412 MHz
      drv_config ch:0x60        5180 MHz, 80, center 5210
      drv_config ch:0x2         5180 MHz, 80, center 5210
   #2 down/up, set freq 5180 80 5210   (0 beacons)
      drv_stop
      drv_start
      drv_config ch:0xffffff9d  5180 MHz, 80, center 5210
      (set freq creates no drv_config)
   #3 down/up, set freq 5200 80 5210   (1139 beacons)
      drv_stop
      drv_start
      drv_config ch:0xffffff9d  5180 MHz, 80, center 5210
      drv_config ch:0x60        2412 MHz
      drv_config ch:0x60        5200 MHz, 80, center 5210
      drv_config ch:0x2         5200 MHz, 80, center 5210

So after the second start rtw88 never gets a channel change: the
drv_config from ieee80211_hw_conf_init() leaves out CHANNEL, POWER and
SMPS unless the chandef differs from the one mac80211 kept, and
rtw_ops_start() doesn't program a channel itself. rtw_ips_pwr_up()
does call rtw_set_channel() after rtw_core_start(), so doing the same
in rtw_ops_start() looks like the simplest fix. I'll try that on both
adapters and report back.

This is also the report I sent separately:
https://lore.kernel.org/r/20261201205032.Horde.Z7ChCCtVnG0Kme7KFHo6v7B@mail.your-server.de/

Martin

