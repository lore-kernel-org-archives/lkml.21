Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199813;
	b=suBy1Jqj4HQcQY5hjiTNw2LdzhvsbWZtkVNjWQGqJ+6oqV07nizAFMapdMwmY7NV8VBu
	 +kOTGUisKgHgSQ8iDx9j3IG4nPTbmP+1D+jz83SPVlIZqlnxxysjs1+MQHfx4k1bcOVkH
	 bu/ffPdDHwpeMmU4tLtKm59M0xWN7GRGLZSGS5DnDgOvT8mGrSHvlzKfHiZqNzPnEY5U4
	 kTy5R1Fs4bVjjA/jPY4BVt6H6QeqPyOMMOwJtz/9QGkaX4QAI0W+ef84JWqNuunprSYtE
	 NRFdmKqcQLF70lYJVAr3oQP07dKVPqahrZamq27tRJa3+Gqr4379FpG70eHqHhA4EUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CpACh4nlGWIknLuQ8X8tmIOKzB9/WSwKWtOOz27dQtE=;
	b=EGnen8oVhrr8l1Y9IUQ4kSGQkShpdGXK6fLJulqsPCIVa4BX3exzqt3HQjeSg2ld7v+t
	 MPt5JHZ2C4liSt9tUJyFuEhY4M5BRdZOhfaI7oISFEOT+QcBbk7lVPSvz2SxCvtR+1xqa
	 I9QldvnkN1TDW/DrUvqFdcTyHnK4mx8tBzeO1AFBg2A5jj+zPR3MZmArptNu8Kl94n/xE
	 ifp90hsAfD45ueDIHtTdfYOegNlvOXH1gZnt5MowAMnioLSYRL3B9y4bAZua8U+n7w+Ji
	 Y4606S6ho9pUhj+8I4agEtWv/54/pTwxJkS0Gkzfza+bRKs1l7ZvQcPS9yutxRu2tJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMHcCMuF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03783606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMHcCMuF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BFDE1F00897;
	Wed,  2 Dec 2026 08:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199812;
	bh=CpACh4nlGWIknLuQ8X8tmIOKzB9/WSwKWtOOz27dQtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cMHcCMuF9dcNc9mgIZfgLXEYHuY2QJFjhnXDtACiIc6S4NGgijM+kLpmolqJjTsWG
	 uWTlcnaA+OZ8xg7NqV1hN9xCDv/GHnQpmtiEHpvi/9qXtMEnaewl4A7+/JkKgPRIZW
	 7KtuKtRVPQODDCnorlx4DmlyHmYOvRTl7MaZVlaI8ocv4Y/H6uDiU54mprYKHAeChX
	 ZQwN34IaNhIDBhFDz08zbep6P7ecsRJ4wmXzle4FCHefpWy336c8OAJA43X9lWpn8D
	 XZOD99femu++GwcPlIcUTJdsq+GgirjoNHhI/y6xYZMx1Zmj2I9zUkHoDT435tZdtq
	 7Zb524DzNIDcw==
From: Mike Rapoport <rppt@kernel.org>
To: Artem Novak <artem122novak@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] memblock: add missing newline to mutex.h
Date: Wed,  2 Dec 2026 10:23:27 +0200
Message-ID: <179619979332.1045502.4663425821618330209.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201093016.29746-1-artem122novak@gmail.com>
References: <20261201093016.29746-1-artem122novak@gmail.com>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Tue, 01 Dec 2026 03:30:16 -0600, Artem Novak wrote:
> Ensure the memblock test mutex compatibility header ends with a
> newline.

Applied to for-next branch of memblock.git tree, thanks!

[1/1] memblock: add missing newline to mutex.h
      commit: 8c6404817a9bb2a40a259df9ed941ead8327d188

tree: https://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock
branch: for-next

--
Sincerely yours,
Mike.

