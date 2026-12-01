Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107734;
	b=wiEtkq+oYcSECu/iGXN1XtP7DQTLpHkQDOUOYh2IvBwt1NO5NOPWtNU1RfQQM6+rmCoW
	 1E3e/G5HgWvRM8TQf+kZLGtIrruTHeQ17yXYXAUTfEZ191NanEQWdNnO5EdTcj51/uMhJ
	 zGYVuyOX35wI3FLqCi3U1Ozg7huivq12kwbVlZLL8jfP1jMWO9x5QyBxzlABiSkpwP/pK
	 SWhPGIcNZd8x9sEVtmERxzFEjTsx9Fu6pT+sKV8J4iSHz+DGNttvql7+D149/b/g+HT54
	 QlONqdOasZ6xy+Pbmn0deroJJxA/uMOEHkMnLKCECITFzD8d02CtF5pMq/mIkMjCV+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107734;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BSxLmLInmQBwnC2Wf2OpAP2GdycYAUKcySUxtwwIQdM=;
	b=3MElrdrVb2c/Aa6jj2lKpDwiv1Di/xLgz+ec5sHSyjzRUfb+aZYFx1ZcEvEFG1oFSJKq
	 MlKMQt1oXxspbkNkMKjrvrHRAVbnZCFHnWNikkdtfMeYHDVGgWCoezxBg4YbRj81MWxYN
	 aeO61nsDaiFpBFOqk+lHZUAIaK4PmthlHu2eDWV92txEhEel9qXErlT649JRt2HR4LzZY
	 dBkTYlGfH05X+RvDpmGtg7FGkEIWIySSX8UyignMpOFIe2rSzkIkrH7OyY3JHesJV2q3L
	 TFLYVLwhkJcUbPHGzOXDFrwmLdb3MZ32cgdKxgldeNvHJBpgzv93+RsunbW5owKbW8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885F4606A683;
	Tue,  1 Dec 2026 06:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 885F4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id AE18D40E01E1;
	Tue,  1 Dec 2026 06:48:51 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id dd5GsYVA5KJm; Tue,  1 Dec 2026 06:48:48 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 24D7140E0219;
	Tue,  1 Dec 2026 06:48:41 +0000 (UTC)
Date: Mon, 30 Nov 2026 22:48:39 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Gao, Jianfeng" <jianfeng.gao@intel.com>
Cc: "Luck, Tony" <tony.luck@intel.com>, Qiuxu Zhuo <qzhuo@nvidia.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"Wang, Jie" <jie.wang@intel.com>
Subject: Re: [PATCH] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Message-ID: <20261201064839.GNaw5tx4qG2Ax142y7@fat_crate.local>
References: <20261201053952.3686899-1-jianfeng.gao@intel.com>
 <20261201061237.GLaw5lVWS-zUBChJy2@fat_crate.local>
 <20261201061601.GMaw5mIcDzKR7q2jS1@fat_crate.local>
 <PH3PPF310D5CFFC32EB778FEFB16C2870908E4D2@PH3PPF310D5CFFC.namprd11.prod.outlook.com>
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
In-Reply-To: <PH3PPF310D5CFFC32EB778FEFB16C2870908E4D2@PH3PPF310D5CFFC.namprd11.prod.outlook.com>

On Tue, Dec 01, 2026 at 06:38:19AM +0000, Gao, Jianfeng wrote:
> Jie will pursue  a new life.  Her transfer this patch to me. before I sent to 
> Linux edac,  I need check if the id can work in the real WCL-R sku.
> So jie let me add the tested-by.

Yes, thanks.

Just remember not to top-post when you reply on a public mailing list, please,
but put your reply under the text you're replying to, just like I did.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
