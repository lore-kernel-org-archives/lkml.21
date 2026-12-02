Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218624;
	b=fy2OW97d3VpI3yIpB/B29nbXfRmmiNVcxSe/8sZ8JwUdBjhOpawxtxzEBWLrRs/sa8fg
	 18k9VybIkgkX5tOTl4pZLhdlx8Bww6yri4GGlusly3LO6wBvLnTMuxzbCWXIb6kDdxaAf
	 mPUA5/jCx6+LXZ2b9BAfgRggHU7IA/uXc9hZanHm5fQWSyQ6Bi5Xpw+RwvTIT6Ti9+L0T
	 EH+1kgJOrevg0BV8VZL5j7USQOreeT6T5zSfowoJEvxvzFTb60vdZiggF55eMZA45i0z4
	 R+T7YNlxiDvTp1YSs3j1O4EFFCfsiqH/++Oe1WSsr45/jpx6PnrFDNTIWy+Y45XMbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218624;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FGQaq+8nVFgLYVDx9jeURfV74wybd37H2oWbiYZRpLI=;
	b=TCZ0VDkqgOPk1n14KRiM+743Jv3QxVwU1Brux1owP9oAsrBuVcB/F2C6f8tTO69HiPOE
	 KHNJ8s3gEyQIt7eBdjh+RYqdkViu1LRsFz5uqdEg+pbgLXRZ/lcAaPJerbe0D95qW6owR
	 wnuDQJWjWXvqa0OWfmJHPgyOgkIEVOMwa6mHQXNzJ47gCy7UDuQ1uXpxbHeIV5oexRvuu
	 jQGWd3dfpt9EaiQn/u0uuZN3xGKvHNj65AJqMcJZHsm+mW99g2ai48A/r96EFkeMn99/M
	 l6xXvCc1soksp/6kfIwbcTCpKbfp5+pMh2AMMLR4HklqH8tcIYTZ6gpPGwTzW7uNOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KS7tidzX;
	arc=none smtp.remote-ip=95.215.58.172
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E9A606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E9A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KS7tidzX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m1RZbROClu0Rx7NN1CCTI/GzE9JbTF1Si/uQe+9L0nI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218621; v=1; x=1796823421;
 b=KS7tidzXwewMIOADAvo0oMV/+GVfxqMGJmN53Mb8i41px4htIyZ7F/z3bYaY3t88dT0O4/6v
 eiTrqVsfONm8pzBkK5+w0t8Bjvph1E/wUZUViIc6QBmzu1HTv4U2Cw5YSz7blCj7KDfy85ZvCQK
 B59M2ITZQOLFMnKFwoR1YiJo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 70b1def41e4049c4;
	Wed, 02 Dec 2026 13:37:01 +0000
X-Mizu-Trace-ID: 70b1def41e4049c4
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ahmet Zeren <niko3x@proton.me>
Cc: martin@rfdeck.de,
	Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count and NO_ACK of injected frames
Date: Wed,  2 Dec 2026 14:36:56 +0100
Message-ID: <179621860550.102138.11851901145907170904.rtw88-v3-monitor-followup@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <-RKOZlishhO6gG57mhaFLSgPTjmn_0O7YttBfVOiUO97-bH5BXEztFwPYHGXXhJsSEMaPomUhd00yt_5eO2IRgkd0ama4DWb5dNo8DiW2oc=@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me> <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev> <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me> <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev> <20261201200157.Horde.pys6lNB6v7JanBQ-2MHPLkc@mail.your-server.de> <-RKOZlishhO6gG57mhaFLSgPTjmn_0O7YttBfVOiUO97-bH5BXEztFwPYHGXXhJsSEMaPomUhd00yt_5eO2IRgkd0ama4DWb5dNo8DiW2oc=@proton.me>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ahmet,

I found one path that might explain why reopening on the same channel
behaves differently.

On December 1, 2026 8:44:55 PM GMT+00:00, Ahmet Zeren
<niko3x@proton.me> wrote:

[ ... ]
> Ping-Ke, have you seen the 8814A or 8812A stop transmitting on 5 GHz
> after the monitor interface is set up again on the same channel?

If the monitor is the only interface up on that radio, taking it down
and bringing it up again powers the chip off and on. mac80211 keeps
the old channel definition across that cycle. When the monitor is
reopened on the same channel, ieee80211_hw_conf_init() can leave out
IEEE80211_CONF_CHANGE_CHANNEL. Without that flag, rtw_ops_config()
can skip programming the channel even though the chip just restarted.

Martin, could you capture the driver trace during the first setup and
the second setup on the same channel with the stock modules? This
should be enough to see whether the channel change reached rtw88.

	sudo trace-cmd record -e mac80211:drv_stop -e mac80211:drv_start \
		-e mac80211:drv_config

Run the two setups in another terminal, then stop the recording with
Ctrl+C and read the trace.

	trace-cmd report

In the drv_config output, ch is the change mask and bit 6 (0x40) is
the channel change. If that bit is missing after the second start, we
could try forcing the channel configuration at open. If it is set for
the requested channel, I'd look at what rtw88 programs after the
restart.

Best regards,
Luka Gejak
