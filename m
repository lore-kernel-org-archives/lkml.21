Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721189;
	b=pg9rzZ2V5mitycpbX19Ak/X6aqH+CT/cvpEqNMsHo52KOWF+tNn1ONCKiHQrOOhzbuT0
	 LabmDSQY7GVXJYDu9rjUt7rnLb5v2AhQ435eAPsJttnchAvMDbBp+UoLIqKSS9yhnb+Wk
	 wMGxSpYbDP6Fc1sHm+8osLI38VBo/TELWNvO7ptS9H5ju8ZnvfxI6Y8b/D3kPpHn3b9EO
	 /qJGhhnoYtdlrHWHh9ibhyLkliHmsEJOok4KFMJVzAcP4FD91mHn7OOBk777p22C5meP0
	 h9dJME18rwsq7QP58Ay+6GNYeAgiQ+I6U8J4aYy0yt/A98QqLqMK239Mb0dcSMHcPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=hBdUzbcLTaTDyu0aSiiCzSGB4nEi2k1uY4as2CPejOakFj6LKM+ADH7BnvP6qRycJgET
	 +yV+u5S7nF8kMqgbCkmtK+w5c/h66mtMpB5g0CHfeIL660IYC3RHaMAYYa5z/AQAdx898
	 lBzeHUs6eCsloACMwoV87aEmEzMZaGAgBAcvDfr7Qo1fgVgwX0R7TizglU52kO+tJE2z5
	 INe95LAgZNhSR/1QYkwuOdeZ/MDbZTIJWVyCoKMi3SyaurS1CSiZ/0lb0iS/9Vw2U3dnW
	 egOMLeT7sXcqCuVP7nFHKbDwd6gJP1geEfdz21YWJ39JPERejBeaLeJuMofV+jyN4yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnwamdl1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF387606A32F;
	Sat, 19 Dec 2026 22:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnwamdl1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A0D1F000D9;
	Sat, 19 Dec 2026 22:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721188;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lnwamdl1HT0itXwl1C2XmR0diEfUkVS8fE+Bb4kZPcV6AtvkX5ZgZICDtuPVq40qJ
	 P3g+OquuCqPJeWCUeFIl7FwveBMCw1G8M9M067NRJy1+9Q4o+TS7fuuyB69xDl8GBw
	 7wCI3P9tJ4+yw/kVHjNFabdybt32smX0gN1VJZocbu+vu12o2WRBWEWokggQZvBMCG
	 4K3kzLzc38J8X5fwa+BCzNNwsrgvw/zbrngI3Rh8+Lqm8AcYhewdtCWlKlfsCQ+71J
	 FfsO6HVG51S9X+l8rdQlXriNg07keFEfO1URh4S76usUVEkQ8fihOPWhh7b5HlMegS
	 162FKg6f5IhSQ==
From: netdev-bot+sinfo@kernel.org
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: dpaa2-switch: fix error-path port cleanup and NAPI
 deletion in dpaa2_switch_probe()
Date: Sat, 19 Dec 2026 22:59:47 +0000
Message-ID: <179772118766.382735.4595126804450160223@kernel.org>
In-Reply-To: <20261219225729.31587-1-davemadmaxxx@gmail.com>
References: <20261219225729.31587-1-davemadmaxxx@gmail.com>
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
