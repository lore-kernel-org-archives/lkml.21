Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282231;
	b=gaa2xM8h9WwKl1lGLIC9UfsfoSxGAmFi+eFo43Op3Y1UTHozWnqWIlN12QjikpdminGM
	 WikkE79HmGyaIdV9NnkAglXS0lpZF+R+4M3JbV5vAGXuM5Mwvc3m170cVuic+i4awejkg
	 ndLnl+1eZFaEENIaij6FatpU7B8z2W8K6ixTJD8wxF+79EwbbfcGvTTZgLP0PwdNp9Gc9
	 t+G0oY5qQXSJlsWXOzi2xAsEFNQg/OFeGhKtPWyduOisOEpWMdtcp/di6IlONaWUkyYn7
	 ltwhn3lnK+AT/F8ffyEfqIIXnHS1Sy48C5lU2fmzYsWEI4syaKbbgKqDGOsgf5+lVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282231;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=NM2Zryh3PALD/66GQHF43I1usHOynftsFqdUhkYO82E=;
	b=zk8QNkZ7lfHam3tCFnAPHFPZJHkSidqUA/DlJyoQurlniYvkOfC9L+Bp/KsxtXrIftWj
	 dhrMOqpV63JBOM1zNaLuNaTrEfS1VFjh6+Z2A+MmLKt8l200lgCeHhA1r4tuaohDT0y+D
	 QHZwRgNiLry3dSAgL3sMgZs67ap5ojSXk0MNasfWw2B2K8PCrDVPR/SV22PGldic1bB5c
	 L4KZ5nPpNRrPGi1ftyRgps8nl1zCp/IVNnEhRlK3FOEzW5zvA+vZ13/ZUsFC+AIgcIwEu
	 jpmnq1/85v5Tzo7KcENt3nrAK8W1BnvN/aOksG4D3PvX50w4RJVL8yfhdq6Gjjqidvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=GVOu0UmW;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCEC606A333;
	Thu,  3 Dec 2026 07:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCEC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=GVOu0UmW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=NM2Zryh3PALD/66GQHF43I1usHOynftsFqdUhkYO82E=; b=GVOu0U
	mWEtoDa2EE/GrrXHcHss3MavqtoN8MZC8O7xQWRDLwANl6cfC+X5m+mZmOOHWKCi5HL5dBAATMtnv
	fGz064MOM8BxhNpaiYBNd8ReuhUb/AOekWK287dGgjicVrgfXxDRBQYhHT22PnEV23ln9lfpO7/fy
	9ARETujFd93/MSaQzWXEVOVJCsOD13pISCOCdXtHlwnZVPXTDbr+WzFfC5njHqxts/u0E1j+POiTr
	qWHgUkUQcGa7IvVdekjfH4E5cZ1MSeitGgqqCnMhW4jUttkg+PX33w9sX6ceIuhx3OLm0FksXKK4g
	pmgv78R9q1+pPEIKg4J9i8FUDE/g==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xZ140-000MaB-0Q;
	Thu, 03 Dec 2026 08:17:08 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xZ13z-0004Mn-2U;
	Thu, 03 Dec 2026 08:17:07 +0100
Date: Thu, 03 Dec 2026 08:17:07 +0100
Message-ID: <20261203081707.Horde.kpomd6gVJ8wKf4Kicv7dsLk@mail.your-server.de>
From: martin@rfdeck.de
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>, Ahmet Zeren <niko3x@proton.me>,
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
 <20261202200421.Horde.qgST9rORkW577-FQM0YuRZU@mail.your-server.de>
 <20261202212750.Horde.Y9AXbHEnXePXJuB4_DIASOE@mail.your-server.de>
 <52345f86b4e14594af9ff37d11c748da@realtek.com>
In-Reply-To: <52345f86b4e14594af9ff37d11c748da@realtek.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28199/Wed Dec  2 07:27:10 2026)

Ping-Ke Shih <pkshih@realtek.com> wrote:
> Will it be similar to no chanctx case of rtw89 commit below?
> e07c9af7bbc8 ("wifi: rtw89: restore channel when leaving idle on  
> non-chanctx devices")

Yes, it is the same problem, and the same fix works for rtw88. After
the second drv_start, the first drv_config has a mask of 0xffffff9d:
IDLE (0x100) and MONITOR (0x08) are set, CHANNEL (0x40) is not. With
the rtw89 check added to rtw_ops_config() (stock mac80211, Ubuntu
7.0.0-43):

	if (changed & IEEE80211_CONF_CHANGE_IDLE &&
	    changed & IEEE80211_CONF_CHANGE_MONITOR &&
	    !(hw->conf.flags & IEEE80211_CONF_IDLE) &&
	    hw->conf.flags & IEEE80211_CONF_MONITOR)
		changed |= IEEE80211_CONF_CHANGE_CHANNEL;

the second setup on the same frequency works on both adapters:
- The RTL8814AU receives about 1160 beacons in 30 s, the same as on
   the first setup (0 without the change).
- Both the RTL8814AU and the RTL8812AU inject 50 of 50 frames again.
- The RFE pinmux and REG_CCK_CHECK values match the first setup.

It also covers the other ways to set up the interface a second time:
- deleting and re-adding the monitor interface;
- down/up without changing the interface type;
- restarting Kismet, which re-creates its monitor interface.

Luka's mac80211 change (CHANGE_CHANNEL at the end of the
emulate_chanctx block in ieee80211_hw_conf_init()) fixes it too, with
stock rtw88. I will send those results in the report thread.

So there are three working options: rtw_set_channel() in
rtw_ops_start(), the rtw89-style check in rtw_ops_config(), or the
mac80211 change. Which one would you prefer? If it is one of the rtw88
ones, I can send a proper patch.

Martin

