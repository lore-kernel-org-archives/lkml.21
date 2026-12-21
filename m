Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.42.77.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877880;
	b=Twefa2Pd4jSh4UxPDsgD1gGoodvdjtDvDs6Q3DfgNoHpBZ80SQbRvBzPBDGHmGmWla7v
	 IRv/5RS4TsL9u4kxbLH2ksqNbqWAIB2kmK2g88ki8rcpfcSJy4thmgy/fZJGzuBoOPzgQ
	 17AczEiUaHK1VuSVLF/NnWyQx64T+5BMNHjRFcJmCNArWFInsM8CtauJJjwHjh5Ta+Zz6
	 GAfJFEaP9S5Vr7X4lOScGS4WMU6vRYszo7p5fmmCbXk470GWOoAQkGd63B8TZ8MvC+NwY
	 Mazrs8apO01kbFHrW/rHPlWQQ6GHwA7DuNtAEHlUVC+3G2bY1egt6O+H+3sz0h0UibQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877880;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:Date:Message-Id;
	bh=IkR0VLu9I9FZPJdWJmruyI19W26A05tPSupQf4qwVlw=;
	b=KJHl/EPfDtgBldyFkub5GsvU07w/73fg/Mh4dG2okqlEtM7e931jko4R3jD+ub+Lsa4Z
	 k/QPvH8cZydJ8B5HhaoWQpi2rTUIKXpIqW8cojE2mETMxblcAfsW7X5PzeVMiUkxmLGBS
	 0WOomD+GUxoxlAsN6uc2fG7hKq6RL8cGpI7CCElbv5jqh8eFvR+/WvGAgGYxECL92EaZI
	 2Bzmb4e75xUFu8QpCknm2vpKJRPjC3R0MhGZBiEQzaVIWqw+N8HO3nme8xAazcMfF1kQb
	 bDRV+MpVUDBDeqNiX2Fr47spriubj/YSh7ceSEkckW2PFATualMkCTdI8r4urB1+oeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ukr.net;
	spf=pass smtp.mailfrom=ukr.net;
	dkim=pass header.d=ukr.net header.i=@ukr.net header.a=rsa-sha256 header.s=ffe header.b=ieCNETLO;
	arc=none smtp.remote-ip=212.42.77.156
Received: from frv156.fwdcdn.com (frv156.fwdcdn.com [212.42.77.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71E1606CB69
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71E1606CB69
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ukr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ukr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ukr.net header.i=@ukr.net header.a=rsa-sha256 header.s=ffe header.b=ieCNETLO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; q=dns/txt;
	d=ukr.net; s=ffe;
	h=Content-Type:MIME-Version:Message-Id:To:Subject:From:Date
	:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID
	:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References
	:List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post
	:List-Owner:List-Archive;
	bh=IkR0VLu9I9FZPJdWJmruyI19W26A05tPSupQf4qwVlw=;
	b=ieCNETLOlazws7ap+mXKCbNdss9wcBPcK3xPptZx2Xah66HfcQfTAE8hFbYSbu
	AGVBtHdyb1O0EgUxH3fJwRBZicoCSVG7kxSH6U9lorDaBjkj3uN9EoOKjsev2+ZW
	FL7bPzUCIkdM7teBvzxzQ05xacDkWOp6q/tdsjEhzCdzg=;
Authentication-Results: IP=109.86.87.67; mail.from=ken20001@ukr.net; dkim=pass; header.d=ukr.net
Received: from [109.86.87.67] (helo=ping.eml)
	by frv156.fwdcdn.com with ESMTPSA ID F0ERbD-xq6oWnGq0b;
	Mon, 21 Dec 2026 20:31:12 +0200
From: Yevhen Kovhar <ken20001@ukr.net>
To: Hans de Goede <hansg@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panel-orientation-quirks: Add quirk for Lenovo Tablet 10
In-Reply-To: <auto.1796422945.625278000.jfv9rcex@ukr.net>
References: <auto.1796422945.625278000.jfv9rcex@ukr.net>
Content-Type: text/plain; charset=UTF-8
Authentication-Result: IP=109.86.87.67; mail.from=ken20001@ukr.net; dkim=pass; header.d=ukr.net
Date: Mon, 21 Dec 2026 20:31:12 +0200
Message-Id: <auto.1797877872.585719000.hcibvm6k@ukr.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Friendly ping on this patch.

Note: my previous mail had a placeholder "Your Name" in the From header;
my real name matching the Signed-off-by line is Yevhen Kovhar.
Should I resend this as a clean v2 generated via git format-patch, or is
it fine as-is?

Thanks!

