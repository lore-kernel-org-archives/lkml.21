Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330192;
	b=r37dQ36oXp8qLl+CiZ3tiekiYJbAqqSNsTqiLBjtmraPjl13B+Hfr9e86+z/bg5nJDE4
	 quS2dRY3eZuj0Ku/hnIpnqPMql92yXaHymOlctwk8dgEfcnjkKxQZX0DrSdIEWiTBIWjt
	 TaaHZRem1gWeDK4IgHtcbtvEaf1i39kOGzFurStU5JkgHiEBl/ut4kIPe31lOLtoDGNK+
	 H88kkEeCdiSt7KC57fqFUpawrReJy8dfr5f4V2CzPqXJ8r5DJTYRnokejVDpT9aAKZsXQ
	 8S1furOGlflQ4Qw+M6FmTf3Ey/DnqclJ9uGN0P6Yy6hyoEhCfMd6z8VWRG+J3bV3Dow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330192;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ud97tCk7GR4r9T617MYRWSKUTKaaBW413tT5OUjzQ1U=;
	b=sjnWB+m91F4DTeWKb2YPf7Neaw5+KcP1BVOeBkARwbmbeJnxs7ZuUzjX9vDiAqaSdBYp
	 +a0i26jShhg8HRj5+e1vtm5Ai6WBgFY68Ucosa69fxgpRbMquodwUgUCfJ9cY/3eZL6cD
	 XwPLVoWjrgXG6O68HuIfJOgVWR8q1Bpy9TOl3cvZSCtcnA0jk/eRz/PLgRAzD/mkcTLvN
	 tJumVPEtB3Ikuhy2PoMORol4cUHIb5eDXCsfkTx+2l74qWKANki3pVsird9BvaKL5rSFG
	 AtzsSwgxGUfOuWXOB6xXBsb3ck/2nQBZhaMRCg31g4HsJmnHex187XI/dzBIr8I7E3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=PoY3MTNT;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65C1A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=PoY3MTNT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=PoY3MTNTj5E8DFj/WQbmPF4Xk3PNZezuTfNsw4Zuec0kOQ2UGdyFREUiq6Jc9FESA+J1L+CHz5xJI
	 Rpob0Km95oLG4akHztkBu9gJULQ8QxZaYULO1JkCy+SbM9RutoeXU5Quo/JjcgU7MyQwtkdNFAYQdq
	 M1sEAU7g+d/66Y9M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b21150a439-d378c;
	Tue, 15 Dec 2026 18:23:06 +0800 (CST)
X-RM-TRANSID:2ee66b21150a439-d378c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b211508fa6-57647;
	Tue, 15 Dec 2026 18:23:06 +0800 (CST)
X-RM-TRANSID:2ee66b211508fa6-57647
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Amit Shah <amit@kernel.org>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a failed restore
Date: Tue, 15 Dec 2026 18:23:03 +0800
Message-ID: <20261215102303.1039-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <2026121512-guiding-reversing-07cc@gregkh>
References: <2026121512-guiding-reversing-07cc@gregkh>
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

The splice check was a fast-path bail for the persistent unplugged
state; the authoritative gate is under port->outvq_lock in
__send_to_port().  The truncated subject was my send-side bug, sorry.


