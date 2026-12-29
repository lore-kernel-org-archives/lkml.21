Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798503724;
	b=5s5iEalHSs6O+AB6owJxdn+ylTKeTuEpyb+IQKwRZGKhh+z0JLesLSRIUfRvkEgn1Pq/
	 yvdSe6LMQYUqohuhkTB4x1zhWnIJ59msnXbUtI3MX949tRmaYciUx0o8tNX0ZsSi2wa+Y
	 znJhfKPy4vgOc2Q1UnUWQsTvmcQYvtqirDYnUXMtv8JsCUTyyRx1cP3BaojaPs4HgCwSg
	 hCczlMSDGM6mxy5RA43Y5i//7hTRlM661mne2ke6IwizqQqanGQx9exuNWlS87nbgY/X7
	 OI01HS1GhuHAvkds5PDqlbxtXMeqBRYMyCMhj/dWL3U8Qsc1bfEc2pUPURh/1uVoxNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
	b=mdG4yM7+AIvUeTNx/Tc8FwyH3sAA2FMTCa3RLREd/FpHCXAWffbKz9xgviIJ7nFEIIBu
	 IGrpo5Kh4ZUbGpcKyMbEEf0/OpuN+v24CUNcJomFRU0UBxJGZMqpaVR4MMRZ3fyLY6LOC
	 BSoLWP3FuUR+zEbl+fBEOMD0Hqf+dgihPxyp0mQoW+M30CS/tZPkBRuQ24Qu4/CZ4v+xU
	 LfydZ3EVNGdbaRXPO2o1wtLIT7aMOs6L3MNunXUZVdFfIWDm6J9CFt+GL934iKBYicn8O
	 Omq98RxkGCGTYwCWZaUqRttXexyLW4bVWG1KHALv2YFtWYNbugNus5wANuMBsjYU8IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2c+DLP0;
	arc=fail smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253B1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2c+DLP0
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so1273819241.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:22:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503723; cv=none;
        d=google.com; s=arc-20260327;
        b=pOdzkQsrqBww7VBn5eRAk8nRZdb2HcCCZsHQrSexGj7U2qEnsvlIknYdtzkRlhn5we
         GUznNv8l0hOVkqAGsx39Xb/+jKwqEMCEeESfhD/b98JjsyrrDXkbfhgnG/WhUerMqzre
         Y3GYR+NeMv3tEPj18bfgVMJq36WUe5PxR6ZZ85jAgEnJdk0a9f42ANNAFf/OQkc7WyLe
         Y6vuQEnDfDVpp6oRPzFJ/1DcRzzRfYrX5EjBH+Eqc4o1KTCjioLn3r4cuG03XHWV80oE
         83nH8PtX21UTchu+bPQ50CH+rWgKmwrE46F70dSXHQ2bCZsyUgjAEeseN0VpVsVSwqG7
         dEZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        fh=mb1HxiaWhF9aAxKJluiUP9TwS+/Jy+rGKe7RgMC2mjM=;
        b=jf4Gp8nlyOYqOL5oRDoP4FyPBJy1DuNTCM6LY1zYt1RRnPBVBC2N4HVMUPmovimERK
         28vw5cv6MzqHATN9si1t+xfv+cp4F1BoeSXdf3hfRthYEA/ntGJeTjyYgITxuVWDJmmm
         jq0WUS305C4l+JZH1GiPOn4jczp6xnqAlguAi98KeX0CF7uijccP44TUtpsL0B6buD91
         jqus7aPVNZ50rsvqHOPTLS7+YcFswfTGeSQ4ulDDxlWkLgYbdS9DFjfRFqZUA+CLE0we
         EHq8a02VGQuFnIYfK7RwVKVKv3qML7dnZ/I15NcndIwZ97jGDdg3SQRi8pq34RFtbeT1
         hI4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503723; x=1799108523; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        b=Q2c+DLP0iGZ8BdxFPC4uFsMj5nsiAMFhxqbSBNMJNffG2h6SkbKUbboE5f1XGJ2Acj
         Bjk+p4Yhnhy+g8gYe58sZbOCLwTTCULFTZw+IN6y6A3mjP5P94KBlrO2zokpZ01fIk3S
         U6SV1GVcsXdGZOjAQRExYbVGZCNdP4U+qhc5n0vRUKzm3OTYfwZykm1fVCaSjVsXq+s/
         UEkTxtDwdUVGFFYEdJfwwZRVrRHR7hd7VgoP0kgACOL3nYaLhpntCIdz+todUMzCSa+a
         l+e7z38ORPQuhBVkuQPmZWQXnshiTKlAQy9YOKSbZIz1AOjEWmIsDTG4507EozMnIQeR
         grVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503723; x=1799108523;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Zd8XeSyVmR0Q1DAiC8QfcrSK74eFSCPBDQ7VQSnxfQ=;
        b=wFrchF8kfV7EM8RITk/V7E0/hAK/uMJVTG/rsHbsDwHBUyqf1xnPhzttQAZwjf7sML
         jor+KKTa0GEnq5vhX+p8h4278CsnOB0euSAKGauRCbhM2PpvfVmioEQCLQA8QmC9WSum
         JciFdqjhBEEKWm00S/F1s4+bxxLAr6bi3WtUSBFF5ahLcuj1hwJesg0MHaBI7zaZSLF0
         S9k3IKOesWlZNDIx8yrjtsOu6LOCzBC4aqCjW48dLnAWakGQUj+57r5YwHo4nNpknPtm
         Bah/+QyNMloCcTRWOK8EcGcajzDQWCBkOW+G7wSAt/RIYOG/sVXkMaOYddQqbsJXJ7pj
         vw4g==
X-Forwarded-Encrypted: i=1; AL+hErFvHgHHC6Fq2CGx2+wA3uy0C+mihRPcjgQSrFdeHyBE8IVMy6brdkEplFwUtvFu+2CqUxrflrKXRln8SJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uExGaH9EU8MHFdYGxVeVICCsqf+pDh7pAZg9SEFUu/i9lA5BH+W
	d2/ENOvNCcz2oCQRTN/qu6IuxITT8TRVZb2T4wTxCrq8jsdFXyhF3U/cpJ+wvNTD+k8xqkeyEAR
	IWgNmHEDkMiD7RaFJ2qwttY1IUgBgqlE=
X-Gm-Gg: AZFdTZd52thMEI127rfqPCOr7omllTlkDDp3t3of3JiS2/sgm0ppmAEq285F7Bz9oPf
	x1g3O0rgnmIH33Zt5CiMbaVH3Dj47rS1ON4J7iDz/TzBMAVKR+2YNF/tIyEmaLDBGp1WMuiMA8F
	74D6Kx1/ETOHqWJ7VTK5bsAthYB3COPdPTvx8ikt2n4CtQaIfhviPzZkl8WMbMnUTlcumzDfljq
	jIapcNhB1zFOAZDvLZgf7sGGzH9cTSrMVOUotEzhBrs8yPX7riEGZF7RMqAnJKpNZqHzfCYlMmz
	3PIZkSzlYBgiIal4G58gKgaYFewM4BxerWcuB1Eh442AiB/g4Wh4n2lkB+9CIpMoInle5YxHme7
	WjMFm74fp0uqdp/SZ/BbM/aQEAO1R+Q/eN8SvKVkYMeiODBqWm57W21GsUtZ8hFlaim3f4zK0c0
	lLtK0jfujednImlixUOlAQJuRAMkvZKghtMWVD
X-Received: by 2002:a67:f0c6:0:b0:7df:9b79:60ce with SMTP id
 ada2fe7eead31-7df9b796bb1mr816268137.2.1798503722988; Mon, 28 Dec 2026
 16:22:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 19:22:02 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 15:15:36 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 15:15:32 -0500
In-Reply-To: <778d53eb-9adb-4fbd-9e9e-b78db39bacbe@kernel.org>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-2-mauriziocasciano7@gmail.com> <778d53eb-9adb-4fbd-9e9e-b78db39bacbe@kernel.org>
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Mon, 28 Dec 2026 19:22:02 -0500
X-Gm-Features: Aa3M54o9lMAn-5ZInC45k8KSVZbbZc8CYW6WzxvHlfFrgZssbZaBWkvBJZtoR1s
Message-ID: <CAO7O_xgowdyS2CNBkE6qqa+qULReF6-YzOzWjz9z__fDrNNmVg@mail.gmail.com>
Subject: Re: [PATCH v7 1/3] platform/x86: x86-android-tablets: Isolate
 optional GPIO IRQ clients
To: Hans de Goede <hansg@kernel.org>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
	linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
	dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

> Likewise X86_ANDROID_TABLETS should always be 'm' and with that
> combination the problem this tries to fix simply does not exist.

Thanks for explaining. I'll drop this patch and look at the Kconfig
changes separately.

Best regards,
Maurizio
