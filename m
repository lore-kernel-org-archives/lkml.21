Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506606;
	b=In7MfPGCWhndjuvix3PJZ57Wq4vBsc865ypAgWsM3chz+ZN5DH7C1TO65G6FZn392wvh
	 3PpgndFRbDY3+qCn8TYh3t8cXzrS/eLDDItOcuz3F6RamwXyrucTmTW/aPWqUBKk7JIn7
	 bUbTvs8MqN3mfaW449EyL3dWe/A7QYXZa2EYg+cJtPXlV2dUYpM/AN/ZgiH73PAdSqJin
	 JDUfUtfmBzobqnlKhABzud+AjWRiRFbXkvW/SUZI7aWSBMMwwqkYb4HtBS7FvAMtysZ6E
	 4IjrTzhyURk9IyLBRkB1I7Q+p+x8UuZ+DP6mW0vMCZTAqUs1XPt+56DHrhLUMC3uMQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ArLhQLpnMweyaXsXhw1jMyfc1/EfJ3pKqFGfLGbweYI=;
	b=P1jRRCc3MST8+FNUVSmI+lbNApUmmJYyFFkuVmCOijasPV4z9jmb6aLbLK++7fY1ryAh
	 BipjBTQNxKHzYjE/sNd0qrfyZea90gRBOKmHQ9HwDovoqrsuAHGNmXXW77d3RtFtBQXss
	 yX17BiF8+htvPgNDCaGRS9+XEEm8/lPWWh99vqoD9Rpd4xzOapsqTX0BuRVlQw/I1gou2
	 OqOSxkOUxQxqD9IPbFpvCZ41x+w7S498gZEgBLgcTZPb7ICLWD6ADtKjyBy3bw3kmmZ50
	 qKFz1jBrvIHyJf5S0bNLCxD/28x91qQ435ju27O0+YUT4+7dZC2CYiuEz/gPwS+Sa9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMQaWjfJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777D8606A330;
	Tue, 29 Dec 2026 01:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMQaWjfJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF7B1F000D9;
	Tue, 29 Dec 2026 01:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798506606;
	bh=ArLhQLpnMweyaXsXhw1jMyfc1/EfJ3pKqFGfLGbweYI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kMQaWjfJuagj3Pj3wIBAoQx8YA77UUIg1HJML0H3tIFAr+sNH5OTeuXe0cykOFKmu
	 vjJuJUR6UqIHwow4S+Psa2KnP93iid/tgp4nBnNrRdty6syojrkvE8Bm23zhoEXros
	 iYR3iin3uIIKyi1/80hzsuf+EJToU9vnf5PtKqxYlBXNkgIF8i7ypqL6WpfGJD40wO
	 8uf3b9ZA+XzxaPdOA0m3p/jL7vrqAlYauwozAb/ACrWaFT3zHJc7MYOus6Xc+xYKXC
	 /eoj/5YOxiv73iNimbTQ79a5Jmdb1No7fm/wKQrub8Mb+TuOhvZUlbEDQM0TDVjW6w
	 8QMLgpU7p0UuA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CE5393106A;
	Tue, 29 Dec 2026 01:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net] tun: drop packets when vnet header is too small for
 tunnel offload
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850660454.2096291.14883738769114371691.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 01:10:04 +0000
References: <20261216145847.10537-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261216145847.10537-1-yanhaishuang@cmss.chinamobile.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com, pabeni@redhat.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 16 Dec 2026 06:58:47 -0800 you wrote:
> After TUNSETOFFLOAD enables UDP tunnel GSO, tun_put_user() expects a
> 24-byte header, but vnet_hdr_sz can still be 10. __tun_vnet_hdr_put()
> then writes 24 bytes and computes sz - parsed_size, which underflows,
> so iov_iter_zero() clears the rest of the reader's buffer before
> read() fails with -EFAULT.
> 
> Return -EINVAL when the header is too small, as the comment in
> tun_put_user() intends.
> 
> [...]

Here is the summary with links:
  - [net] tun: drop packets when vnet header is too small for tunnel offload
    https://git.kernel.org/netdev/net/c/972ea14176d2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


