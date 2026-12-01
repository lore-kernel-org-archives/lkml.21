Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094020;
	b=mJuSDxYWiaiRgo+4DNAdAdtx7cUlDawsdPzDh7S/2z+0jS3cfqAPNMaz1M250nfLxC8h
	 dbByfts9HioP06r9oVz3NH+aCnzRb1jW3Khx3klXHZnJ8+xJ//kHeKe66KAkO02m4jC0f
	 LNYkiP8Cw2ZayZijIcIn5fwjmXrzSeqTCcGyOmTXiZLg1vhjLrz5/FKRB7bBc83HTNE7M
	 2Ye5HQlmgbasZFAUFLLAlFNXJuya1YVXhJpjjG/FHofWXgdC2qQtyIXtnmJgKpCDkEd0L
	 jidBYMusUaKd9sub5KDT1yOj+9dhKkXE+UhQKFccz3ZNV9c9+2OSuilg+jJzI8a03IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094020;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=A7la4ReKDWfDuSolCCgUv0cv2Nst69a+esYGW6wUBsc=;
	b=Ggj4XeqEzin/3UFql0DwS34IFQ2kwAIztv9IvoiMg+5X+2O0lteEbH0XmWzQD9/RmO6e
	 q6mw592tUp8Xi1ebC5MGk8X3z9bOJ/cuDV6fLzzGFEGU4UziLGl5z0pDxMYmqEveJ1Fdy
	 E3VAH+8Xhu/APfmVOnKVlIe028Lsrg3kd1zL6Xe0OfOHxuYX53nLf3xZebDPxdJsronEC
	 Pmwt67w0ZtE/9e7MZ1y/061/56INWSQFeGISGOx8kOPt+cuG6zfavxZ/0h+ZRgTnH5LgC
	 DdY+JDH2SNjusCYz2LkpxUp+yke84FFKhmflDkagtPlARWn2D8SpOBKBt+W3ecXDNTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1+JqWf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E23606A682;
	Tue,  1 Dec 2026 03:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1+JqWf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408F11F00923;
	Tue,  1 Dec 2026 03:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094020;
	bh=A7la4ReKDWfDuSolCCgUv0cv2Nst69a+esYGW6wUBsc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=P1+JqWf7GKioKWelXK7j7208nfQ1uho1KkVKhkaIYyXFhDEtL6zoXwefHLnx1McEz
	 P/TDly5b2nTkIPtTtHXbdcNgJIhtm7AsPOm2YTHg+HBZuTmlslI5y88AfpfmG8Qo5v
	 LrPzGG8X9EBac96VIoYwtDbgBoxl0C4SFxYjZCH+aZ7JKd2guUcyJTeGqJMNFM2I5R
	 doiJUyxEECxCvkkZqw3LAWcBi4gbr8gWfNFgsJR0RFov9tounOlsBej14L0PsxQrDO
	 JPIlETvG6Mw9azWWhVUD0SAW72JZkqtfyVLbrcpkU8z2oSPDL9vfGbk5IMlEEsULof
	 Prvp7F7hwh7SQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3474238068C0;
	Tue,  1 Dec 2026 03:00:20 +0000 (UTC)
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
Subject: Re: [PATCH net] sfc: create PPS workqueue before registering phc
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609401874.4152033.13872645292165301226.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:18 +0000
References: <20261120-sfc_pps_wq_fix-v1-1-5837aeb14a4f@amd.com>
In-Reply-To: <20261120-sfc_pps_wq_fix-v1-1-5837aeb14a4f@amd.com>
To: Austin@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	Alex (DCCG) <alex.austin@amd.com>
Cc: andy.moreton@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org, linux-net-drivers@amd.com,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 20 Nov 2026 08:44:04 +0000 you wrote:
> Registering the PHC before creating the PPS workqueue leaves a small
> window for PTP_CLK_REQ_PPS to be requested and a NIC generated PPS event
> to arrive before the workqueue exists. Create the PPS workqueue before
> registering the PHC.
> 
> Fixes: 7c236c43b838 ("sfc: Add support for IEEE-1588 PTP")
> Signed-off-by: Alex Austin <alex.austin@amd.com>
> 
> [...]

Here is the summary with links:
  - [net] sfc: create PPS workqueue before registering phc
    https://git.kernel.org/netdev/net-next/c/cb5dd903c843

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


