Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057458;
	b=jheIQKrSc6ZULxqu/T9LF47r2QcBYiDjD/UiDgKowUkC13p34IHTQIHj4dWwaA7YpDAi
	 YlJgK4E8N/Hwa43q26Fp4HDuEYfwj6en40hiUm3L9ZPuAGgVl7vNvyX+ew24ugeqUWn7B
	 uk4RvRye6oiZC9c3ikeXiMNH+ax5E+vFTnBvGFyPrqHtUod42+2uUG1+9q1BvTYDNxYot
	 rhuFHLHe0Nw0JyMlVnK+8oHrGXuBdUxh9O97JXKtkMnlbSvkxSX3aCH+fiNcWuFvRP1aG
	 lWWVeZDqkXQ/BivOYIlMPq949Bl1WyBN0BzYxfhzSiq7p7h6oiH50vT5AYfAC9AvhMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=BHHI3btTYWN+BDl0HXUFqVK4l4Je8VHJq56SICqoAAko5dgfZmHgIe1eyijhMmIUdUuS
	 qgm/3aBA2DMhgpZdvivUvjgaKs6BZ0oxdLuRFJzSs6Po1/muFR0DvC9rUPQvBkgNj6eKu
	 6/X0E67Q2AjEsMJPZafhpePS02DhGxOsMs3u6XQ/Lrh4ZaLLyVdzPyVFrd4i5mdMtevyJ
	 BTg2fISO7EBoKBkTAWSaMCFYoTxUnn35tgluSln0Evt+CeO8j3OMSJU80GC/7aXmyjEGZ
	 TZoFgb3RFj+EYy5GSu/ZacnG037Ad6SYzUO4xvZfpC84bTwRmhtGAQY/tthVYjt4hUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbrLTgnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA8E606A31A;
	Sat, 12 Dec 2026 06:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbrLTgnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B16B1F00936;
	Sat, 12 Dec 2026 06:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057457;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nbrLTgnQfY4vyKmWkN7/pOUMPhWva4GGSEVXH+g6kF8iebvNr7KQaN9SpOcqpeKra
	 TboYxKuXNZG40Xri0y/T2xlOZG3zr2S4PcCdJxaiS3r1uzwPRRUYLodOGtX405W2nf
	 ztEPjE47M97wP6VxnsAdvmUMVQijDj/ScUIufeLt4hFHJmRK1ysLtBsisdB6T0wnt4
	 w2H97p3fi33qCskLTKgsHnHwZMzG2FAR3pKWVoKt2trdh6yZ2AM8+s5EN/FM1SrDs2
	 krvBJ3fX7fVmAL35StwvcK2WANp+oiPptBFofK46vEou6b4C4UdhEVgvq4qGNKsKu3
	 riXde1wrRMf4g==
From: netdev-bot+sinfo@kernel.org
To: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Cc: sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org,
 willemb@google.com
Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU handling
 during format changes
Date: Sat, 12 Dec 2026 06:37:36 +0000
Message-ID: <179705745664.3307.12556074402269185082@kernel.org>
In-Reply-To:
 <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
References:
 <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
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
