Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495109;
	b=dCOuOh00nNFbnkZKOWxpQyQntLhO+UT04LqjeJ1zHrJ7Z8mffjLqHjTPnufAwvFe8wth
	 gFndlXjC93G+LQisoDmmt80MlUY8VMfNJk4bc+CExD2dO6yj+MFx1Hn7+vyNOSL0J0IRs
	 DSDMMdOA/j7SV92th1LNGUhRc3hvtTJ2blM+m263H+kYOvcVugUYQHgM40//pHmVqhtL3
	 QtVhHSi72ySyYIqgEcph4IlubWvPQCuJw9He5HZTZVMVuDIrWd63e4U16AyRFB6vLwbTm
	 YxWj8ur80rraTXEGuoFvszHe+kHCWUjq7p9ECjWd83bKyG9zQfxw1A8FR0+8yFj9bqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=;
	b=SxxSuP8MxaSxDMZ74IOQtfsSQukZ6cmstgKFxlrUw9vmY80G2L4BsjPX2B963HsKXBMU
	 NkomkhlDfXH23V/ABgEwsr1PvmTQ4yTXEQDRPriXn/4z2sCB1359335v3oJ92DGucxMVO
	 hFHoCb9ResytuEsO+XT95+C9CexwMQA+QOzDyZ3gbThfB0mJ4uruA/w1wwmPT55vhzk9F
	 y8eoot0x4mgpHV2Qo2Zz9Pvfso8tHlwExXyNrrNl1aB0FZyJqhGUh1Ma4FA254fJZ9Iih
	 g8LX+2AoYnjs71P1dYobq89zRmvFBzfhHoXoRE2Z9UhoUqxZu7CVH8s6/8glOA5b3Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w8cG4nz6;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66BC606A685
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66BC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=w8cG4nz6
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so6327323a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495107; x=1799099907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=;
        b=w8cG4nz6nqyhMT6bvyunvUVrKKk1eCHb+kmAKMvyv7YYTwvI6GSx7lvFL6tG8+odBb
         qmWzfgB3nZ1Q1lFLGTk5QPC8V3syptCH3nYnd3euXSfZxLkhAqHkvCbNwq48pCEZT6bO
         4cSdjr50SelbfS8vZ3TBUd1JcDsvl1OWFhaHuqYRa9BX7kCmOn1tNsuKACplbbOxjUEW
         chlFzcLrwdQX9zuq0MtgKKRNoX3IhzelgKXaACC68gVz2bBY047lidKSZwuLaiMdww9B
         VKfc7isNX77j6IDiDv90auh1tTwqjUkt1vey99M5cbrfG8lsbgtCNMOPv3Gibh0my7UV
         1nnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495107; x=1799099907;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvoTAq1wqValQGl97kYUOoe+48wzWbdhKuCvTqGAdbk=;
        b=QACSr2d8Td2C66U6ItUwnrpd8Gb2h3PJ+YU9KWsPaWAZTnrteIpgzTsNCQlym4V30+
         rY970d2i6StAKVafp/4zuhYKH0e6dqa34SiGE8GPCZdqxJOwDAzeP6Vlfc0bZYygdg/z
         tOsf6CPvDgUtA5Cl9f+3gjTfzobE0VjNxkupVZ0V6MP6TTAP7pc4pjUZpblciGsezE76
         fflidh9RAC/Rh0wR5YkYBo/BoX9U1THVrr8ZYwuxjklrUoTNWu3onNuuvqLT62kRBm/C
         SKNA3Lysyit4QVMjL5nPg9AR2Yz3CicpFC+LaNPV5vgsNNMcMbfsN/Dd0/H/JFuEqLUE
         l6gg==
X-Forwarded-Encrypted: i=1; AL+hErErk+73ispceoNJnDqPG0Wa5EXwH5lG1Rs1wBkZIUwuI+VCdSGl0kgQr8W44jPYS1yJksgN+diVMTqWXxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvLIuwD+daxsIU6cT4vI+NbG7f+6EQhVH4B5pyTbNH6QxsMH7D
	bGI7BxB9Gf7XMHI1+vaZMJpzNk4gDLw1KwQ7FhowQSL9BDMGYOq3VtM20N2e9mv7Chdic0D+FXC
	cd7CF2UoV
X-Gm-Gg: AZFdTZfVOTs6mOXLoGw2eaUuTZMbpi5X/EFoS4rZVf0idobQnsJywuYELsw1wKnjCDa
	opiydYRmrMCp+EkPB9hiyVOlBot1BONm81KTXOg8Nrs0gDcmg1MLBUbKu+yU3vOJPFxwTqU97pB
	vTphPhjZ9G0AFYoV32W71UaOhpXxWoE+q0wVmGS2U+qYEIp3ZEC9RfPj4YgFsYBlMqfgXxL+CKy
	XpIw9xy7UWG27cKRbhG7fUyeJH3w9NP8z6YXhVM+2jBfGW+G8F3i9p+lKcNYnF0JA5XP0WC/y3U
	PPF1DIaGu/iroJ+KmdFrDI9iQqd+IVm1E5dIey5n6VhI+IQuzzJXp6z+qk67JRi+j46h2r84sH1
	5HsNJidSMeJ01dYNioDwWIhtPo91YTm5Ryeh5omlkiM1T2uMJe1G2ES2kgen1baiWQf6H1T/Exa
	cqSCYiNPrVaBYuEkLj3FuEql1+2v2uDzgsxVuxLR1Of9Yy4oaGFkiIpMsfzSLIgh3aNoz2hfijX
	AstpmuUX3PbrQkqXKwihp9QyHBv8f+QxocXSTWCf0iB0p6aJybqOcMLA5KR+qCASX7YNr3TPP/K
	H08aD/hj5Y3lDYZrVSay+6bc6SF00lWX7N2TcE+RG5KU7Q4bNoFTj2aOisFRi6Z/jag0RyAw/cJ
	5mAYAV/wJt1iBDpl+YM91tRVOgrqjtZ1Cmo0goaET6HMH/LoPAcdAzB6qHTnzyZYjcfgbzZugHm
	mmVl4tt8DKulx2/ENA0mGT6ebJpX4OzcbZH9ybTySD33ax8UEaQuzBoaoktlNjWdUJ7dzuqvLCd
	hybzWF/OkuH4dvIKrXvTiA5ylvntV9dUhU56vTTrnRvpZti8KiVEgs/5Z2gahL2btht6AWtkIXg
	SILNNIWgZZnn5mlQSxeHdz2LsrMLTubPy2iW610+PEfW8lt72tiWbXDdFTl6ACI=
X-Received: by 2002:a05:6402:2410:b0:6d1:c8a5:cad1 with SMTP id 4fb4d7f45d1cf-6d2ffda14e8mr10810376a12.26.1798495106790;
        Mon, 28 Dec 2026 13:58:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1b2e7dc0asm6767856a12.27.2026.12.28.13.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:58:25 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	jeff.johnson@oss.qualcomm.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: set the country again after a firmware recovery
Date: Mon, 28 Dec 2026 22:58:24 +0100
Message-ID: <20261228-ath11k-country-dfs@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com>
References: <20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Christopher Griffin wrote:
> Keep the country for both commands, and send it again in
> ath11k_mac_op_reconfig_complete() with the command that set it.

That is too late for an AP on a DFS channel. On an IPQ8074 (backports
7.2, WLAN.HK.2.12-01460) with country DE and the 5 GHz AP on channel 36
at 160 MHz, the AP did not come back in 2 of 2 crashes:

  ath11k c000000.wifi: vdev start resp error status 4 (invalid regdomain)

The vdev start carries ab->dfs_region, still ETSI, while the firmware is
in US until mac80211 has started the vdevs. Sent in
ath11k_mac_op_start() of the restart, before the channel list, the
country gets the AP back on the air.

> With the change the firmware reports US and
> then, when mac80211 has restarted the radio, DE and the ETSI DFS
> region for each pdev, and "iw event" shows each phy set to DE by a
> driver request.

That request takes the AP down again after a minute. It registers the
rules the radio already has, handle_channel_custom() sets every channel
to NL80211_DFS_USABLE, and cfg80211 stops the AP when its grace period
ends. ath11k_reg_handle_chan_list() should keep the registered rules
when the new ones are equal.

With both changes the two APs and their stations were back 90 s after
the crash in 6 of 6 runs. They are 9699992 and 9699993 in the OpenWrt PR
that carries your patch, please take them into your next version:
https://github.com/openwrt/openwrt/pull/26161

Julius
