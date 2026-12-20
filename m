Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780102;
	b=JS6bGuayLbUvGNxN/fsKM9JI00xXFvNSazix4rO7NDN5yUtbw2ozchn1gK02P8imMoOq
	 W9g2FjgbioROX8Vin2pT6qDIzIK34U1thF0LdprD6LUsG//7iq1/BSset6pxjZno6dbuT
	 jTQsMVtBT8oYmEGbzljnTc61dGUhe2Z1DaPr8z4ELih5FKXyCkuZBSk5QYOPwxyx4ZeLz
	 /oli9fxxfBZ2w6forg6HA/YcIdfjWx8uuWXw/dEdtsRTjXZIagIoiBJEPKiFoQsiSCM9P
	 DrsNv95skAgsvRyF+IPmPuTyKwP37RE10hP7ilord/Jd+2q7iJIhA65FdxPPGWEZHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780102;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QnQiVd0cn837SxHUO59+sHWAQpjZa1xTct390eajLgE=;
	b=3VvP1QPuqvpSFYHWW4TlDZ7RvR4IHLXXVhOdSYkodPpf3ccWaqeeEmEdEVsLhSkpvUDu
	 269VFgvtKvkH7M2TmUj04AMOYSqWqq0pH25sJuWPKg/C2a4TnVTDcK9+CbHBTzH29b+UD
	 gpLASp9DHgE8DDGTkBvScKu9ROWgGZjP5QIs4vWGfUldYnadHdw/q8r17eiiAm1Umodx3
	 LojOs3gX4AEZOxTFxufWUD1VMRlk4Flv9n/lGG1CCfTUU8f+nvZNYNTdSWUA7O2ZztPhs
	 Td3W06+HSGQzL0RrpAvCJmKzFh/O54pyZdqdbw0O/gpTCu+6hJcS0bsuvd3GEXrEPNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPQe97+J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD03606A31A;
	Sun, 20 Dec 2026 15:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPQe97+J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA441F000D9;
	Sun, 20 Dec 2026 15:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780102;
	bh=QnQiVd0cn837SxHUO59+sHWAQpjZa1xTct390eajLgE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PPQe97+JVgPKkEPkHyqtCjHmyMdmQm33xKZ4ERqSpMFBjAQm2TsF5+BqYPzwFcvHj
	 wyyAUI1JyXZVzNOR7vSqYQQB261WkNY1/6bzQbdC1n4GE3k/Q1YwyvReL+E2X0AA/V
	 U0aiwSQxoJbHrGW84xTqarTMAZm7YVPnjtAzEoaQCkdSwbgyjV54fBkaRrYryhzfph
	 3g+42im3pr4p3as0OhVkJM+3Fp9k87gGb0M5QfoWFsC9ycOG81jqreFKBYCCgVLTIV
	 f/iOVziAoig+w4ECtrTdMzR3zbJZYAGlAUD1LLBTKQaUzFp8mtmHAmGfJCKxaw9Xkl
	 mxhv690xkuqEA==
Date: Sun, 20 Dec 2026 07:21:41 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Gustavo Luiz Duarte
 <gustavold@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andy Shevchenko
 <andriy.shevchenko@intel.com>, kernel-team@meta.com
Subject: Re: [PATCH net-next] netconsole: enable context analysis
Message-ID: <20261220072141.292cb71a@kernel.org>
In-Reply-To: <80a1d42412778066627ab80928e6d89fe3f51321.1797538398.git.chris@chrisdown.name>
References: <80a1d42412778066627ab80928e6d89fe3f51321.1797538398.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 20:14:32 +0000 Chris Down wrote:
> Andy asked in review whether __must_hold() would let the compiler catch
> locking mistakes in netconsole [0]. It only does that in files built
> with Clang's context analysis, so let's enable it for netconsole.
> 
> With Clang 23 netconsole.o builds without warnings at W=1, with and
> without CONFIG_NETCONSOLE_DYNAMIC.

Let's do this after the merge window, please repost in ~2.2 weeks
-- 
pw-bot: defer
