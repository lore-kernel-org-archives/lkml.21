Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966563;
	b=CbHxZamyMPoZxuQBrsG6nZ5p0RKtZEetx6x274uw/lQdfPvDZpeJQdBI39NVoWLLOx17
	 UbJ+b1ACxg62owfaVCS7WsVmf9DAWj3uCjY1LehuL+xW9eubK7sb1IHt6RM7szmEOaKiT
	 inb1+/r8dKPOxwbii1TiovowijuRVVpUTCtRff6yaImLNdH5ZBSKewpkvDqX4W822HGqy
	 tuwIDaX2i3yNU5Aqxaa/dwj1w9BOrPe2Up7NhwTgfP+gU1XTFcuvBEVaaO0RTL/KWerm+
	 651f8xyVLUX2HcodU9sWgmRbS13iYwpPBq91KxrmjwBNnbbFQhXiUFTPWrv66bFaTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UljDYpCslowmP8VD2CPWiOqy3y7W1I7G2iYQRZJ4aqg=;
	b=4Yk0dUae1HrWN9Dvy5A8Rb4Sas3q5GtOXbs2TLF7W/5Y+g3w8P/srjVvUq045UVdED3j
	 5s9Cq4RmNI8wGh0BH3AwFdegeyGkIbl29wO/mgNIUbddjmxWVhvNbrkSoNZYLyz41DOW+
	 10EPLlSz8Y2CU5dDmQl4di9/lYT5/TclgAdEByl3svvPUK2uhiCGrLaL7IFvNTi7ygKWw
	 MkNhqOSIweaS1+B1xfkIJDb1yW6/2WxZNU/cmo8ZHp0gjxuOKHoE0N/jHjrY3rDYfGmkz
	 V3DOcM3mQW7FF7uI9ybzFtVrW6Z22RuVuASJNFhbUkLH8GSzoxGdsSRRIj40VSCO+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXyXcqrv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BDF606A333;
	Tue, 22 Dec 2026 19:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXyXcqrv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F191F000D9;
	Tue, 22 Dec 2026 19:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966563;
	bh=UljDYpCslowmP8VD2CPWiOqy3y7W1I7G2iYQRZJ4aqg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OXyXcqrvkzMffPmn0dJxTR6XbPvkiEtjNHR8Gr1ITPd2emVDD4iBMDS0RP2UvlBCz
	 ttABI+Q/nzC3qBWzWANU4a/D1o2A/j1wcOyo3+I2a3PO0zfbPII4wQdhVs62mwpkqA
	 ME69bgGohJYt9znd9BWuGkC0s3szUvpsOFGjAsPYDlPeDAtSo2NZOsPJWQjzGbhCH6
	 uLQB6S64RKQWRmOXk+wuf3EY+2LzUZ4AHe911+7NGm5a3CRE1EYbIMFKG5ZJcLYM07
	 djZ5EhTUTH4LQWjjm1fibgg5FzPN24i2wtX9nFtFbWrevDTQfwaNeo4tAwcFlBGaGr
	 rTgeWA7q2mNTw==
Date: Tue, 22 Dec 2026 11:09:22 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic()
 in ice_is_arfs_using_perfect_flow()
Message-ID: <20261222110922.76537d70@kernel.org>
In-Reply-To: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
References: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn>
	<sashiko-outbox-281782@kernel.org>
	<179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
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

On Tue, 22 Dec 2026 02:54:20 +0000 Yang Wang wrote:
> Found by static analysis and manual code review. This is a cleanup only
> and was not tested on real hardware.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed

