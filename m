Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385209;
	b=B+13zUcsH+lfkTSEmxlUjMLp0jeQFR3BPYGGZgGr1Hnu4JRGkNy7k80H4RkK7Vlr2UHu
	 2wAwtl70veMbDA+qk1+OH7Gu+MKd9gp3Gl6Vic9bY9WNhkcxP8iYKu8O5wK2uUX4YEuCt
	 eLDNsJg+t5yydr248XqytPmihaD5uJZjXhTYSMpEhfWjfGJKhOqblK2of2Pj6lXBf870Q
	 qpqknCLbmH7CQt2bDZH8zojVO3KXl/ICXvmD1FuW/62ZrkAqUaAdqeeA9ky1tWYue3IyU
	 fFSUVN5tmHXPQMGCcRBf53dgEQiJ14up5CklKSL0KdLinXtEUYoXlJrFPJLWAL1jYVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=sPaG1xlFj23hmptHX0qx9TXB0/UuTp2IeGT7OxziYnc=;
	b=mEuU/Wsf9iQTkgEKEcnnbDEeI073vbwpMvhD0wpbQLvIHotyJ4QBCFw0xVQjAimexl+L
	 jV8eXi2MFc3d6wIVVODv+fBWGZHki+O3B/tSODb/lY+gaEhCyTV8prKoGibXEn66VuAZd
	 pyIjzF8R3eNQp7ERcl45n0Mjj1uTBzRMFC5tPnah/pqsvxyA+CctTuLHAB0Ocgv8FnVmT
	 siYPy+POAM9x+e9kJVPN2/Ijz2xIWwBKChX1d17I12/drW525dzq7UNSi3EjVcacDxiAk
	 bzs9f34R4/DG+GN7YYma14m2QcsuFwO3SNU/bXwdYgOKJ1B1NqDI9ukbJJ2TIkWoneg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNEm+qjK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB82606A329;
	Wed, 16 Dec 2026 01:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNEm+qjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCAC61F00936;
	Wed, 16 Dec 2026 01:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385208;
	bh=sPaG1xlFj23hmptHX0qx9TXB0/UuTp2IeGT7OxziYnc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UNEm+qjKhszG0nDTXm+tH8e6FbdDsyLUu8O+o+XqQPqfiiQjrkxDntZZEdDHFsgEN
	 TM4WerTaZZ6RkclIzkKxkYjMvDzdHGdob+xDdKWig7K1KvSrr2wX+KY6NIMfQXY68V
	 tZc3jpteJgphFb6jLHzhBhUMAPB9LPp1W+OA4WK7OS1TQ32IFdubZO8bCRH0U4PeF0
	 GCiq0Db1F92Wz5gluigdiNpydJMktmvHKgEgdCqz8hs/L1D8aE+BhZ4wXR0IVP9Ozn
	 tvqyrZSAdUsLBhxFgDpHJu3MHOn+S5c5FwbvJuxlv0rSwEkplSmtWiOKKR5DR7GNGQ
	 KQnrhOBlbFjnA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B41392ED32;
	Wed, 16 Dec 2026 01:40:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] tls: fix length underflow in tls_enc_record()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179738520740.786282.3942983334618192914.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 01:40:07 +0000
References: <20261209193735.17030-1-mason@kernel.org>
In-Reply-To: <20261209193735.17030-1-mason@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: john.fastabend@gmail.com, kuba@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 rjethwani@purestorage.com, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 09 Dec 2026 14:42:27 -0500 you wrote:
> The software fallback for TLS offload can panic the host if a record is
> too short for its IV and tag.
> 
> tls_enc_record() subtracts their sizes from the record length without
> checking that they fit.  A length of 20, for example, becomes 65532, and
> the cipher runs past the end of the packet.  Lengths that are too long
> are already trimmed to the packet.
> 
> [...]

Here is the summary with links:
  - [net] tls: fix length underflow in tls_enc_record()
    https://git.kernel.org/netdev/net/c/4ad0bfe9eb2d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


