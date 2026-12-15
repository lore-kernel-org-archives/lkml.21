Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373335;
	b=d4LR5RRk6UpFAjJ026tAqe7WK9p2trYKmDdp0RPvOnRXj5qWHOqvI1tPptxUePJoICbu
	 2iMIhSDiLz86ZBEI64PzXe5CmleY8YAh5h8cDw3PZ7dgb2RFNnSHFNa4eip35llGhLgAB
	 uzOQnjWCSHN3T0J7putbxqdZAx85czN6YraKf7SFFf3xASE+yBkg1zsBARPXpDd66ed1y
	 qNvruGhqU8Y5GVip4XVwV4dONABkhaX5wlNDlj/zuW6Z3SD5hAn6xxF9H5hmuPiRqnFyn
	 afnVhcttgCCbzU76V9Qvtaw9kig0Dh6wKKAp28GgD7+MYxwBEbnKoMHx3eNxsH2uecQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373335;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=IqPPyxc82C6Yemycp5lwolnyiJHOpHGZGObjgTINzy0=;
	b=CfatGwM4gv5acf15p6vgisFn7aayATmBHsFB/ZA6FUDUo5sTrVfRRTXhwD77Z4RPJ0Qc
	 irSh7GiDNfhmaL7GcPBcduobr/1WHI6dzGVb6whXjXfiEIuAi8jD38WGwPXhaZb9DJnzD
	 O5PXxSve26PUHX0XroypapSrAu2JYG5+by87SycC2Rd/iD/YKEYyT6+++5SYoleiXIMsx
	 Tgdmx4SPMAfhopBBG+QvcDwsprcwOF11TUee23bNwU5k4pcMI3NxLWqmcLmFDrk65MR04
	 WF6ljNbOVuyvuaZ/3HXDUY7j2w+GVWsSzKcDfPIqVINw/jS7tj7aAJPax2tI+DOq5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjPMndqZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B110606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjPMndqZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CD5A1F00936;
	Tue, 15 Dec 2026 22:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373334;
	bh=IqPPyxc82C6Yemycp5lwolnyiJHOpHGZGObjgTINzy0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AjPMndqZyceVJ/Vj5bxwTqt7+4zSLiWHwozajF53FI3Dw9cUmrnJeaRbEfuyHd+40
	 dr1vJs+6xa3QPnX+UfnRa1NYo//Nkb47DDNH8QHc3bUc/w5l8xwzWLtGp16i1fQjc0
	 5P9idJasH7v35C1QUO2ApEoMlQh9o3A35k1Uob3DcCV7IzhHxUMwGmBFs5imrlT61n
	 2zGcvOxn8xur2WIdxg2PLZUDhTMKqrtlt6QUSqrkMEB5009d/eaNNWA6ctEliqvlel
	 1wpvz9MQx2cYsqKoRvfxl261CY6zFpJZvO1WyBu/SKzrLjrcY3HvixqZxHY1zKKpkN
	 U0E4JP1/fJM7Q==
From: Christian Brauner <brauner@kernel.org>
To: Pablo Fraile Alonso <pablo@pablofraile.net>
Cc: Jori Koolstra <jkoolstra@xs4all.nl>, linux-kernel@vger.kernel.org
In-Reply-To: <20261211-rm-init-user-ns-comment-v1-1-ca9d004d0e1a@pablofraile.net>
References: <20261211-rm-init-user-ns-comment-v1-1-ca9d004d0e1a@pablofraile.net>
Subject: Re: [PATCH] userns: Remove obsolete init_user_ns refcount comment
Message-Id: <20261215-rockermilieu-flugverbindung-brummen-01cab45f666e@brauner>
Date: Tue, 15 Dec 2026 23:22:12 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-61706

On Fri, 11 Dec 2026 13:54:12 +0100, Pablo Fraile Alonso wrote:
> Since commit c2bbd2db521b ("ns: drop custom reference count
> initialization for initial namespaces"), the reference count of
> init_user_ns is initialized to one and remains constant.
> 
> Remove the obsolete comment describing its former initial reference
> count of three.
> 
> [...]

Applied to the namespace-7.5.misc branch of the vfs/vfs.git tree.
Patches in the namespace-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: namespace-7.5.misc

[1/1] userns: Remove obsolete init_user_ns refcount comment
      https://git.kernel.org/vfs/vfs/c/71acf119bbd7

