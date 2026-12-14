Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219864;
	b=fCKuzNTmbuEtUV9ZiiFAoxXoue2y5FQQQwGPvYOSn/8Gt9kQDtCVYzmJ9tcCseHATVV7
	 g6e9e7r5hbIDhuCht6sjsxW50ikhMUsMV9jYILXuUsy3M1xSqB3eYSVoATZuI8d0ui9Uv
	 hDZ0YyS7vfYvi5q6gw4ElOVcUX1pe5WboazzCiIa3Z4ZOlzcuEzfRq30w82HIAM2/kX2s
	 voNy+z2LJuwbQXoe/oCq+wAWSeoBMAm+DqaN07NxFYCW76dSrnmF4RUVw0s112HHsdUht
	 o3ZI+3O1AcdpGiJ4uHhC36Vpj3BwAjKaMtZnCVo5SnyO4fpLHopwwtpfaLnf3G7Z4zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219864;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WtNjWvIeiIB2Pzv2igIN9C6vXdVVNGDDlFhX6CJvT0c=;
	b=sAsQJKLIwGPntfhG+y4bI2QzjBrpSw4xuzPM1U1cd5oZftTBb28DHAcsvu7PUdqnjBlq
	 i3C6IBd+/D7rFZlxEAiWiAhJ4CfeK0JCMN6mVfHhXL2UU3ZSiy4DkQh/DeHQ7NvuAenjh
	 57gYeM+6lNRT1gZqcF9oFGAvGOs8tYZ+pt9cXvJ4ayWRvULeY4vLZYjw9yAuyO5HFbfY7
	 2ESCHg/uxo9uqHfojDvaETpXikMIDOKO5a0XD/jiKlIoZApvc3uqez7CAvwg3SDzAbiEE
	 FZi5jfc7JQvu9YxqbKb2naLNbpzcT5kF+DOjS1RpL9UlA2MLk8OxxOZnDkt4unx107w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiRPvxDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02931606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiRPvxDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD7D1F01563;
	Mon, 14 Dec 2026 03:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219863;
	bh=WtNjWvIeiIB2Pzv2igIN9C6vXdVVNGDDlFhX6CJvT0c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fiRPvxDU5bF7MAFUDRz+pfG/zpG83V5S699tu239OcqmS6v0+KFfrc/XelADokqi/
	 hjzbLTGGYYd01MSQ67tkl1WLsAmPg4ByPn08DQckK/NO00OXtCBAMTe4F4jEvWB7VG
	 xmb0/odZoeP1Ik3gZKtN6wK6lnaIaChdrB692HUVlDAzJwrlzt6Neru8XwrRItQDDE
	 M5P61fW+cB4XPrNk0+tvMRhk7ztrRpgB6NASeZGpErYZEecL8RO9bNuKIYWgzqq8H6
	 dC8j/CzJwyyBP/R4/LLZkh/gaZ6VlR7ZPTOQKtGAX1XRg46iNuPcugBx1oBbmZHuXK
	 MjnGSH2fKeNaA==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in
 zoneinfo's cma
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 David Hildenbrand <david@kernel.org>, sashiko-bot@kernel.org, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
Date: Sun, 13 Dec 2026 22:44:17 -0500
Message-Id: <179721985764.2127881.2660906411046790406.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=536; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=nTuKINoI4IsDJVeITxOu0zfckiNmhV3ddxCOf30Rn8k=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH2YVX2WDxcYZ2hFQOpk5xt3apVs4oe9zftrej
 wRu+/i2VVOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9mFQAKCRC7dyhM23N6
 3rEyEACc8bKLKIDq11i35Pwd4XDdzaj7rBwE7E7jFS4MGfq43cD3tdcazuUV/vHACSOmJ5y4cQY
 q0BO/nWMVYZXeVdtsjHbYZXwmy2C/5pY2H26BPLK3XATZJOepoV/v6sPYW+s4HHs4DET3XbweGm
 fLwx7N7kDbMV6bN1gxLDxtA1bIsosZtrDs+4QUxTGh5r8K9fO2o/6V/XYrb7vQG5lRfz1PbiTxr
 BXqVDo0T7wW7HdORmXsDMyFXdUr2kA4XznKew+ZZPoCcL/ZSx/oOf27hYPL3vJN87oNJl8etmpO
 s6PDRCcz3ymThr2nzSvjXRxckdpl5kLN05WJADg/w6x8Zd/ruE9wygYRcYT7SYc0L/U/MD8/yKH
 /Stc78V7Abf/j4Hmou+eN0//5vlTDcsknmJ4fmoPEcBG+A42+MyNBa0L7REDDH+H6FtVa4O25Q2
 LXjZPNZACtRsYt6EB6pbllU5//ppd1ce/DKUL/Xo5BWcgMAzVCc1P8QhSSxZE+qpxde6mjPtnCW
 voQs/r6oyK5ZxpZHLYj3GUlQStlLF1QxG9EgNicbtxHS73A1Sme/OhVpnmq38jHPHROUIvkY3io
 80Z5/kajxgKN+0iZKjBgqdLdH5QoLQcdIINIlnGS+owmMV9X3eq32Q2p8SrpINPEhg6ZoMpkSBZ
 nx1ZsD7l4pcZBxQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Sun, 29 Nov 2026 20:19:22 -0800, Chris Down <chris@chrisdown.name> wrote:
> mm, kho: count KHO bootmem in CmaTotal and in zoneinfo's cma
> 
> KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
> so its free pages show up in CmaFree, but two of the CMA counters leave
> it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
> /proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
> kexec.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

