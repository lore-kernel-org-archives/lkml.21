Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029769;
	b=I1TZ52TkWNYhiF+qEO+dFkp7PZswj8pWjABAeDRauteewuT/CZcMEg3R1Hr6LsXZSkzd
	 Y5daZEICKVJ/8j/roXxQ7KiwUb67wpL2sCH8BpLTRX2pGqH87/Z/CDBur1QheiYAoyg5t
	 a5QaKfPM086OrfqcSd4XKWmZQne9Z/SN+p19v16rsrvIEz+aMyWMel4kWTSnfdxHvvKTe
	 ajXwdIJI4OaapkY5ty3dgxaNZag+0wMVnZaMr4itP89COBR9j0v0rzPC+Ee4jxQVHb0UE
	 z7GCoRMddk3vTH5auuOfiHBb1BsVZi/jf1wEwLyvMHLeX0FHvrgQ8BzRSwTTX4+bV2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=MClAwr89OZ9YTGfuPN4CDx1HzDo2QpZcEdkOTty7bsbFNTbzaqxBw8nlkaVhrCaAMFjk
	 dfC4jQNdbXYIRZIekYKrE9v8fVlne5MIgr9+x06Qqb+G0hydDgamBTutAmNBZhCk4HjWt
	 9aatyTbqiKCI1dWvOrE+6/qXYJJLg/R+r493CXaXNFWBUBnsJs2Cz9knkVfbfbvhVf1Il
	 l2em6Iml9pvMv7sOYqMKFVUzfyc0SWV+BgeI48GF2VJ/mtv5dCdMtzS+HPiD0RsYHdsjb
	 mybzgXt7Qf4A3KmpkR2L/meFsSc3JlfAF4yVDhdiZfCL5yPD5SoMJjFb6OoviNEQktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATd5MiTA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FA1606A31C;
	Mon, 30 Nov 2026 09:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATd5MiTA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32DF11F00898;
	Mon, 30 Nov 2026 09:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029768;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ATd5MiTA7meH7PrENfbxEK+eay7Yczp+lj95YmtGfWNlcnmcebjM6r6qOXyxf9bbR
	 z50J4fBPVUA9ZVM2OfiCGhWU6Dn9bXnK0YQvx41obEnrDAVDvOIi0ssA0DNDobIJ3G
	 vb9iewKgYuhYbAqhmXAdudwGkcXR2BY1D78kR6DJUQAskxlWY/eWVZzc7MOufMqlQB
	 LBzRR/v7bYmMvSQ/3CiEp2BVww1WlBPyNZhu54k+GV93yr2/RC4OLVWpMWIk7tHQRM
	 NtSfqOeoP/gcR1uCmsMsE5SkzxZgR2Sbz4TSWd//v44/rUvn/08hB7Qkb+FAH2nQCA
	 y3SMDY8Xkq6xw==
From: netdev-bot+sinfo@kernel.org
To: Binbin Deng <18983559317@163.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: sched: fully initialize tcf_chain before
 publishing it with RCU
Date: Mon, 30 Nov 2026 09:09:27 +0000
Message-ID: <179602976770.3305.173835781058214970@kernel.org>
In-Reply-To: <20261130090211.153867-1-18983559317@163.com>
References: <20261130090211.153867-1-18983559317@163.com>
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
