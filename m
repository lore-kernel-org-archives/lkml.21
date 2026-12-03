Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280811;
	b=P1mg5BA+fYoVrxugO0zIfHEHe3WPKTGe+yDxB655ezYgZBbEtNfD82imYcWbvSN3hJP6
	 BpWIhm6OjA9vAwpa233hl8i2Zb5QwP/LRUexxDszz0tvn0NaFlw7fi3YcU4yT3BpVptA8
	 ZdUgxNV5nIhyPYeEtnRjbUKoQoynhTYkTrHvI0r6bpnVYPrios10dsYimR42bUqXTTujd
	 f2gqDmPZBTDggSIFI+hiMNBJS+0oY4SZLnmnkXEYUj80fmyJULWs8PePWE/OU8/KGFRoh
	 eeZSjTWsq49ei9cP2ZLh+QAxBv1BdTe1zeG7c6exJtdPMnMMUcsMF1wQOyirHG8VN2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=n5efIDuiCI489Rrf9gBCB35g5CCPE0b1PjvYOdanKj8Q6jayJB8CrovxQhZXdSsG6gt8
	 q5vYlH+asLpVehLls8kytDEOuxGIPx95NN5kF6UXOa5HRCsynUtb8M5/L2+5ybZClye0z
	 3Mxe6+ZEUNw4WbLHhbP/9+OnWpVzd+nSl2oSzMkYOfxIQtOuBVM570OJqeA/ILvC9S3Y/
	 rcZW5t9lUHXgQ1sfJKdq9ooUHGFaw93/ctEP4uL3d6WAgKTEHVjcd66+7h2ma39mPQak/
	 lfzY4NlNyqIMqPqbzpjGyUtUXx6zaqJdTnaFKDo+Vc7mRBuOBM9yw/nSyofGglW3aBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrhXiqtr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354A5606A322;
	Thu,  3 Dec 2026 06:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrhXiqtr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53BF31F000C1;
	Thu,  3 Dec 2026 06:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280811;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JrhXiqtrEipaHQirfDLS75GSh3s2crIHUY5Ut+Nqz7BVZqiaWLaMVAVQQUqUH6wjG
	 +x8kxUx2Ed1skxq2s3dmXYPcjMfuxnWdA770QK20uoBoH3MTGXrWw7iGU+yjtWjdc/
	 YjcTUW+NoUqQYIkuzKaGth5BLBD44cLO3zCIZ9PQmSM5z28nQaYfAeoXKeTH3+ibLE
	 ripfbZI5uf1V6qGAHjkdZMFQdx3bzxlP+SZcjb3V7h538xR+PlSDlmcrNNUdk2BCCn
	 rM+Ctu0EtZ4PK84gCj11mE6mj6APAAOjmdLDhegk34ywt0UUu4NKK/oTkZRdaqfrqo
	 vT1CYIDpusHMg==
From: netdev-bot+sinfo@kernel.org
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Cc: "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 0/5] net: dsa: mt7530: disable regulators on
 teardown and setup failure
Date: Thu, 03 Dec 2026 06:53:29 +0000
Message-ID: <179628080989.3305.11207706037145470433@kernel.org>
In-Reply-To: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
References: <179628050300.1224.11499384961750115678@mail.zgclab.edu.cn>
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
