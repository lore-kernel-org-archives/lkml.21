Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894966;
	b=1nrW/E+xTCkty7V4hn9IYaL3+kUoB+RjOXeohUq7YiMVdjhS3aRvUttgoIaY5h5EE6oa
	 jXJk0ejY5+FBrKARueCgtbLs1rDSGGHjeCSd1seG7yIszQvGaMlrtQ8AlSMrkCO2JBSDX
	 7PzmCFGLSKyuAi0dZDCsd/oviEH2Ii3x1XkjVJZWlNHpI+oC1MwlCrC/2ir1zABxPrYVv
	 sFrMBfyqVs7O+qq3C3gXTDJw96mJDL2MQF3+EOluschLdcgxkBFB77H2BuP4j0673hAyT
	 c4Sjd8uHfDbBNuA0CUBDkKItDT9JDiEMdUM9dIDXi6Rr3ZDoBtkF146PJES9sjZrPmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894966;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=zhyj9x2aEzR6jCUjeaV0smJmcRtHR7ktSnHxAjybN58=;
	b=JO1vQg7WYZzL2UhnrguAJkbC/T0W+S62PD2heXE8rrSNL8rmRrKnv/qQZK++2X7FUMxF
	 9++foZKLoPzdLhsu/9okWCbpvKoB1Aj1jY8yj3O7lhZJQeBw2bCM++ovaqlwDRF2xgDca
	 EFDQfqih1IwKukpcoCMB6htMje3vGQ2+gu/wqdnqjmp/k6nhs89CcDKKVDcSTTHsO2gxZ
	 4BJj5Yiz6muMJMfk3xE1UucgN7+6faAthr1grF/SSVLTVKfynpTtxJJRGtQAkHPACo4jA
	 MscSWc/MqISD/twCQIlkvJBmvy+EBm7impFMgA8GqCeXRR+LVCNfbbyRmTxRL9mEFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XWRpZdum;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2259606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2259606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XWRpZdum
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 72C811A0334
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:02:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 49C02608CC;
	Sat,  2 Jan 2027 13:02:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D590411550051;
	Sat, 02 Jan 2027 14:02:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894963; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=zhyj9x2aEzR6jCUjeaV0smJmcRtHR7ktSnHxAjybN58=;
	b=XWRpZdum6quZ5jJAhOv9kPiXs/wjufS+AyzZ5RblsJDMGbKf/Lr4XlXpCeXyvgA7G7Kmvv
	obmPglBjDJkiLWNe3jchmxXUBWeJYXgTTCgoqtOGZSaTwW3ak+AFWYad0TAmk6EfNhbV0d
	OduLjPYOVar8KpiblNSqty2AUFSyzViuUUyVw7DwQt3lYBShe1sU8w66U5Q2rl1YOA+Tun
	i22OJlCb3L58+aJkqfNlPK9bpAsBxA5ahIbvSMXHMO/1FD6mOyK+6yjQl5PqlkNoSwmqAE
	xAqDk1EHOCMXdLj23DIEjZ+Ag9+7Ivj2gg2WSZ+FtqZhlvN7cZGJzPcDtlBJcw==
Date: Sat, 2 Jan 2027 14:02:41 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: linux-rtc@vger.kernel.org, Yuehong Wu <wuyuehong@cmss.chinamobile.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: ab-eoz9: fix negative temperature readings
Message-ID: <179889490507.3079238.3704031419348021693.b4-ty@b4>
References: <20261109-rtc-ab-eoz9-neg-temp-v2-1-yuehongwu@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261109-rtc-ab-eoz9-neg-temp-v2-1-yuehongwu@cmss.chinamobile.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 09 Nov 2026 11:50:00 +0800, Yuehong Wu wrote:
> The temperature register is coded with an offset of ABEOZ953_TEMP_MIN
> (-60 degrees C), so the driver computes "raw + ABEOZ953_TEMP_MIN".
> regmap_read() hands the raw value back in an unsigned int, which makes
> that addition - and the multiplication by 1000 that follows - unsigned as
> well: -60 becomes 0xffffffc4 and 1000 * (raw - 60) wraps around for every
> raw value below 60.
> 
> [...]

Applied, thanks!

[1/1] rtc: ab-eoz9: fix negative temperature readings
      https://git.kernel.org/abelloni/c/c15986b7e2ed

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
