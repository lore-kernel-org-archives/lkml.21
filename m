Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397206;
	b=Qqz/Ck9mehzZZJ4oVH13mvsnrbteHV3YX137mY6f+em5FIlVSZt7k8YsDdCGMR3+x51v
	 3eARWIPCj6vFX2QwlbMxah0P3gefx5loiXmBlm6ovNSPPkx/nBYq23J+N55iRBGVb2+w3
	 qsF08kf90wfk8EyWXmMj24kMegdT+TgKKKuGfbOuH+0azXY7LX0bJmicqhVSmdHTBNX8k
	 20SfgsgGNdlyMrA6IvUzojIDvIRvngvvoweC6ZLLMw092RohsTtF6qjytkSpiNfMWpxYC
	 J4uXxdiH5Dsm81TT6naAMf2STaCdDvg2BoGspWKMkDXnzkukK39sNN42gQHFO00JvOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Uj05uR7iSJGn6979TET7uxrwY4kxagCSilAs6D98BCQ=;
	b=n0Bj0kY0RqDLfumbZ19NVnSqkO2q5sjZ1SFAdXYfz7q0EJzLF/mfkOdI9//tgvb+3Vw2
	 iYOjZswXWx8ANitR0m8vb18hHLj0YkDG3VX9oy6yJ77JqTg/Wnmk3Z4O3XRr/H685bNxx
	 FgFCRcw0TAhafr3VeiqigzVO5mvNyGzsKLGRRw4eWr3Adl5v82HvvNQA1a5JWttyYuiBS
	 HFgWG0Htvp+OwQTbP0wEzL2uo8oTjtSA8bhStnsvZgp8CbA/MbhZcnD670K8Wq33C5MO3
	 V50QF1a18/OYvA9hhwRzQ5eElBMjF8NzLg+Ckcx3jFzT/bPkDEiHMQzKjsJj/ihwNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rj9KI47L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE70606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rj9KI47L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275001F01565;
	Wed, 16 Dec 2026 05:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397206;
	bh=Uj05uR7iSJGn6979TET7uxrwY4kxagCSilAs6D98BCQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Rj9KI47LDbsKJ+jmTWKHqQJWJI8Pa3NVwdcohx5Vhr5IXxCKGS53jOx87tu/0SgZa
	 oPmSluvkDUsYevPvCFiv8jbGHw63LeHN7x6suegBsxSrPsZf+uf0TJMYJs1oDv4FjJ
	 3OdrzWG57OvZmtmVG+kkL2l8bwfyJmrUrpoDEfZdpo5sWmJONNzQhTkz0tmF61aVGM
	 lyGAAK/baAhg+0U64Cgf9UpOdXz2RQ+43Y+aAwZMOuE0xkjya4kU/aPpJDl4/UzccM
	 Nkj27FRdj2v0zr5RlldzBXu4Di9G4RH1TWVa3wLl2l9fEjL4POxYVbBqXqo/Yep6hD
	 yCD6KJ3a3/DJg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8C8392ED48;
	Wed, 16 Dec 2026 05:00:06 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: detach remaining IPU bio on error in
 f2fs_inplace_write_data()
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179739720465.867303.7642159808073937075.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 05:00:04 +0000
References: <20261012095130.17231-1-jsjlee1020@gmail.com>
In-Reply-To: <20261012095130.17231-1-jsjlee1020@gmail.com>
To: Seongjae Jeong <jsjlee1020@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon, 12 Oct 2026 09:51:30 +0000 you wrote:
> add_bio_entry() adds an IPU bio to bio_list and takes an additional
> reference. However, the drop_bio path in f2fs_inplace_write_data()
> only calls bio_endio() and clears *(fio->bio), without removing
> the bio_entry from bio_list or releasing the additional reference.
> 
> This leaves a completed bio on the bio_list, allowing a later
> submission path to submit it again.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: detach remaining IPU bio on error in f2fs_inplace_write_data()
    https://git.kernel.org/jaegeuk/f2fs/c/3ac8b209cc35

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


