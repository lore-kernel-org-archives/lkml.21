Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928100;
	b=xzofVDapBgrraDLpp0utCB7O/dhxKKPpF/6rg/Sif1mHoWr3P+C023/7FD7bdAHszTuV
	 xuFtGhFrlYZlItc0SwsseV4gkNmRtTGIETODcLPKOnpmh4NggxNy7yNtAEpEqlE91AeMN
	 bR6/45ZHhDdpbv0nSPEN57swujx/NY/wchCiVIfC2Cb5O6V8fciwbQ9/O5Xh3m/TaRjlK
	 ATbCAiHMBxytiY6hb96wPmrlQxnHpnnCGxmAEE0lgT37zTVowsKD7810t8qgWU13UsNwh
	 GcaxOG7/xuXbds6JqNFM6t9FFJkbO4vkoR2pe9K9gpRtIgcfg7nPDLnO+4Hpc9+7a3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928100;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mynQU5E1Yfe4uIT5Cr/7EaHepEFUxJsPZE1kdrAL4Pk=;
	b=DAWq8zkQ0N+Gk+ypHBVGrpKRty2WXjPFMOPW+L0ok7RMRpRYyosiKL/Zqp4S/bDztMT5
	 2UryMU6HqKw3EL7MOgv6fbCyyLKfk0daHHlNMKD+1WrBRzg0IX3dNKMMiqyEj+o4JU+li
	 qCp746V32MifBta8Aanh8L+34GWU0u8EqMmWmcEtbYSOF1zZrNz4b1QhyPx+B7TrH3/08
	 gw7Twt/991Pk7POorCIgapuXPyhBSqGOaFEkSC4CTvoHT4VJ1QNZ+GlBoW1kvcein9Y/e
	 SQ9/k9+DLfANVcaIpprFBJQ4hVOmCNGd2cGac6/QsCs5M9y5Cr+KPXO9kpwI2lMlPnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0gjto2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C30B606A31D;
	Thu, 10 Dec 2026 18:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0gjto2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA89B1F0092B;
	Thu, 10 Dec 2026 18:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928100;
	bh=mynQU5E1Yfe4uIT5Cr/7EaHepEFUxJsPZE1kdrAL4Pk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M0gjto2Jk2Qtrn+LIKd16wk3mhT2Hl84/YK1Gje2k6QXYt+Bu2LhqHopuyu+a0IBd
	 ezFIdeOb73n0EFUKV7ERt3spVEpx00a86gByB/6mq5lIf0wmv5vbMxNOMplFrQxfex
	 KigT2G0jsRXpFaPwU8zYSt/FDFNjmw9bVRjwHl5nNQq2e1RVJIdIKn0TZqgjTroqi5
	 m9fWlXjgVeIvkzWXqGFjUN+KvcyLTuWXCpkBpbKfnWRHjB0owqceVg/41TOdZm5odt
	 JR/oHGCxP+keVbvgZ7VMLU3kO3jYngN8JtCW7Toes97tqs4KaIBZw96DwMlWramiT8
	 2asibGSDgstjA==
Date: Thu, 10 Dec 2026 19:41:36 +0100
From: Christian Brauner <brauner@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: David Sterba <dsterba@suse.com>, David Sterba <dsterba@suse.cz>, 
	Johannes Thumshirn <johannes.thumshirn@wdc.com>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: manual merge of the vfs-brauner tree with the btrfs
 tree
Message-ID: <20261210-weiht-extern-kinoleinwand-b5ad179537bd@brauner>
References: <axgEbddbe6gUOU7X@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axgEbddbe6gUOU7X@sirena.org.uk>

On Tue, Dec 08, 2026 at 01:21:49PM +0000, Mark Brown wrote:
> from the vfs-brauner tree.  Somewhat dubious of my resolution here,
> please double check.

The resolution is correct. Thanks!
