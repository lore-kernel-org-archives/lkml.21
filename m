Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657126;
	b=cO2+JOA5TgBMq2vXWQpHDdpvQH4sQQUX4hO8yNC29rM48ndHgQl1V3KcXP4IFo1c3jqj
	 wKUqM12XhVbgJ1jAxeAYXrQvqcUbkXZUZuwMKWyqNVooMuOrOlL0MGsmIFOtlR7x5etZX
	 IslESbxhfpDH47GY4CbXPjOiFX3ATMoZppBSHUQO6INp/8M9Q+rggjY4H7cJiZ2GT2rA7
	 PO8rE4B3/wMBwUvL4FhEYvVHL7beDHTUxN5u3mH3KrW5H0vd66cQOT+tlTS6TTosyrKUC
	 gkCpQkOVleqiZ552Qz9RbXyz0ObJxdY6j/4AP/esMVnw4s93HPdmljz19QA/SC6rQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657126;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=MzybgcRwLectgQaRmLtzxj/7OFjfGXtkOZj82JKVsiM=;
	b=qMFBXkklmL5yW9mRO1isuFVwfiL9UJ1k4z0H1yCSsnK6CbEGk+GYz2xpJGT6Gf0PyUD2
	 6FWOLIuWwntjxsKQ+TfxqmwVQw3z5t8VopPy6H4pI77Lsq7giG/JOErKYDYaGE+jAPEKP
	 ZvVk1UXMueEeSqvCE6MhVYZ30E4Ok5btowLym/oa2LtSxgkeoRdY+DP3NNA9aZn30pKLL
	 npk+tIFxaH7+kXyMquESDLvL4fPGzhSVcSa0E7fpZ0eYubuU/6C/rvrdatgIwIccCFKhK
	 zPkHFLRKmTcFY7no/bE++HJU+cwEGTa9cHRF6mdYiLjL4361QlxVpkbeyU6FhCOv1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/9N1UEU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4C5606A68B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/9N1UEU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB0C1F0093B;
	Mon,  7 Dec 2026 15:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657126;
	bh=MzybgcRwLectgQaRmLtzxj/7OFjfGXtkOZj82JKVsiM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Y/9N1UEUi+Mktfx32QKoln0Ipaj/M7W2AOc+BfqqoBtvWlYBrPyD0VHuPjHUVj5Kw
	 koJ7dG2WZdwDy5NLvXDm/Z3cTIoURwPfT60jQBUVjURzG2J0qDhiIWs2EKCKHqAECP
	 zqehfiFisHyr2ld1Te6KPb3YSUsWnR3lAqZjBdWvDYp/K2hzQo3kkh2M24t+JeNDvm
	 xD2iKglsEw4Upe4cv7ffh1JMT7U1k8zxk+fOQ6AItteirPzMYuFTs9dTAd7VyKQKZe
	 E0UktJDvNtfDhqnSqCCF0FHYpJSupfSUsI+VTohbrBOUXkuMS8RUVVZ/LH6CCD7gzl
	 DrPm7r0EZJS8g==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 196591980052;
	Mon,  7 Dec 2026 10:25:24 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:25:24 -0500
X-ME-Sender: <xms:4s8WazZ2xmlfU0MNHrm-tTBtEWsH3tWVqpJN0I0UeRmSLnj7Kjrzfw>
    <xme:4s8Wa9OsCwF20u5qWAbJ7-kna4qD491wjfMrYYjXKwCDuPZxbfWUPHUF4W0tVMOcI
    UdJD2HANFc7rfeR9wpIY8lchqMnfDT0oIA8tOvscPj46fF0Qh56ap_F>
X-ME-Proxy-Cause: dmFkZTEdd45CTB/PV6NK/rLiTvc1ituMJU4+vKR0XBQxh3a26cKZHflqeqafGexRoWGV8U
    rVTBiTKDFRGlrq0UUbmHgfUlgXONOL3c/mlmcYEeAfYeYGiVns4vPendLEJFYhYmJlXt+P
    Q6fRbUWM/WDKLY+XJ8ME/aw2XFBtnzyATCgr44BOTxDJ5tv4FH0JYOdByoVpmUaSxirJLZ
    G9LhuzAfmRil+VGKHNiuYHo6JOuxo2gwfaxls8n3IUTiC5fVyU+maS8aeKra8Nxl9F4K5v
    tDzVrlhKoJVI9n+YhFr0y4ZRYSPC0Q7Hl8tZ8zDJdIyqhsSDHSE/wysejImDjyLNbZ2BHT
    AJvd4bOXRPACFtF/0t2UZKe6ttMgFqqM4lIkxBi0gfy+2AM4dhKGcq42CmF2M3BzG+K8VX
    Oc+l/JhnSMpgcidRKxlw805iYWudHUwImbXZcF65OIrQAZgvjQnOxMxwjDXmsug5mr3EWd
    PXHsD5yWZIGvtKfhHfvbGWJrofchenE3SS5po2i89Numw43FgDbjtgroyiQI9utwOBqbNA
    RENi36nlGBsyBTtHxi/7Z2SeFSQ3INw9rrhOYJsKIRffiNb/1ZuNF53UrArLtfdf73r2/s
    wY1uIupHXDkIrtblt2L0t7zyfsxNaJV4yiC8Hz28EeWjks9JNilQx8npAfjg
X-ME-Proxy: <xmx:5M8WaxBFvPoHWzYCXgQRWmdtghH4tP6L7rYpS4sy_nKbZpFRn3dASg>
    <xmx:5M8Wa5knQ8X3aniPmVd2TREImlggKOMRC1JgFccLd0JgVOL-7zGAVg>
    <xmx:5M8Wa8etEfZujNcPK5pp7UuuPqGUyJdXf8kR20U_yuRJ_LAZfE1Cig>
    <xmx:5M8Wa9TChPuWi8Fpzj1zvBH8pEGE0bxg60uxQZ1M5la1vwt7uwhrHw>
    <xmx:5M8WazsqjmXzcE37WAfrI1wu7zfSgMCKcexRjNcGKTXjUqedGpUMHm00>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id AF4E6F8009D; Mon,  7 Dec 2026 10:25:22 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 16:25:02 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Javier Martinez Canillas" <javierm@redhat.com>,
 "Thorsten Blum" <blum@kernel.org>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Vincent Mailhol" <mailhol@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <01416f41-aa2b-4299-b565-0169ff301783@app.fastmail.com>
In-Reply-To: <xlv1a4n9rpqw.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
References: <20261108152835.20294-2-blum@kernel.org>
 <xlv1a4n9rpqw.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
Subject: Re: [PATCH] efistub/x86: Use struct_size() in preserve_pci_rom_image()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Mon, 16 Nov 2026, at 12:15, Javier Martinez Canillas wrote:
> Thorsten Blum <blum@kernel.org> writes:
>
> Hello Thorsten,
>
>> Use struct_size(), which provides additional compile-time checks for
>> structures with flexible array members (e.g., __must_be_array()), to
>> determine the ROM allocation size.
>>
>> Signed-off-by: Thorsten Blum <blum@kernel.org>
>> ---
>
> Acked-by: Javier Martinez Canillas <javierm@redhat.com>
>

Queued up for v7.5, thanks.
