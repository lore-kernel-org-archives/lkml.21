Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825255;
	b=R9liTBz7iRfHPZZ4K+czycRNgJ1wS9kVhCEjA7s2ek49Mo2aF8p4B6IfioW9yPhvZnIE
	 SR4K5bBonlQJSVNMH4rHvXZgEKwe4ZA/eFomsTKR1tuuWNBPGtWKxCaGOQue3PseDe9f2
	 NUAeJ8a/7O+4B835glL25AtVT24zVdQ/cv+7gQYdZrDrXtuHWwy7nSvYruHzMKGnV3qhU
	 Z8m42r1MfY5K3nrz2MXT943wYzXebiEsnjfoFMMmRHhjsouFoZJKhG6QfIrTFsrm1GbtI
	 Ao07yAWYGzLacgNklT4fJ1M4FtO9kcpT/KSOaf73YEwpZeDwIhxrVibiqU+0MyfZbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=LCxxFQQ9F5kCFlRGeFfy3ADyksN7LelQ4bP7SVYBlasTmSwtYBXBmE3Vr+OaJ5ftQsFD
	 0wkhnEPUuIQVzNSkKhtqlMkgjmWuuwDfHZKBrc1gp1Z7X9uJLAQhX5gAj7TUa/oG7tDLb
	 XKFUPdNPMcNFodtJkR5p3Pd/wmM6DS3JoLgYFuJudLvkOF8b2XCDMxDb3bW1DuP3zGsck
	 Afe/fV0Z0Ghmk4KFTImyPL0J89EbR4/vroCpAOHzUyY2PR5T+kMBKbU1fB7NwhoeCuphg
	 5bw3EcJvl6qEY1IbN1bBupScQ+Fb+TSJ2pVJ0Qwm3//ti9LxYKCT4fNzNn4QrvqI9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTDh2Wne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4EB606A31D;
	Wed,  9 Dec 2026 14:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTDh2Wne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C68BD1F00A1C;
	Wed,  9 Dec 2026 14:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825254;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZTDh2Wne2s1WMup/19DjW9aXo84GxtXFFrr6POWemyOIw3VwxA983HFPTkYve/gZK
	 D9JmOJF4P8CwRavC3O0IvzW0hsLyOx83vYC17pmlq34UYYZTLcXZICIhm20ylguVqd
	 4GSfS5wuR8z/+IWxyE0Jj+wxuSILT3GPNS0EAws+VhAz6+rYlSzQ4VSprJrhydv6k3
	 gvSmDdk/1xkB0AyVMx2bEzs2oh4ve2+DPGg/42/983p9UNxln73qkgz7xKi0T5o3Fu
	 hsjU8Vnh5K885PePnDao331Ff+BpoBV5XHaj6tudtXSQ6pHGYQB2fVdiyWebssL+/k
	 sTjha4T99F+Pw==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jesse Brandeburg <jbrandeb@kernel.org>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH iwl-net] i40e: report media type BASET for 1000BASE_T_OPTICAL PHYs
Date: Wed, 09 Dec 2026 14:07:33 +0000
Message-ID: <179682525332.3307.7838914655527127855@kernel.org>
In-Reply-To: <179682504540.1751088.2207882516178221625@gmail.com>
References: <179682504540.1751088.2207882516178221625@gmail.com>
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
