Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174767;
	b=XFxhxVO3PXwA4wb4/dVa2NZ+34eRZUAWydbg/u2wLMWRLxfckOYWFTeNZ2KcrxZHWU4X
	 Nw+xX5Ks5eu/WUBSOafXuLMIU5TBmUvrA+A8W0Rl6DyJ6Ewtouj4IL333rhJRu/B8NtnW
	 qd3BcK4EDWPsAotGVOhvtN1z/oGwcGVKDEkTB+/Y9nerj8dPdc4BbG5V2Fg7lY0xV+UKF
	 o3c/eYbVo+X1varvToCPjgdAgQGU+AqmNKdjDpyK0Zcl6ZAHKN4hJ9BUsGCxhCtZ+BQNN
	 oXW9w7Y0IkX1j4pb7jD9HRKATcgW3h5kqQsx9/LAaL5OmUIv1R4l5q5YZEAkUevzR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=t4mhzOsQ2esy+XXS30ElObltxaAnc8NBYIoQ3HDkH3CiwPdzA3R0x6sAGqxjcvp0NhBN
	 O3LPoPsC2+IgAM1MNvfcXAwDTIUscy+nkX18BDoY3W/76VD7tp3t2eurWDSlk0JSOOIFR
	 2ywGqzA6TlB2QJV6MAmS7UN43Lm6WhQq9GbsrN15eeI+BF6/MofkZYquGEUloyiecWPMZ
	 dE05t4OUz3q0tIuHY9rw+xqpP3upaZ1D/FZRCcRuPh6/QEttIE9YcmBqhBQrP4iylBQbY
	 nPJZfTalqsf3/L27X8fqoI90jM4KTxdokf+8e3FGuN+eg+LRr0WsK89CvYaUhXhE80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzpOg0pj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173AD606A31D;
	Sun, 13 Dec 2026 15:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzpOg0pj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F64E1F01562;
	Sun, 13 Dec 2026 15:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797174766;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nzpOg0pjP1TEHNWAThi2pJUR9bhlrkS94XZfDeFJKEYWa3O0I2GW2++9d+XCN3x6k
	 CFkrjfEU41nUFmqNoGCmyaA8QEbnMEWmQ6qqwgxW7bMbrptPApUHKza7MdRsUswY30
	 wyY97Q2VMXWtXGZ3GoXPXX7Vb41Jme2cRq/U0oHLk93nhGDBnGtrlrxZ1jsQuxPixM
	 q6e7Yh316lYE3dC70IYpQFuHHcSgp/CfA6aCQ3h6nKl5GYY5567sx/xvaED/CMpL2l
	 B/HOeNkdrrQXdjFlQZNJBAVfd3frJrXs4LaHNXeJNBpjH8cG3OydSdDtds1sNY/Qml
	 +eL7FDp6xJG+A==
From: netdev-bot+sinfo@kernel.org
To: Kerem KIRMACI <kerem300yt@gmail.com>
Cc: Richard Cochran <richardcochran@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net] ptp: Create debugfs root before registering posix clock
Date: Sun, 13 Dec 2026 15:12:45 +0000
Message-ID: <179717476572.3294.2178899359853760613@kernel.org>
In-Reply-To: <20261213150736.1791-1-kerem300yt@gmail.com>
References: <20261213150736.1791-1-kerem300yt@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
