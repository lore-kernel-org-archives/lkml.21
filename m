Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526125;
	b=qtlOf7xjG6eA/VvnExSFyxrSFStzn9S0eQeZVX7vrQV8ynGI4t9qcr34kD/zkLfL+T2G
	 E6xkOdGDPJbHW643LfztRDx2TxN402zOjJGFpgmitUv3a52VYXv5aRpegND7IDSRD6Cmd
	 T/f4tAwsLNgdTh4Vae0LuqxXHYF02ELDwBFVBjB//xrP3lsla3LlC1IYlTKwg/uRgu7x7
	 dMzVWSoZz9pI51b711kb/cIfGlDaLk9QLaAx3cENCaCR0PQ6KTLV8lNWEqv4sbvi9DzgZ
	 d/sNXuMcEEi92Dw0jzxXgDAeXi7AWeQbXFdmcLaNsdWv+XS0lwCC/cbTmJA2jMkrGfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526125;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SN225EvwJoCdAEp2N8O+9g5a8vrl9WIuxe6Ehzh31o8=;
	b=Vl6qinFEIccLRdbYn5VUx1i08XOHC69o/1J+JvveFwxoAuQKhxkZ3wsvRJLHXTMBc+B1
	 XWzbfdpjHt0klgwVspvOGjW0cSkxcNVK5NbSpFRaZ7pK185qLkJkEyo5UrOoF6NAuiAfZ
	 TRYuPu3GA1o+JmxaiuKZyrqAeBb4IVBj3vOl+uMK6hizSnU25dKNZWiD1yaaiiILY4wXh
	 Ag+oPvRQ1Y30DJWGPZit2qMdfnlAzJ1C0p7ySBcdsnLuxmlarMbmlnVDJB4FNiO6Gr3zF
	 B+hk8ucrfm1DVKiQ8xMmI8zumkm/6BbAIimQF3ZE/zGd9ZxUAkHPxOG2R2Mm/KkLihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JBU+Q8RI;
	arc=none smtp.remote-ip=95.215.58.220
Received: from out-220.mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33105606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33105606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JBU+Q8RI
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=z6U24MHAK1MtnMS8CAT6Okh5KYlqCeAKTTamI/INk84=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798526122; v=1; x=1799130922;
 b=JBU+Q8RIhNxfFKqjBfMYxjjjOV5euuT91mdyjCaoGRPxYIb9eaduYOLVM+laSmsvbFPGHWWS
 beM69TPFjT9UIbk9f2nh02/Q/R+7uzVDaCzBnUS/g+7oJd5D44dcsJGkFuwRu6yfUzXeJj1Jlgf
 oOW24akWPCcjtxa0E+RRZ9Q8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a988c992ae5c700f;
	Tue, 29 Dec 2026 06:35:21 +0000
X-Mizu-Trace-ID: a988c992ae5c700f
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: rtw88: Drain rate control work outside the device mutex
Date: Tue, 29 Dec 2026 07:35:15 +0100
Message-ID: <20261229063515.1431068-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228205055.69456-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261228205055.69456-1-wang-p23@mails.tsinghua.edu.cn>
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

Hi Pei,

Thanks for picking this up. I'm fine with the patch as is. Just one
small style nit below.

On December 29, 2026 4:50:55 AM GMT+08:00, Pei Wang
<wang-p23@mails.tsinghua.edu.cn> wrote:

[ ... ]

>  	struct rtw_dev *rtwdev = hw->priv;
> +	struct rtw_sta_info *si = (struct rtw_sta_info *)sta->drv_priv;

Please put si above rtwdev to keep the declarations in reverse xmas
tree order.

Please carry my Reviewed-by.

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
