Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698434;
	b=R9uzCRSaCHzWHp9uOSTdenm06MJ4DQq3pCE1pno2wdiDLWJrLDJsjAKzxEECkZgNPk9X
	 YB8GeY1J3wuGyz3TfKltXuo6SRQ5hwL2hj9c2lyGa2rZbWegRHuVfPGYCnL/1fAfC2TnR
	 6QCNhOANor/xY2Jp1Wuf6Iby2mcddiPaBPYrqkjkZoEEr8WUUcBYLTlsae5qSzMj/PRim
	 iHESIT0xKsOzOaybjb0q/pPAk5yzZ7PYqFtwydZUUYW4knRTUP4J9xeGlzgj4NEjL8jVh
	 9kEoprhYJzQFYylm1JWZj2WMpsWt8hRuRQm0MefleMM7ufTeFEeUk+XiGD0/DsJazNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698434;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HjKVDCmWHUxAmxJCJDj/nCZTV1h92BdiTXvzEKzIrVU=;
	b=fC+32IxLDBlfl9yd29Rd5eHWrGnfe+5tF1RFPun/V69cVUqtFyHrvhc7JuUVZqloNitD
	 6LuYa27ULmTSb/Nfs59AYSXz9Z2cLUZVC59a4hfyKcoA3u4z3Jv1ktW+y96gxZtjInN2U
	 WFQ91X51nPxpcq/JCYk2tSFmgKHfZEkVLWjc+RDgLDNsy1V75qaOLJU0NuRi4Xbs3vij9
	 bYsPnFs2Dmb2iV2S2h20X7d0uZCdMKZ3IpfpHhiL+R67ui2hP8VZXal0L7wGzf9KwWM75
	 wjNrAyvxHSNLcok0kMaeop325v8YGCwUjfRQiAuJfmWJduRoaT/Ivd/0ZL9wnikqyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ynh7wo/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA134606A33C;
	Sat, 19 Dec 2026 16:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ynh7wo/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 774271F000D9;
	Sat, 19 Dec 2026 16:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698434;
	bh=HjKVDCmWHUxAmxJCJDj/nCZTV1h92BdiTXvzEKzIrVU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ynh7wo/Yg5GC9t13IpDTzYBBkk3HUBwlRrdm+4qzImItcQgWghZ99gcQIopBcWTXB
	 1IbKaJqhgyzz2OEVPz/vuDeNC42Wqte0GkHwm5098ziQCCcnag43BmSeaVkbFicovz
	 nTCHBYUSivKoaosG4hm9jGsLaVfxknWJoJV6IV/15MvJEN0VxnqrSAk5ZvtbTzJucc
	 r4zWWX4QOJz93NwqJ9zJCuKD5GkY+kfZBq7hoNtcDiMT8F4+cKNhrMEVIONp0r9agC
	 0GCf/x0nYIgbNtaJXjdcSoit7DtMNcMBBpBHoXBNWGtcukLWuGvpYFCh3H0nhNV39q
	 WfwASd97jaLoQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB6539D0C2D;
	Sat, 19 Dec 2026 16:40:34 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next v2 0/5] net: ipa: QSB_MAX_READS fix and IPA v4.1
 post-review cleanups
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769843304.2390732.8210905861016843701.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:33 +0000
References: <20261214-qcom-ipa-sc8180x-qsb-v2-0-7d2f24402a73@gmail.com>
In-Reply-To: <20261214-qcom-ipa-sc8180x-qsb-v2-0-7d2f24402a73@gmail.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: elder@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, konrad.dybcio@oss.qualcomm.com, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 22:35:43 +0100 you wrote:
> Fix a register-encoding bug in ipa_hardware_config_qsb() uncovered during
> review of v1, and address the remaining post-review comments from Alex
> Elder on the SC8180X (IPA v4.1) series (commits 46cc04db0cb0 ..
> 294cb48bac47):
> 
> 1. Preserve the DDR master's GEN_QMB_0_MAX_READS and
>    GEN_QMB_0_MAX_READS_BEATS fields in QSB_MAX_READS by OR-ing ('|=')
>    rather than assigning ('=') GEN_QMB_1_MAX_READS when data->qsb_count > 1.
> 2. Set .max_reads_beats = 120 on IPA_QSB_MASTER_DDR in ipa_data-v4.1.c.
> 3. Drop the unused group 2 (IPA_RSRC_GROUP_SRC_UNUSED_2) HPS_DMARS limit
>    in ipa_data-v4.1.c in its own commit.
> 4. Expand ipa_mem_local_data[] to the multi-line struct initializer style
>    used across drivers/net/ipa/data/ and drop the AP_HEADER comment.
> 5. Align copyright, field indentation, reserved-bit comments, and
>    register-offset ordering in ipa_reg-v4.1.c with drivers/net/ipa/reg/.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/5] net: ipa: preserve DDR QSB_MAX_READS fields when configuring PCIe
    https://git.kernel.org/netdev/net-next/c/28180aece46c
  - [net-next,v2,2/5] net: ipa: set DDR max_reads_beats to 120 for IPA v4.1
    https://git.kernel.org/netdev/net-next/c/a2684fdc565e
  - [net-next,v2,3/5] net: ipa: drop unused group 2 HPS_DMARS limit for IPA v4.1
    https://git.kernel.org/netdev/net-next/c/28bce8e1b31d
  - [net-next,v2,4/5] net: ipa: clean up IPA v4.1 configuration data style
    https://git.kernel.org/netdev/net-next/c/3693413e2a71
  - [net-next,v2,5/5] net: ipa: clean up IPA v4.1 register definition formatting
    https://git.kernel.org/netdev/net-next/c/44e10c9c7a05

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


