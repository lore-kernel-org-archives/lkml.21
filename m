Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748753;
	b=aRECj+grLty7q6sCnw/yvyvkoWmCdnA0XvjKZqcpkeT9R7qItuX3Vfy7Q7igeDq5/QAc
	 dSGdCciC3pvqkGSRzzdqRUcWG825F6ZiKKH+Cwuz2laVnW3voVJS+AWxf42Q4tSz+Z7YG
	 +pWGF4x0BdBhjC7DumToUpJVypuUbf6HlJNNXaEk0BQCE/jviErprlFLDJjvE4OQ56Dt/
	 bOtjvrtaGU64wREMeHFAmC7W7CMZ0if+uNTKMVumQw6vX64XLVusgmtIlizuAiJDSKXXv
	 KBch+c5ymfktYPk+o67530n3do2/+O4UsazpzyGQKx4U7uGagez0Non80odF7KfVFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748753;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Wdqnj/WXH+PmoiXYHqcNEaKQe4Pi94AiFdel/YQkxf0=;
	b=lXqB/8BKwn+lWemKEOHjPsRxksQSYUi5bYpwmP7E+NgomEKh7D9GAUhUGADKG1B7leAn
	 Wxwqa5ZCfCa7CR/715JR+vhZlV5FlhnuCnGYiNgGr++XQuY4Yr5ffaBrJtAit48+RdjCG
	 O/BYy056gyK7WjoWownzQD/GTm6QTy7/SISpLNQCNSkvLavyK1JufUJTBCk8QA5PGHgEJ
	 TR/fwg6KUnHX5rT0uCyhTnU5K/txgbmnbgFwhPB83TYvEyQhr+uWrtuWp4a1LN8TDIJPT
	 yZ890xBlijdvYlPsqys3AE1ZRnOUp0Gs61/toG3vGJT3XWBs4sFkjKlkuO+pxfSXlfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYWuAAQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85A5606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYWuAAQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5F561F000CA;
	Thu, 31 Dec 2026 20:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798748752;
	bh=Wdqnj/WXH+PmoiXYHqcNEaKQe4Pi94AiFdel/YQkxf0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=kYWuAAQ+W+QKNhKijLRKdCoegpVbj68iSodvfmPJsqQdT/ye1oUQSoit7wLLjqc/Y
	 q7U9pChI+amll8HFnKp6MgGsLQ61p8V2WhSWNAK320cqd2uw9MDre5m0NJydD1HC+F
	 0y9d9YRPpX7ATN91Q3QiAZN4TTzeZiaD+XLCHgguv5VKgbLJBjR/QuApIEcD26NucD
	 J70kwJ6eOZnJli8HH1vjvgZe/JwdtzYCHuIrFgSa8tOO93mVr+kY5pxQsKDy9+a9sW
	 ZkmnoajHBBcRKpBAsLAhhc2Wj57IZClzsxpOii6t3s5vrj3Tz2iY/g6jcVUK4FHNns
	 Si+hUhxG+oqKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id BBFED3808211;
	Thu, 31 Dec 2026 20:25:52 +0000 (UTC)
Subject: Re: [GIT PULL] I3C changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <202612311832425cafce36@mail.local>
References: <202612311832425cafce36@mail.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <202612311832425cafce36@mail.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/i3c/linux.git tags/i3c/for-7.5
X-PR-Tracked-Commit-Id: 8704e453a7451fd290345f9f3e0f53cfbf638718
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c821b8b3686e732f8211c0edbc1a110b5397066d
Message-Id: <179874875164.4172569.990373375146560003.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 20:25:51 +0000
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 31 Dec 2026 19:32:42 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/i3c/linux.git tags/i3c/for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c821b8b3686e732f8211c0edbc1a110b5397066d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
