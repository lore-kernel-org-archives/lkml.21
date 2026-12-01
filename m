Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120245;
	b=Ez/09x/hsatO1S+iB/X2wyQ7sJIxTmQpv/EbhaOMTuy5A4DE+h9RhmJUxKK7H6mx0FM7
	 hVvy80mRlTQndqLWOrKoNCwlDoiQjvnFnaMyT4h0grAFVV4om8pFa+3ff94gCMhsy/daP
	 kjxb1RLr5ryys6SjQKaw+e7+OmM5TMoCcYVszgs0662cXdAUhPU1f56O2qMtG5qZU78Wu
	 rRts2qeUs/gboTLWbR/0Q4nX6DpRZqzhdiWieSGTk092uzkNfq2PTKE+dxLugL0Z0itMx
	 Ob0pV3NH7A34+6JKgukOQKowx6QqDTEyRHI5xilgofXoTItMiSxmCDV9XApv8tSyXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120245;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9Ez+vEpSBhHPq3MnQLYYV+aQey+APGfyob9Sz6H3gmU=;
	b=hftQGVNDhyE18vLB5BYSThtw2zzBqsUDX+eKxlOsw1KPxD/3GCkIUDpKfrEnKYJJOe+I
	 76DCkOvMMUmHgRnYb4uXt5ncJLK6gIdSRfOmK+prsEIbWshBC4JH+Aq35ovDkIFxfwIQj
	 lgMQ7RtAmN8/YJhbKIDVPQfL19D+ToSuxf758btlM7TJ2zSqbu7u2XAnhZNAfyk/psl/0
	 DV7cupSWGGgEsOKQXhEBRRHtcN86VElzvlGj/s6Fmf2tToXx4Rrndte58uIs4JvK0GUbu
	 1KrGjwn+/o7tTCLHAuq4vG/4zhdTWjEiURkaHofn3Biv02dZOrpk/vgDTHQmCyADlyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=btyH4qoj;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C6B606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=btyH4qoj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796120242; x=1796379442;
	bh=9Ez+vEpSBhHPq3MnQLYYV+aQey+APGfyob9Sz6H3gmU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=btyH4qojZYC5SWQAWY8wWVoovcG+13JHXo6VPXzQcIzuxz4fTRi86I8+i63CeclF8
	 C+jTG49PF1bpMk8T/cDDewyR1ktH6HtSK/WK/RDSvpabpDShqiQ6qi+7pU8KpkkB88
	 6x2tDpE7TY1snxa7A9MzBGxpHyvUyadpR6PdXqFUxghnYkTNbGVRRKEHRFesa+cqKi
	 8l9I9pvGpyk42OiIFDGj9CRt4k5NTTc/rZETP0dFaz7Xn0JBke7Wd/kehXEzTL+nxN
	 iKUTc8kHoh2MFRsfHmO0kAkTeNsEA909SZO5YtHDBbu7YzBGpSJXmZaFpftKB5JVXD
	 pDShybSDn7giw==
Date: Tue, 01 Dec 2026 10:17:16 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Lala Lin <lala.lin@mediatek.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v6 3/4] nvmem: mtk-efuse: add CPU speedbin post-processing
Message-ID: <L7ZNnCtV6zRxG4eKA_HlHddjF7s1Qwk_hpaAB9lM3Kx03u72KyiZhUQQ5F0lSscEH5lAH9EZDx-zG6lbXJf8row03PzRiuwGdh-_ff14mF8=@protonmail.com>
In-Reply-To: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
References: <20261123-6572-nvmem-v6-0-7ba710b15657@protonmail.com> <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 8bfff950fe5a970cf2409abb99a9df65296b58a0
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
Content-Transfer-Encoding: quoted-printable

Hi Angelo,

Could you please take a look at this patch?
We'd like to get this merged, because (almost) every mobile SoC has more
than one CPU speedbin. I will also respin cpufreq series soon.

Thanks,
Roman
