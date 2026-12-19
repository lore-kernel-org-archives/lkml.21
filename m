Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711112;
	b=oSoMR8lcZt+dKlpfo1kHzaWui/aIVbgVOtfd6+bMfMM/n6vnJCoNdpG+jZFSPfVmlrfG
	 gkw06qPLc9vKd41411yh2BOLhZwo5/VD7e3rSFGJx1TVmrXYPX1tPQULehkQlBUSFEgUK
	 ljlQMVXrVCw6nBpQt5Az2BB0AK3yvPSOrznb9PpbJR5hY0kO8a9PHZ9/agtFN8+glYLuc
	 cnqZ/1W1bOlDivberuZUn4Wd59nxisbfh1i31VPj+pzKhytxxmSmPRL9OkFtPKdj8mXyH
	 vD0os9uXu9ILD/jyzOx5HkNAVooga3O2al++Ss1sgWtoe1JyXNsXBERhNVThWKFaU9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711112;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fn0ufyoRNKp+kgEFO8oE1lbH8ar444OUBVUXsSdhpTM=;
	b=xqZ7O2ByabJmM38gmeckgDTOMXxd+iCIGTff1zVvwUpbJ84U9JBTpSd16yEINMUcJCPu
	 LYWnTrYMTjisNA49vcp9mQElc3ni4orsnLv/IBfvH3DiIxCTKXQM2BkY6FzQLhvjJADZo
	 rYqt805JO7Y8BVux4Xvb/6QDtWvEGclPSteJnNINwxVI9ECdCA6qTZz3tknMlT8wHHx36
	 uvJuNOEGUtjEz/4Ypj2F6AJ5vDa9Hx8TRPOkwDY4hsG8Oq8LpjaGGY6wma6rK2/6vJE/t
	 4KyMehsd6zMo9xaHyG0lgVNtYhxMokmZ0M1uH5nl6kzlH2mSzpHiw0rZT1qh1cnADtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VakQ4QUW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59241606A32F;
	Sat, 19 Dec 2026 20:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VakQ4QUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29C81F000D9;
	Sat, 19 Dec 2026 20:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711112;
	bh=Fn0ufyoRNKp+kgEFO8oE1lbH8ar444OUBVUXsSdhpTM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VakQ4QUWsv+LhuA0Cg4GQBfr3A7jGZEjCass3OKlJmuG8N63LlRgYIusuUwT01AbB
	 FvjRLDLoEqjGf+oxo9G15pk6uyy6uL5RTOYsvlrlRUGOSxhF4AD7FJeX7upiqWOMKm
	 Sb/7Ekvw6WZWNaff3tjfVjpoHcC+V4/4lEZ7trkkEMKYzEJaGh4Wvl51+DwUkD5bK2
	 ilRBcz80RJgOTCr1ezhOSjmon2CTzsGTREjbHlaHyWiad1NL5yC/BxHDycOAGQBzSi
	 7mMQA4n1umWBEzSGXbeDUPos4KDuR+h0VGFuyw8yKGl+ZXT3Hjjirl6Jl9Zj4m1Om4
	 stnoHKIk7RSEw==
Date: Sat, 19 Dec 2026 12:11:51 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: <subash.a.kasiviswanathan@oss.qualcomm.com>
Cc: <netdev-bot+sinfo@kernel.org>, <sean.tranchetti@oss.qualcomm.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <pabeni@redhat.com>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <horms@kernel.org>, <willemb@google.com>
Subject: Re: [PATCH net-next v7 0/5] net: qualcomm: rmnet: Update MTU
 handling during format changes
Message-ID: <20261219121151.5aa1f7b7@kernel.org>
In-Reply-To: <000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com>
References: <20261212063218.630945-1-subash.a.kasiviswanathan@oss.qualcomm.com>
	<179705745664.3307.12556074402269185082@kernel.org>
	<000701dd8a04$c353bc50$49fb34f0$@oss.qualcomm.com>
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

On Fri, 11 Dec 2026 23:48:14 -0700
subash.a.kasiviswanathan@oss.qualcomm.com wrote:
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages.
> > 
> > Please do not repost the series just to address the above. Instead, reply to this
> > email with the missing information, so that reviewers can take it into account.
> > 
> > *IMPORTANT*: If you do repost (for other reasons) - please include the
> > relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think that is the
> > case please reply and explain.  
> 
> The cover letter has this information already. Pasting the first two lines below for reference -
> 
> "This patch series addresses the code review comments raised by Sashiko
> as part of the rmnet coalescing series. Changes were tested on QEMU only
> and not on real hardware."

And which part of this quote answers the question "[was] the issue was
actually triggered" ? "Tested" means you checked for regressions, not
that the corner cases fixed by the series were exercised.
