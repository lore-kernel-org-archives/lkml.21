Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659164;
	b=yQfFjB83jVOCf5V39QnBktYjAKjZZMP7HV6HXcO/ypz8F1oKbt+MK7UQWoTMTJI3Tawu
	 OK+ArNV8ucNERc5snAlDuYzRwwMN2nOarGpV3HEQakzIBOhkDB8x87uoiHknK/1NNDXLE
	 vemUlB/CQSLuaofH92BHUTIQ5uhD7oQjWEqbU6wnJY1jxCRtakjtfTzBGRKARBt5CRRg0
	 Xn6AAuPqW0UZH3vSAfWrNNbIheerdOkIPHhq3spqb/w9SCcpP7lfROeSsAw4VF280XGuk
	 ul29mbDaaxjgeEQYFGbpwrkDrwBlKyH3FOWgfNkSSd2V3qoBliI608s/dQL8F5ikT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OFk+KRsvO8ZIZj6EYUgAtMDLKj5swAW1gHvqqGN5+2c=;
	b=Jhaku7IbXEe9cbK4rZh+YHUZSMMAwxUdns+wTI30k4r7KAKRB2+dRpH8F1Xgm0puC8sJ
	 2UeNkF+MN3s+CHfWXPzkoORUv0f5ePmWFpISW7pRqLo+g66C/jgSn+RXhyhK6TvFS/nrX
	 PbBThdd2ak5bhg8VjEzxzHJGH+lvo77fJEzr54ktwcoVPBuoN6/44cNVJZxkFuQVrGDJG
	 sgR7IueQxTXGOepWdv0raLdhAt8uKXMMkD9p7Vx6ajELyqXlTXgtpFEU1UYTy+EghbK6a
	 2mvGUjsUw1tukbA6mJsSC1dQLcE/5iNe1R1Tq+LjKV3OE2iczKag0dJ1YuTEjhZGtPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/MKB07D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27C4606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/MKB07D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6371F0093B;
	Mon,  7 Dec 2026 15:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659164;
	bh=OFk+KRsvO8ZIZj6EYUgAtMDLKj5swAW1gHvqqGN5+2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P/MKB07DdtOBPe/Cw0TRTLUeINT5KfEx1CMathWr3daks8TiixjW2daug3EENoyrU
	 1319wFlhYlyOyuJIS47CyKJQ4mkOhsUYeWjH+RCLuiZ05B3+K6w3x2OSoldPK/NFxz
	 P9G0xE7D94pN8YYD2PxknXSjUCVWjwJxcNWFd4jDsIjIkbpirlE9C7jwvgJ+tl6+8L
	 U5o+Lu//ffhq+uaGJG+9y7K3ljsuCXDNemCwqUYG0R2B2AhWzTuuuj8vwvf07N9IUa
	 DJ41IDAQ+3FVyrS8NFcJgBJ+WGjy+sagerLcXwBRX557ubuoHTUNFKbQMy+B1Yo8fj
	 LkFojELTiokbg==
From: Mike Rapoport <rppt@kernel.org>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: update Pasha Tatashin's email address
Date: Mon,  7 Dec 2026 17:59:18 +0200
Message-ID: <179665914819.3555821.10367942906587836246.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203214140.906970-1-tatashin@kernel.org>
References: <20261203214140.906970-1-tatashin@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 03 Dec 2026 16:41:40 -0500, Pasha Tatashin wrote:
> Sending larger patch series through Gmail SMTP has been running into
> rate-limiting and delivery problems.
> 
> Update my email address in MAINTAINERS from pasha.tatashin@soleen.com
> to tatashin@kernel.org.
> 
> 
> [...]

Applied to all branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: update Pasha Tatashin's email address
      commit: 8c7fcdaa1f2b6106280afa6935956e697e2a284e

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: all

--
Sincerely yours,
Mike.

