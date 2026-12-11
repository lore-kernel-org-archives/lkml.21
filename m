Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973635;
	b=tL2U6HAydidMmPXyXwy8OCLJr0i63U+ljBG27CUBmpIsALCtjWe/bKpK0qgWOShLZdHC
	 wNLbjJjqHUTk8BxJqf/mEFJzCOfDxCK1QFR9adm0KW9YY5lIAHYvdlZeKpTwd+DIc+tR4
	 T0aiy53UfSYMOYOyFT9DIXCFBsQAl34Z/JwseJOHAgVHrvEWSRraUEwpw1EmvYAb4OlWK
	 jcuAMKftNTmzHdiC8ILhnh00IbUNAJHGpNhrPVBsFj11o2uhUTj3r4RT2rrTx6I5LpK6s
	 dv+xo5gXpB26ij4X57hd+YnbX+OtUDaMOGKncHc+oyhjsx8olvYDbVcUNSV7O3P1Y5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973635;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Rcaej7+h2tp7L0eWN/xMQvIvT3BSmB9Ms7PxSVO61Wg=;
	b=vkE09SMWIHZPsyOibvUJtX1MmzVMPHL45zFEhmShLZ4e0ZS2woZyqHbEbgrQaWCCv1Uo
	 nqBXhiROP4xCZuorFsoZf9QS1g91IMkMBg0CaMbKEdVqvO6hrzYe7HeTpH6+ZQTcQqw3V
	 c+wWTD9HPsFwSWhMc/1dHLm2eF7WHqzlkIBgwGQK4TQou8unFnlsQqr/62wAHXBuLIEYf
	 4rieKM5pflK5GUcQkgdkea9LX9dRmW80q3YsdE4PK6A34bQg1YRY55mOhf0Rq/iQ4ml25
	 82rc/ZHS2YmJIYoX4rzvj381XU1EkoOK751KuCGDlKl8gl3iocj/iq58Dtjty3VfOzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbHYtyQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB772606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbHYtyQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637F81F00A1A;
	Fri, 11 Dec 2026 07:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973635;
	bh=Rcaej7+h2tp7L0eWN/xMQvIvT3BSmB9Ms7PxSVO61Wg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hbHYtyQoK9/a/PRA1EKQmBhisCgkMCn9icZ4YLc829mnyn11LjY23ZvJiV7WhTPsA
	 67SHuHFWtH8IKtvF+fYY6BDIqoVBepPnBMM/0m3NGNiV87AKOR+wpQ3AONmpCwS3O3
	 Dv+LT+TzEc7Gs4DupxyB7t7+fqRioNUl1GsRV4E+mrgCZWI0qTaEFc9cb8U/TNgN2B
	 +06jS2w7PCXSG8fm44EEYKkP63rjkLlhR7Ivh8h7ZXvWGst83GFS3QT9or9oIvJimX
	 3fRvJy7lSswPNAfZh+BrKkJbZsOUu/EK5pKGUMBy46wjRgsROMPwFGsmnTJ8e1NA5i
	 acpcpLGJvw9sg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A57380044D;
	Fri, 11 Dec 2026 07:20:35 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to use atomic write for strict fsync
 on the inode update path
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697363389.4142832.10588814400318825028.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:33 +0000
References: <20261115093413.118399-1-jsjlee1020@gmail.com>
In-Reply-To: <20261115093413.118399-1-jsjlee1020@gmail.com>
To: Seongjae Jeong <jsjlee1020@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, stable@kernel.org,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sun, 15 Nov 2026 09:34:13 +0000 you wrote:
> In strict fsync mode, f2fs_do_sync_file() uses atomic node writes
> for OPU to preserve ordering between data and node writes and
> prevent data corruption after a sudden power loss.
> 
> When an inode update is needed, f2fs_do_sync_file() calls
> f2fs_write_inode() and jumps to go_write, bypassing the check that
> sets atomic. This can lead to non-atomic node writes even after an OPU
> in strict fsync mode.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix to use atomic write for strict fsync on the inode update path
    https://git.kernel.org/jaegeuk/f2fs/c/a9a497935abc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


