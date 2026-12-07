Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658172;
	b=pvZerKJHlm99Y5qW+MYuHEOeQO5BAdH6cpB+UpPiCEd9XcdiwKSaPckUjb7vgKTJVTQr
	 4sju/J2FR08rcAQoO0G96qyzOv4WXw0dOHy9/v0XhJw6GOyUIYSjDbTNsk2cKk7eVrShp
	 LEcl//8QidCVxdzBZSuepUXR1Hxwajqi921BAuEcmpFrw7s91SZPMhvI0cJgRIePOAeiX
	 Pm2/f20vNxcPpQaIisJK5xDn7xwb36T9OwDlBEI9pvvnISzRpWaOgo256F8PzOsQjwzZ1
	 eNt+EDSjA+BaYgaBZKKbllpSeBBxPprf9/FbOpa+B2Z1vPG0U6hmRb/uC5VMPSg459w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=Ucg74K62Q26AdGCCd0Ph17h+EUO4YsQn/9zlfLMycLTaRD8JzZ47OqywAVZ25xbE77kT
	 fFBpya1KTjkfOg/Fzgw/nKpB7m7dz5YMSWFzZjCLi/Pm9CYdmnMycXDerO0Q5D2bCdH1a
	 95VZvAFw48To86TbcZu9wAJmq5RqifzbzY0/ZzZExEU7sDTFglOv+rne7cSeUi4SRFsoE
	 ftpzPVj2FPxg0gy0Hu+BkdCTMI7arHLBcOxLappZ7HMehb9IVxgXmV0t2f3hlrWNjM9qe
	 qKZxbXlTsG7IbjARoLsHwyOxVsZGh1RzZ9yQVfN3/k8aIXTUsu5SRQ5fRFrPxEjfFvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRlzsz0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA42A606A32D;
	Mon,  7 Dec 2026 15:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRlzsz0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455651F00936;
	Mon,  7 Dec 2026 15:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658171;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IRlzsz0HNVWCXEbJlMAQH8ljZC/D2YZ/qbwvOy6U0j/qhXx6C7RAIRbNhu6GEgpb9
	 Bcl+3ETrgRLCIz5uHLQa/LtqDO6r9+XFJ8lEsNDg+bitB8XRpRQzTnK+g2KSmU+JlN
	 k4P31FjZDGfWNRzuglqG9pUe+1oGyFh5KYCNxD+9YZx729+kxvdsyv7k2td/RSQOLH
	 //ALmpzdIdcg2prsapWG132TGw5cjMq2C0L9wr+8fGkvMw8H2KmEQvcA5SFqVlFthS
	 W6HOE5bi6Y8c76BR8HaIoPQ+lEq8v2h8x6+XoQ+8yTUu66IwC2r1FOfKRYiuKRqyfB
	 sTZH21Xo98XFw==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] ice: map 200G PHY types to a media type
Date: Mon, 07 Dec 2026 15:42:50 +0000
Message-ID: <179665817086.3307.11705886694527164035@kernel.org>
In-Reply-To: <179665804477.1184304.5098156870738807181@gmail.com>
References: <179665804477.1184304.5098156870738807181@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
