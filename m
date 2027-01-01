Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764673;
	b=UMcjjUNCeuX2gq41iGwT1qtKk2ExryI9Z9kqftsETFC977T6RPxUDxHmu2gmkW6vF6rJ
	 NuWj7EhWwLPnD8O8urWOE+1LXk9QYXqiUwqA2Pw7q2o/7dx5nMlWjaFQyfuVhzOuDSPOc
	 JESdo35ekZGfu+1nb7G9QRwlwbHgKS0bdxoOsgKlbPAL2cSp8InkUsh8D2r7dlYw9vH+W
	 OVvJ9jEzQfAK85pW8gIG4hiainmEmWOC5LPgqu1wNC7LRJ5TI62rz51iO9fcAo8iJrfk6
	 ek75O9axBfwbdxcFFDjpU/jAKvtmb6O7pzvLbFYoEsi7ONg1bSZSZwnLcmidRn2KKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=IP26ab1447tGcCa2YUdIIKkpum/dPE5bmZX1CFvOhWrNN2PY9ULM+btCQ3METbHvK2uF
	 xpZyYKSzgft4P38gQ1bBLqBDprN5kO22MpCE1HLR+AAwumTfs8a08ExZI5WAUT2xSqzpQ
	 VLkDWLxxdZAwmAoPt6EL1lx9y/YjVbvaW25nwbNQVjF1r3HSX5xjgaxG5eaXfr2Ia2I4n
	 tO8Hlkd5ZaEaw5+K0lCacU0L8iGd2nTQA1NZ91Siu5cCQPeuasQI5hABtEiAtCWqDgVTG
	 r+Lu8evdNATrYLskIpDvpVGX90h80OoZPzXtmJipKXPB29Vn7oyLG9sTTN/0Q34AjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTJcSWzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28922606A31F;
	Fri,  1 Jan 2027 00:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTJcSWzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6802D1F000C4;
	Fri,  1 Jan 2027 00:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764673;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fTJcSWzS3AfgsA8TIXxwjf8YcC7IpzgLqKavswm5sxvsrdah4WGl/jdmxpDnvXwY9
	 9tH2bbFHwIoISexkWdxc+exkYv32h4Az4+iB/4Ji7LDi7sYP1yo1XvBBWrLi7Viyjy
	 4yoelIhlRP3b9w1YPgy5aLp0EJw+AMeKZvuAuNucq/J+YqpHjLgFwMkc+VA74bc1Cy
	 7+dSJR0aFVDoDamZHOXy6PYn2qZ8hlVQ0heXLBl2/QaK+gsyFg3Xa4C6ii0eFEothM
	 7YgM5RVTCqJTg7oilvYxtgh3ri2urrkJ/wTf4OCfJd8dPbLm+RfiLLYv+xt2I12cJE
	 45u12h0YuHO8A==
From: netdev-bot+sinfo@kernel.org
To: David Howells <dhowells@redhat.com>
Cc: netdev@vger.kernel.org, Marc Dionne <marc.dionne@auristor.com>,
 Jeffrey Altman <jaltman@auristor.com>, Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/7] rxrpc: RACK-TLP fixes
Date: Fri, 01 Jan 2027 00:51:11 +0000
Message-ID: <179876467197.3287.5342374923304244066@kernel.org>
In-Reply-To: <20270101004623.2197878-1-dhowells@redhat.com>
References: <20270101004623.2197878-1-dhowells@redhat.com>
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
