Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869303;
	b=SU+vT+RB55VReyWWts17lpVfWkm32dTapUNMXVh7x1PaaWQ7hpE84KUIa64aV/tcaWPu
	 yjURQ7uoixjXyc7egyXst31zIApM3xa6UaXpbjqqoGLJnHsSEjKEqh6hik9IjSLqy6iRw
	 DUam+iOk4bLantaOjhTKr8NX92fMLmUMjSOKpd761wjfiZWprfKoaeQyNZKG5Ch2ShpWo
	 8JBtUe9f/sgK+5lj1eHR0dPu3qn5/oa4ssRnnkVrhoLYgSBwLqzfQ1WrvLUBFiDi+7HdP
	 5KEEpXXhWHeBr0+jJ7EqR8A6EfWiYRemUirNTIoxZnGUzIukunkcA2ZNWm3MRKmscUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=O+4xBMI2oLlV+MSnZSLWmb2Tiz6iJR/6xL8rKePjqmc=;
	b=Rm1WVhrdTZCAZNJvKy6nqfrcDPv6F45eeI+E3ZDGUN9BB4BFCz+I1Rx01pcSgswUGzDG
	 ZANabaSNw83NYLpPk7a9yvpoHzDwgFSKgncTvrjVoyk8JVz7fq7hzHlfoeDBt1R607114
	 8E1Q6mK3qaMh24AI6EujwAB+F9Lz0Xs5wcyebYP/S51sQS9a3ub25i96J3RZSFs+K22EM
	 KH6OHHdWbIhqgxtVdc5jJm0aYuETLEJGCG8Ck67kPBsYaeeqbGwARu7+sJUyIVYgmhkV0
	 hlYD4q7+qNamhQGGwnL39rNK9q/cuGNDeDpfnohABYqbTSsw8xrOfFvnQlUHw0FsQnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P27xL5+F;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7139606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7139606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P27xL5+F
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so52543b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869302; x=1797474102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+4xBMI2oLlV+MSnZSLWmb2Tiz6iJR/6xL8rKePjqmc=;
        b=P27xL5+Fgn2TQ+giW3uDVs1//Jy8K/Ct4SFnhBPcNsd8txtj2WfSOZpjFH+fLmZ0vP
         wWiHI2acZP01lovPQl+0hozX0hxOTay5sYqe2hPIWLY7n/XAQ4QKqO/X2/Cv4un5KxxJ
         +OrHr744tZPQBSWYgC9h86kkLbea7waLtw6ySkyWu/zi/U87mKjckx1yQVYQhjiKMV1v
         5n5e7UckNqrRbmvyW7hOVKfMJWrAtebTP9OtdsXq2B71BC86Lv3sHipxMm6HEPRGSYbM
         SNUOqMCEdgC9fcanyRfIxioy5LUPIIJ8Nxyc5X66yLjCTRaObxw0xSE48ycAS0C0yKUX
         XOlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869302; x=1797474102;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+4xBMI2oLlV+MSnZSLWmb2Tiz6iJR/6xL8rKePjqmc=;
        b=T1W76SQImn0D2ljyo4dqX9deoz1b0uz8D/9CVBIgvuw06lf4l2ca1SyRfW3dkrBr7d
         OjThOclMOgBrWDAN8gXumkTdWEok5QHD4aFNa4MlN0jEWUVT8+03V1aBegqX+0rI2cZI
         9Es+gUzhTVPbXkydEIUcRk/2Milw5PU/Fx0UC5DgTuQDLU93d2UAK29i3Q7r5wGQ2Sz0
         AHWNsy4rEvjtash/BMl4mCGMYZo5WrENHH9pJKoOdZLh6dGIda+Jo/Hn6N+LqkCrNAGs
         UhOablM4cwz2cniItwRfWeC+z53EBAP8K3mCQy3OUUSneOozfdOYL+CF5BJxpT+R1b82
         TcFQ==
X-Forwarded-Encrypted: i=1; AL+hErH8B/rIZxa6kuqorXGzob5rEaYXGjVSLer81iiMhJy+DJTslP6YdgyMpg7XF+sTIExnKHqO4ZHQcf3aFXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOKGQlZTbVeCYvjYQ6gdviXbodjk6bUrug/02rZNEXs2//iZxE
	pjj+Gmbl2znBhsm2H5dvtkl1R5OmECT+xKUz+Ng0jdZqj5ENMMlDG1QY7Vc06Q==
X-Gm-Gg: AZFdTZez4ReVgf3DlZPXRkWDzSPFW6qmPP5kg5pHT6ofcF3FiwOp+K/B4s1f+fhbUhQ
	OY7fuIclS988osYLl6mLpNL/3fY3zKBvrE0baIy+3m+RNtIakvxGjzbbfohEp5tTMf+Ln0DlCBY
	Ef2MKcTdjk7AnI/ERrrtlK1PA3ryv3nVz+5VyxleecWUqdliK2DX85pUUfQV4As+HXnoXxEhFdl
	oWKIbFFGib43T3/hsWRz6qfYrQyypbIO+Kc6mZhFoSxynupimwBI3nXFa/Z2aOW1sWjsWgZeaKX
	ziVKVjFd/2XW7Nf4OinamHVY/aeukRRfLj00fai+T/vRH9/2oponIuH4GnsRvubDp3K3czgE3cZ
	GcDWy772MVlgO9v57O55nHlk/0JBLomQPsg5NwpuoteJqrVG59DGzS7WMExhBTdPP67jNbABeVI
	VXbfH29mItX5tzjn94WuY4KYIcshk3ome58hXcN2ZdomnFYmp046QuK9RqcnfixQjgcc4SHCmUJ
	bfoIpiuE5X/dTlYKlsZmpHXhB/DQQsx+OPeoavv5boHjZAMn4xYc2J0ykUCo1M/QiqDt7rcz5A6
	Nd3pRPbhtgrfnJDSpwcJm1ui/wBwwo52Macn9swRijjgapEYCg==
X-Received: by 2002:a05:6a00:1898:b0:8e2:bb3d:bb95 with SMTP id d2e1a72fcca58-8e4fffae139mr5271093b3a.49.1796869301660;
        Wed, 09 Dec 2026 18:21:41 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e6b52ea479sm249549b3a.13.2026.12.09.18.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:21:41 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id F2C714163B7C;
	Thu, 10 Dec 2026 10:21:38 +0800 (CST)
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Michael Walle <mwalle@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Thu, 10 Dec 2026 10:21:31 +0800
Message-Id: <20261210022131.337933-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <871p7q6bb9.fsf@bootlin.com>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com> <20261209014028.233661-1-chengminglin@mxic.com.tw> <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org> <20261209090009.267177-1-chengminglin@mxic.com.tw> <871p7q6bb9.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Miquèl,

On Wed Dec 9, 2026, Miquel Raynal wrote:
> Isn't this already covered by the patch from my colleague Paul?

Yes, it is, sorry I missed it. The MX25U51245G is at SFDP 1.6, so with
Paul's v2 the octal page program bits are skipped and the write
protocol goes back to 1S-4S-4S. I won't send my patch.

I left a comment on Paul's v2 about the revision check: these bits are
already defined in JESD216C, so < JESD216C should be enough.

Thanks,
Cheng Ming Lin
