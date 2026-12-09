Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812424;
	b=v/CdeV1cRXvyz+80StPOti7Iu4tcmRDaPQHi78I3SBerSAE3LzCm47aQwsqmkxXWoGiI
	 cG24+zr2jl4UJm+2ggMWuV6a7LGrAMNw+UaNPuP/rKGoe+VTlSsgQroBW+XAa8uwrngFu
	 UULaO+tFlPBuZcqjeiV/P58PxJRYWj4r5jumZmBtbA4cdlaRsI+2RW0rFt0vn3xnGImof
	 DgRCwrHdP9PuXdZd1fJvAY3p1JSg+odXTTVlqA8LcYDI3URysYw81gfeQ6csdg5Q3wE2Y
	 sM+mw5GewlMoWPcTnysdDfIb8y1FlbnQCbogxdlVJHHmxPD6u/5i+EQNMPsd5xRQAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812424;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oqVhZ1hGs/z0YJ4Jn4x6BSxV0oeBaTLsAtslau5N3ZU=;
	b=28chZ7JbgwQ3/FXiWGqTEOo75fc3z7WGeXo7ro8cEn+0NdT/fwnDGT8jTQJwqXiXJAZz
	 8ZsakZ4ldssQuOcBhYJ+WQJyb04E3I4HKd0BU6wrpt+v+2zoWpupTm4oQ0WvUcuStqaJz
	 LGxs6H5VnWwSf7PBl97dD/0CrHOaXN2c/LqCkNMt4pp0LGuJIl2pvX/McB2bWr5iIPSV4
	 GexLBee53ORgfplS75Yhcb7dMtSnBFR4hh4YKrHqfwYVrWbRZh2wwoDE7a7UeaWhSWpF5
	 yMzlTlFGn5+AaGydI642XZDWbhge7+kazr7QogPSVnujiiiA/NKf4QoNhDBPO4TSVqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KcEBWI3I;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76A16606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KcEBWI3I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=KcEBWI3Ico+YpQXoI6ckEfYugaX09j9Sxgejzpz9JOkACLEb5jDTCsmM7W6fhR0XAEExizLTkBG2L
	 l90uWnYmbGFXe6qctaXdNO8OeKZ4DfyImR36yTEUIf5VS+atfyqxS8OPHYqOWfLib/wmtJKVggKSLg
	 aykvRi2GBhUdJwbY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b192e80ad3-d27b9;
	Wed, 09 Dec 2026 18:33:39 +0800 (CST)
X-RM-TRANSID:2ee76b192e80ad3-d27b9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b192e81096-56c90;
	Wed, 09 Dec 2026 18:33:39 +0800 (CST)
X-RM-TRANSID:2ee36b192e81096-56c90
From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
To: Christophe Leroy <chleroy@kernel.org>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Li Yang <leoyang.li@nxp.com>,
	Roy Pledge <Roy.Pledge@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Date: Wed,  9 Dec 2026 18:33:35 +0800
Message-ID: <20261209103336.95-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <51da26a4-4a12-4e59-946d-3f54a9ded957@kernel.org>
References: <51da26a4-4a12-4e59-946d-3f54a9ded957@kernel.org>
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

On Wed, Dec 09, 2026 at 07:59:38AM +0100, Christophe Leroy (CS GROUP) wrote:
> I have the feeling this is already fixed by
> https://git.kernel.org/pub/scm/linux/kernel/git/chleroy/linux.git/commit/?h=soc_fsl&id=a8404977c6f938435e88f6d3e17a21c1b4c05413
>
> Please confirm.

Confirmed.

Commit a8404977c6f9 ("soc: fsl: qbman: Release the private memory node
reference") fixes the exact same leak in qbman_init_private_mem(): the
mem_node reference obtained via of_parse_phandle() /
of_find_compatible_node(). The __free(device_node) annotation covers
every path my v2 handled with the out_put label: the
of_reserved_mem_lookup() failure, the reg-property insertion errors
and the successful return.

Please drop my v2; your soc_fsl branch already carries the fix.

Thanks,
Zhao Feng


